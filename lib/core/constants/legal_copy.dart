import 'package:reintro_log/core/constants/ui_copy.dart';

class LegalSection {
  final String heading;
  final String body;

  const LegalSection(this.heading, this.body);
}

class LegalCopy {
  static final lastUpdatedDate = DateTime(2026, 12, 30);

  /// Bump with [lastUpdatedDate] when the legal text changes materially. Compared
  /// with `AppSettings.legalTermsAcceptedVersion` to decide whether consent
  /// must be given again.
  static const legalVersion = 1;

  static const appName = UiCopy.homeTitle;
  static const contactEmail = UiCopy.feedbackEmail;

  static const publisher = 'Neoh Kai Zhi';

  static const termsOfService = <LegalSection>[
    LegalSection(
      '1. Agreeing to the Terms',
      'By downloading or using $appName (the "App"), '
          'you agree to these Terms of Service. If you don\'t agree, please '
          'don\'t use the App. The App is published by $publisher '
          '("we", "us", or "our").\n\n'
          'You must be at least 16 years old to use the App. At setup the App '
          'asks for your birth month and year and will not let you continue if '
          'they show you are under 16. Because the App never asks for your '
          'day of birth, the check is cautious: you pass once your 16th '
          'birthday month has fully ended. The check is self-declared, and by '
          'continuing you confirm that you are at least 16. The App does not '
          'save what you enter, only that the check was passed.',
    ),
    LegalSection(
      '2. Not a Medical Device (Informational Only)',
      '$appName is strictly for personal record-keeping. It helps you track '
          'foods and log how you feel during a reintroduction phase.\n\n'
          'THE APP DOES NOT PROVIDE MEDICAL ADVICE, DIAGNOSIS, OR TREATMENT. '
          'It does not treat, cure, or monitor any medical condition. $appName '
          'is not reviewed or approved by the FDA, any Ministry of Health, or '
          'any other regulator. It is not a medical device.\n\n'
          'Always talk to a qualified healthcare professional before changing '
          'your diet, especially if you have known allergies or intolerances. '
          'If you experience a medical emergency or allergic reaction, stop '
          'using the App and get medical help immediately. Do not rely on '
          'this App for urgent health situations.',
    ),
    LegalSection(
      '3. No Guarantee of Accuracy',
      'The App hasn\'t been evaluated by any clinical or dietary board. '
          'There is no guarantee that the App or its educational content is '
          'entirely accurate, complete, or suitable for your specific '
          'situation. Please use your own judgment and your healthcare '
          'professional\'s advice.',
    ),
    LegalSection(
      '4. Your Responsibilities',
      'You are responsible for: (a) the accuracy of what you type into the App; '
          '(b) your own diet and lifestyle decisions; and (c) keeping your '
          'phone and any files you export or share secure, since your data '
          'lives locally on your device. You also agree not to misrepresent '
          'the App to others as a certified medical tool.',
    ),
    LegalSection(
      '5. No Warranties',
      'TO THE EXTENT PERMITTED BY LAW, THE APP IS PROVIDED "AS IS" AND "AS '
          'AVAILABLE," WITHOUT WARRANTIES OF ANY KIND, EXPRESS OR IMPLIED. WE '
          'DO NOT PROMISE THAT THE APP WILL BE ERROR-FREE, UNINTERRUPTED, OR '
          'COMPLETELY SECURE, OR THAT DEFECTS WILL BE FIXED. NOTHING IN THESE '
          'TERMS REMOVES RIGHTS THAT YOU HAVE UNDER MANDATORY CONSUMER '
          'PROTECTION LAW.',
    ),
    LegalSection(
      '6. Limiting Liability',
      'TO THE MAXIMUM EXTENT ALLOWED BY LAW, WE ARE NOT LIABLE FOR INDIRECT, '
          'INCIDENTAL, OR CONSEQUENTIAL DAMAGES, FOR LOSS OF DATA OR PROFITS, '
          'OR FOR DECISIONS YOU MAKE ABOUT YOUR DIET OR HEALTH BASED ON YOUR '
          'USE OF THE APP. OUR TOTAL LIABILITY SHALL NOT EXCEED THE GREATER OF '
          '(A) WHAT YOU PAID FOR THE APP IN THE PAST 12 MONTHS, OR (B) \$10 '
          'USD.\n\n'
          'NOTHING IN THESE TERMS EXCLUDES OR LIMITS LIABILITY THAT CANNOT BE '
          'EXCLUDED OR LIMITED BY LAW, INCLUDING LIABILITY FOR DEATH OR '
          'PERSONAL INJURY CAUSED BY NEGLIGENCE, FOR FRAUD, OR FOR ANY RIGHT '
          'YOU HAVE UNDER MANDATORY CONSUMER PROTECTION LAW. Some regions do '
          'not allow certain exclusions, so these limits apply to you only to '
          'the extent your local law permits.',
    ),
    LegalSection(
      '7. Your Own Dietary Decisions',
      'Reintroducing foods can carry risks, including the possibility of an '
          'allergic reaction. The App is a record-keeping tool: built-in '
          'stage amounts and timers are general logging templates, not '
          'personalized dietary or medical directives, and the decisions you '
          'make about your diet are yours. Please discuss them with a '
          'qualified healthcare professional. This section does not limit any '
          'right you have that cannot be waived by law.',
    ),
    LegalSection(
      '8. Updates to the App and Terms',
      'The App may be updated, changed, or discontinued at any time. These '
          'Terms may also change; the date at the top shows the latest '
          'update. If we make a material change, the App will ask you to '
          'review and accept the new Terms before you continue using it.',
    ),
    LegalSection(
      '9. Stopping Use',
      'You can stop using the App at any time. Deleting the App removes the '
          'data it stores on your phone. The App\'s data is not included in '
          'device backups, so it cannot be restored from them (see the '
          'Privacy Policy). Files you exported, saved, '
          'or shared are not removed when you delete the App or your data; '
          'they are yours to manage. If the App is ever discontinued, it '
          'won\'t affect the data already saved on your device.',
    ),
    LegalSection(
      '10. Governing Law',
      'These Terms are governed by the laws of Malaysia, except where the '
          'mandatory consumer protection laws of your own country override '
          'this and give you additional rights.\n\n'
          'Translations of these Terms and of the Privacy Policy are provided '
          'for convenience. If a translation differs from the English '
          'version, the English version applies, unless the law where you '
          'live says otherwise.',
    ),
    LegalSection(
      '11. Contact',
      'If you have questions about these Terms, reach out at $contactEmail.',
    ),
  ];

