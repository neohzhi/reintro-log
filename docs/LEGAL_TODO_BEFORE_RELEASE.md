# Items only you can do (not fixable in code)

1. **Support address.** Consider a dedicated support address instead of a personal Gmail. If you change `UiCopy.feedbackEmail` or the mail provider, update policy §5 and re-run `python3 tool/export_legal_docs.py`.
2. **Host the policy.** `docs/legal/` now contains ready-to-publish HTML (see `docs/STORE_READINESS.md` for GitHub Pages steps) and the store form answers.
3. **Keep the promises in section 5 of the policy:** delete support emails ~12 months after
   resolution; answer access/correction/deletion requests sent to your support address.
   If you cannot commit to 12 months, change the wording (and bump `legalVersion`).
4. **Lawyer review** of the Terms (esp. sections 5-7, 10, and the Malaysia governing-law clause) for the
   countries you distribute in. I am not a lawyer; this is drafting, not legal advice.
5. **Store declarations:** Play Data safety, Play Health apps declaration, content rating / target
   audience (16+), Apple App Privacy answers + age rating. Answer from the facts in the audit.
6. **iOS project** was not supplied: review `Info.plist`, add `PrivacyInfo.xcprivacy`, and decide on
   backup exclusion (`docs/IOS_BACKUP_OPTIONAL.md`).
7. **Signing keys:** `key.properties` and `reintrolog_keystore.jks` were in the uploaded zip. If
   that archive went anywhere beyond your machine, rotate the keystore (use Play App Signing so the
   upload key can be reset) and don't zip those files again.
8. **Build and test:** I had no Flutter toolchain. Run `flutter pub get && flutter analyze && flutter test`,
   then build a release APK/AAB and check the merged manifest has no INTERNET:
   `apkanalyzer manifest print app-release.apk | grep -i internet` (should print nothing).
9. **Device check:** use Delete All Data, then confirm the app returns to onboarding and no
   `reintro_log_export_*` files remain (Settings > Storage > Cache, or `adb shell run-as com.reintrolog.app ls cache`).

10. **After release:** whenever the legal text changes materially, bump `LegalCopy.legalVersion` so existing users are asked to accept again.
11. **Delete the old tour screenshots:** remove the `assets/onboarding_previews/` folder from your project. The tour now builds its sample screens in code, and `pubspec.yaml` no longer lists that folder.
