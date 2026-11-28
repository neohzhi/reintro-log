# Optional: exclude the journal from iOS / iCloud backup

Privacy Policy section 6 already tells people that iCloud/device backups may keep a
copy of the app's data on iPhone, so you are covered **either way**. Decide which you want:

* **Keep default (journal is backed up by iCloud):** data survives a phone change. Nothing to do.
  Make sure your App Store privacy answers and the policy wording stay as they are.
* **Exclude from backup (strictest "stays on device"):** add this to
  `ios/Runner/AppDelegate.swift`, inside `application(_:didFinishLaunchingWithOptions:)`,
  before `return super.application(...)`:

```swift
if var docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
  var values = URLResourceValues()
  values.isExcludedFromBackup = true
  try? docs.setResourceValues(values)
}
```

If you exclude it, tell people so in section 6 (and bump `LegalCopy.legalVersion`), because a
phone change then loses their journal unless they exported it.