  static const privacyPolicy = <LegalSection>[
    LegalSection(
      '1. The Short Version',
      '$appName is published by $publisher ("we", "us", or "our"); you can reach us at '
          '$contactEmail.\n\n'
          'As of this version, $appName does not use a backend server or '
          'require an account, and the App itself does not use the internet. '
          'Everything you enter is stored locally on your device. This policy '
          'explains where your data lives today and how you control it. If a '
          'future version changes this (for example, by adding an online '
          'feature), we\'ll update this policy first and ask you to review '
          'it before you continue.',
    ),
    LegalSection(
      '2. The Data You Enter',
      'The App saves the foods you add, your check-ins, your notes, and your '
          'settings (including a record that you accepted these documents, and '
          'when). Check-ins and notes about how you feel may be '
          'health-related, so treat them as sensitive. The App does not ask '
          'for or use your location, your name, or your contact details, and '
          'it does not pull health records from other sources. There are no '
          'analytics, advertising, or tracking tools built into the App, and '
          'nothing in it sends your entries over the internet. We '
          'never receive your entries unless you choose to email or share '
          'them with us.',
    ),
    LegalSection(
      '3. Everything Stays Local',
      'In this version, everything you type stays in a local database '
          'on your device. There is no backend server, and the App does not '
          'automatically sync your data to the cloud or to anyone else.\n\n'
          'Reminders are handled locally by your phone’s operating system. '
          'No push-notification servers are involved, and your check-in '
          'alerts are created on your device.\n\n'
          'Your phone, your operating system, and the app store you '
          'downloaded the App from run separately from the App. For example, '
          'if you have switched on crash or usage diagnostics on your device, '
          'the platform provider (such as Google or Apple) may receive '
          'crash information under its own privacy policy. The App does not '
          'send this itself and we do not control it.',
    ),
    LegalSection(
      '4. Moving Your Data',
      'The ways the App itself lets data leave your phone are: exporting or '
          'sharing a backup or spreadsheet file (from the Data & Backup '
          'section of Settings), which happens only when you press the '
          'button, and any email you choose to send us (see section 5). '
          'Importing a backup only reads a file you choose; nothing is '
          'uploaded.\n\n'
          'Export files can include sensitive details you\'ve logged, such as '
          'reactions and how you were feeling, so think about where you '
          'save or share them. Once you create a file, you are completely '
          'responsible for where you save or share it.\n\n'
          'To share a file, the App first writes a temporary copy in its own '
          'private storage. The App removes old temporary copies when it '
          'starts, before it makes a new one, and when you use Delete All '
          'Data. Files you save to your device or send to other apps are '
          'outside the App\'s control and are not removed by Delete All Data.',
    ),
    LegalSection(
      '5. Reaching Out to Support',
      'If you email $contactEmail (for example, using the "Send Feedback" '
          'button), we receive your email address and whatever you choose to '
          'include in the message. The App pre-fills your operating system '
          'name and app version into the draft to help with troubleshooting; '
          'you can delete this before sending. Please don\'t include health '
          'details you\'d rather keep private.\n\n'
          'Our email is provided by Google (Gmail), which processes messages '
          'under its own terms. We use support emails only to respond to you '
          'and to improve the App. We keep them until the issue is resolved '
          'and then for up to 12 months, after which we delete them. You can '
          'ask us at any time to give you a copy of, correct, or delete emails '
          'you sent us by writing to the same address.',
    ),
    LegalSection(
      '6. You Are in Control',
      'Because your data lives on your device, you have direct control over '
          'it:\n\n'
          '• View or edit anything right inside the App.\n'
          '• Export a full copy at any time from Settings.\n'
          '• Use "Delete All Data" in Settings to erase your journal and '
          'settings from the App. The App then rebuilds its database file so '
          'deleted entries are not left behind in it. Backup files you '
          'exported or shared elsewhere are not touched.\n'
          '• Uninstall the App to remove its data from your phone. Important: '
          'because there is no cloud sync, uninstalling will permanently '
          'delete your food logs unless you export them first.\n\n'
          'Device backups: the App opts out of device backup on both Android '
          'and iPhone, so its data is not included in Google, iCloud or '
          'computer backups. If you lose, reset or replace your phone, your '
          'journal cannot be restored from a device backup. Use "Back Up '
          'All Data" in Settings to keep your own copy, and store that file '
          'somewhere safe.',
    ),
    LegalSection(
      '7. Age Requirements',
      'This App is not designed for children under 16. At setup, the App '
          'asks for your birth month and year to check this. That information '
          'is used only for that one-time check and is never saved; the App '
          'only keeps a yes/no record that the check was passed. The check is '
          'self-declared and we cannot verify it. The App has no user '
          'accounts or user identifiers, and we do not knowingly collect '
          'personal data from anyone under 16. If you believe a child has '
          'emailed us, please contact $contactEmail and we will delete it.',
    ),
    LegalSection(
      '8. Keeping Things Secure',
      'Your journal is stored in a database file inside the App\'s private '
          'storage on your device. It is protected by your operating '
          'system\'s app protections, your lock screen, and device '
          'encryption, but the file itself is not separately encrypted by '
          'the App. The safety of your data therefore depends heavily on '
          'your phone\'s own security. The App is built carefully, but we '
          'cannot guarantee the safety of data on a device that is lost, '
          'shared, or compromised, or of files you export or share.',
    ),
    LegalSection(
      '9. Your Rights',
      'For the data in the App, you can see, change, export, and delete it '
          'yourself, as described above. For emails you send us, you can '
          'ask for access, correction, or deletion by writing to '
          '$contactEmail. If privacy law where you live gives you other '
          'rights (for example, the right to complain to your local data '
          'protection authority), nothing in this policy limits them.',
    ),
    LegalSection(
      '10. Policy Updates',
      'This policy may change occasionally. The date at the top shows when it '
          'was last updated. If a change is material, the App will ask you to '
          'review it before you continue. You can always review it from the '
          'About screen.',
    ),
    LegalSection(
      '11. Questions?',
      'If you have any questions about your privacy, you can email '
          '$contactEmail.',
    ),
  ];
}
