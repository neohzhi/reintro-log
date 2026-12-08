# Store readiness: Reintro Log

Derived from the code (no network, no accounts, no analytics, local database). Re-check every answer
if any feature changes, and bump `LegalCopy.legalVersion` when the legal text changes.

## 1. Privacy policy URL
Both stores need a public link. `docs/legal/` is ready to host as-is (`index.html`,
`privacy-policy.html`, `terms-of-service.html`, plus `.md` copies).

Default hosting (free): GitHub Pages
1. Put the `docs/` folder in a GitHub repo, then Settings > Pages > Deploy from branch > `/docs`.
2. The policy URL is `https://<your-user>.github.io/<repo>/legal/privacy-policy.html`.
3. Enter it in Play Console (App content > Privacy policy) and App Store Connect (App Privacy / App Information).
4. After any edit to `legal_copy.dart`: `python3 tool/export_legal_docs.py`, commit, push.

## 2. Google Play: Data safety (answers from the data inventory)
| Question | Answer | Basis |
|---|---|---|
| Collect or share any required user data types? | **No** | Journal data stays in a local database; the release manifest has no INTERNET permission; no SDKs |
| Is all data encrypted in transit? | Not applicable | No data is transmitted by the app |
| Data deletion request mechanism | Not applicable (no data collected); in-app "Delete All Data" exists | `StorageService.clearAll` |
| Account creation | None | No auth code |
| Ads | **No** | `offline_guarantee_test.dart` blocks ad packages |

Notes: exports, the share sheet and the feedback email are started by the person and handled by other apps, not
transmitted by this app. If Play review disagrees, the fallback is to declare "Personal info > Email address,
collected, optional, not shared" for the support email.

Other Play Console forms
- **Health apps declaration** (App content): complete it as a personal journal; not a medical device (Terms section 2).
- **Target audience:** the 16-17 and 18+ groups only (minimum age 16, no child-directed content).
- **Content rating questionnaire:** no user-generated sharing, no purchases, no ads.
- **Permissions:** `POST_NOTIFICATIONS` (runtime, after the in-app explanation) and `RECEIVE_BOOT_COMPLETED`
  (reschedules alerts after reboot). No declaration form is required for either.

## 3. Apple App Store (inferred: the `ios/` folder was not supplied)
- **App Privacy:** "Data Not Collected".
- **Privacy manifest (`PrivacyInfo.xcprivacy`):** confirm the app target declares required-reason APIs it uses
  (Xcode shows missing ones when you archive); no tracking domains, tracking = false.
- **Info.plist:** local notifications need no usage string. Do not add camera, location or contacts strings.
- **Backup:** decided: the journal is excluded from iCloud and computer backups on iOS (`AppDelegate.swift`) and from Android backups, matching Privacy Policy section 6 (legal version 2). See `docs/IOS_BACKUP_OPTIONAL.md`.
- **Age rating:** answer the questionnaire for a health-related tracker with no user-generated content; target 12+ or 17+ per Apple's result.

## 4. Manifest / plist changes needed
None beyond what is already in the repo (INTERNET and exact-alarm permissions removed, backup disabled with explicit rules).

## 5. Before you submit
- Replace nothing in `LegalCopy`: publisher and contact are already set. Confirm the support email is monitored.
- Keep the policy promise: delete support emails up to 12 months after resolution.
- Have a lawyer review the Terms and Policy (Malaysian governing law, health-related wording).
