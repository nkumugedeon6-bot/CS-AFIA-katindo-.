// Référentiels standardisés CIM-10, LOINC et PEV (RDC)
export type Code = { code: string; label: string };

export const ICD10_SYSTEM = "http://hl7.org/fhir/sid/icd-10";
export const LOINC_SYSTEM = "http://loinc.org";

export const ICD10: Code[] = [
  { code: "B50.9", label: "Paludisme à Plasmodium falciparum, sans précision" },
  { code: "B54", label: "Paludisme, sans précision" },
  { code: "A09", label: "Diarrhée et gastro-entérite d'origine infectieuse présumée" },
  { code: "J06.9", label: "Infection aiguë des voies respiratoires supérieures" },
  { code: "J18.9", label: "Pneumopathie, sans précision" },
  { code: "A15.0", label: "Tuberculose pulmonaire" },
  { code: "B20", label: "Maladie due au VIH" },
  { code: "A00.9", label: "Choléra, sans précision" },
  { code: "B05.9", label: "Rougeole sans complication" },
  { code: "A98.4", label: "Maladie à virus Ebola" },
  { code: "B04", label: "Variole simienne (Mpox)" },
  { code: "D50.9", label: "Anémie par carence en fer" },
  { code: "D57.1", label: "Drépanocytose sans crise" },
  { code: "E43", label: "Malnutrition protéino-énergétique grave" },
  { code: "E44.0", label: "Malnutrition protéino-énergétique modérée" },
  { code: "I10", label: "Hypertension essentielle" },
  { code: "E11.9", label: "Diabète de type 2 sans complication" },
  { code: "N39.0", label: "Infection des voies urinaires" },
  { code: "O14.9", label: "Pré-éclampsie, sans précision" },
  { code: "O80", label: "Accouchement unique et spontané" },
  { code: "Z34.9", label: "Surveillance d'une grossesse normale" },
  { code: "Z30.0", label: "Conseils généraux en contraception" },
  { code: "A01.0", label: "Fièvre typhoïde" },
  { code: "K29.7", label: "Gastrite, sans précision" },
  { code: "L08.9", label: "Infection locale de la peau" },
  { code: "R50.9", label: "Fièvre, sans précision" }
];

export const LOINC_VITALS = {
  systolic: { code: "8480-6", label: "TA systolique", unit: "mm[Hg]" },
  diastolic: { code: "8462-4", label: "TA diastolique", unit: "mm[Hg]" },
  temperature: { code: "8310-5", label: "Température", unit: "Cel" },
  pulse: { code: "8867-4", label: "Pouls", unit: "/min" },
  spo2: { code: "59408-5", label: "SpO2", unit: "%" },
  weight: { code: "29463-7", label: "Poids", unit: "kg" },
  height: { code: "8302-2", label: "Taille", unit: "cm" },
  bmi: { code: "39156-5", label: "IMC", unit: "kg/m2" },
  muac: { code: "56072-2", label: "Périmètre brachial", unit: "mm" },
} as const;

export const LOINC_LAB: (Code & { unit?: string; range?: string })[] = [
  { code: "70569-9", label: "TDR Paludisme (P. falciparum Ag)", range: "Négatif" },
  { code: "32700-7", label: "Goutte épaisse – Plasmodium", range: "Négatif" },
  { code: "718-7", label: "Hémoglobine", unit: "g/dL", range: "12–16" },
  { code: "4544-3", label: "Hématocrite", unit: "%", range: "36–48" },
  { code: "6690-2", label: "Leucocytes", unit: "10*3/uL", range: "4–10" },
  { code: "2345-7", label: "Glycémie", unit: "mg/dL", range: "70–110" },
  { code: "2160-0", label: "Créatinine", unit: "mg/dL", range: "0,6–1,2" },
  { code: "75622-1", label: "VIH 1+2 Ac/Ag (dépistage)", range: "Négatif" },
  { code: "20507-0", label: "Syphilis RPR", range: "Non réactif" },
  { code: "5196-1", label: "Antigène HBs", range: "Négatif" },
  { code: "2106-3", label: "Test de grossesse (hCG urinaire)" },
  { code: "5778-6", label: "Couleur des urines (bandelette)" },
  { code: "11477-7", label: "Bacilloscopie BK (crachat)", range: "Négatif" },
  { code: "882-1", label: "Groupe sanguin ABO/Rh" }
];

export const VACCINES: (Code & { ageLabel: string })[] = [
  { code: "BCG", label: "BCG", ageLabel: "Naissance" },
  { code: "VPO0", label: "VPO 0 (polio oral)", ageLabel: "Naissance" },
  { code: "PENTA1", label: "Pentavalent 1 + VPO1 + PCV13-1 + Rota1", ageLabel: "6 semaines" },
  { code: "PENTA2", label: "Pentavalent 2 + VPO2 + PCV13-2 + Rota2", ageLabel: "10 semaines" },
  { code: "PENTA3", label: "Pentavalent 3 + VPO3 + PCV13-3 + VPI", ageLabel: "14 semaines" },
  { code: "VAR1", label: "Rougeole (VAR) 1 + Fièvre jaune (VAA)", ageLabel: "9 mois" },
  { code: "VAR2", label: "Rougeole (VAR) 2", ageLabel: "15 mois" },
  { code: "VPI2", label: "VPI 2", ageLabel: "9 mois" },
  { code: "TD", label: "Td (femme enceinte)", ageLabel: "Grossesse" },
  { code: "HPV", label: "HPV", ageLabel: "9–14 ans (filles)" }
];

export function searchCodes(list: Code[], q: string): Code[] {
  const s = q.trim().toLowerCase();
  if (!s) return list.slice(0, 12);
  return list.filter((c) => c.code.toLowerCase().includes(s) || c.label.toLowerCase().includes(s)).slice(0, 12);
}