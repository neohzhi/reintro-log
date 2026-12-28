/// Non-translatable app-level constants. All user-facing copy lives in
/// `lib/l10n/*.arb` and is accessed via `AppLocalizations` / `context.l10n`.
///
/// Vocabulary guardrail (enforced across `.arb` files): avoid clinical terms
/// such as Symptom, Disease, Autoimmune, Flare-up, Treatment, Diagnosis,
/// Medical Condition, Patient, Therapy, Prescription, Cure, Heal, Clinical.
class UiCopy {
  static const homeTitle = 'Reintro Log';
  static const feedbackEmail = 'neohkaizhi.dev@gmail.com';
}
