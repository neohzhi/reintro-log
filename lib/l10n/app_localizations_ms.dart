// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appTitle => 'Reintro Log';

  @override
  String get commonCancel => 'Batal';

  @override
  String get commonDelete => 'Padam';

  @override
  String get commonSave => 'Simpan';

  @override
  String get commonAdd => 'Tambah';

  @override
  String get commonEdit => 'Sunting';

  @override
  String get commonRename => 'Namakan Semula';

  @override
  String get commonClose => 'Tutup';

  @override
  String get commonDone => 'Selesai';

  @override
  String get commonContinue => 'Teruskan';

  @override
  String get commonSkip => 'Langkau';

  @override
  String get commonRetry => 'Cuba Lagi';

  @override
  String get commonTryAgain => 'Cuba Lagi';

  @override
  String get commonLoading => 'Sedang memuatkan';

  @override
  String get commonDetails => 'Butiran';

  @override
  String get commonError => 'Ralat';

  @override
  String get commonSelect => 'Pilih';

  @override
  String get commonSaving => 'Sedang menyimpan';

  @override
  String get commonAdding => 'Sedang menambah';

  @override
  String get commonErrorLoadTitle => 'Tidak dapat dimuatkan';

  @override
  String get commonErrorLoadBody =>
      'Kandungan ini tidak dapat dimuatkan. Sila cuba lagi.';

  @override
  String get commonInlineLoadError => 'Kandungan ini tidak dapat dimuatkan.';

  @override
  String get commonClearSearchTooltip => 'Kosongkan carian';

  @override
  String get commonCancelSelectionTooltip => 'Batal pilihan';

  @override
  String get commonSelectAllTooltip => 'Pilih semua';

  @override
  String get commonDeselectAllTooltip => 'Nyahpilih semua';

  @override
  String get commonDeleteSelectedTooltip => 'Padam yang dipilih';

  @override
  String commonSelectedCountTitle(int count) {
    return '$count dipilih';
  }

  @override
  String get commonActionCannotBeUndone =>
      'Tindakan ini tidak boleh dibuat asal.';

  @override
  String get commonCopiedToClipboard => 'Disalin ke papan keratan.';

  @override
  String get commonEmailCopied => 'Alamat e-mel disalin.';

  @override
  String get commonNotSelected => 'Tidak dipilih';

  @override
  String get commonDeletedFoodName => 'Makanan Dipadam';

  @override
  String get commonFoodUnavailable => 'Makanan tidak tersedia';

  @override
  String get navActiveTrial => 'Percubaan Aktif';

  @override
  String get navFoodVault => 'Peti Makanan';

  @override
  String get navStatistics => 'Statistik';

  @override
  String get navSettings => 'Tetapan';

  @override
  String get statusSuccessful => 'Berjaya';

  @override
  String get statusNeedsReview => 'Perlu Semakan';

  @override
  String get statusUntested => 'Belum Diuji';

  @override
  String statusSemantics(String label) {
    return 'Status: $label';
  }

  @override
  String get stagePromptHalfTeaspoon => 'Bahagian rujukan: ½ sudu teh';

  @override
  String get stagePromptOneTeaspoon => 'Bahagian rujukan: 1 sudu teh';

  @override
  String get stagePromptOneAndHalfTeaspoon => 'Bahagian rujukan: 1½ sudu teh';

  @override
  String get stagePromptFiveDayObservation =>
      'Bahagian rujukan: hidangan biasa';

  @override
  String get stagePromptComplete => 'Percubaan Makanan Selesai';

  @override
  String get stageShortHalfTeaspoon => '½ Sudu Teh';

  @override
  String get stageShortOneTeaspoon => '1 Sudu Teh';

  @override
  String get stageShortOneAndHalfTeaspoon => '1½ Sudu Teh';

  @override
  String get stageShortFiveDayObservation => 'Hidangan Biasa';

  @override
  String get stageShortComplete => 'Percubaan Selesai';

  @override
  String get stageButtonStart15Min => 'Mula Pemasa 15 Minit';

  @override
  String get stageButtonStart2Hour => 'Mula Pemasa 2 Jam';

  @override
  String get stageButtonStart5Day => 'Mula Pemasa 5 Hari';

  @override
  String stageGroupHeader(int stageNumber, String stageLabel) {
    return 'Peringkat $stageNumber: $stageLabel';
  }

  @override
  String get stageOtherCheckIns => 'Semakan Lain';

  @override
  String get moodFeltGood => 'Rasa Baik';

  @override
  String get moodNotSure => 'Kurang Pasti';

  @override
  String get moodFeltBad => 'Kurang Selesa';

  @override
  String get moodEndTrial => 'Tamatkan Percubaan';

  @override
  String get timeAfterUnder30Min => '< 30 min';

  @override
  String get timeAfter30To60Min => '30–60 min';

  @override
  String get timeAfter1To2Hrs => '1–2 jam';

  @override
  String get timeAfter2To4Hrs => '2–4 jam';

  @override
  String get timeAfter4To8Hrs => '4–8 jam';

  @override
  String get timeAfterOver8Hrs => '8+ jam';

  @override
  String timeAfterEatingDisplay(String duration) {
    return '$duration selepas makan';
  }

  @override
  String get intensityLevel1 => 'Sedikit';

  @override
  String get intensityLevel2 => 'Ringan';

  @override
  String get intensityLevel3 => 'Sederhana';

  @override
  String get intensityLevel4 => 'Kuat';

  @override
  String get intensityLevel5 => 'Sangat Kuat';

  @override
  String get obsTagLowEnergy => 'Tenaga Rendah';

  @override
  String get obsTagBrainFog => 'Sukar Fokus';

  @override
  String get obsTagDigestiveDiscomfort => 'Ketidakselesaan Pencernaan';

  @override
  String get obsTagJointDiscomfort => 'Ketidakselesaan Sendi';

  @override
  String get obsTagSkinReaction => 'Tindak Balas Kulit';

  @override
  String get obsTagSleepDisruption => 'Gangguan Tidur';

  @override
  String get obsTagMoodChange => 'Perubahan Emosi';

  @override
  String get obsTagHeadache => 'Sakit Kepala';

  @override
  String get themeModeSystem => 'Sistem';

  @override
  String get themeModeLight => 'Cerah';

  @override
  String get themeModeDark => 'Gelap';

  @override
  String get dateRangeLast30Days => '30 Hari Lalu';

  @override
  String get dateRange6Months => '6 Bulan';

  @override
  String get dateRangeAllTime => 'Semua Masa';

  @override
  String countdownDaysHours(int days, int hours) {
    return '${days}h ${hours}j';
  }

  @override
  String countdownHoursMinutes(int hours, int minutes) {
    return '${hours}j ${minutes}m';
  }

  @override
  String get settingsTitle => 'Tetapan';

  @override
  String get settingsAppearanceSection => 'Penampilan';

  @override
  String get settingsThemeSemantics => 'Tema';

  @override
  String get settingsLanguageTitle => 'Bahasa';

  @override
  String get languageSystemDefault => 'Lalai sistem';

  @override
  String languageSystemDefaultSubtitle(String resolvedLanguage) {
    return 'Menggunakan $resolvedLanguage';
  }

  @override
  String languageAccordionSemantics(String language) {
    return 'Bahasa, kini $language';
  }

  @override
  String languageChangedAnnouncement(String language) {
    return 'Bahasa ditukar kepada $language';
  }

  @override
  String get settingsAccessibilitySection => 'Kebolehcapaian';

  @override
  String get settingsReduceMotion => 'Kurangkan Pergerakan';

  @override
  String get settingsLargeText => 'Teks Besar';

  @override
  String get settingsIncreaseContrast => 'Tingkatkan Kontras';

  @override
  String get settingsDataBackupSection => 'Data & Sandaran';

  @override
  String get settingsBackUpAllData => 'Sandarkan Semua Data';

  @override
  String get settingsExportCsv => 'Eksport sebagai Hamparan';

  @override
  String get settingsImportData => 'Import Data';

  @override
  String get settingsDeleteAllData => 'Padam Semua Data';

  @override
  String get settingsExporting => 'Mengeksport…';

  @override
  String get settingsImporting => 'Mengimport…';

  @override
  String get settingsDeleting => 'Memadam…';

  @override
  String get settingsNotificationsSection => 'Pemberitahuan';

  @override
  String get settingsNotificationsError =>
      'Tidak dapat membaca tetapan pemberitahuan.';

  @override
  String get settingsAlertsTitle => 'Isyarat Peringkat & Semakan';

  @override
  String get settingsAlertsTurnOnInOs => 'Hidupkan dalam tetapan sistem';

  @override
  String get settingsAlertsSubtitle =>
      'Benarkan peringatan pemasa peringkat dan semakan harian';

  @override
  String get settingsEnable => 'Benarkan';

  @override
  String get settingsAllowedBadge => 'Dibenarkan';

  @override
  String get settingsAboutSection => 'Perihal';

  @override
  String get settingsAboutTheApp => 'Perihal Aplikasi';

  @override
  String get settingsReplayIntro => 'Main Semula Pengenalan';

  @override
  String settingsVersionLabel(String version) {
    return 'VERSI $version';
  }

  @override
  String get settingsSaveError =>
      'Tidak dapat menyimpan tetapan ini. Sila cuba lagi.';

  @override
  String get settingsNotificationUpdateError =>
      'Tidak dapat mengemas kini tetapan pemberitahuan. Sila cuba lagi.';

  @override
  String get settingsExportDialogTitle => 'Eksport';

  @override
  String get settingsExportSaveToDevice => 'Simpan ke peranti';

  @override
  String get settingsExportShare => 'Kongsi';

  @override
  String get settingsSaved => 'Disimpan.';

  @override
  String get settingsExportFailed => 'Eksport gagal. Sila cuba lagi.';

  @override
  String get settingsImportConfirmTitle => 'Import data?';

  @override
  String get settingsImportConfirmMessage =>
      'Makanan, kategori dan sejarah percubaan daripada sandaran akan ditambah ke peranti ini. Entri yang sepadan akan ditulis ganti.';

  @override
  String get settingsImportChooseFile => 'Pilih Fail';

  @override
  String settingsImportSuccess(int foods, int categories, int trials) {
    return 'Berjaya mengimport $foods makanan, $categories kategori dan $trials rekod sejarah percubaan.';
  }

  @override
  String get settingsImportFailed => 'Import gagal. Sila cuba lagi.';

  @override
  String get settingsDeleteAllTitle => 'Padam semua data?';

  @override
  String get settingsDeleteAllMessage =>
      'Ini akan memadam jurnal dan tetapan anda secara kekal daripada aplikasi ini. Tindakan ini tidak boleh dibuat asal. Fail sandaran yang telah anda eksport atau kongsi tidak akan dipadam.';

  @override
  String get settingsDeleteAllConfirm => 'Padam Semua';

  @override
  String get settingsDeleteAllFailed => 'Gagal memadam data. Sila cuba lagi.';

  @override
  String get startupErrorTitle => 'Reintro Log tidak dapat dimulakan';

  @override
  String get startupErrorBody =>
      'Data yang disimpan tidak berubah. Sila cuba lagi. Jika masalah berterusan, mulakan semula telefon anda. Jangan nyahpasang aplikasi ini kerana data yang disimpan akan terpadam.';

  @override
  String get startupErrorTryAgain => 'Cuba lagi';

  @override
  String get startupErrorCopyDetails => 'Salin butiran';

  @override
  String get startupErrorDetailsCopied => 'Butiran disalin';

  @override
  String get homeTitle => 'Percubaan Aktif';

  @override
  String get homeTrialOptionsTooltip => 'Pilihan percubaan';

  @override
  String get homeDiscardTrialCta => 'Buang Percubaan';

  @override
  String get homeNoActiveTrialTitle => 'Tiada Percubaan Makanan Aktif';

  @override
  String get homeNoActiveTrialBody =>
      'Pilih satu makanan daripada Peti Makanan anda untuk bermula.';

  @override
  String get homeStartTrialCta => 'Mula Percubaan Makanan';

  @override
  String get homeStartTimerError =>
      'Tidak dapat memulakan pemasa. Sila cuba lagi.';

  @override
  String get homeAdvanceStageError =>
      'Tidak dapat beralih ke peringkat seterusnya. Sila cuba lagi.';

  @override
  String get homeDiscardTrialTitle => 'Buang percubaan makanan ini?';

  @override
  String get homeDiscardTrialMessage =>
      'Semua kemajuan akan dibuang tanpa disimpan ke sejarah. Status makanan tidak berubah.';

  @override
  String get homeKeepGoing => 'Teruskan';

  @override
  String get homeDiscardTrialError =>
      'Tidak dapat membuang percubaan ini. Sila cuba lagi.';

  @override
  String get homeMarkSuccessful => 'Tandakan Berjaya';

  @override
  String homeEndTrialConfirmTitle(String label) {
    return '$label?';
  }

  @override
  String get homeEndTrialSuccessfulMessage =>
      'Ini menutup percubaan dan menandakan makanan ini sebagai berjaya dalam Peti Makanan anda.';

  @override
  String get homeEndTrialNeedsReviewMessage =>
      'Ini menutup percubaan dan menandakan makanan ini sebagai perlu semakan dalam Peti Makanan anda.';

  @override
  String get homeUpdateTrialError =>
      'Tidak dapat mengemas kini percubaan ini. Sila cuba lagi.';

  @override
  String get homeStageCheckInsTitle => 'Semakan peringkat';

  @override
  String homeLoggedCount(int count) {
    return '$count direkod';
  }

  @override
  String get homeNoStageCheckInsYet => 'Belum ada semakan untuk peringkat ini.';

  @override
  String get homeCurrentFoodTrialLabel => 'Percubaan makanan semasa';

  @override
  String get homeCompleteBadge => 'Selesai';

  @override
  String homeStageProgressBadge(int current, int total) {
    return 'Peringkat $current daripada $total';
  }

  @override
  String homeAllStagesCompleteSemantics(int total) {
    return 'Kesemua $total peringkat selesai';
  }

  @override
  String homeStageProgressSemantics(int current, int total, String stageLabel) {
    return 'Peringkat $current daripada $total: $stageLabel';
  }

  @override
  String get homeStageTimerHeader => 'Pemasa pemerhatian peringkat';

  @override
  String get homeTimerRemaining => 'Berbaki';

  @override
  String homeTimeRemainingSemantics(String duration) {
    return 'Masa berbaki $duration';
  }

  @override
  String get homeTimerInProgress => 'Sedang berjalan…';

  @override
  String get homeProceedToNextStage => 'Terus ke Peringkat Seterusnya';

  @override
  String get homeFinishTrial => 'Tamatkan Percubaan Makanan';

  @override
  String get homeProceedWithCaution => 'Teruskan dengan Berhati-hati';

  @override
  String get homeFeltBadCautionWarning =>
      'Anda telah merekodkan \"Kurang Selesa\" semasa peringkat ini. Sila semak nota anda sebelum meneruskan.';

  @override
  String get homeLogCheckInCta => 'Rekod Semakan';

  @override
  String get homeTrialCompleteTitle => 'Percubaan Makanan Selesai';

  @override
  String get homeTrialCompleteQuestion =>
      'Bagaimanakah pengalaman makanan ini secara keseluruhan?';

  @override
  String get homeSavingOutcomeSemantics => 'Menyimpan keputusan percubaan';

  @override
  String get dayProgressCompleteTitle => 'Pemerhatian 5 Hari Selesai';

  @override
  String dayProgressTitle(int current, int total) {
    return 'Hari $current daripada $total';
  }

  @override
  String get dayProgressAllObserved => 'Semua 5 hari diperhatikan';

  @override
  String dayProgressRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari lagi',
      one: '1 hari lagi',
    );
    return '$_temp0';
  }

  @override
  String get dayProgressCompleteSemantics =>
      'Kesemua 5 hari pemerhatian selesai';

  @override
  String dayProgressSemantics(int current, int total) {
    return 'Hari $current daripada $total dalam tempoh pemerhatian';
  }

  @override
  String get foodVaultTitle => 'Peti Makanan';

  @override
  String get foodVaultFilterAll => 'Semua Makanan';

  @override
  String get foodVaultManageCategoriesTooltip => 'Urus Kategori';

  @override
  String get foodVaultSearchHint => 'Cari makanan atau kategori';

  @override
  String get foodVaultAddFoodTooltip => 'Tambah Makanan';

  @override
  String get foodVaultNoSearchTitle => 'Tiada makanan ditemui';

  @override
  String foodVaultNoSearchAllBody(String query) {
    return 'Tiada item dalam Peti Makanan anda yang sepadan dengan \"$query\" mengikut nama atau kategori.';
  }

  @override
  String foodVaultNoSearchFilterBody(String filter, String query) {
    return 'Tiada item dalam \"$filter\" yang sepadan dengan \"$query\" mengikut nama atau kategori.';
  }

  @override
  String get foodVaultEmptyAllTitle => 'Belum ada makanan';

  @override
  String get foodVaultEmptyAllBody =>
      'Tambah makanan untuk mula menjejak pengenalan semula.';

  @override
  String get foodVaultEmptyUntestedTitle =>
      'Belum ada makanan yang belum diuji';

  @override
  String get foodVaultEmptyUntestedBody =>
      'Makanan yang anda tambah akan bermula di sini sebagai belum diuji.';

  @override
  String get foodVaultEmptySuccessfulTitle => 'Belum ada makanan yang berjaya';

  @override
  String get foodVaultEmptySuccessfulBody =>
      'Makanan yang melengkapkan percubaan penuh akan dipaparkan di sini.';

  @override
  String get foodVaultEmptyReviewTitle => 'Tiada yang perlu semakan';

  @override
  String get foodVaultEmptyReviewBody =>
      'Makanan daripada percubaan yang ditamatkan awal akan dipaparkan di sini.';

  @override
  String get foodDeleteActiveTrialBlocked =>
      'Makanan ini mempunyai percubaan aktif. Tamatkan atau buang percubaan itu terlebih dahulu.';

  @override
  String foodDeleteError(String name) {
    return 'Tidak dapat memadam \"$name\". Sila cuba lagi.';
  }

  @override
  String foodDeleteConfirmTitle(String name) {
    return 'Padam \"$name\"?';
  }

  @override
  String get foodDeleteConfirmMessage =>
      'Mengalih keluar daripada Peti Makanan anda. Sejarah percubaan tetap disimpan.';

  @override
  String foodBulkDeleteConfirmTitle(int count) {
    return 'Padam $count makanan?';
  }

  @override
  String foodBulkDeleteConfirmMessage(int count) {
    return 'Mengalih keluar $count makanan yang dipilih daripada Peti Makanan anda. Sejarah percubaan tetap disimpan.';
  }

  @override
  String foodBulkDeleteSkipped(int count) {
    return '$count makanan mempunyai percubaan aktif. Tamatkan atau buang percubaan itu terlebih dahulu.';
  }

  @override
  String get foodBulkDeleteError =>
      'Tidak dapat memadam makanan yang dipilih. Sila cuba lagi.';

  @override
  String foodMoreOptionsTooltip(String name) {
    return 'Pilihan lain untuk $name';
  }

  @override
  String get foodDetailTitle => 'Butiran Makanan';

  @override
  String get foodDetailEditTooltip => 'Sunting Makanan';

  @override
  String get foodDetailDeleteTooltip => 'Padam Makanan';

  @override
  String get foodDetailDeleteBlockedTooltip =>
      'Tamatkan atau buang percubaan aktif terlebih dahulu';

  @override
  String get foodDetailMissing => 'Makanan ini tidak lagi wujud.';

  @override
  String get foodDetailDeleteError =>
      'Tidak dapat memadam makanan ini. Sila cuba lagi.';

  @override
  String get foodDetailStartingTrialSemantics => 'Memulakan percubaan';

  @override
  String get foodDetailTrialOngoing => 'Percubaan Sedang Berjalan…';

  @override
  String get foodDetailFinishCurrentFirst =>
      'Selesaikan percubaan semasa terlebih dahulu';

  @override
  String get foodDetailHistoryTitle => 'Sejarah Percubaan';

  @override
  String get foodDetailViewFullHistory => 'Lihat Sejarah Penuh';

  @override
  String get foodDetailLoadingHistorySemantics => 'Memuatkan sejarah percubaan';

  @override
  String get foodDetailHistoryLoadError =>
      'Sejarah percubaan tidak dapat dimuatkan.';

  @override
  String get foodDetailNoPastTrialsTitle => 'Belum ada percubaan lalu';

  @override
  String get foodDetailNoPastTrialsBody =>
      'Setelah anda menjalankan percubaan untuk makanan ini, ia akan dipaparkan di sini.';

  @override
  String get foodDetailDeleteTrialAction => 'Padam percubaan';

  @override
  String get categoriesTitle => 'Urus Kategori';

  @override
  String get categoriesNewCta => 'Kategori Baharu';

  @override
  String get categoriesEmptyTitle => 'Belum ada kategori';

  @override
  String get categoriesEmptyBody => 'Kategori anda akan dipaparkan di sini.';

  @override
  String get categoriesSearchHint => 'Cari kategori';

  @override
  String get categoriesNoSearchTitle => 'Tiada kategori ditemui';

  @override
  String categoriesNoSearchBody(String query) {
    return 'Tiada yang sepadan dengan \"$query\".';
  }

  @override
  String categoryDeleteConfirmTitle(String name) {
    return 'Padam \"$name\"?';
  }

  @override
  String get categoryDeleteConfirmMessage =>
      'Tindakan ini tidak boleh dibuat asal.';

  @override
  String get categoryDeleteInUse =>
      'Kategori ini masih mengandungi makanan. Alih atau padam makanan itu terlebih dahulu.';

  @override
  String categoryDeleteError(String name) {
    return 'Tidak dapat memadam \"$name\". Sila cuba lagi.';
  }

  @override
  String categoryBulkDeleteConfirmTitle(int count) {
    return 'Padam $count kategori?';
  }

  @override
  String categoryBulkDeleteSkipped(int count) {
    return '$count kategori masih mengandungi makanan. Alih atau padam makanan itu terlebih dahulu.';
  }

  @override
  String get categoryBulkDeleteError =>
      'Tidak dapat memadam kategori yang dipilih. Sila cuba lagi.';

  @override
  String get addCategoryRenameTitle => 'Namakan Semula Kategori';

  @override
  String get addCategoryDiscardHint =>
      'Ketik Batal untuk membuang kategori ini.';

  @override
  String get addCategoryNameLabel => 'Nama kategori';

  @override
  String get addCategoryNameHint => 'cth. Sayuran Nightshade';

  @override
  String get addCategoryValidationEmpty => 'Masukkan nama kategori.';

  @override
  String addCategoryValidationDuplicate(String name) {
    return 'Kategori bernama \"$name\" sudah wujud.';
  }

  @override
  String addCategorySaveError(String name) {
    return 'Tidak dapat menyimpan \"$name\". Sila cuba lagi.';
  }

  @override
  String get addFoodTitle => 'Tambah Makanan';

  @override
  String get addFoodEditTitle => 'Sunting Makanan';

  @override
  String get addFoodDiscardHint => 'Ketik Batal untuk membuang makanan ini.';

  @override
  String get addFoodNameLabel => 'Nama makanan';

  @override
  String get addFoodNameHint => 'cth. Nasi Putih';

  @override
  String get addFoodCategoryLabel => 'Kategori';

  @override
  String get addFoodCategoriesLoadError => 'Kategori tidak dapat dimuatkan.';

  @override
  String get addFoodCategoryRequired =>
      'Pilih satu kategori, atau ketik \"Kategori Baharu\" untuk menambahnya.';

  @override
  String get addFoodValidationEmpty => 'Masukkan nama makanan.';

  @override
  String addFoodValidationDuplicate(String name) {
    return 'Makanan bernama \"$name\" sudah wujud.';
  }

  @override
  String addFoodSaveError(String name) {
    return 'Tidak dapat menyimpan \"$name\". Sila cuba lagi.';
  }

  @override
  String addFoodSearchCategoriesCount(int count) {
    return 'Cari $count kategori';
  }

  @override
  String addFoodNoCategoriesMatch(String query) {
    return 'Tiada kategori yang sepadan dengan \"$query\".';
  }

  @override
  String get startTrialEmptyVaultBody =>
      'Tambah satu makanan ke Peti Makanan anda sebelum memulakan percubaan.';

  @override
  String get startTrialGoToVault => 'Pergi ke Peti Makanan';

  @override
  String startTrialNoMatchCategory(String query) {
    return 'Tiada yang sepadan dengan \"$query\" dalam kategori yang dipilih.';
  }

  @override
  String get startTrialNoFoodsInCategory =>
      'Tiada makanan dalam kategori yang dipilih.';

  @override
  String get couldntStartTrial =>
      'Tidak dapat memulakan percubaan ini. Sila cuba lagi.';

  @override
  String get pastTrialDialogTitle => 'Percubaan Lalu untuk Makanan Ini';

  @override
  String get pastTrialStartNew => 'Mula Percubaan Baharu';

  @override
  String pastTrialSummarySuccessful(String foodName) {
    return 'Anda sebelum ini melengkapkan percubaan untuk $foodName tanpa sebarang kebimbangan.';
  }

  @override
  String pastTrialSummaryWithTag(String foodName, String tag) {
    return 'Anda sebelum ini menamatkan percubaan untuk $foodName. Pemerhatian paling kerap anda ialah \"$tag\".';
  }

  @override
  String pastTrialSummaryNeedsLook(String foodName) {
    return 'Anda sebelum ini menamatkan percubaan untuk $foodName yang memerlukan semakan lanjut.';
  }

  @override
  String get checkInTitle => 'Semakan Kesejahteraan';

  @override
  String checkInStagePrompt(int stageNumber, String stageLabel) {
    return 'Rekod pengalaman semasa anda dalam Peringkat $stageNumber: $stageLabel.';
  }

  @override
  String get checkInHowFeeling => 'Bagaimanakah perasaan anda?';

  @override
  String get checkInObservationsHeader => 'Pemerhatian peribadi (pilihan)';

  @override
  String get checkInIntensityHeader => 'Tahap keamatan (pilihan)';

  @override
  String get checkInTimeHeader => 'Masa selepas makan (pilihan)';

  @override
  String get checkInNotesHeader => 'Nota peribadi';

  @override
  String get checkInNotesLabel => 'Nota Peribadi (pilihan)';

  @override
  String get checkInNotesHint =>
      'Catat sebarang butiran atau konteks khusus...';

  @override
  String checkInMoreTags(int count) {
    return '$count lagi';
  }

  @override
  String get checkInShowLess => 'Tunjuk sedikit';

  @override
  String get checkInSaveCta => 'Simpan Semakan';

  @override
  String get checkInEndTrialSwitch =>
      'Tamatkan percubaan ini dan tanda Perlu Semakan';

  @override
  String get checkInDiscardTitle => 'Buang semakan?';

  @override
  String get checkInDiscardMessage =>
      'Nota dan pemerhatian anda tidak akan disimpan.';

  @override
  String get checkInDiscardConfirm => 'Buang';

  @override
  String get checkInKeepEditing => 'Teruskan Menyunting';

  @override
  String get checkInSaveError =>
      'Tidak dapat menyimpan semakan. Sila cuba lagi.';

  @override
  String get checkInEndTrialError =>
      'Tidak dapat menamatkan percubaan. Sila cuba lagi.';

  @override
  String get checkInEmergencyGuidance =>
      'Jika anda sukar bernafas, mengalami bengkak pada muka atau tekak, atau rasa hendak pengsan, dapatkan bantuan kecemasan dengan segera.';

  @override
  String get checkInSaveAndEndTrialCta => 'Simpan & Tamatkan Percubaan';

  @override
  String get checkInEndTrialConfirmTitle => 'Tamatkan percubaan ini?';

  @override
  String get checkInEndTrialConfirmMessage =>
      'Ini akan menyimpan semakan anda, menutup percubaan aktif dan menandakan makanan ini sebagai Perlu Semakan.';

  @override
  String get intensitySemanticsUnset => 'Tahap keamatan, pilihan';

  @override
  String intensitySemanticsSet(String label) {
    return 'Tahap keamatan, pilihan, kini $label';
  }

  @override
  String intensityPillSemantics(String label, int level) {
    return '$label, tahap keamatan $level daripada 5';
  }

  @override
  String get timeAfterSemanticsUnset => 'Masa selepas makan, pilihan';

  @override
  String timeAfterSemanticsSet(String label) {
    return 'Masa selepas makan, pilihan, kini $label';
  }

  @override
  String checkInIntensityBadge(int level) {
    return 'Keamatan $level/5';
  }

  @override
  String get currentStageCheckInsTitle => 'Semakan untuk Peringkat Ini';

  @override
  String get currentStageCheckInsEmptyTitle =>
      'Tiada semakan untuk peringkat ini';

  @override
  String get currentStageCheckInsEmptyBody =>
      'Semakan bagi peringkat ini akan dipaparkan di sini.';

  @override
  String timelineSheetTitle(String foodName) {
    return '$foodName: Sejarah Semakan';
  }

  @override
  String get timelineLoadError => 'Sejarah semakan tidak dapat dimuatkan.';

  @override
  String get timelineEmptyTitle => 'Belum ada semakan direkod';

  @override
  String get timelineEmptyBody =>
      'Semakan bagi makanan ini akan dipaparkan di sini.';

  @override
  String timelineCurrentTrialTitle(String date) {
    return 'Percubaan Semasa (Bermula $date)';
  }

  @override
  String get timelineCurrentTrialEmpty =>
      'Belum ada semakan direkod untuk percubaan ini.';

  @override
  String timelinePreviousTrialTitle(String startDate, String endDate) {
    return 'Percubaan Terdahulu ($startDate – $endDate)';
  }

  @override
  String get timelinePreviousTrialEmpty =>
      'Tiada semakan direkod semasa percubaan ini.';

  @override
  String get checkInEditAction => 'Sunting semakan';

  @override
  String get checkInDeleteAction => 'Padam semakan';

  @override
  String get checkInDeleteConfirmTitle => 'Padam semakan ini?';

  @override
  String get checkInDeleteError =>
      'Tidak dapat memadam semakan ini. Sila cuba lagi.';

  @override
  String get editCheckInTitle => 'Sunting Semakan';

  @override
  String get editCheckInDiscardHint =>
      'Ketik Batal untuk membuang perubahan ini.';

  @override
  String get editCheckInObservationsLabel => 'Pemerhatian';

  @override
  String get editCheckInIntensityLabel => 'Tahap Keamatan';

  @override
  String get editCheckInTimeLabel => 'Masa Selepas Makan';

  @override
  String get editCheckInSaveError =>
      'Tidak dapat menyimpan semakan ini. Sila cuba lagi.';

  @override
  String get trialHistoryDetailDeletedFood =>
      'Dipadam dari Peti Makanan, sejarah dikekalkan';

  @override
  String get trialHistoryDetailLoadError =>
      'Sejarah percubaan ini tidak dapat dimuatkan.';

  @override
  String get trialHistoryDetailUnavailable =>
      'Percubaan ini tidak lagi tersedia.';

  @override
  String get trialHistoryDetailEmpty => 'Tiada semakan direkod';

  @override
  String get historyEmptyTitle => 'Belum Ada Percubaan Selesai';

  @override
  String get historyEmptyBody =>
      'Percubaan yang selesai akan dipaparkan di sini bersama keputusannya.';

  @override
  String get historyFoodDeletedKept => 'Makanan dipadam, sejarah dikekalkan';

  @override
  String get historyDeleteTrialConfirmTitle => 'Padam percubaan ini?';

  @override
  String historyDeleteTrialConfirmMessage(String foodName) {
    return 'Memadam percubaan $foodName ini dan semakannya. Tindakan ini tidak boleh dibuat asal.';
  }

  @override
  String get historyDeleteTrialError =>
      'Tidak dapat memadam percubaan ini. Sila cuba lagi.';

  @override
  String historyBulkDeleteConfirmTitle(int count) {
    return 'Padam $count percubaan?';
  }

  @override
  String historyBulkDeleteConfirmMessage(int count) {
    return 'Memadam $count percubaan yang dipilih berserta semakannya. Tindakan ini tidak boleh dibuat asal.';
  }

  @override
  String get historyBulkDeleteError =>
      'Tidak dapat memadam percubaan yang dipilih. Sila cuba lagi.';

  @override
  String historyTodayAt(String time) {
    return 'Hari ini pada $time';
  }

  @override
  String historyYesterdayAt(String time) {
    return 'Semalam pada $time';
  }

  @override
  String historyDaysAgo(int days) {
    return '$days hari lalu';
  }

  @override
  String historyCheckInCountTooltip(int count) {
    return '$count semakan';
  }

  @override
  String get statisticsTitle => 'Statistik';

  @override
  String get statisticsEmptyTitle => 'Belum Ada Statistik';

  @override
  String get statisticsEmptyBody =>
      'Lengkapkan satu percubaan untuk melihat keputusan anda di sini.';

  @override
  String get statisticsTimeRangeSemantics => 'Penapis julat masa';

  @override
  String get statisticsNoTrialsInRangeTitle =>
      'Tiada percubaan dalam tempoh ini';

  @override
  String get statisticsNoTrialsInRangeBody =>
      'Tiada percubaan selesai dalam julat yang dipilih. Cuba julat yang lebih panjang.';

  @override
  String get statisticsShowAllTime => 'Tunjuk Semua Masa';

  @override
  String get statisticsShowingAllTime => 'Menunjukkan semua masa';

  @override
  String get statisticsKpiTotalTrials => 'Jumlah Percubaan';

  @override
  String get statisticsKpiSuccessRate => 'Kadar Kejayaan';

  @override
  String get statisticsKpiCheckInsLogged => 'Semakan Direkod';

  @override
  String get statisticsKpiAvgCheckIns => 'Purata Semakan / Percubaan';

  @override
  String get statisticsOutcomeDistributionTitle => 'Taburan Keputusan';

  @override
  String statisticsOutcomeDistributionSemantics(int total, String summary) {
    return 'Taburan keputusan merentas $total percubaan. $summary.';
  }

  @override
  String get statisticsIntensityTitle => 'Keamatan mengikut Keputusan';

  @override
  String get statisticsIntensitySubtitle => 'Purata penilaian 1–5';

  @override
  String statisticsRatedCheckInsCount(int count) {
    return '$count semakan dinilai';
  }

  @override
  String get statisticsNoRatingsLogged => 'Belum ada penilaian direkod';

  @override
  String statisticsIntensityRowSemantics(
    String label,
    String average,
    String sampleNote,
  ) {
    return '$label, purata keamatan $average daripada 5, daripada $sampleNote';
  }

  @override
  String get statisticsTopObservationsTitle => 'Pemerhatian Paling Kerap';

  @override
  String get statisticsTopObservationsSubtitle =>
      'Daripada percubaan Perlu Semakan';

  @override
  String get statisticsTopObservationsEmpty =>
      'Pemerhatian daripada percubaan Perlu Semakan dipaparkan di sini.';

  @override
  String statisticsObservationLoggedSemantics(String tag, int count) {
    return '$tag, direkod $count kali';
  }

  @override
  String get statisticsReactionTimingTitle => 'Masa Tindak Balas';

  @override
  String get statisticsReactionTimingSubtitle =>
      'Masa selepas makan, percubaan Perlu Semakan';

  @override
  String get statisticsReactionTimingEmpty =>
      'Rekod bila tindak balas muncul selepas makan untuk melihat corak masa.';

  @override
  String statisticsReactionTimingSemantics(String summary) {
    return 'Masa tindak balas merentas rekod yang dinilai. $summary.';
  }

  @override
  String statisticsReactionTimingEntrySemantics(String label, int percent) {
    return '$label: $percent peratus';
  }

  @override
  String get statisticsCategoryPerfTitle => 'Prestasi Kategori';

  @override
  String get statisticsCategoryPerfEmpty =>
      'Lengkapkan percubaan dalam beberapa kategori untuk membandingkannya.';

  @override
  String statisticsCategoryPerfSemantics(
    String categoryName,
    int percent,
    int successful,
    int total,
  ) {
    return '$categoryName, kadar kejayaan $percent peratus, $successful daripada $total percubaan berjaya';
  }

  @override
  String get onboardingTagline =>
      'Perkenalkan semula makanan dengan yakin, satu peringkat demi satu peringkat.';

  @override
  String get onboardingReconsentTitle => 'Terma Kami Telah Dikemas Kini';

  @override
  String get onboardingReconsentTagline =>
      'Sila semak dan sahkan semula Terma Perkhidmatan dan Dasar Privasi untuk meneruskan.';

  @override
  String get onboardingTrustPrivate => 'Privasi secara Lalai';

  @override
  String get onboardingTrustNotMedical => 'Bukan Nasihat Perubatan';

  @override
  String get onboardingAgreementHint => 'Setuju dengan terma untuk meneruskan.';

  @override
  String get onboardingAgeGateLabel => 'Bulan & tahun lahir';

  @override
  String onboardingAgeGateValue(String label, String month, int year) {
    return '$label: $month $year';
  }

  @override
  String get onboardingAgeGateHint =>
      'Tidak disimpan. Hanya untuk semakan umur.';

  @override
  String get onboardingAgeGateUnderageBody =>
      'Reintro Log ditujukan untuk pengguna berumur 16 tahun ke atas. Sila kembali apabila anda mencapai umur minimum.';

  @override
  String get onboardingBirthMonthSemantics => 'Bulan lahir';

  @override
  String get onboardingBirthYearSemantics => 'Tahun lahir';

  @override
  String onboardingBirthYearRangeError(int minYear, int maxYear) {
    return 'Masukkan tahun antara $minYear hingga $maxYear.';
  }

  @override
  String get onboardingAgreeCheckboxSemantics =>
      'Setuju dengan Terma Perkhidmatan dan Dasar Privasi';

  @override
  String get onboardingGetStartedCta => 'Mulakan';

  @override
  String get onboardingGettingStartedSemantics => 'Sedang bermula';

  @override
  String get onboardingConsentSaveError =>
      'Tidak dapat menyimpan persetujuan anda. Sila cuba lagi.';

  @override
  String consentAgreementTemplate(String terms, String privacy) {
    return 'Saya telah membaca dan bersetuju dengan $terms dan $privacy.';
  }

  @override
  String get tourTitle => 'Cara Reintro Log berfungsi';

  @override
  String get tourSampleBadge => 'CONTOH';

  @override
  String get tourSampleFoodName => 'Oat';

  @override
  String get tourNextCheckInIn => 'Semakan seterusnya dalam';

  @override
  String get tourPreviewSemantics =>
      'Contoh percubaan yang sedang berjalan: nama makanan, peringkat daripada empat, dan kiraan masa ke semakan seterusnya';

  @override
  String get tourFeatureGuidedTrialsTitle => 'Percubaan Berpandu';

  @override
  String get tourFeatureGuidedTrialsBody =>
      'Perkenalkan semula satu makanan pada satu masa mengikut peringkat sukatan, dengan pemasa yang mengingatkan semakan seterusnya.';

  @override
  String get tourFeatureCheckInsTitle => 'Semakan Kesejahteraan';

  @override
  String get tourFeatureCheckInsBody =>
      'Rekod keadaan anda dalam beberapa saat: perasaan, pemerhatian, keamatan dan masa, semuanya pilihan.';

  @override
  String get tourFeaturePatternsTitle => 'Semak Keputusan Percubaan';

  @override
  String get tourFeaturePatternsBody =>
      'Statistik menukarkan percubaan yang selesai kepada ringkasan keputusan dan purata keamatan.';

  @override
  String get tourReplayConsentNote =>
      'Anda telah bersetuju dengan Terma Perkhidmatan dan Dasar Privasi.';

  @override
  String tourReplayConsentNoteDated(String date) {
    return 'Anda telah bersetuju dengan Terma Perkhidmatan dan Dasar Privasi pada $date.';
  }

  @override
  String get starterKitTitle => 'Mulakan Peti Makanan anda';

  @override
  String get starterKitBody =>
      'Ketik beberapa makanan untuk ditambah ke Peti Makanan anda. Anda boleh mengubahnya kemudian.';

  @override
  String get starterKitSectionLabel => 'Makanan permulaan popular';

  @override
  String get starterKitSectionHint => 'Ketik untuk tambah';

  @override
  String get starterKitAddOwnCta => 'Tambah Sendiri';

  @override
  String starterKitContinueCta(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Teruskan ($count ditambah)',
      zero: 'Teruskan',
    );
    return '$_temp0';
  }

  @override
  String starterKitCountLabel(int count) {
    return '$count makanan ditambah ke Peti Makanan anda';
  }

  @override
  String starterKitProgressLabel(int added, int total) {
    return '$added daripada $total ditambah';
  }

  @override
  String starterKitAddedSnack(String foodName) {
    return '$foodName ditambah ke Peti Makanan anda.';
  }

  @override
  String get starterKitUndo => 'Buat Asal';

  @override
  String starterKitUndoError(String foodName) {
    return 'Tidak dapat membatalkan penambahan \"$foodName\".';
  }

  @override
  String starterKitAddError(String foodName) {
    return 'Tidak dapat menambah \"$foodName\". Sila cuba lagi.';
  }

  @override
  String get starterKitFinishError =>
      'Tidak dapat menamatkan persediaan. Sila cuba lagi.';

  @override
  String get starterKitFinishingSemantics => 'Menamatkan persediaan';

  @override
  String get starterCatDairy => 'Tenusu';

  @override
  String get starterCatGluten => 'Gluten';

  @override
  String get starterCatEggs => 'Telur';

  @override
  String get starterCatNuts => 'Kekacang';

  @override
  String get starterCatSoy => 'Soya';

  @override
  String get starterCatNightshades => 'Sayuran Nightshade';

  @override
  String get starterCatLegumes => 'Legum';

  @override
  String get starterFoodMilk => 'Susu';

  @override
  String get starterFoodCheese => 'Keju';

  @override
  String get starterFoodPasta => 'Pasta';

  @override
  String get starterFoodEggs => 'Telur';

  @override
  String get starterFoodPeanuts => 'Kacang Tanah';

  @override
  String get starterFoodAlmonds => 'Badam';

  @override
  String get starterFoodTofu => 'Tauhu';

  @override
  String get starterFoodTomatoes => 'Tomato';

  @override
  String get starterFoodChickpeas => 'Kacang Kuda';

  @override
  String get firstTrialTitle => 'Mulakan percubaan pertama anda';

  @override
  String get firstTrialBody =>
      'Pilih satu makanan di bawah untuk memulakan pengenalan semula berpandu pertama anda.';

  @override
  String get firstTrialSkipCta => 'Saya akan mula kemudian';

  @override
  String get firstTrialEmptyFallback =>
      'Tiada makanan untuk dipilih lagi. Anda boleh memulakan percubaan bila-bila masa dari skrin Utama.';

  @override
  String get aboutVersionUnavailable => 'Versi tidak tersedia';

  @override
  String aboutVersionLabel(String version) {
    return 'Versi $version';
  }

  @override
  String get aboutWhatItDoesTitle => 'Fungsi aplikasi';

  @override
  String get aboutWhatItDoesBody =>
      'Reintro Log membantu anda memperkenalkan semula makanan selepas diet penyingkiran: ikuti sukatan berperingkat, rekod semakan, dan lihat makanan yang serasi dengan anda.';

  @override
  String get aboutMissionTitle => 'Cara data anda kekal setempat';

  @override
  String get aboutMissionBody =>
      'Reintro Log menyimpan senarai makanan, pemasa peringkat dan semakan anda pada peranti anda tanpa akaun atau penyegerakan awan.';

  @override
  String get aboutNotCertifiedTitle => 'Bukan peranti perubatan yang diperakui';

  @override
  String get aboutUncertifiedNotice =>
      'Aplikasi ini tidak diperakui, diluluskan, atau disahkan oleh FDA, mana-mana Kementerian Kesihatan, atau badan pengawal selia lain. Ia merupakan alat jurnal peribadi. Sila rujuk Terma Perkhidmatan untuk maklumat lanjut.';

  @override
  String get aboutWellnessDisclaimer =>
      'Reintro Log ialah jurnal makanan peribadi yang direka untuk membantu anda menyusun dan menjejak pengalaman pemakanan anda. Ia bukan alat penilaian dan tidak menyediakan panduan profesional. Sentiasa rujuk pakar bertauliah sebelum membuat perubahan besar pada diet atau gaya hidup.';

  @override
  String get aboutLegalSectionLabel => 'Maklumat Undang-Undang';

  @override
  String get aboutTermsNavTitle => 'Terma Perkhidmatan';

  @override
  String get aboutPrivacyNavTitle => 'Dasar Privasi';

  @override
  String get aboutSendFeedback => 'Hantar Maklum Balas';

  @override
  String get aboutFeedbackFallbackBody => 'Hubungi kami bila-bila masa di:';

  @override
  String get aboutCopyEmailTooltip => 'Salin E-mel';

  @override
  String get aboutEmailCopiedTooltip => 'E-mel disalin';

  @override
  String get devModeWarningTitle => 'Aktifkan Mod Pembangun?';

  @override
  String get devModeWarningBody =>
      'Mod Pembangun memendekkan pemasa peringkat kepada beberapa saat sahaja, lalu menghapuskan tempoh menunggu yang diperlukan untuk melihat tindak balas. Gunakan untuk ujian sahaja, jangan guna semasa pengenalan semula sebenar.';

  @override
  String get devModeWarningConfirm => 'Aktifkan Juga';

  @override
  String get devModeEnabled => 'Mod Pembangun diaktifkan.';

  @override
  String get devModeDisabled => 'Mod Pembangun dinyahaktifkan.';

  @override
  String get devModeUpdateError =>
      'Tidak dapat mengemas kini Mod Pembangun. Sila cuba lagi.';

  @override
  String devModeTapHint(int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      remaining,
      locale: localeName,
      other: '$remaining ketikan lagi untuk togol Mod Pembangun.',
      one: 'Satu ketikan lagi untuk togol Mod Pembangun.',
    );
    return '$_temp0';
  }

  @override
  String legalLastUpdated(String date) {
    return 'Kemas kini terakhir: $date';
  }

  @override
  String get legalCopyTextTooltip => 'Salin teks';

  @override
  String get legalEmailSupportTooltip => 'E-mel sokongan';

  @override
  String get notifPrimerTitle => 'Dapatkan peringatan apabila peringkat tamat';

  @override
  String get notifPrimerBody =>
      'Terima kemas kini peringkat dan peringatan semakan harian. Anda boleh menukarnya bila-bila masa dalam Tetapan.';

  @override
  String get notifPrimerEnableCta => 'Benarkan Pemberitahuan';

  @override
  String get notifPrimerNotNowCta => 'Bukan Sekarang';

  @override
  String get notifChannelStageName => 'Pemasa Peringkat Tamat';

  @override
  String get notifChannelStageDesc =>
      'Memberitahu apabila pemasa peringkat percubaan makanan tamat';

  @override
  String get notifChannelDailyName => 'Peringatan Semakan Harian';

  @override
  String get notifChannelDailyDesc =>
      'Peringatan harian yang mesra untuk merekod perasaan anda sepanjang tempoh pemerhatian 5 hari';

  @override
  String get notifStageCompleteTitle => 'Peringkat selesai';

  @override
  String get notifStageCompleteBodyFallback =>
      'Pemasa peringkat anda telah tamat. Masa untuk semakan ringkas.';

  @override
  String notifStageCompleteBody(String stagePrompt) {
    return 'Pemasa peringkat selesai ($stagePrompt). Masa untuk semakan ringkas.';
  }

  @override
  String get notifDailyReminderTitle => 'Masa untuk semakan anda';

  @override
  String get notifDailyReminderBody =>
      'Luangkan sedikit masa untuk merekod perasaan anda hari ini.';

  @override
  String get exportShareSubject => 'Eksport Reintro Log';

  @override
  String get csvColFood => 'Makanan';

  @override
  String get csvColCategory => 'Kategori';

  @override
  String get csvColTrialOutcome => 'Keputusan Percubaan';

  @override
  String get csvColTrialStarted => 'Mula Percubaan';

  @override
  String get csvColTrialEnded => 'Tamat Percubaan';

  @override
  String get csvColCheckInDate => 'Tarikh Semakan';

  @override
  String get csvColStage => 'Peringkat';

  @override
  String get csvColMood => 'Perasaan';

  @override
  String get csvColObservationTags => 'Tag Pemerhatian';

  @override
  String get csvColNotes => 'Nota';

  @override
  String get csvColIntensity => 'Keamatan (1-5)';

  @override
  String get csvColTimeAfterEating => 'Masa Selepas Makan';

  @override
  String get importErrTooLarge =>
      'Fail ini terlalu besar untuk menjadi sandaran Reintro Log.';

  @override
  String get importErrUnreadable =>
      'Fail ini tidak dapat dibaca sebagai sandaran Reintro Log.';

  @override
  String get importErrReadFile => 'Tidak dapat membaca fail yang dipilih.';

  @override
  String get importErrNotExport => 'Fail ini bukan eksport Reintro Log.';

  @override
  String get importErrNewerVersion =>
      'Sandaran ini dibuat oleh versi aplikasi yang lebih baharu. Sila kemas kini aplikasi dan cuba lagi.';

  @override
  String get importErrBadData =>
      'Sandaran ini mengandungi data yang tidak dapat difahami oleh aplikasi.';

  @override
  String importErrMissingCategory(String detail) {
    return 'Makanan \"$detail\" dalam sandaran ini merujuk kepada kategori yang tiada dalam fail.';
  }

  @override
  String get importErrInvalidFormat =>
      'Fail sandaran ini mempunyai format yang tidak sah.';

  @override
  String commonDateRange(String startDate, String endDate) {
    return '$startDate – $endDate';
  }

  @override
  String languageOptionWithSubtitleSemantics(String title, String subtitle) {
    return '$title, $subtitle';
  }

  @override
  String homeStageCheckInSummary(String mood, String when) {
    return '$mood, $when';
  }

  @override
  String editCheckInMetaSummary(String mood, String dateTime) {
    return '$mood · $dateTime';
  }

  @override
  String trialHistoryOutcomeDateSummary(
    String outcome,
    String startDate,
    String endDate,
  ) {
    return '$outcome · $startDate – $endDate';
  }

  @override
  String statisticsKpiSemantics(String label, String value) {
    return '$label: $value';
  }

  @override
  String statisticsOutcomeSliceSemantics(String label, String count) {
    return '$label: $count';
  }

  @override
  String statisticsLegendEntry(String label, String value) {
    return '$label ($value)';
  }

  @override
  String statisticsIntensityEmptyRowSemantics(String label, String note) {
    return '$label, $note';
  }

  @override
  String get aboutFeedbackEmailSubject =>
      'Reintro Log - Maklum Balas / Laporan Isu';

  @override
  String get aboutFeedbackVersionUnknown => 'tidak diketahui';

  @override
  String aboutFeedbackEmailBody(String version, String os) {
    return 'Versi Aplikasi: $version\nOS Peranti: $os\n\nTerangkan isu anda di sini (sila elakkan daripada menyertakan maklumat kesihatan yang ingin dirahsiakan):\n';
  }

  @override
  String get commonListSeparator => ', ';

  @override
  String statisticsCategoryPerfRatio(String successful, String total) {
    return '($successful/$total)';
  }

  @override
  String notesCharacterCounterSemantics(String current, String max) {
    return '$current daripada $max aksara';
  }

  @override
  String get aboutLicensesNavTitle => 'Lesen Sumber Terbuka';

  @override
  String get licensesLoadError => 'Tidak dapat memuatkan lesen sumber terbuka.';

  @override
  String get licensesOtherGroup => 'Lain-lain';

  @override
  String get termsS1Heading => '1. Bersetuju dengan Terma';

  @override
  String termsS1Body(String appName, String publisher) {
    return 'Dengan memuat turun atau menggunakan $appName (\"Aplikasi\"), anda bersetuju dengan Terma Perkhidmatan ini. Jika anda tidak bersetuju, sila jangan gunakan Aplikasi ini. Aplikasi ini diterbitkan oleh $publisher (\"kami\").\n\nAnda mestilah berumur sekurang-kurangnya 16 tahun untuk menggunakan Aplikasi ini. Semasa persediaan, Aplikasi akan meminta bulan dan tahun kelahiran anda dan tidak akan membenarkan anda meneruskan jika anda berumur di bawah 16 tahun. Oleh kerana Aplikasi tidak pernah meminta tarikh hari lahir anda, semakan ini bersifat berhati-hati: anda hanya lulus selepas bulan ulang tahun ke-16 anda tamat sepenuhnya. Semakan ini adalah akuan kendiri, dan dengan meneruskan anda mengesahkan bahawa anda berumur sekurang-kurangnya 16 tahun. Aplikasi tidak menyimpan apa yang anda masukkan, hanya menyimpan bahawa semakan telah lulus.';
  }

  @override
  String get termsS2Heading =>
      '2. Bukan Peranti Perubatan (Untuk Maklumat Sahaja)';

  @override
  String termsS2Body(String appName) {
    return '$appName adalah semata-mata untuk penyimpanan rekod peribadi. Ia membantu anda menjejak makanan dan mencatat perasaan anda semasa fasa pengenalan semula makanan.\n\nAPLIKASI INI TIDAK MENYEDIAKAN NASIHAT, DIAGNOSIS, ATAU RAWATAN PERUBATAN. Ia tidak merawat, menyembuhkan, atau memantau sebarang keadaan perubatan. $appName tidak disemak atau diluluskan oleh FDA, mana-mana Kementerian Kesihatan, atau mana-mana pengawal selia lain. Ia bukan peranti perubatan.\n\nSentiasa berbincang dengan profesional penjagaan kesihatan yang bertauliah sebelum menukar diet anda, terutamanya jika anda mempunyai alahan atau intoleransi yang diketahui. Jika anda mengalami kecemasan perubatan atau tindak balas alahan, hentikan penggunaan Aplikasi dan dapatkan bantuan perubatan dengan segera. Jangan bergantung pada Aplikasi ini untuk situasi kesihatan yang mendesak.';
  }

  @override
  String get termsS3Heading => '3. Tiada Jaminan Ketepatan';

  @override
  String get termsS3Body =>
      'Aplikasi ini tidak dinilai oleh mana-mana lembaga klinikal atau pemakanan. Tiada jaminan bahawa Aplikasi atau kandungan pendidikannya adalah tepat sepenuhnya, lengkap, atau sesuai untuk situasi khusus anda. Sila gunakan pertimbangan anda sendiri dan nasihat profesional penjagaan kesihatan anda.';

  @override
  String get termsS4Heading => '4. Tanggungjawab Anda';

  @override
  String get termsS4Body =>
      'Anda bertanggungjawab untuk: (a) ketepatan maklumat yang anda masukkan ke dalam Aplikasi; (b) keputusan diet dan gaya hidup anda sendiri; dan (c) menjaga keselamatan telefon anda dan sebarang fail yang anda eksport atau kongsi, memandangkan data anda disimpan secara setempat pada peranti anda. Anda juga bersetuju untuk tidak menyalahgambarkan Aplikasi ini kepada orang lain sebagai alat perubatan yang diperakui.';

  @override
  String get termsS5Heading => '5. Tiada Waranti';

  @override
  String get termsS5Body =>
      'SETAKAT YANG DIBENARKAN OLEH UNDANG-UNDANG, APLIKASI INI DISEDIAKAN \"SEBAGAIMANA ADANYA\" DAN \"SEBAGAIMANA TERSEDIA,\" TANPA SEBARANG WARANTI, SAMA ADA TERSURAT ATAU TERSIRAT. KAMI TIDAK BERJANJI BAHAWA APLIKASI INI AKAN BEBAS RALAT, TIDAK TERGANGGU, ATAU SELAMAT SEPENUHNYA, ATAU BAHAWA KECACATAN AKAN DIBAIKI. TIADA APA-APA DALAM TERMA INI YANG MENGHAPUSKAN HAK YANG ANDA MILIKI DI BAWAH UNDANG-UNDANG PERLINDUNGAN PENGGUNA MANDATORI.';

  @override
  String get termsS6Heading => '6. Had Liabiliti';

  @override
  String get termsS6Body =>
      'SETAKAT MAKSIMUM YANG DIBENARKAN OLEH UNDANG-UNDANG, KAMI TIDAK BERTANGGUNGJAWAB ATAS KEROSAKAN TIDAK LANGSUNG, SAMPINGAN, ATAU TURUTAN, KEHILANGAN DATA ATAU KEUNTUNGAN, ATAU KEPUTUSAN YANG ANDA BUAT MENGENAI DIET ATAU KESIHATAN ANDA BERDASARKAN PENGGUNAAN APLIKASI INI. JUMLAH LIABILITI KAMI TIDAK AKAN MELEBIHI JUMLAH YANG LEBIH TINGGI ANTARA (A) APA YANG ANDA BAYAR UNTUK APLIKASI DALAM 12 BULAN YANG LALU, ATAU (B) \$10 USD.\n\nTIADA APA-APA DALAM TERMA INI YANG MENGECUALIKAN ATAU MENGEHADKAN LIABILITI YANG TIDAK BOLEH DIKECUALIKAN ATAU DIHADKAN OLEH UNDANG-UNDANG, TERMASUK LIABILITI BAGI KEMATIAN ATAU KECEDERAAN PERIBADI AKIBAT KECUAIAN, PENIPUAN, ATAU SEBARANG HAK YANG ANDA MILIKI DI BAWAH UNDANG-UNDANG PERLINDUNGAN PENGGUNA MANDATORI. Sesetengah wilayah tidak membenarkan pengecualian tertentu, jadi had ini terpakai kepada anda hanya setakat yang dibenarkan oleh undang-undang tempatan anda.';

  @override
  String get termsS7Heading => '7. Keputusan Diet Anda Sendiri';

  @override
  String get termsS7Body =>
      'Memperkenalkan semula makanan boleh membawa risiko, termasuk kemungkinan tindak balas alahan. Aplikasi ini ialah alat penyimpanan rekod: jumlah peringkat dan pemasa terbina dalam hanyalah templat pengelogan umum, bukan arahan pemakanan atau perubatan yang diperibadikan, dan keputusan yang anda buat mengenai diet anda adalah milik anda sendiri. Sila bincangkannya dengan profesional penjagaan kesihatan yang bertauliah. Bahagian ini tidak mengehadkan sebarang hak anda yang tidak boleh diketepikan oleh undang-undang.';

  @override
  String get termsS8Heading => '8. Kemas Kini kepada Aplikasi dan Terma';

  @override
  String get termsS8Body =>
      'Aplikasi ini boleh dikemas kini, diubah, atau dihentikan pada bila-bila masa. Terma ini juga mungkin berubah; tarikh di bahagian atas menunjukkan kemas kini terkini. Jika kami membuat perubahan penting, Aplikasi akan meminta anda menyemak dan menerima Terma baharu sebelum anda terus menggunakannya.';

  @override
  String get termsS9Heading => '9. Menghentikan Penggunaan';

  @override
  String get termsS9Body =>
      'Anda boleh berhenti menggunakan Aplikasi ini pada bila-bila masa. Memadam Aplikasi akan memadam data yang disimpannya pada telefon anda. Data Aplikasi tidak disertakan dalam sandaran peranti, jadi ia tidak boleh dipulihkan daripadanya (lihat Dasar Privasi). Fail yang anda eksport, simpan, atau kongsi tidak dipadam apabila anda memadam Aplikasi atau data anda; fail tersebut adalah untuk anda uruskan sendiri. Jika Aplikasi ini dihentikan, ia tidak akan menjejaskan data yang telah disimpan pada peranti anda.';

  @override
  String get termsS10Heading => '10. Undang-Undang yang Mentadbir';

  @override
  String get termsS10Body =>
      'Terma ini ditadbir oleh undang-undang Malaysia, kecuali apabila undang-undang perlindungan pengguna mandatori di negara anda sendiri mengatasi perkara ini dan memberi anda hak tambahan.\n\nTerjemahan Terma ini dan Dasar Privasi disediakan untuk kemudahan. Jika terjemahan berbeza daripada versi bahasa Inggeris, versi bahasa Inggeris terpakai, melainkan undang-undang di tempat anda tinggal menetapkan sebaliknya.';

  @override
  String get termsS11Heading => '11. Hubungi Kami';

  @override
  String termsS11Body(String contactEmail) {
    return 'Jika anda mempunyai soalan tentang Terma ini, hubungi kami di $contactEmail.';
  }

  @override
  String get privacyS1Heading => '1. Ringkasan';

  @override
  String privacyS1Body(String appName, String contactEmail, String publisher) {
    return '$appName diterbitkan oleh $publisher (\"kami\"); anda boleh menghubungi kami di $contactEmail.\n\nSetakat versi ini, $appName tidak menggunakan pelayan bahagian belakang atau memerlukan akaun, dan Aplikasi sendiri tidak menggunakan internet. Semua yang anda masukkan disimpan secara setempat pada peranti anda. Dasar ini menerangkan di mana data anda berada hari ini dan cara anda mengawalnya. Jika versi akan datang mengubah perkara ini (contohnya, dengan menambah ciri dalam talian), kami akan mengemas kini dasar ini terlebih dahulu dan meminta anda menyemaknya sebelum anda meneruskan.';
  }

  @override
  String get privacyS2Heading => '2. Data yang Anda Masukkan';

  @override
  String get privacyS2Body =>
      'Aplikasi menyimpan makanan yang anda tambah, daftar masuk anda, nota anda, dan tetapan anda (termasuk rekod bahawa anda telah menerima dokumen ini, dan bila). Daftar masuk dan nota tentang perasaan anda mungkin berkaitan dengan kesihatan, jadi anggap ia sebagai sensitif. Aplikasi tidak meminta atau menggunakan lokasi, nama, atau butiran hubungan anda, dan tidak menarik rekod kesihatan daripada sumber lain. Tiada alat analitik, pengiklanan, atau penjejakan terbina dalam Aplikasi, dan tiada apa-apa di dalamnya menghantar entri anda melalui internet. Kami tidak pernah menerima entri anda melainkan anda memilih untuk menghantar e-mel atau berkongsinya dengan kami.';

  @override
  String get privacyS3Heading => '3. Semuanya Kekal Secara Setempat';

  @override
  String get privacyS3Body =>
      'Dalam versi ini, semua yang anda taip kekal dalam pangkalan data setempat pada peranti anda. Tiada pelayan bahagian belakang, dan Aplikasi tidak menyegerakkan data anda secara automatik ke awan atau kepada sesiapa pun.\n\nPeringatan dikendalikan secara setempat oleh sistem operasi telefon anda. Tiada pelayan pemberitahuan tolak terlibat, dan makluman daftar masuk anda dicipta pada peranti anda.\n\nTelefon anda, sistem operasi anda, dan kedai aplikasi tempat anda memuat turun Aplikasi beroperasi secara berasingan daripada Aplikasi. Contohnya, jika anda menghidupkan diagnostik ranap atau penggunaan pada peranti anda, pembekal platform (seperti Google atau Apple) mungkin menerima maklumat ranap di bawah dasar privasinya sendiri. Aplikasi tidak menghantar ini sendiri dan kami tidak mengawalnya.';

  @override
  String get privacyS4Heading => '4. Memindahkan Data Anda';

  @override
  String get privacyS4Body =>
      'Cara Aplikasi sendiri membenarkan data meninggalkan telefon anda ialah: mengeksport atau berkongsi fail sandaran atau hamparan (daripada bahagian Data & Sandaran dalam Tetapan), yang hanya berlaku apabila anda menekan butang tersebut, dan sebarang e-mel yang anda pilih untuk hantar kepada kami (lihat bahagian 5). Mengimport sandaran hanya membaca fail yang anda pilih; tiada apa-apa dimuat naik.\n\nFail eksport boleh mengandungi butiran sensitif yang telah anda catat, seperti tindak balas dan perasaan anda, jadi fikirkan di mana anda menyimpan atau berkongsinya. Sebaik sahaja anda mencipta fail, anda bertanggungjawab sepenuhnya ke atas tempat anda menyimpan atau berkongsinya.\n\nUntuk berkongsi fail, Aplikasi akan menulis salinan sementara terlebih dahulu dalam storan peribadinya sendiri. Aplikasi memadam salinan sementara lama apabila ia bermula, sebelum mencipta yang baharu, dan apabila anda menggunakan Padam Semua Data. Fail yang anda simpan ke peranti atau hantar ke aplikasi lain adalah di luar kawalan Aplikasi dan tidak dipadamkan oleh Padam Semua Data.';

  @override
  String get privacyS5Heading => '5. Menghubungi Sokongan';

  @override
  String privacyS5Body(String contactEmail) {
    return 'Jika anda menghantar e-mel ke $contactEmail (contohnya, menggunakan butang \"Hantar Maklum Balas\"), kami akan menerima alamat e-mel anda dan apa sahaja yang anda pilih untuk disertakan dalam mesej tersebut. Aplikasi akan pra-mengisi nama sistem operasi dan versi aplikasi anda dalam draf untuk membantu penyelesaian masalah; anda boleh memadamkannya sebelum menghantar. Sila jangan sertakan butiran kesihatan yang anda ingin simpan secara peribadi.\n\nE-mel kami disediakan oleh Google (Gmail), yang memproses mesej di bawah termanya sendiri. Kami menggunakan e-mel sokongan hanya untuk membalas anda dan menambah baik Aplikasi. Kami menyimpannya sehingga isu selesai dan kemudian sehingga 12 bulan, selepas itu kami memadamkannya. Anda boleh meminta kami pada bila-bila masa untuk memberi salinan, membetulkan, atau memadam e-mel yang anda hantar kepada kami dengan menulis ke alamat yang sama.';
  }

  @override
  String get privacyS6Heading => '6. Anda yang Mengawal';

  @override
  String get privacyS6Body =>
      'Oleh kerana data anda disimpan pada peranti anda, anda mempunyai kawalan langsung ke atasnya:\n\n• Lihat atau sunting apa sahaja terus di dalam Aplikasi.\n• Eksport salinan penuh pada bila-bila masa daripada Tetapan.\n• Gunakan \"Padam Semua Data\" dalam Tetapan untuk memadam jurnal dan tetapan anda daripada Aplikasi. Aplikasi kemudian akan membina semula fail pangkalan datanya supaya entri yang dipadam tidak tertinggal. Fail sandaran yang telah anda eksport atau kongsi di tempat lain tidak disentuh.\n• Nyahpasang Aplikasi untuk membuang datanya daripada telefon anda. Penting: memandangkan tiada penyegerakan awan, menyahpasang akan memadamkan log makanan anda secara kekal melainkan anda mengeksportnya terlebih dahulu.\n\nSandaran peranti: Aplikasi menarik diri daripada sandaran peranti pada kedua-dua Android dan iPhone, jadi datanya tidak disertakan dalam sandaran Google, iCloud atau komputer. Jika anda kehilangan, menetapkan semula atau menggantikan telefon anda, jurnal anda tidak dapat dipulihkan daripada sandaran peranti. Gunakan \"Sandar Semua Data\" dalam Tetapan untuk menyimpan salinan anda sendiri, dan simpan fail itu di tempat yang selamat.';

  @override
  String get privacyS7Heading => '7. Keperluan Umur';

  @override
  String privacyS7Body(String contactEmail) {
    return 'Aplikasi ini tidak direka untuk kanak-kanak di bawah 16 tahun. Semasa persediaan, Aplikasi meminta bulan dan tahun kelahiran anda untuk menyemak perkara ini. Maklumat tersebut digunakan hanya untuk semakan sekali itu dan tidak pernah disimpan; Aplikasi hanya menyimpan rekod ya/tidak bahawa semakan telah lulus. Semakan ini adalah akuan kendiri dan kami tidak dapat mengesahkannya. Aplikasi tidak mempunyai akaun pengguna atau pengecam pengguna, dan kami tidak mengumpul data peribadi dengan sengaja daripada sesiapa di bawah 16 tahun. Jika anda percaya kanak-kanak telah menghantar e-mel kepada kami, sila hubungi $contactEmail dan kami akan memadamkannya.';
  }

  @override
  String get privacyS8Heading => '8. Menjaga Keselamatan Data';

  @override
  String get privacyS8Body =>
      'Jurnal anda disimpan dalam fail pangkalan data di dalam storan peribadi Aplikasi pada peranti anda. Ia dilindungi oleh perlindungan aplikasi sistem operasi anda, kunci skrin anda, dan penyulitan peranti, tetapi fail itu sendiri tidak disulitkan secara berasingan oleh Aplikasi. Oleh itu, keselamatan data anda sangat bergantung pada keselamatan telefon anda sendiri. Aplikasi ini dibina dengan teliti, tetapi kami tidak dapat menjamin keselamatan data pada peranti yang hilang, dikongsi, atau dikompromi, atau fail yang anda eksport atau kongsi.';

  @override
  String get privacyS9Heading => '9. Hak Anda';

  @override
  String privacyS9Body(String contactEmail) {
    return 'Bagi data dalam Aplikasi, anda boleh melihat, menukar, mengeksport, dan memadamnya sendiri, seperti yang diterangkan di atas. Bagi e-mel yang anda hantar kepada kami, anda boleh meminta akses, pembetulan, atau pemadaman dengan menulis ke $contactEmail. Jika undang-undang privasi di tempat anda tinggal memberi anda hak lain (contohnya, hak untuk mengadu kepada pihak berkuasa perlindungan data tempatan anda), tiada apa-apa dalam dasar ini yang mengehadkannya.';
  }

  @override
  String get privacyS10Heading => '10. Kemas Kini Dasar';

  @override
  String get privacyS10Body =>
      'Dasar ini mungkin berubah dari semasa ke semasa. Tarikh di bahagian atas menunjukkan bila ia kali terakhir dikemas kini. Jika perubahan itu penting, Aplikasi akan meminta anda menyemaknya sebelum anda meneruskan. Anda sentiasa boleh menyemaknya daripada skrin Perihal.';

  @override
  String get privacyS11Heading => '11. Ada Soalan?';

  @override
  String privacyS11Body(String contactEmail) {
    return 'Jika anda mempunyai sebarang soalan tentang privasi anda, anda boleh menghantar e-mel ke $contactEmail.';
  }

  @override
  String get commonUndo => 'Buat Asal';

  @override
  String get homeStageReferenceNote =>
      'Laraskan mengikut pelan pengamal kesihatan anda.';

  @override
  String homeStageAdvancedSnack(int stageNumber, String stageLabel) {
    return 'Dialih ke Peringkat $stageNumber: $stageLabel.';
  }

  @override
  String get homeStageAdvancedCompleteSnack => 'Semua peringkat selesai.';

  @override
  String get homeUndoAdvanceError =>
      'Tidak dapat memulihkan peringkat sebelumnya.';

  @override
  String homeEarlierReactionSingleStage(int stageNumber) {
    return 'Tindak balas awal direkodkan dalam Peringkat $stageNumber.';
  }

  @override
  String homeEarlierReactionMultipleStages(String stages) {
    return 'Tindak balas awal direkodkan dalam Peringkat $stages.';
  }

  @override
  String get onboardingBirthYearHint => 'cth. 1990';
}
