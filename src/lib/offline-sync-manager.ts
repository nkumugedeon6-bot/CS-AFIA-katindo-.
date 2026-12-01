/**
 * Gestionnaire de Synchronisation Hors-Ligne & Arbitrage des Conflits Cliniques
 * Centre de Santé Afia Katindo - Article 33 du Cahier des Charges CDC-FHM-AK-2026
 * 
 * Règle impérative : Les conflits portant sur des données cliniques ne sont JAMAIS
 * écrasés automatiquement. En cas de divergence, la version conflictuelle est consignée
 * dans la table `clinical_sync_conflicts` pour arbitrage médical par le personnel soignant.
 */

import { supabase } from "@/integrations/supabase/client";
import type { Database } from "@/integrations/supabase/types";

export interface SyncPayload<T = Record<string, unknown>> {
  client_uuid: string;
  table_name: string;
  patient_id?: string;
  data: T;
  client_timestamp: string;
  device_id: string;
  retry_count: number;
}

export interface SyncReport {
  synced_count: number;
  conflicts_detected: number;
  failed_count: number;
  remaining_in_queue: number;
}

const STORAGE_KEY = "afia_katindo_offline_sync_queue:v2";
const DEVICE_ID_KEY = "afia_katindo_device_id";

function getDeviceId(): string {
  if (typeof window === "undefined") return "server-runner";
  let id = localStorage.getItem(DEVICE_ID_KEY);
  if (!id) {
    id = "dev_" + Math.random().toString(36).substring(2, 11) + "_" + Date.now();
    localStorage.setItem(DEVICE_ID_KEY, id);
  }
  return id;
}

export function getOfflineQueue(): SyncPayload[] {
  if (typeof window === "undefined") return [];
  try {
    const raw = localStorage.getItem(STORAGE_KEY);
    return raw ? JSON.parse(raw) : [];
  } catch (e) {
    console.error("Erreur lecture file hors-ligne:", e);
    return [];
  }
}

export function saveOfflineQueue(queue: SyncPayload[]): void {
  if (typeof window === "undefined") return;
  localStorage.setItem(STORAGE_KEY, JSON.stringify(queue));
}

export function enqueueClinicalAction<T extends Record<string, unknown>>(params: {
  table_name: string;
  client_uuid: string;
  patient_id?: string;
  data: T;
}): void {
  const currentQueue = getOfflineQueue().filter(item => item.client_uuid !== params.client_uuid);
  
  const payload: SyncPayload<T> = {
    client_uuid: params.client_uuid,
    table_name: params.table_name,
    patient_id: params.patient_id,
    data: params.data,
    client_timestamp: new Date().toISOString(),
    device_id: getDeviceId(),
    retry_count: 0
  };

  currentQueue.push(payload);
  saveOfflineQueue(currentQueue);
}

/**
 * Traitement sécurisé de la file avec détection de conflit et arbitrage médical
 */
export async function processOfflineSync(): Promise<SyncReport> {
  const queue = getOfflineQueue();
  if (queue.length === 0) {
    return { synced_count: 0, conflicts_detected: 0, failed_count: 0, remaining_in_queue: 0 };
  }

  const unhandledItems: SyncPayload[] = [];
  let synced = 0;
  let conflicts = 0;
  let failed = 0;

  for (const item of queue) {
    try {
      // 1. Vérification d'existence préalable sur le serveur
      const { data: serverRecord, error: checkError } = await supabase
        .from(item.table_name as any)
        .select("*")
        .eq("client_uuid", item.client_uuid)
        .maybeSingle();

      if (checkError && checkError.code !== "PGRST116") {
        // Erreur réseau ou permissions
        item.retry_count++;
        unhandledItems.push(item);
        failed++;
        continue;
      }

      // 2. Détection de divergence temporelle ou de contenu
      if (serverRecord && serverRecord.updated_at) {
        const serverDate = new Date(serverRecord.updated_at).getTime();
        const clientDate = new Date(item.client_timestamp).getTime();

        // Si le serveur a été modifié entre-temps par un autre soignant : CONFLIT DÉTECTÉ
        if (serverDate > clientDate) {
          conflicts++;
          // Enregistrement dans le registre des conflits pour arbitrage (Article 33)
          await supabase.from("clinical_sync_conflicts" as any).insert({
            table_name: item.table_name,
            record_uuid: item.client_uuid,
            patient_id: item.patient_id || null,
            client_payload: item.data,
            server_payload: serverRecord,
            client_device_id: item.device_id,
            status: "en_attente_arbitrage",
            arbitration_notes: "Divergence détectée lors de la synchronisation de l'appareil " + item.device_id
          });
          continue; // La donnée locale n'écrase pas la base
        }
      }

      // 3. Application normale de la synchronisation (Upsert idempotent)
      const { error: upsertError } = await supabase
        .from(item.table_name as any)
        .upsert({ ...item.data, client_uuid: item.client_uuid }, { onConflict: "client_uuid" });

      if (upsertError) {
        item.retry_count++;
        unhandledItems.push(item);
        failed++;
      } else {
        synced++;
      }
    } catch (err) {
      item.retry_count++;
      unhandledItems.push(item);
      failed++;
    }
  }

  saveOfflineQueue(unhandledItems);

  return {
    synced_count: synced,
    conflicts_detected: conflicts,
    failed_count: failed,
    remaining_in_queue: unhandledItems.length
  };
}
