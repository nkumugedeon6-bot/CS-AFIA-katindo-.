// Règles cliniques pures pour le Centre de Santé Afia Katindo.

/** IMC = poids (kg) / taille (m)², arrondi à 0,1. */
export function computeBmi(weightKg: number, heightCm: number): number | null {
  if (!(weightKg > 0) || !(heightCm > 0)) return null;
  const m = heightCm / 100;
  return Math.round((weightKg / (m * m)) * 10) / 10;
}

export function bmiCategory(bmi: number): string {
  if (bmi < 18.5) return "Insuffisance pondérale";
  if (bmi < 25) return "Normal";
  if (bmi < 30) return "Surpoids";
  return "Obésité";
}

export type Vitals = {
  systolic?: number;
  diastolic?: number;
  temperature?: number;
  pulse?: number;
  spo2?: number;
};

/** Alertes de triage sur les signes vitaux (seuils adultes usuels). */
export function vitalAlerts(v: Vitals): string[] {
  const alerts: string[] = [];
  if (v.spo2 !== undefined && v.spo2 < 92) alerts.push("Hypoxie (SpO2 < 92 %)");
  if (v.temperature !== undefined && v.temperature >= 38.5) alerts.push("Fièvre (≥ 38,5 °C)");
  if (v.temperature !== undefined && v.temperature < 35) alerts.push("Hypothermie (< 35 °C)");
  if (v.systolic !== undefined && v.systolic >= 140) alerts.push("TA systolique élevée (≥ 140)");
  if (v.diastolic !== undefined && v.diastolic >= 90) alerts.push("TA diastolique élevée (≥ 90)");
  if (v.systolic !== undefined && v.systolic < 90) alerts.push("Hypotension (< 90)");
  if (v.pulse !== undefined && (v.pulse > 120 || v.pulse < 50)) alerts.push("Pouls anormal");
  return alerts;
}

export type NutritionStatus = "normal" | "MAM" | "MAS";

/**
 * Classification OMS de la malnutrition aiguë (6–59 mois) :
 * MAS si PB < 115 mm, œdèmes bilatéraux ou z-score P/T < -3 ;
 * MAM si 115 ≤ PB < 125 mm ou -3 ≤ z < -2 ; sinon normal.
 */
export function classifyNutrition(input: { muacMm?: number; oedema: boolean; wfhZ?: number }): NutritionStatus {
  const { muacMm, oedema, wfhZ } = input;
  if (oedema) return "MAS";
  if (muacMm !== undefined && muacMm < 115) return "MAS";
  if (wfhZ !== undefined && wfhZ < -3) return "MAS";
  if (muacMm !== undefined && muacMm < 125) return "MAM";
  if (wfhZ !== undefined && wfhZ < -2) return "MAM";
  return "normal";
}

export function nutritionProtocol(status: NutritionStatus): string {
  if (status === "MAS") return "PCIMA – UNTA (ATPE) ou UNTI si complications";
  if (status === "MAM") return "PCIMA – UNS (aliments de supplément)";
  return "Conseils nutritionnels, suivi croissance";
}

/** Âge gestationnel (semaines révolues) et date prévue d'accouchement (DDR + 280 j). */
export function gestationFromLmp(lmp: Date, at: Date): { weeks: number; days: number; edd: Date } {
  const diffDays = Math.floor((at.getTime() - lmp.getTime()) / 86_400_000);
  const edd = new Date(lmp.getTime() + 280 * 86_400_000);
  return { weeks: Math.floor(diffDays / 7), days: diffDays % 7, edd };
}

export type StockAlert = "rupture" | "sous_seuil" | "surstock" | "ok";

export function stockAlert(quantity: number, min: number, max: number): StockAlert {
  if (quantity <= 0) return "rupture";
  if (quantity < min) return "sous_seuil";
  if (max > 0 && quantity > max) return "surstock";
  return "ok";
}

/** Vrai si la date de péremption tombe dans les  prochains jours (ou est dépassée). */
export function expiresWithin(expiry: Date, now: Date, days: number): boolean {
  return expiry.getTime() - now.getTime() <= days * 86_400_000;
}

export function ageFromBirthDate(birth: string | null, now = new Date()): string {
  if (!birth) return "—";
  const b = new Date(birth);
  let years = now.getFullYear() - b.getFullYear();
  const m = now.getMonth() - b.getMonth();
  if (m < 0 || (m === 0 && now.getDate() < b.getDate())) years--;
  if (years >= 2) return ;
  const months = Math.max(0, years * 12 + m - (now.getDate() < b.getDate() ? 1 : 0));
  return ;
}