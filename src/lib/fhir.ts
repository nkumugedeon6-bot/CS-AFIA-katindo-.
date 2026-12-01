// Mappers ligne SQL -> ressource HL7 FHIR R4 (JSON). Client-safe, sans dépendance serveur.
import type { Database } from "@/integrations/supabase/types";
import { ICD10_SYSTEM, LOINC_SYSTEM } from "./terminology";

type T = Database["public"]["Tables"];
type Row<K extends keyof T> = T[K]["Row"];

const ref = (type: string, id: string | null) => (id ? { reference: `${type}/${id}` } : undefined);

export function toFhirPatient(p: Row<"patients">) {
  return {
    resourceType: "Patient",
    id: p.id,
    meta: { lastUpdated: p.updated_at },
    identifier: [{ system: "urn:cac-rdc:mrn", value: p.mrn }],
    name: [{ family: p.family_name, given: [p.given_name] }],
    gender: p.sex,
    birthDate: p.birth_date ?? undefined,
    telecom: p.phone ? [{ system: "phone", value: p.phone }] : undefined,
    address: p.address ? [{ text: p.address, district: p.health_zone ?? undefined, country: "CD" }] : undefined,
  };
}

export function toFhirObservation(o: Row<"observations">) {
  return {
    resourceType: "Observation",
    id: o.id,
    status: "final",
    category: [{ coding: [{ system: "http://terminology.hl7.org/CodeSystem/observation-category", code: o.category }] }],
    code: { coding: o.loinc_code ? [{ system: LOINC_SYSTEM, code: o.loinc_code, display: o.label }] : undefined, text: o.label },
    subject: ref("Patient", o.patient_id),
    encounter: ref("Encounter", o.encounter_id),
    effectiveDateTime: o.effective_at,
    valueQuantity: o.value_num !== null ? { value: Number(o.value_num), unit: o.unit ?? undefined, system: "http://unitsofmeasure.org" } : undefined,
    valueString: o.value_num === null ? (o.value_text ?? undefined) : undefined,
  };
}

const ENC_STATUS: Record<string, string> = { en_attente: "planned", triage: "arrived", en_consultation: "in-progress", termine: "finished", annule: "cancelled" };

export function toFhirEncounter(e: Row<"encounters">) {
  return {
    resourceType: "Encounter",
    id: e.id,
    status: ENC_STATUS[e.status] ?? "unknown",
    class: { system: "http://terminology.hl7.org/CodeSystem/v3-ActCode", code: e.encounter_class },
    priority: { text: e.priority },
    subject: ref("Patient", e.patient_id),
    reasonCode: e.reason ? [{ text: e.reason }] : undefined,
    diagnosis: e.diagnosis_icd ? [{ condition: { display: `${e.diagnosis_icd} ${e.diagnosis_label ?? ""}`.trim() } }] : undefined,
    period: { start: e.started_at, end: e.ended_at ?? undefined },
  };
}

export function toFhirCondition(c: Row<"conditions">) {
  return {
    resourceType: "Condition",
    id: c.id,
    clinicalStatus: { coding: [{ system: "http://terminology.hl7.org/CodeSystem/condition-clinical", code: c.clinical_status }] },
    code: { coding: c.icd_code ? [{ system: ICD10_SYSTEM, code: c.icd_code, display: c.label }] : undefined, text: c.label },
    subject: ref("Patient", c.patient_id),
    onsetDateTime: c.onset_date ?? undefined,
    recordedDate: c.created_at,
  };
}

export function toFhirAllergy(a: Row<"allergies">) {
  return {
    resourceType: "AllergyIntolerance",
    id: a.id,
    criticality: a.criticality,
    code: { text: a.substance },
    patient: ref("Patient", a.patient_id),
    reaction: a.reaction ? [{ manifestation: [{ text: a.reaction }] }] : undefined,
    recordedDate: a.created_at,
  };
}

export function toFhirMedicationRequest(m: Row<"medication_requests">) {
  return {
    resourceType: "MedicationRequest",
    id: m.id,
    status: m.status === "dispensee" ? "completed" : m.status === "annulee" ? "cancelled" : "active",
    intent: "order",
    medicationCodeableConcept: { text: m.medication },
    subject: ref("Patient", m.patient_id),
    encounter: ref("Encounter", m.encounter_id),
    authoredOn: m.created_at,
    dosageInstruction: [{ text: [m.dosage, m.duration].filter(Boolean).join(" – ") }],
    dispenseRequest: { quantity: { value: m.quantity } },
  };
}

export function toFhirDiagnosticReport(s: Row<"service_requests">) {
  return {
    resourceType: "DiagnosticReport",
    id: s.id,
    status: s.status === "valide" ? "final" : s.status === "resultat" ? "preliminary" : s.status === "annule" ? "cancelled" : "registered",
    category: [{ coding: [{ system: "http://terminology.hl7.org/CodeSystem/v2-0074", code: "LAB" }] }],
    code: { coding: s.loinc_code ? [{ system: LOINC_SYSTEM, code: s.loinc_code, display: s.label }] : undefined, text: s.label },
    subject: ref("Patient", s.patient_id),
    encounter: ref("Encounter", s.encounter_id),
    issued: s.validated_at ?? undefined,
    conclusion: s.result_value ? `${s.result_value} ${s.result_unit ?? ""}`.trim() : undefined,
    conclusionCode: s.interpretation ? [{ coding: [{ system: "http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation", code: s.interpretation }] }] : undefined,
  };
}

export function toFhirImmunization(i: Row<"immunizations">) {
  return {
    resourceType: "Immunization",
    id: i.id,
    status: "completed",
    vaccineCode: { coding: [{ system: "urn:cac-rdc:pev", code: i.vaccine_code, display: i.vaccine_label }] },
    patient: ref("Patient", i.patient_id),
    occurrenceDateTime: i.administered_at,
    lotNumber: i.lot_number ?? undefined,
    protocolApplied: [{ doseNumberPositiveInt: i.dose_number }],
  };
}

export function bundle(entries: object[], baseUrl: string) {
  return {
    resourceType: "Bundle",
    type: "searchset",
    total: entries.length,
    entry: entries.map((resource) => ({
      fullUrl: `${baseUrl}/${(resource as { resourceType: string; id: string }).resourceType}/${(resource as { id: string }).id}`,
      resource,
    })),
  };
}

export function operationOutcome(code: string, diagnostics: string) {
  return { resourceType: "OperationOutcome", issue: [{ severity: "error", code, diagnostics }] };
}
