// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Reintro Log';

  @override
  String get commonCancel => '取消';

  @override
  String get commonDelete => '删除';

  @override
  String get commonSave => '保存';

  @override
  String get commonAdd => '添加';

  @override
  String get commonEdit => '编辑';

  @override
  String get commonRename => '重命名';

  @override
  String get commonClose => '关闭';

  @override
  String get commonDone => '完成';

  @override
  String get commonContinue => '继续';

  @override
  String get commonSkip => '跳过';

  @override
  String get commonRetry => '重试';

  @override
  String get commonTryAgain => '再试一次';

  @override
  String get commonLoading => '加载中';

  @override
  String get commonDetails => '详情';

  @override
  String get commonError => '错误';

  @override
  String get commonSelect => '选择';

  @override
  String get commonSaving => '正在保存';

  @override
  String get commonAdding => '正在添加';

  @override
  String get commonErrorLoadTitle => '无法加载';

  @override
  String get commonErrorLoadBody => '无法加载此内容，请重试。';

  @override
  String get commonInlineLoadError => '无法加载此内容。';

  @override
  String get commonClearSearchTooltip => '清除搜索';

  @override
  String get commonCancelSelectionTooltip => '取消选择';

  @override
  String get commonSelectAllTooltip => '全选';

  @override
  String get commonDeselectAllTooltip => '取消全选';

  @override
  String get commonDeleteSelectedTooltip => '删除所选';

  @override
  String commonSelectedCountTitle(int count) {
    return '已选 $count 项';
  }

  @override
  String get commonActionCannotBeUndone => '此操作无法撤销。';

  @override
  String get commonCopiedToClipboard => '已复制到剪贴板。';

  @override
  String get commonEmailCopied => '已复制电子邮箱地址。';

  @override
  String get commonNotSelected => '未选择';

  @override
  String get commonDeletedFoodName => '已删除的食物';

  @override
  String get commonFoodUnavailable => '食物信息不可用';

  @override
  String get navActiveTrial => '进行中试吃';

  @override
  String get navFoodVault => '食物库';

  @override
  String get navStatistics => '统计';

  @override
  String get navSettings => '设置';

  @override
  String get statusSuccessful => '顺利通过';

  @override
  String get statusNeedsReview => '需要留意';

  @override
  String get statusUntested => '未测试';

  @override
  String statusSemantics(String label) {
    return '状态：$label';
  }

  @override
  String get stagePromptHalfTeaspoon => '参考份量：½ 茶匙';

  @override
  String get stagePromptOneTeaspoon => '参考份量：1 茶匙';

  @override
  String get stagePromptOneAndHalfTeaspoon => '参考份量：1½ 茶匙';

  @override
  String get stagePromptFiveDayObservation => '参考份量：正常份量';

  @override
  String get stagePromptComplete => '食物试吃已完成';

  @override
  String get stageShortHalfTeaspoon => '½ 茶匙';

  @override
  String get stageShortOneTeaspoon => '1 茶匙';

  @override
  String get stageShortOneAndHalfTeaspoon => '1½ 茶匙';

  @override
  String get stageShortFiveDayObservation => '正常份量';

  @override
  String get stageShortComplete => '试吃完成';

  @override
  String get stageButtonStart15Min => '开始 15 分钟计时';

  @override
  String get stageButtonStart2Hour => '开始 2 小时计时';

  @override
  String get stageButtonStart5Day => '开始 5 天计时';

  @override
  String stageGroupHeader(int stageNumber, String stageLabel) {
    return '第 $stageNumber 阶段：$stageLabel';
  }

  @override
  String get stageOtherCheckIns => '其他记录';

  @override
  String get moodFeltGood => '感觉良好';

  @override
  String get moodNotSure => '不确定';

  @override
  String get moodFeltBad => '感觉不适';

  @override
  String get moodEndTrial => '结束试吃';

  @override
  String get timeAfterUnder30Min => '< 30 分钟';

  @override
  String get timeAfter30To60Min => '30–60 分钟';

  @override
  String get timeAfter1To2Hrs => '1–2 小时';

  @override
  String get timeAfter2To4Hrs => '2–4 小时';

  @override
  String get timeAfter4To8Hrs => '4–8 小时';

  @override
  String get timeAfterOver8Hrs => '8 小时以上';

  @override
  String timeAfterEatingDisplay(String duration) {
    return '进食后 $duration';
  }

  @override
  String get intensityLevel1 => '轻微';

  @override
  String get intensityLevel2 => '较轻';

  @override
  String get intensityLevel3 => '中等';

  @override
  String get intensityLevel4 => '较强';

  @override
  String get intensityLevel5 => '强烈';

  @override
  String get obsTagLowEnergy => '精力不足';

  @override
  String get obsTagBrainFog => '脑雾感';

  @override
  String get obsTagDigestiveDiscomfort => '消化不适';

  @override
  String get obsTagJointDiscomfort => '关节不适';

  @override
  String get obsTagSkinReaction => '皮肤反应';

  @override
  String get obsTagSleepDisruption => '睡眠受影响';

  @override
  String get obsTagMoodChange => '情绪变化';

  @override
  String get obsTagHeadache => '头痛';

  @override
  String get themeModeSystem => '系统';

  @override
  String get themeModeLight => '浅色';

  @override
  String get themeModeDark => '深色';

  @override
  String get dateRangeLast30Days => '近 30 天';

  @override
  String get dateRange6Months => '近 6 个月';

  @override
  String get dateRangeAllTime => '全部时间';

  @override
  String countdownDaysHours(int days, int hours) {
    return '$days天 $hours小时';
  }

  @override
  String countdownHoursMinutes(int hours, int minutes) {
    return '$hours小时 $minutes分';
  }

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsAppearanceSection => '外观';

  @override
  String get settingsThemeSemantics => '主题';

  @override
  String get settingsLanguageTitle => '语言';

  @override
  String get languageSystemDefault => '跟随系统';

  @override
  String languageSystemDefaultSubtitle(String resolvedLanguage) {
    return '当前使用 $resolvedLanguage';
  }

  @override
  String languageAccordionSemantics(String language) {
    return '语言，当前为 $language';
  }

  @override
  String languageChangedAnnouncement(String language) {
    return '语言已切换为 $language';
  }

  @override
  String get settingsAccessibilitySection => '无障碍';

  @override
  String get settingsReduceMotion => '减少动态效果';

  @override
  String get settingsLargeText => '大号字体';

  @override
  String get settingsIncreaseContrast => '提高对比度';

  @override
  String get settingsDataBackupSection => '数据与备份';

  @override
  String get settingsBackUpAllData => '备份全部数据';

  @override
  String get settingsExportCsv => '导出为电子表格';

  @override
  String get settingsImportData => '导入数据';

  @override
  String get settingsDeleteAllData => '删除全部数据';

  @override
  String get settingsExporting => '正在导出…';

  @override
  String get settingsImporting => '正在导入…';

  @override
  String get settingsDeleting => '正在删除…';

  @override
  String get settingsNotificationsSection => '通知';

  @override
  String get settingsNotificationsError => '无法读取通知设置。';

  @override
  String get settingsAlertsTitle => '阶段与记录提醒';

  @override
  String get settingsAlertsTurnOnInOs => '请在系统设置中开启';

  @override
  String get settingsAlertsSubtitle => '允许发送阶段计时和每日记录提醒';

  @override
  String get settingsEnable => '开启';

  @override
  String get settingsAllowedBadge => '已允许';

  @override
  String get settingsAboutSection => '关于';

  @override
  String get settingsAboutTheApp => '关于应用';

  @override
  String get settingsReplayIntro => '重看介绍';

  @override
  String settingsVersionLabel(String version) {
    return '版本 $version';
  }

  @override
  String get settingsSaveError => '无法保存该设置，请重试。';

  @override
  String get settingsNotificationUpdateError => '无法更新通知设置，请重试。';

  @override
  String get settingsExportDialogTitle => '导出';

  @override
  String get settingsExportSaveToDevice => '保存到设备';

  @override
  String get settingsExportShare => '分享';

  @override
  String get settingsSaved => '已保存。';

  @override
  String get settingsExportFailed => '导出失败，请重试。';

  @override
  String get settingsImportConfirmTitle => '导入数据？';

  @override
  String get settingsImportConfirmMessage => '备份中的食物、分类和试吃记录将添加到此设备，相同条目将被覆盖。';

  @override
  String get settingsImportChooseFile => '选择文件';

  @override
  String settingsImportSuccess(int foods, int categories, int trials) {
    return '已导入 $foods 种食物、$categories 个分类和 $trials 条试吃历史记录。';
  }

  @override
  String get settingsImportFailed => '导入失败，请重试。';

  @override
  String get settingsDeleteAllTitle => '删除全部数据？';

  @override
  String get settingsDeleteAllMessage =>
      '这将永久清除本应用中的所有日志与设置，且无法撤销。您此前导出或分享的备份文件不会被删除。';

  @override
  String get settingsDeleteAllConfirm => '全部删除';

  @override
  String get settingsDeleteAllFailed => '删除数据失败，请重试。';

  @override
  String get startupErrorTitle => 'Reintro Log 无法启动';

  @override
  String get startupErrorBody =>
      '您保存的数据未被更改，请重试。如果问题持续出现，请重启手机。请不要卸载本应用，否则会删除您的本地数据。';

  @override
  String get startupErrorTryAgain => '重试';

  @override
  String get startupErrorCopyDetails => '复制详情';

  @override
  String get startupErrorDetailsCopied => '已复制详情';

  @override
  String get homeTitle => '进行中试吃';

  @override
  String get homeTrialOptionsTooltip => '试吃选项';

  @override
  String get homeDiscardTrialCta => '放弃试吃';

  @override
  String get homeNoActiveTrialTitle => '暂无进行中的食物试吃';

  @override
  String get homeNoActiveTrialBody => '从食物库中选择一种食物开始吧。';

  @override
  String get homeStartTrialCta => '开始食物试吃';

  @override
  String get homeStartTimerError => '无法启动计时器，请重试。';

  @override
  String get homeAdvanceStageError => '无法进入下一阶段，请重试。';

  @override
  String get homeDiscardTrialTitle => '放弃本次食物试吃？';

  @override
  String get homeDiscardTrialMessage => '所有进度将被丢弃且不会写入历史记录，食物状态保持不变。';

  @override
  String get homeKeepGoing => '继续试吃';

  @override
  String get homeDiscardTrialError => '无法放弃本次试吃，请重试。';

  @override
  String get homeMarkSuccessful => '标记为顺利通过';

  @override
  String homeEndTrialConfirmTitle(String label) {
    return '确认$label？';
  }

  @override
  String get homeEndTrialSuccessfulMessage => '这将结束本次试吃，并在食物库中将该食物标记为顺利通过。';

  @override
  String get homeEndTrialNeedsReviewMessage => '这将结束本次试吃，并在食物库中将该食物标记为需要留意。';

  @override
  String get homeUpdateTrialError => '无法更新本次试吃，请重试。';

  @override
  String get homeStageCheckInsTitle => '本阶段记录';

  @override
  String homeLoggedCount(int count) {
    return '已记录 $count 条';
  }

  @override
  String get homeNoStageCheckInsYet => '本阶段暂无记录。';

  @override
  String get homeCurrentFoodTrialLabel => '当前食物试吃';

  @override
  String get homeCompleteBadge => '已完成';

  @override
  String homeStageProgressBadge(int current, int total) {
    return '第 $current / $total 阶段';
  }

  @override
  String homeAllStagesCompleteSemantics(int total) {
    return '全部 $total 个阶段已完成';
  }

  @override
  String homeStageProgressSemantics(int current, int total, String stageLabel) {
    return '第 $current / $total 阶段：$stageLabel';
  }

  @override
  String get homeStageTimerHeader => '阶段观察计时';

  @override
  String get homeTimerRemaining => '剩余';

  @override
  String homeTimeRemainingSemantics(String duration) {
    return '剩余时间 $duration';
  }

  @override
  String get homeTimerInProgress => '进行中…';

  @override
  String get homeProceedToNextStage => '进入下一阶段';

  @override
  String get homeFinishTrial => '完成食物试吃';

  @override
  String get homeProceedWithCaution => '谨慎继续';

  @override
  String get homeFeltBadCautionWarning => '您在本阶段记录了“感觉不适”，建议先查看笔记再决定是否继续。';

  @override
  String get homeLogCheckInCta => '添加健康记录';

  @override
  String get homeTrialCompleteTitle => '食物试吃已完成';

  @override
  String get homeTrialCompleteQuestion => '这种食物整体感觉如何？';

  @override
  String get homeSavingOutcomeSemantics => '正在保存试吃结果';

  @override
  String get dayProgressCompleteTitle => '5天观察期已完成';

  @override
  String dayProgressTitle(int current, int total) {
    return '第 $current / $total 天';
  }

  @override
  String get dayProgressAllObserved => '已完成 5 天观察';

  @override
  String dayProgressRemaining(int count) {
    return '剩余 $count 天';
  }

  @override
  String get dayProgressCompleteSemantics => '5 天观察期已全部完成';

  @override
  String dayProgressSemantics(int current, int total) {
    return '观察期第 $current 天，共 $total 天';
  }

  @override
  String get foodVaultTitle => '食物库';

  @override
  String get foodVaultFilterAll => '全部食物';

  @override
  String get foodVaultManageCategoriesTooltip => '管理分类';

  @override
  String get foodVaultSearchHint => '搜索食物或分类';

  @override
  String get foodVaultAddFoodTooltip => '添加食物';

  @override
  String get foodVaultNoSearchTitle => '未找到食物';

  @override
  String foodVaultNoSearchAllBody(String query) {
    return '食物库中没有名称或分类匹配“$query”的内容。';
  }

  @override
  String foodVaultNoSearchFilterBody(String filter, String query) {
    return '“$filter”中没有名称或分类匹配“$query”的内容。';
  }

  @override
  String get foodVaultEmptyAllTitle => '还没有食物';

  @override
  String get foodVaultEmptyAllBody => '先添加一种食物，开始记录重新引入过程。';

  @override
  String get foodVaultEmptyUntestedTitle => '暂无未测试的食物';

  @override
  String get foodVaultEmptyUntestedBody => '新添加的食物会默认放在这里等待测试。';

  @override
  String get foodVaultEmptySuccessfulTitle => '暂无顺利通过的食物';

  @override
  String get foodVaultEmptySuccessfulBody => '顺利完成全部试吃阶段的食物会显示在这里。';

  @override
  String get foodVaultEmptyReviewTitle => '暂无需要留意的食物';

  @override
  String get foodVaultEmptyReviewBody => '中途结束或需要留意的试吃食物会显示在这里。';

  @override
  String get foodDeleteActiveTrialBlocked => '该食物正在试吃中，请先结束或放弃当前试吃。';

  @override
  String foodDeleteError(String name) {
    return '无法删除“$name”，请重试。';
  }

  @override
  String foodDeleteConfirmTitle(String name) {
    return '删除“$name”？';
  }

  @override
  String get foodDeleteConfirmMessage => '将从食物库中移除，但会保留历史试吃记录。';

  @override
  String foodBulkDeleteConfirmTitle(int count) {
    return '删除所选 $count 种食物？';
  }

  @override
  String foodBulkDeleteConfirmMessage(int count) {
    return '将所选 $count 种食物从食物库中移除，历史试吃记录仍会保留。';
  }

  @override
  String foodBulkDeleteSkipped(int count) {
    return '有 $count 种食物正在试吃中，请先结束或放弃对应试吃。';
  }

  @override
  String get foodBulkDeleteError => '无法删除所选食物，请重试。';

  @override
  String foodMoreOptionsTooltip(String name) {
    return '$name 的更多选项';
  }

  @override
  String get foodDetailTitle => '食物详情';

  @override
  String get foodDetailEditTooltip => '编辑食物';

  @override
  String get foodDetailDeleteTooltip => '删除食物';

  @override
  String get foodDetailDeleteBlockedTooltip => '请先结束或放弃当前试吃';

  @override
  String get foodDetailMissing => '该食物已不存在。';

  @override
  String get foodDetailDeleteError => '无法删除该食物，请重试。';

  @override
  String get foodDetailStartingTrialSemantics => '正在开始试吃';

  @override
  String get foodDetailTrialOngoing => '正在试吃中…';

  @override
  String get foodDetailFinishCurrentFirst => '请先完成当前的食物试吃';

  @override
  String get foodDetailHistoryTitle => '试吃历史';

  @override
  String get foodDetailViewFullHistory => '查看完整记录';

  @override
  String get foodDetailLoadingHistorySemantics => '正在加载试吃历史';

  @override
  String get foodDetailHistoryLoadError => '无法加载试吃历史。';

  @override
  String get foodDetailNoPastTrialsTitle => '暂无历史试吃';

  @override
  String get foodDetailNoPastTrialsBody => '完成该食物的试吃后，记录会显示在这里。';

  @override
  String get foodDetailDeleteTrialAction => '删除试吃记录';

  @override
  String get categoriesTitle => '管理分类';

  @override
  String get categoriesNewCta => '新建分类';

  @override
  String get categoriesEmptyTitle => '还没有分类';

  @override
  String get categoriesEmptyBody => '您的分类会显示在这里。';

  @override
  String get categoriesSearchHint => '搜索分类';

  @override
  String get categoriesNoSearchTitle => '未找到分类';

  @override
  String categoriesNoSearchBody(String query) {
    return '没有匹配“$query”的分类。';
  }

  @override
  String categoryDeleteConfirmTitle(String name) {
    return '删除“$name”？';
  }

  @override
  String get categoryDeleteConfirmMessage => '此操作无法撤销。';

  @override
  String get categoryDeleteInUse => '该分类下仍有食物，请先移动或删除这些食物。';

  @override
  String categoryDeleteError(String name) {
    return '无法删除“$name”，请重试。';
  }

  @override
  String categoryBulkDeleteConfirmTitle(int count) {
    return '删除所选 $count 个分类？';
  }

  @override
  String categoryBulkDeleteSkipped(int count) {
    return '有 $count 个分类下仍有食物，请先移动或删除对应食物。';
  }

  @override
  String get categoryBulkDeleteError => '无法删除所选分类，请重试。';

  @override
  String get addCategoryRenameTitle => '重命名分类';

  @override
  String get addCategoryDiscardHint => '点击取消以放弃此分类。';

  @override
  String get addCategoryNameLabel => '分类名称';

  @override
  String get addCategoryNameHint => '例如：茄科蔬菜';

  @override
  String get addCategoryValidationEmpty => '请输入分类名称。';

  @override
  String addCategoryValidationDuplicate(String name) {
    return '名为“$name”的分类已存在。';
  }

  @override
  String addCategorySaveError(String name) {
    return '无法保存“$name”，请重试。';
  }

  @override
  String get addFoodTitle => '添加食物';

  @override
  String get addFoodEditTitle => '编辑食物';

  @override
  String get addFoodDiscardHint => '点击取消以放弃此食物。';

  @override
  String get addFoodNameLabel => '食物名称';

  @override
  String get addFoodNameHint => '例如：白米饭';

  @override
  String get addFoodCategoryLabel => '分类';

  @override
  String get addFoodCategoriesLoadError => '无法加载分类。';

  @override
  String get addFoodCategoryRequired => '请选择一个分类，或点击“新建分类”添加。';

  @override
  String get addFoodValidationEmpty => '请输入食物名称。';

  @override
  String addFoodValidationDuplicate(String name) {
    return '名为“$name”的食物已存在。';
  }

  @override
  String addFoodSaveError(String name) {
    return '无法保存“$name”，请重试。';
  }

  @override
  String addFoodSearchCategoriesCount(int count) {
    return '搜索 $count 个分类';
  }

  @override
  String addFoodNoCategoriesMatch(String query) {
    return '没有匹配“$query”的分类。';
  }

  @override
  String get startTrialEmptyVaultBody => '开始试吃前，请先在食物库中添加一种食物。';

  @override
  String get startTrialGoToVault => '前往食物库';

  @override
  String startTrialNoMatchCategory(String query) {
    return '所选分类中没有匹配“$query”的食物。';
  }

  @override
  String get startTrialNoFoodsInCategory => '所选分类中暂无食物。';

  @override
  String get couldntStartTrial => '无法开始本次试吃，请重试。';

  @override
  String get pastTrialDialogTitle => '该食物的历史试吃';

  @override
  String get pastTrialStartNew => '开始新试吃';

  @override
  String pastTrialSummarySuccessful(String foodName) {
    return '您此前顺利完成了 $foodName 的试吃，未记录不适。';
  }

  @override
  String pastTrialSummaryWithTag(String foodName, String tag) {
    return '您此前结束了 $foodName 的试吃，最常见的身体感受是“$tag”。';
  }

  @override
  String pastTrialSummaryNeedsLook(String foodName) {
    return '您此前结束了 $foodName 的试吃，当时标记为需要进一步留意。';
  }

  @override
  String get checkInTitle => '健康记录';

  @override
  String checkInStagePrompt(int stageNumber, String stageLabel) {
    return '记录您在第 $stageNumber 阶段（$stageLabel）的当前感受。';
  }

  @override
  String get checkInHowFeeling => '您现在感觉如何？';

  @override
  String get checkInObservationsHeader => '身体感受（可选）';

  @override
  String get checkInIntensityHeader => '强度（可选）';

  @override
  String get checkInTimeHeader => '进食后时间（可选）';

  @override
  String get checkInNotesHeader => '个人笔记';

  @override
  String get checkInNotesLabel => '个人笔记（可选）';

  @override
  String get checkInNotesHint => '记下任何具体细节或背景…';

  @override
  String checkInMoreTags(int count) {
    return '更多 $count 项';
  }

  @override
  String get checkInShowLess => '收起';

  @override
  String get checkInSaveCta => '保存记录';

  @override
  String get checkInEndTrialSwitch => '结束本次试吃并标记为需要留意';

  @override
  String get checkInDiscardTitle => '放弃本次记录？';

  @override
  String get checkInDiscardMessage => '您的笔记和身体感受将不会被保存。';

  @override
  String get checkInDiscardConfirm => '放弃';

  @override
  String get checkInKeepEditing => '继续编辑';

  @override
  String get checkInSaveError => '无法保存记录，请重试。';

  @override
  String get checkInEndTrialError => '无法结束试吃，请重试。';

  @override
  String get checkInEmergencyGuidance => '如果出现呼吸困难、面部或喉咙肿胀，或感觉快要晕倒，请立即寻求急救帮助。';

  @override
  String get checkInSaveAndEndTrialCta => '保存并结束试吃';

  @override
  String get checkInEndTrialConfirmTitle => '结束本次试吃？';

  @override
  String get checkInEndTrialConfirmMessage => '这将保存您的记录，结束当前试吃，并将此食物标记为需要留意。';

  @override
  String get intensitySemanticsUnset => '强度，可选';

  @override
  String intensitySemanticsSet(String label) {
    return '强度，可选，当前为$label';
  }

  @override
  String intensityPillSemantics(String label, int level) {
    return '$label，强度 $level / 5';
  }

  @override
  String get timeAfterSemanticsUnset => '进食后时间，可选';

  @override
  String timeAfterSemanticsSet(String label) {
    return '进食后时间，可选，当前为 $label';
  }

  @override
  String checkInIntensityBadge(int level) {
    return '强度 $level/5';
  }

  @override
  String get currentStageCheckInsTitle => '本阶段记录';

  @override
  String get currentStageCheckInsEmptyTitle => '本阶段暂无记录';

  @override
  String get currentStageCheckInsEmptyBody => '本阶段的记录会显示在这里。';

  @override
  String timelineSheetTitle(String foodName) {
    return '$foodName：记录时间轴';
  }

  @override
  String get timelineLoadError => '无法加载记录历史。';

  @override
  String get timelineEmptyTitle => '暂无记录';

  @override
  String get timelineEmptyBody => '该食物的健康记录会显示在这里。';

  @override
  String timelineCurrentTrialTitle(String date) {
    return '当前试吃（$date 开始）';
  }

  @override
  String get timelineCurrentTrialEmpty => '本次试吃暂无记录。';

  @override
  String timelinePreviousTrialTitle(String startDate, String endDate) {
    return '过往试吃（$startDate – $endDate）';
  }

  @override
  String get timelinePreviousTrialEmpty => '本次试吃期间未添加记录。';

  @override
  String get checkInEditAction => '编辑记录';

  @override
  String get checkInDeleteAction => '删除记录';

  @override
  String get checkInDeleteConfirmTitle => '删除这条记录？';

  @override
  String get checkInDeleteError => '无法删除这条记录，请重试。';

  @override
  String get editCheckInTitle => '编辑记录';

  @override
  String get editCheckInDiscardHint => '点击取消以放弃更改。';

  @override
  String get editCheckInObservationsLabel => '身体感受';

  @override
  String get editCheckInIntensityLabel => '强度';

  @override
  String get editCheckInTimeLabel => '进食后时间';

  @override
  String get editCheckInSaveError => '无法保存这条记录，请重试。';

  @override
  String get trialHistoryDetailDeletedFood => '已从食物库删除，历史记录已保留';

  @override
  String get trialHistoryDetailLoadError => '无法加载此次试吃的历史。';

  @override
  String get trialHistoryDetailUnavailable => '此次试吃记录已不存在。';

  @override
  String get trialHistoryDetailEmpty => '暂无记录';

  @override
  String get historyEmptyTitle => '暂无已完成的试吃';

  @override
  String get historyEmptyBody => '完成的试吃及其结果会显示在这里。';

  @override
  String get historyFoodDeletedKept => '食物已删除，历史已保留';

  @override
  String get historyDeleteTrialConfirmTitle => '删除这次试吃记录？';

  @override
  String historyDeleteTrialConfirmMessage(String foodName) {
    return '将删除 $foodName 的本次试吃及相关记录，且无法撤销。';
  }

  @override
  String get historyDeleteTrialError => '无法删除本次试吃记录，请重试。';

  @override
  String historyBulkDeleteConfirmTitle(int count) {
    return '删除所选 $count 条试吃记录？';
  }

  @override
  String historyBulkDeleteConfirmMessage(int count) {
    return '将删除所选 $count 条试吃及其健康记录，此操作无法撤销。';
  }

  @override
  String get historyBulkDeleteError => '无法删除所选试吃记录，请重试。';

  @override
  String historyTodayAt(String time) {
    return '今天 $time';
  }

  @override
  String historyYesterdayAt(String time) {
    return '昨天 $time';
  }

  @override
  String historyDaysAgo(int days) {
    return '$days 天前';
  }

  @override
  String historyCheckInCountTooltip(int count) {
    return '$count 条记录';
  }

  @override
  String get statisticsTitle => '统计';

  @override
  String get statisticsEmptyTitle => '暂无统计数据';

  @override
  String get statisticsEmptyBody => '完成一次食物试吃后即可在此查看结果。';

  @override
  String get statisticsTimeRangeSemantics => '时间范围筛选';

  @override
  String get statisticsNoTrialsInRangeTitle => '该时段内暂无试吃';

  @override
  String get statisticsNoTrialsInRangeBody => '所选时间内没有已完成的试吃，试试更长的时间范围。';

  @override
  String get statisticsShowAllTime => '显示全部时间';

  @override
  String get statisticsShowingAllTime => '已显示全部时间';

  @override
  String get statisticsKpiTotalTrials => '试吃总数';

  @override
  String get statisticsKpiSuccessRate => '通过率';

  @override
  String get statisticsKpiCheckInsLogged => '记录总数';

  @override
  String get statisticsKpiAvgCheckIns => '平均记录数 / 次';

  @override
  String get statisticsOutcomeDistributionTitle => '结果分布';

  @override
  String statisticsOutcomeDistributionSemantics(int total, String summary) {
    return '共 $total 次试吃的结果分布：$summary。';
  }

  @override
  String get statisticsIntensityTitle => '各结果平均强度';

  @override
  String get statisticsIntensitySubtitle => '1–5 强度评分平均值';

  @override
  String statisticsRatedCheckInsCount(int count) {
    return '$count 条带评分记录';
  }

  @override
  String get statisticsNoRatingsLogged => '暂无强度评分';

  @override
  String statisticsIntensityRowSemantics(
    String label,
    String average,
    String sampleNote,
  ) {
    return '$label，平均强度 $average（满分 5），基于 $sampleNote';
  }

  @override
  String get statisticsTopObservationsTitle => '常见身体感受';

  @override
  String get statisticsTopObservationsSubtitle => '来自“需要留意”的试吃';

  @override
  String get statisticsTopObservationsEmpty => '来自“需要留意”试吃的身体感受会显示在这里。';

  @override
  String statisticsObservationLoggedSemantics(String tag, int count) {
    return '$tag，记录了 $count 次';
  }

  @override
  String get statisticsReactionTimingTitle => '反应时间';

  @override
  String get statisticsReactionTimingSubtitle => '进食后出现时间（需要留意的试吃）';

  @override
  String get statisticsReactionTimingEmpty => '记录进食后出现感受的时间，即可在此查看分布。';

  @override
  String statisticsReactionTimingSemantics(String summary) {
    return '已记录反应的时间分布：$summary。';
  }

  @override
  String statisticsReactionTimingEntrySemantics(String label, int percent) {
    return '$label：$percent%';
  }

  @override
  String get statisticsCategoryPerfTitle => '分类表现';

  @override
  String get statisticsCategoryPerfEmpty => '在几个不同分类中完成试吃后即可在此对比。';

  @override
  String statisticsCategoryPerfSemantics(
    String categoryName,
    int percent,
    int successful,
    int total,
  ) {
    return '$categoryName，通过率 $percent%，$total 次中有 $successful 次顺利通过';
  }

  @override
  String get onboardingTagline => '分阶段安心重新引入食物，一次一种。';

  @override
  String get onboardingReconsentTitle => '我们更新了条款';

  @override
  String get onboardingReconsentTagline => '请查阅并重新确认服务条款与隐私政策以继续使用。';

  @override
  String get onboardingTrustPrivate => '默认本地私密';

  @override
  String get onboardingTrustNotMedical => '非医疗建议';

  @override
  String get onboardingAgreementHint => '请先同意条款以继续。';

  @override
  String get onboardingAgeGateLabel => '出生年月';

  @override
  String onboardingAgeGateValue(String label, String month, int year) {
    return '$label：$year年$month';
  }

  @override
  String get onboardingAgeGateHint => '不会保存，仅用于年龄确认。';

  @override
  String get onboardingAgeGateUnderageBody =>
      'Reintro Log 面向 16 岁及以上用户，请在满足年龄要求后再使用。';

  @override
  String get onboardingBirthMonthSemantics => '出生月份';

  @override
  String get onboardingBirthYearSemantics => '出生年份';

  @override
  String onboardingBirthYearRangeError(int minYear, int maxYear) {
    return '请输入 $minYear 至 $maxYear 之间的年份。';
  }

  @override
  String get onboardingAgreeCheckboxSemantics => '同意服务条款和隐私政策';

  @override
  String get onboardingGetStartedCta => '开始使用';

  @override
  String get onboardingGettingStartedSemantics => '正在进入';

  @override
  String get onboardingConsentSaveError => '无法保存您的同意记录，请重试。';

  @override
  String consentAgreementTemplate(String terms, String privacy) {
    return '我已阅读并同意$terms和$privacy。';
  }

  @override
  String get tourTitle => 'Reintro Log 使用方式';

  @override
  String get tourSampleBadge => '示例';

  @override
  String get tourSampleFoodName => '燕麦';

  @override
  String get tourNextCheckInIn => '距下次记录';

  @override
  String get tourPreviewSemantics => '进行中试吃示例：食物名称、四个阶段中的进度以及下次记录倒计时';

  @override
  String get tourFeatureGuidedTrialsTitle => '分阶段引导试吃';

  @override
  String get tourFeatureGuidedTrialsBody => '每次引入一种食物，循序渐进递增份量，并通过计时器提醒您记录感受。';

  @override
  String get tourFeatureCheckInsTitle => '健康记录';

  @override
  String get tourFeatureCheckInsBody => '几秒钟即可记下状态：心情、身体感受、强度与时间，全部可选填。';

  @override
  String get tourFeaturePatternsTitle => '查看试吃结果';

  @override
  String get tourFeaturePatternsBody => '统计图表将已完成的试吃转化为清晰的通过结果与平均强度。';

  @override
  String get tourReplayConsentNote => '您已同意服务条款和隐私政策。';

  @override
  String tourReplayConsentNoteDated(String date) {
    return '您已于 $date 同意服务条款和隐私政策。';
  }

  @override
  String get starterKitTitle => '建立您的食物库';

  @override
  String get starterKitBody => '点击几种常见食物加入食物库，之后可随时修改。';

  @override
  String get starterKitSectionLabel => '常见首试食物';

  @override
  String get starterKitSectionHint => '点击添加';

  @override
  String get starterKitAddOwnCta => '手动添加';

  @override
  String starterKitContinueCta(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已添加 $count 种，继续',
      zero: '继续',
    );
    return '$_temp0';
  }

  @override
  String starterKitCountLabel(int count) {
    return '已向食物库添加 $count 种食物';
  }

  @override
  String starterKitProgressLabel(int added, int total) {
    return '已添加 $added / $total';
  }

  @override
  String starterKitAddedSnack(String foodName) {
    return '已将 $foodName 添加到食物库。';
  }

  @override
  String get starterKitUndo => '撤销';

  @override
  String starterKitUndoError(String foodName) {
    return '无法撤销添加“$foodName”。';
  }

  @override
  String starterKitAddError(String foodName) {
    return '无法添加“$foodName”，请重试。';
  }

  @override
  String get starterKitFinishError => '无法完成设置，请重试。';

  @override
  String get starterKitFinishingSemantics => '正在完成设置';

  @override
  String get starterCatDairy => '乳制品';

  @override
  String get starterCatGluten => '麸质';

  @override
  String get starterCatEggs => '蛋类';

  @override
  String get starterCatNuts => '坚果';

  @override
  String get starterCatSoy => '大豆';

  @override
  String get starterCatNightshades => '茄科';

  @override
  String get starterCatLegumes => '豆类';

  @override
  String get starterFoodMilk => '牛奶';

  @override
  String get starterFoodCheese => '奶酪';

  @override
  String get starterFoodPasta => '意面';

  @override
  String get starterFoodEggs => '鸡蛋';

  @override
  String get starterFoodPeanuts => '花生';

  @override
  String get starterFoodAlmonds => '杏仁';

  @override
  String get starterFoodTofu => '豆腐';

  @override
  String get starterFoodTomatoes => '番茄';

  @override
  String get starterFoodChickpeas => '鹰嘴豆';

  @override
  String get firstTrialTitle => '开始第一次试吃';

  @override
  String get firstTrialBody => '选择下方一种食物，开启您的首次引导式重新引入。';

  @override
  String get firstTrialSkipCta => '稍后再开始';

  @override
  String get firstTrialEmptyFallback => '暂时没有可选食物。您随时可以从首页开始试吃。';

  @override
  String get aboutVersionUnavailable => '版本不可用';

  @override
  String aboutVersionLabel(String version) {
    return '版本 $version';
  }

  @override
  String get aboutWhatItDoesTitle => '应用简介';

  @override
  String get aboutWhatItDoesBody =>
      'Reintro Log 帮助您在排除饮食后逐步重新引入食物：按阶段尝试份量、记录身体感受，找出适合自己的食物。';

  @override
  String get aboutMissionTitle => '数据如何保存在本地';

  @override
  String get aboutMissionBody =>
      'Reintro Log 将您的食物列表、阶段计时器和打卡记录存储在您的设备上，无需账号，也不使用云同步。';

  @override
  String get aboutNotCertifiedTitle => '非认证医疗器械';

  @override
  String get aboutUncertifiedNotice =>
      '本应用未经 FDA、任何卫生部门或其他监管机构认证、许可或批准，仅作个人日志工具使用。详情请参阅服务条款。';

  @override
  String get aboutWellnessDisclaimer =>
      'Reintro Log 是一款个人饮食日志，旨在帮助您整理和记录进食体验。它并非评估工具，也不提供专业指导。在做出重大饮食或生活方式调整前，请务必咨询合格的专业人士。';

  @override
  String get aboutLegalSectionLabel => '法律信息';

  @override
  String get aboutTermsNavTitle => '服务条款';

  @override
  String get aboutPrivacyNavTitle => '隐私政策';

  @override
  String get aboutSendFeedback => '发送反馈';

  @override
  String get aboutFeedbackFallbackBody => '欢迎随时联系我们：';

  @override
  String get aboutCopyEmailTooltip => '复制邮箱';

  @override
  String get aboutEmailCopiedTooltip => '已复制邮箱';

  @override
  String get devModeWarningTitle => '开启开发者模式？';

  @override
  String get devModeWarningBody =>
      '开发者模式会将阶段计时缩短至几秒，跳过观察反应所需的等待时间。请仅用于测试，切勿在真实试吃期间使用。';

  @override
  String get devModeWarningConfirm => '仍然开启';

  @override
  String get devModeEnabled => '已开启开发者模式。';

  @override
  String get devModeDisabled => '已关闭开发者模式。';

  @override
  String get devModeUpdateError => '无法更新开发者模式，请重试。';

  @override
  String devModeTapHint(int remaining) {
    return '再点击 $remaining 次即可切换开发者模式。';
  }

  @override
  String legalLastUpdated(String date) {
    return '最后更新：$date';
  }

  @override
  String get legalCopyTextTooltip => '复制文本';

  @override
  String get legalEmailSupportTooltip => '发送邮件联系支持';

  @override
  String get notifPrimerTitle => '阶段结束时提醒您';

  @override
  String get notifPrimerBody => '接收阶段进度通知和每日记录提醒，您随时可以在设置中更改。';

  @override
  String get notifPrimerEnableCta => '开启通知';

  @override
  String get notifPrimerNotNowCta => '暂不开启';

  @override
  String get notifChannelStageName => '阶段计时完成';

  @override
  String get notifChannelStageDesc => '食物试吃阶段计时结束时发送通知';

  @override
  String get notifChannelDailyName => '每日记录提醒';

  @override
  String get notifChannelDailyDesc => '在 5 天观察期内提醒您记录当天感受';

  @override
  String get notifStageCompleteTitle => '阶段已完成';

  @override
  String get notifStageCompleteBodyFallback => '阶段计时已结束。现在可以进行简短记录。';

  @override
  String notifStageCompleteBody(String stagePrompt) {
    return '阶段计时已结束（$stagePrompt）。现在可以进行简短记录。';
  }

  @override
  String get notifDailyReminderTitle => '该做今日记录啦';

  @override
  String get notifDailyReminderBody => '花一点时间记下您今天的感受吧。';

  @override
  String get exportShareSubject => 'Reintro Log 导出';

  @override
  String get csvColFood => '食物';

  @override
  String get csvColCategory => '分类';

  @override
  String get csvColTrialOutcome => '试吃结果';

  @override
  String get csvColTrialStarted => '试吃开始';

  @override
  String get csvColTrialEnded => '试吃结束';

  @override
  String get csvColCheckInDate => '记录日期';

  @override
  String get csvColStage => '阶段';

  @override
  String get csvColMood => '状态';

  @override
  String get csvColObservationTags => '身体感受标签';

  @override
  String get csvColNotes => '笔记';

  @override
  String get csvColIntensity => '强度 (1-5)';

  @override
  String get csvColTimeAfterEating => '进食后时间';

  @override
  String get importErrTooLarge => '该文件体积过大，不是有效的 Reintro Log 备份。';

  @override
  String get importErrUnreadable => '无法将该文件读取为 Reintro Log 备份。';

  @override
  String get importErrReadFile => '无法读取所选文件。';

  @override
  String get importErrNotExport => '该文件不是 Reintro Log 导出文件。';

  @override
  String get importErrNewerVersion => '此备份由更新版本的应用创建，请更新应用后重试。';

  @override
  String get importErrBadData => '此备份包含应用无法识别的数据。';

  @override
  String importErrMissingCategory(String detail) {
    return '此备份中的食物“$detail”引用了文件中不存在的分类。';
  }

  @override
  String get importErrInvalidFormat => '此备份文件格式无效。';

  @override
  String commonDateRange(String startDate, String endDate) {
    return '$startDate – $endDate';
  }

  @override
  String languageOptionWithSubtitleSemantics(String title, String subtitle) {
    return '$title，$subtitle';
  }

  @override
  String homeStageCheckInSummary(String mood, String when) {
    return '$mood，$when';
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
    return '$label：$value';
  }

  @override
  String statisticsOutcomeSliceSemantics(String label, String count) {
    return '$label：$count';
  }

  @override
  String statisticsLegendEntry(String label, String value) {
    return '$label（$value）';
  }

  @override
  String statisticsIntensityEmptyRowSemantics(String label, String note) {
    return '$label，$note';
  }

  @override
  String get aboutFeedbackEmailSubject => 'Reintro Log - 意见反馈 / 问题报告';

  @override
  String get aboutFeedbackVersionUnknown => '未知';

  @override
  String aboutFeedbackEmailBody(String version, String os) {
    return '应用版本：$version\n设备系统：$os\n\n请在此描述您遇到的问题（请勿包含您希望保密的个人健康信息）：\n';
  }

  @override
  String get commonListSeparator => '、';

  @override
  String statisticsCategoryPerfRatio(String successful, String total) {
    return '（$successful/$total）';
  }

  @override
  String notesCharacterCounterSemantics(String current, String max) {
    return '已输入 $current/$max 个字符';
  }

  @override
  String get aboutLicensesNavTitle => '开源许可';

  @override
  String get licensesLoadError => '无法加载开源许可。';

  @override
  String get licensesOtherGroup => '其他';

  @override
  String get termsS1Heading => '1. 同意条款';

  @override
  String termsS1Body(String appName, String publisher) {
    return '下载或使用 $appName（以下简称“本应用”），即表示您同意本服务条款。如您不同意，请勿使用本应用。本应用由 $publisher（“我们”）发布。\n\n您必须年满 16 周岁方可使用本应用。在初始设置时，本应用会询问您的出生年份和月份；若显示您未满 16 周岁，将无法继续。由于本应用从不询问您的具体出生日期，此项检查采取保守方式：仅在您年满 16 周岁的生日月份完全结束后方可通过。该检查属用户自行声明，继续使用即表示您确认自己已年满 16 周岁。本应用不会保存您输入的内容，仅记录是否已通过检查。';
  }

  @override
  String get termsS2Heading => '2. 非医疗器械（仅供参考）';

  @override
  String termsS2Body(String appName) {
    return '$appName 仅用于个人记录保存，帮助您在食物重新引入阶段追踪食物并记录自身感受。\n\n本应用不提供医疗建议、诊断或治疗，也不会治疗、治愈或监测任何健康状况。$appName 未经 FDA、任何卫生部或其他监管机构审查或批准，亦非医疗器械。\n\n在改变饮食之前（尤其是如果您有已知的过敏或不耐受情况），请务必咨询合资格的医疗保健专业人员。如果发生医疗紧急情况或过敏反应，请立即停止使用本应用并寻求医疗救助。请勿在紧急健康情况下依赖本应用。';
  }

  @override
  String get termsS3Heading => '3. 不保证准确性';

  @override
  String get termsS3Body =>
      '本应用未经过任何临床或饮食委员会的评估。我们不保证本应用或其教育内容完全准确、完整或适合您的具体情况。请结合您自身的判断及医疗保健专业人员的建议。';

  @override
  String get termsS4Heading => '4. 您的责任';

  @override
  String get termsS4Body =>
      '您须对以下事项负责：(a) 您在应用内输入信息的准确性；(b) 您自身的饮食及生活方式决定；以及 (c) 妥善保护您的手机以及任何导出或分享的文件，因为您的数据存储在设备本地。您也同意不向他人将本应用虚假表述为经过认证的医疗工具。';

  @override
  String get termsS5Heading => '5. 免责声明';

  @override
  String get termsS5Body =>
      '在法律允许的范围内，本应用按“现状”和“可用”基础提供，不附带任何明示或暗示的保证。我们不承诺本应用无错误、不中断、绝对安全，或缺陷会被修复。本条款中的任何内容均不会剥夺您在强制性消费者保护法下享有的权利。';

  @override
  String get termsS6Heading => '6. 责任限制';

  @override
  String get termsS6Body =>
      '在法律允许的最大范围内，我们不对因您使用本应用而产生的间接、附带或后果性损害、数据或利润损失，或您基于本应用作出的饮食或健康决定承担责任。我们的总责任不超过以下两项中的较高者：(A) 您在过去 12 个月内为本应用支付的金额，或 (B) 10 美元（\$10 USD）。\n\n本条款中的任何内容均不排除或限制依法不得排除或限制的责任，包括因过失导致的死亡或人身伤害责任、欺诈责任，或您在强制性消费者保护法下享有的任何权利。某些地区不允许某些排除条款，因此这些限制仅在您当地法律允许的范围内适用。';

  @override
  String get termsS7Heading => '7. 您自己的饮食决定';

  @override
  String get termsS7Body =>
      '重新引入食物可能伴随风险，包括可能出现过敏反应。本应用仅是一个记录工具：内置的阶段份量与计时器只是通用记录模板，并非个性化的饮食或医疗指令，您关于饮食的一切决定均由您自己作出。请与合资格的医疗保健专业人员讨论相关事宜。本节不限制您依法不可放弃的任何权利。';

  @override
  String get termsS8Heading => '8. 应用与条款的更新';

  @override
  String get termsS8Body =>
      '本应用可能随时更新、更改或停止提供。本条款亦可能变更，顶部日期显示最近一次更新。如果我们作出重大变更，本应用会要求您在继续使用前查看并接受新条款。';

  @override
  String get termsS9Heading => '9. 停止使用';

  @override
  String get termsS9Body =>
      '您可以随时停止使用本应用。删除本应用会移除其存储在您手机上的数据。本应用的数据不包含在设备备份中，因此无法从设备备份中恢复（请参阅隐私政策）。您导出、保存或分享的文件在删除本应用或数据时不会被删除，由您自行管理。即使本应用日后停止服务，也不会影响已保存在您设备上的数据。';

  @override
  String get termsS10Heading => '10. 适用法律';

  @override
  String get termsS10Body =>
      '本条款受马来西亚法律管辖，但您所在国家/地区的强制性消费者保护法律优先适用并赋予您额外权利的情况除外。\n\n本条款及隐私政策的译文仅为方便阅读而提供。若译文与英文版本不一致，以英文版本为准，但您居住地法律另有规定的除外。';

  @override
  String get termsS11Heading => '11. 联系方式';

  @override
  String termsS11Body(String contactEmail) {
    return '如果您对本条款有任何疑问，请通过 $contactEmail 联系我们。';
  }

  @override
  String get privacyS1Heading => '1. 简而言之';

  @override
  String privacyS1Body(String appName, String contactEmail, String publisher) {
    return '$appName 由 $publisher（“我们”）发布；您可以通过 $contactEmail 联系我们。\n\n截至本版本，$appName 不使用后端服务器，也无需创建账号，且本应用本身不访问互联网。您输入的一切内容均存储在您的设备本地。本政策说明您的数据当前存放于何处以及您如何控制它们。如果未来版本发生变更（例如新增联网功能），我们会先更新本政策，并请您在继续使用前重新查看。';
  }

  @override
  String get privacyS2Heading => '2. 您输入的数据';

  @override
  String get privacyS2Body =>
      '本应用会保存您添加的食物、打卡记录、备注和设置（包括您接受这些文件的记录及时间）。有关您感受的打卡记录和备注可能涉及健康信息，请将其视为敏感数据。本应用不会请求或使用您的位置、姓名或联系方式，也不会从其他来源获取健康档案。本应用内不含任何分析、广告或追踪工具，也不会通过互联网发送您的记录。除非您主动通过电子邮件发送或分享给我们，否则我们绝不会收到您的任何记录。';

  @override
  String get privacyS3Heading => '3. 一切留在本地';

  @override
  String get privacyS3Body =>
      '在本版本中，您输入的所有内容均保存在设备上的本地数据库中。没有后端服务器，本应用也不会自动将您的数据同步至云端或任何第三方。\n\n提醒功能由您手机的操作系统在本地处理，不涉及任何推送通知服务器，您的打卡提醒直接在您的设备上生成。\n\n您的手机、操作系统以及下载本应用的应用商店均独立于本应用运行。例如，如果您在设备上开启了崩溃或使用情况分析功能，平台提供商（如 Google 或 Apple）可能会依据其自身的隐私政策接收崩溃信息。本应用不会自行发送此类信息，我们也无法控制。';

  @override
  String get privacyS4Heading => '4. 迁移您的数据';

  @override
  String get privacyS4Body =>
      '本应用自身允许数据离开手机的方式仅为：导出或分享备份或电子表格文件（在“设置”的“数据与备份”部分，仅在您按下按钮时发生），以及您选择发送给我们的任何电子邮件（见第 5 节）。导入备份只会读取您选择的文件，不会上传任何内容。\n\n导出文件可能包含您记录的敏感信息（例如身体反应和感受），因此请慎重考虑保存或分享的位置。一旦您创建了文件，您须对文件的保存与分享位置承担全部责任。\n\n为了分享文件，本应用会先在自身的私有存储空间中写入一个临时副本。本应用会在启动时、生成新副本前以及您使用“删除所有数据”时删除旧的临时副本。您已保存到设备或发送到其他应用的文件不受本应用控制，“删除所有数据”不会将其移除。';

  @override
  String get privacyS5Heading => '5. 联系支持团队';

  @override
  String privacyS5Body(String contactEmail) {
    return '如果您发送电子邮件至 $contactEmail（例如使用“发送反馈”按钮），我们会收到您的电子邮件地址及您在邮件中选择包含的内容。为协助排查问题，本应用会在草稿中预填您的操作系统名称和应用版本，您可以在发送前将其删除。请勿在邮件中包含您希望保密的健康详情。\n\n我们的电子邮件服务由 Google (Gmail) 提供，后者依据其自身条款处理邮件。我们仅将支持邮件用于回复您及改进本应用。我们会在问题解决后最多保留 12 个月，随后予以删除。您可以随时写信至同一地址，要求我们提供您发送邮件的副本、更正或删除相关邮件。';
  }

  @override
  String get privacyS6Heading => '6. 一切由您掌控';

  @override
  String get privacyS6Body =>
      '由于您的数据存放在您的设备上，您对其拥有直接控制权：\n\n• 直接在应用内查看或编辑任何内容。\n• 随时在“设置”中导出完整副本。\n• 在“设置”中使用“删除所有数据”以清除应用中的记录和设置。随后本应用会重建数据库文件，确保已删除的条目不会残留。您已导出或分享至别处的备份文件不受影响。\n• 卸载本应用以移除手机上的数据。重要提示：由于没有云同步，除非您先导出，否则卸载将永久删除您的食物日志。\n\n设备备份：本应用在 Android 和 iPhone 上均选择退出设备备份，因此其数据不包含在 Google、iCloud 或电脑备份中。如果您丢失、重置或更换手机，无法从设备备份中恢复您的日志。请使用“设置”中的“备份所有数据”保留自己的副本，并将该文件存放在安全位置。';

  @override
  String get privacyS7Heading => '7. 年龄要求';

  @override
  String privacyS7Body(String contactEmail) {
    return '本应用并非为 16 岁以下儿童设计。在初始设置时，本应用会询问您的出生年份和月份以进行检查。该信息仅用于该次一次性检查，绝不会保存；本应用仅保留是否通过检查的“是/否”记录。该检查属用户自行声明，我们无法核实。本应用没有用户账号或用户标识符，我们也不会刻意收集任何 16 岁以下人士的个人数据。如果您认为有儿童向我们发送了电子邮件，请联系 $contactEmail，我们会将其删除。';
  }

  @override
  String get privacyS8Heading => '8. 保障安全';

  @override
  String get privacyS8Body =>
      '您的日志存储在设备上本应用的私有存储空间内的数据库文件中。它受您操作系统的应用沙盒保护、锁屏和设备加密保护，但本应用未对该文件单独进行加密。因此，您数据的安全性很大程度上取决于您手机自身的安全。我们用心构建本应用，但无法保证丢失、共享或受损设备上的数据，或您导出、分享的文件的安全性。';

  @override
  String get privacyS9Heading => '9. 您的权利';

  @override
  String privacyS9Body(String contactEmail) {
    return '对于本应用内的数据，您可以如上所述自行查看、修改、导出和删除。对于您发送给我们的电子邮件，您可以写信至 $contactEmail 请求访问、更正或删除。如果您所在地区的隐私法赋予您其他权利（例如向当地数据保护机构投诉的权利），本政策中的任何内容均不会限制这些权利。';
  }

  @override
  String get privacyS10Heading => '10. 政策更新';

  @override
  String get privacyS10Body =>
      '本政策可能会不时更改。顶部日期显示最近一次更新时间。如果变更是重大的，本应用会要求您在继续使用前重新查看。您随时可以在“关于”界面查看本政策。';

  @override
  String get privacyS11Heading => '11. 有疑问？';

  @override
  String privacyS11Body(String contactEmail) {
    return '如果您对自己的隐私有任何疑问，可以发送电子邮件至 $contactEmail。';
  }

  @override
  String get commonUndo => '撤销';

  @override
  String get homeStageReferenceNote => '请按您的医疗保健专业人员的计划调整。';

  @override
  String homeStageAdvancedSnack(int stageNumber, String stageLabel) {
    return '已进入第 $stageNumber 阶段：$stageLabel。';
  }

  @override
  String get homeStageAdvancedCompleteSnack => '所有阶段已完成。';

  @override
  String get homeUndoAdvanceError => '无法恢复上一阶段。';

  @override
  String homeEarlierReactionSingleStage(int stageNumber) {
    return '第 $stageNumber 阶段已记录较早的不适反应。';
  }

  @override
  String homeEarlierReactionMultipleStages(String stages) {
    return '第 $stages 阶段已记录较早的不适反应。';
  }

  @override
  String get onboardingBirthYearHint => '例如 1990';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => 'Reintro Log';

  @override
  String get commonCancel => '取消';

  @override
  String get commonDelete => '刪除';

  @override
  String get commonSave => '儲存';

  @override
  String get commonAdd => '新增';

  @override
  String get commonEdit => '編輯';

  @override
  String get commonRename => '重新命名';

  @override
  String get commonClose => '關閉';

  @override
  String get commonDone => '完成';

  @override
  String get commonContinue => '繼續';

  @override
  String get commonSkip => '略過';

  @override
  String get commonRetry => '重試';

  @override
  String get commonTryAgain => '再試一次';

  @override
  String get commonLoading => '載入中';

  @override
  String get commonDetails => '詳細資訊';

  @override
  String get commonError => '錯誤';

  @override
  String get commonSelect => '選取';

  @override
  String get commonSaving => '正在儲存';

  @override
  String get commonAdding => '正在新增';

  @override
  String get commonErrorLoadTitle => '無法載入';

  @override
  String get commonErrorLoadBody => '無法載入此內容，請重試。';

  @override
  String get commonInlineLoadError => '無法載入此內容。';

  @override
  String get commonClearSearchTooltip => '清除搜尋';

  @override
  String get commonCancelSelectionTooltip => '取消選取';

  @override
  String get commonSelectAllTooltip => '全選';

  @override
  String get commonDeselectAllTooltip => '取消全選';

  @override
  String get commonDeleteSelectedTooltip => '刪除所選';

  @override
  String commonSelectedCountTitle(int count) {
    return '已選 $count 項';
  }

  @override
  String get commonActionCannotBeUndone => '此操作無法復原。';

  @override
  String get commonCopiedToClipboard => '已複製到剪貼簿。';

  @override
  String get commonEmailCopied => '已複製電子郵件地址。';

  @override
  String get commonNotSelected => '未選取';

  @override
  String get commonDeletedFoodName => '已刪除的食物';

  @override
  String get commonFoodUnavailable => '食物資訊無法使用';

  @override
  String get navActiveTrial => '進行中試吃';

  @override
  String get navFoodVault => '食物庫';

  @override
  String get navStatistics => '統計';

  @override
  String get navSettings => '設定';

  @override
  String get statusSuccessful => '順利通過';

  @override
  String get statusNeedsReview => '需要留意';

  @override
  String get statusUntested => '未測試';

  @override
  String statusSemantics(String label) {
    return '狀態：$label';
  }

  @override
  String get stagePromptHalfTeaspoon => '參考份量：½ 茶匙';

  @override
  String get stagePromptOneTeaspoon => '參考份量：1 茶匙';

  @override
  String get stagePromptOneAndHalfTeaspoon => '參考份量：1½ 茶匙';

  @override
  String get stagePromptFiveDayObservation => '參考份量：正常份量';

  @override
  String get stagePromptComplete => '食物試吃已完成';

  @override
  String get stageShortHalfTeaspoon => '½ 茶匙';

  @override
  String get stageShortOneTeaspoon => '1 茶匙';

  @override
  String get stageShortOneAndHalfTeaspoon => '1½ 茶匙';

  @override
  String get stageShortFiveDayObservation => '正常份量';

  @override
  String get stageShortComplete => '試吃完成';

  @override
  String get stageButtonStart15Min => '開始 15 分鐘計時';

  @override
  String get stageButtonStart2Hour => '開始 2 小時計時';

  @override
  String get stageButtonStart5Day => '開始 5 天計時';

  @override
  String stageGroupHeader(int stageNumber, String stageLabel) {
    return '第 $stageNumber 階段：$stageLabel';
  }

  @override
  String get stageOtherCheckIns => '其他記錄';

  @override
  String get moodFeltGood => '感覺良好';

  @override
  String get moodNotSure => '不確定';

  @override
  String get moodFeltBad => '感覺不適';

  @override
  String get moodEndTrial => '結束試吃';

  @override
  String get timeAfterUnder30Min => '< 30 分鐘';

  @override
  String get timeAfter30To60Min => '30–60 分鐘';

  @override
  String get timeAfter1To2Hrs => '1–2 小時';

  @override
  String get timeAfter2To4Hrs => '2–4 小時';

  @override
  String get timeAfter4To8Hrs => '4–8 小時';

  @override
  String get timeAfterOver8Hrs => '8 小時以上';

  @override
  String timeAfterEatingDisplay(String duration) {
    return '進食後 $duration';
  }

  @override
  String get intensityLevel1 => '輕微';

  @override
  String get intensityLevel2 => '較輕';

  @override
  String get intensityLevel3 => '中等';

  @override
  String get intensityLevel4 => '較強';

  @override
  String get intensityLevel5 => '強烈';

  @override
  String get obsTagLowEnergy => '精力不足';

  @override
  String get obsTagBrainFog => '腦霧感';

  @override
  String get obsTagDigestiveDiscomfort => '消化不適';

  @override
  String get obsTagJointDiscomfort => '關節不適';

  @override
  String get obsTagSkinReaction => '皮膚反應';

  @override
  String get obsTagSleepDisruption => '睡眠受影響';

  @override
  String get obsTagMoodChange => '情緒變化';

  @override
  String get obsTagHeadache => '頭痛';

  @override
  String get themeModeSystem => '系統';

  @override
  String get themeModeLight => '淺色';

  @override
  String get themeModeDark => '深色';

  @override
  String get dateRangeLast30Days => '近 30 天';

  @override
  String get dateRange6Months => '近 6 個月';

  @override
  String get dateRangeAllTime => '全部時間';

  @override
  String countdownDaysHours(int days, int hours) {
    return '$days天 $hours小時';
  }

  @override
  String countdownHoursMinutes(int hours, int minutes) {
    return '$hours小時 $minutes分';
  }

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsAppearanceSection => '外觀';

  @override
  String get settingsThemeSemantics => '主題';

  @override
  String get settingsLanguageTitle => '語言';

  @override
  String get languageSystemDefault => '跟隨系統';

  @override
  String languageSystemDefaultSubtitle(String resolvedLanguage) {
    return '目前使用 $resolvedLanguage';
  }

  @override
  String languageAccordionSemantics(String language) {
    return '語言，目前為 $language';
  }

  @override
  String languageChangedAnnouncement(String language) {
    return '語言已切換為 $language';
  }

  @override
  String get settingsAccessibilitySection => '無障礙';

  @override
  String get settingsReduceMotion => '減少動態效果';

  @override
  String get settingsLargeText => '大號字體';

  @override
  String get settingsIncreaseContrast => '提高對比度';

  @override
  String get settingsDataBackupSection => '資料與備份';

  @override
  String get settingsBackUpAllData => '備份全部資料';

  @override
  String get settingsExportCsv => '匯出為試算表';

  @override
  String get settingsImportData => '匯入資料';

  @override
  String get settingsDeleteAllData => '刪除全部資料';

  @override
  String get settingsExporting => '正在匯出…';

  @override
  String get settingsImporting => '正在匯入…';

  @override
  String get settingsDeleting => '正在刪除…';

  @override
  String get settingsNotificationsSection => '通知';

  @override
  String get settingsNotificationsError => '無法讀取通知設定。';

  @override
  String get settingsAlertsTitle => '階段與記錄提醒';

  @override
  String get settingsAlertsTurnOnInOs => '請在系統設定中開啟';

  @override
  String get settingsAlertsSubtitle => '允許傳送階段計時與每日記錄提醒';

  @override
  String get settingsEnable => '開啟';

  @override
  String get settingsAllowedBadge => '已允許';

  @override
  String get settingsAboutSection => '關於';

  @override
  String get settingsAboutTheApp => '關於應用程式';

  @override
  String get settingsReplayIntro => '重看介紹';

  @override
  String settingsVersionLabel(String version) {
    return '版本 $version';
  }

  @override
  String get settingsSaveError => '無法儲存該設定，請重試。';

  @override
  String get settingsNotificationUpdateError => '無法更新通知設定，請重試。';

  @override
  String get settingsExportDialogTitle => '匯出';

  @override
  String get settingsExportSaveToDevice => '儲存至裝置';

  @override
  String get settingsExportShare => '分享';

  @override
  String get settingsSaved => '已儲存。';

  @override
  String get settingsExportFailed => '匯出失敗，請重試。';

  @override
  String get settingsImportConfirmTitle => '匯入資料？';

  @override
  String get settingsImportConfirmMessage => '備份中的食物、分類與試吃記錄將新增至此裝置，相同項目將被覆寫。';

  @override
  String get settingsImportChooseFile => '選擇檔案';

  @override
  String settingsImportSuccess(int foods, int categories, int trials) {
    return '已匯入 $foods 種食物、$categories 個分類與 $trials 筆試吃歷史記錄。';
  }

  @override
  String get settingsImportFailed => '匯入失敗，請重試。';

  @override
  String get settingsDeleteAllTitle => '刪除全部資料？';

  @override
  String get settingsDeleteAllMessage =>
      '這將永久清除本應用程式中的所有日誌與設定，且無法復原。您先前匯出或分享的備份檔案不會被刪除。';

  @override
  String get settingsDeleteAllConfirm => '全部刪除';

  @override
  String get settingsDeleteAllFailed => '刪除資料失敗，請重試。';

  @override
  String get startupErrorTitle => 'Reintro Log 無法啟動';

  @override
  String get startupErrorBody =>
      '您儲存的資料未被更改，請重試。如果問題持續出現，請重新啟動手機。請不要解除安裝本應用程式，否則會刪除您的本機資料。';

  @override
  String get startupErrorTryAgain => '重試';

  @override
  String get startupErrorCopyDetails => '複製詳細資訊';

  @override
  String get startupErrorDetailsCopied => '已複製詳細資訊';

  @override
  String get homeTitle => '進行中試吃';

  @override
  String get homeTrialOptionsTooltip => '試吃選項';

  @override
  String get homeDiscardTrialCta => '放棄試吃';

  @override
  String get homeNoActiveTrialTitle => '暫無進行中的食物試吃';

  @override
  String get homeNoActiveTrialBody => '從食物庫中選擇一種食物開始吧。';

  @override
  String get homeStartTrialCta => '開始食物試吃';

  @override
  String get homeStartTimerError => '無法啟動計時器，請重試。';

  @override
  String get homeAdvanceStageError => '無法進入下一階段，請重試。';

  @override
  String get homeDiscardTrialTitle => '放棄本次食物試吃？';

  @override
  String get homeDiscardTrialMessage => '所有進度將被捨棄且不會寫入歷史記錄，食物狀態保持不變。';

  @override
  String get homeKeepGoing => '繼續試吃';

  @override
  String get homeDiscardTrialError => '無法放棄本次試吃，請重試。';

  @override
  String get homeMarkSuccessful => '標記為順利通過';

  @override
  String homeEndTrialConfirmTitle(String label) {
    return '確認$label？';
  }

  @override
  String get homeEndTrialSuccessfulMessage => '這將結束本次試吃，並在食物庫中將該食物標記為順利通過。';

  @override
  String get homeEndTrialNeedsReviewMessage => '這將結束本次試吃，並在食物庫中將該食物標記為需要留意。';

  @override
  String get homeUpdateTrialError => '無法更新本次試吃，請重試。';

  @override
  String get homeStageCheckInsTitle => '本階段記錄';

  @override
  String homeLoggedCount(int count) {
    return '已記錄 $count 筆';
  }

  @override
  String get homeNoStageCheckInsYet => '本階段暫無記錄。';

  @override
  String get homeCurrentFoodTrialLabel => '目前食物試吃';

  @override
  String get homeCompleteBadge => '已完成';

  @override
  String homeStageProgressBadge(int current, int total) {
    return '第 $current / $total 階段';
  }

  @override
  String homeAllStagesCompleteSemantics(int total) {
    return '全部 $total 個階段已完成';
  }

  @override
  String homeStageProgressSemantics(int current, int total, String stageLabel) {
    return '第 $current / $total 階段：$stageLabel';
  }

  @override
  String get homeStageTimerHeader => '階段觀察計時';

  @override
  String get homeTimerRemaining => '剩餘';

  @override
  String homeTimeRemainingSemantics(String duration) {
    return '剩餘時間 $duration';
  }

  @override
  String get homeTimerInProgress => '進行中…';

  @override
  String get homeProceedToNextStage => '進入下一階段';

  @override
  String get homeFinishTrial => '完成食物試吃';

  @override
  String get homeProceedWithCaution => '謹慎繼續';

  @override
  String get homeFeltBadCautionWarning => '您在本階段記錄了「感覺不適」，建議先查看筆記再決定是否繼續。';

  @override
  String get homeLogCheckInCta => '新增健康記錄';

  @override
  String get homeTrialCompleteTitle => '食物試吃已完成';

  @override
  String get homeTrialCompleteQuestion => '這種食物整體感覺如何？';

  @override
  String get homeSavingOutcomeSemantics => '正在儲存試吃結果';

  @override
  String get dayProgressCompleteTitle => '5天觀察期已完成';

  @override
  String dayProgressTitle(int current, int total) {
    return '第 $current / $total 天';
  }

  @override
  String get dayProgressAllObserved => '已完成 5 天觀察';

  @override
  String dayProgressRemaining(int count) {
    return '剩餘 $count 天';
  }

  @override
  String get dayProgressCompleteSemantics => '5 天觀察期已全部完成';

  @override
  String dayProgressSemantics(int current, int total) {
    return '觀察期第 $current 天，共 $total 天';
  }

  @override
  String get foodVaultTitle => '食物庫';

  @override
  String get foodVaultFilterAll => '全部食物';

  @override
  String get foodVaultManageCategoriesTooltip => '管理分類';

  @override
  String get foodVaultSearchHint => '搜尋食物或分類';

  @override
  String get foodVaultAddFoodTooltip => '新增食物';

  @override
  String get foodVaultNoSearchTitle => '找不到食物';

  @override
  String foodVaultNoSearchAllBody(String query) {
    return '食物庫中沒有名稱或分類符合「$query」的內容。';
  }

  @override
  String foodVaultNoSearchFilterBody(String filter, String query) {
    return '「$filter」中沒有名稱或分類符合「$query」的內容。';
  }

  @override
  String get foodVaultEmptyAllTitle => '還沒有食物';

  @override
  String get foodVaultEmptyAllBody => '先新增一種食物，開始記錄重新引入過程。';

  @override
  String get foodVaultEmptyUntestedTitle => '暫無未測試的食物';

  @override
  String get foodVaultEmptyUntestedBody => '新加入的食物會預設放在這裡等待測試。';

  @override
  String get foodVaultEmptySuccessfulTitle => '暫無順利通過的食物';

  @override
  String get foodVaultEmptySuccessfulBody => '順利完成全部試吃階段的食物會顯示在這裡。';

  @override
  String get foodVaultEmptyReviewTitle => '暫無需要留意的食物';

  @override
  String get foodVaultEmptyReviewBody => '中途結束或需要留意的試吃食物會顯示在這裡。';

  @override
  String get foodDeleteActiveTrialBlocked => '該食物正在試吃中，請先結束或放棄目前的試吃。';

  @override
  String foodDeleteError(String name) {
    return '無法刪除「$name」，請重試。';
  }

  @override
  String foodDeleteConfirmTitle(String name) {
    return '刪除「$name」？';
  }

  @override
  String get foodDeleteConfirmMessage => '將從食物庫中移除，但會保留歷史試吃記錄。';

  @override
  String foodBulkDeleteConfirmTitle(int count) {
    return '刪除所選 $count 種食物？';
  }

  @override
  String foodBulkDeleteConfirmMessage(int count) {
    return '將所選 $count 種食物從食物庫中移除，歷史試吃記錄仍會保留。';
  }

  @override
  String foodBulkDeleteSkipped(int count) {
    return '有 $count 種食物正在試吃中，請先結束或放棄對應試吃。';
  }

  @override
  String get foodBulkDeleteError => '無法刪除所選食物，請重試。';

  @override
  String foodMoreOptionsTooltip(String name) {
    return '$name 的更多選項';
  }

  @override
  String get foodDetailTitle => '食物詳細資訊';

  @override
  String get foodDetailEditTooltip => '編輯食物';

  @override
  String get foodDetailDeleteTooltip => '刪除食物';

  @override
  String get foodDetailDeleteBlockedTooltip => '請先結束或放棄目前的試吃';

  @override
  String get foodDetailMissing => '該食物已不存在。';

  @override
  String get foodDetailDeleteError => '無法刪除該食物，請重試。';

  @override
  String get foodDetailStartingTrialSemantics => '正在開始試吃';

  @override
  String get foodDetailTrialOngoing => '正在試吃中…';

  @override
  String get foodDetailFinishCurrentFirst => '請先完成目前的食物試吃';

  @override
  String get foodDetailHistoryTitle => '試吃歷史';

  @override
  String get foodDetailViewFullHistory => '查看完整記錄';

  @override
  String get foodDetailLoadingHistorySemantics => '正在載入試吃歷史';

  @override
  String get foodDetailHistoryLoadError => '無法載入試吃歷史。';

  @override
  String get foodDetailNoPastTrialsTitle => '暫無歷史試吃';

  @override
  String get foodDetailNoPastTrialsBody => '完成該食物的試吃後，記錄會顯示在這裡。';

  @override
  String get foodDetailDeleteTrialAction => '刪除試吃記錄';

  @override
  String get categoriesTitle => '管理分類';

  @override
  String get categoriesNewCta => '新增分類';

  @override
  String get categoriesEmptyTitle => '還沒有分類';

  @override
  String get categoriesEmptyBody => '您的分類會顯示在這裡。';

  @override
  String get categoriesSearchHint => '搜尋分類';

  @override
  String get categoriesNoSearchTitle => '找不到分類';

  @override
  String categoriesNoSearchBody(String query) {
    return '沒有符合「$query」的分類。';
  }

  @override
  String categoryDeleteConfirmTitle(String name) {
    return '刪除「$name」？';
  }

  @override
  String get categoryDeleteConfirmMessage => '此操作無法復原。';

  @override
  String get categoryDeleteInUse => '該分類下仍有食物，請先移動或刪除這些食物。';

  @override
  String categoryDeleteError(String name) {
    return '無法刪除「$name」，請重試。';
  }

  @override
  String categoryBulkDeleteConfirmTitle(int count) {
    return '刪除所選 $count 個分類？';
  }

  @override
  String categoryBulkDeleteSkipped(int count) {
    return '有 $count 個分類下仍有食物，請先移動或刪除對應食物。';
  }

  @override
  String get categoryBulkDeleteError => '無法刪除所選分類，請重試。';

  @override
  String get addCategoryRenameTitle => '重新命名分類';

  @override
  String get addCategoryDiscardHint => '點擊取消以放棄此分類。';

  @override
  String get addCategoryNameLabel => '分類名稱';

  @override
  String get addCategoryNameHint => '例如：茄科蔬菜';

  @override
  String get addCategoryValidationEmpty => '請輸入分類名稱。';

  @override
  String addCategoryValidationDuplicate(String name) {
    return '名為「$name」的分類已存在。';
  }

  @override
  String addCategorySaveError(String name) {
    return '無法儲存「$name」，請重試。';
  }

  @override
  String get addFoodTitle => '新增食物';

  @override
  String get addFoodEditTitle => '編輯食物';

  @override
  String get addFoodDiscardHint => '點擊取消以放棄此食物。';

  @override
  String get addFoodNameLabel => '食物名稱';

  @override
  String get addFoodNameHint => '例如：白米飯';

  @override
  String get addFoodCategoryLabel => '分類';

  @override
  String get addFoodCategoriesLoadError => '無法載入分類。';

  @override
  String get addFoodCategoryRequired => '請選擇一個分類，或點擊「新增分類」新增。';

  @override
  String get addFoodValidationEmpty => '請輸入食物名稱。';

  @override
  String addFoodValidationDuplicate(String name) {
    return '名為「$name」的食物已存在。';
  }

  @override
  String addFoodSaveError(String name) {
    return '無法儲存「$name」，請重試。';
  }

  @override
  String addFoodSearchCategoriesCount(int count) {
    return '搜尋 $count 個分類';
  }

  @override
  String addFoodNoCategoriesMatch(String query) {
    return '沒有符合「$query」的分類。';
  }

  @override
  String get startTrialEmptyVaultBody => '開始試吃前，請先在食物庫中新增一種食物。';

  @override
  String get startTrialGoToVault => '前往食物庫';

  @override
  String startTrialNoMatchCategory(String query) {
    return '所選分類中沒有符合「$query」的食物。';
  }

  @override
  String get startTrialNoFoodsInCategory => '所選分類中暫無食物。';

  @override
  String get couldntStartTrial => '無法開始本次試吃，請重試。';

  @override
  String get pastTrialDialogTitle => '該食物的歷史試吃';

  @override
  String get pastTrialStartNew => '開始新試吃';

  @override
  String pastTrialSummarySuccessful(String foodName) {
    return '您先前順利完成了 $foodName 的試吃，未記錄不適。';
  }

  @override
  String pastTrialSummaryWithTag(String foodName, String tag) {
    return '您先前結束了 $foodName 的試吃，最常見的身體感受是「$tag」。';
  }

  @override
  String pastTrialSummaryNeedsLook(String foodName) {
    return '您先前結束了 $foodName 的試吃，當時標記為需要進一步留意。';
  }

  @override
  String get checkInTitle => '健康記錄';

  @override
  String checkInStagePrompt(int stageNumber, String stageLabel) {
    return '記錄您在第 $stageNumber 階段（$stageLabel）的目前感受。';
  }

  @override
  String get checkInHowFeeling => '您現在感覺如何？';

  @override
  String get checkInObservationsHeader => '身體感受（選填）';

  @override
  String get checkInIntensityHeader => '強度（選填）';

  @override
  String get checkInTimeHeader => '進食後時間（選填）';

  @override
  String get checkInNotesHeader => '個人筆記';

  @override
  String get checkInNotesLabel => '個人筆記（選填）';

  @override
  String get checkInNotesHint => '記下任何具體細節或背景…';

  @override
  String checkInMoreTags(int count) {
    return '更多 $count 項';
  }

  @override
  String get checkInShowLess => '收合';

  @override
  String get checkInSaveCta => '儲存記錄';

  @override
  String get checkInEndTrialSwitch => '結束本次試吃並標記為需要留意';

  @override
  String get checkInDiscardTitle => '放棄本次記錄？';

  @override
  String get checkInDiscardMessage => '您的筆記與身體感受將不會被儲存。';

  @override
  String get checkInDiscardConfirm => '放棄';

  @override
  String get checkInKeepEditing => '繼續編輯';

  @override
  String get checkInSaveError => '無法儲存記錄，請重試。';

  @override
  String get checkInEndTrialError => '無法結束試吃，請重試。';

  @override
  String get checkInEmergencyGuidance => '如果出現呼吸困難、臉部或喉嚨腫脹，或感覺快要暈倒，請立即尋求急救協助。';

  @override
  String get checkInSaveAndEndTrialCta => '儲存並結束試吃';

  @override
  String get checkInEndTrialConfirmTitle => '結束本次試吃？';

  @override
  String get checkInEndTrialConfirmMessage => '這將儲存您的記錄，結束目前試吃，並將此食物標記為需要留意。';

  @override
  String get intensitySemanticsUnset => '強度，選填';

  @override
  String intensitySemanticsSet(String label) {
    return '強度，選填，目前為$label';
  }

  @override
  String intensityPillSemantics(String label, int level) {
    return '$label，強度 $level / 5';
  }

  @override
  String get timeAfterSemanticsUnset => '進食後時間，選填';

  @override
  String timeAfterSemanticsSet(String label) {
    return '進食後時間，選填，目前為 $label';
  }

  @override
  String checkInIntensityBadge(int level) {
    return '強度 $level/5';
  }

  @override
  String get currentStageCheckInsTitle => '本階段記錄';

  @override
  String get currentStageCheckInsEmptyTitle => '本階段暫無記錄';

  @override
  String get currentStageCheckInsEmptyBody => '本階段的記錄會顯示在這裡。';

  @override
  String timelineSheetTitle(String foodName) {
    return '$foodName：記錄時間軸';
  }

  @override
  String get timelineLoadError => '無法載入記錄歷史。';

  @override
  String get timelineEmptyTitle => '暫無記錄';

  @override
  String get timelineEmptyBody => '該食物的健康記錄會顯示在這裡。';

  @override
  String timelineCurrentTrialTitle(String date) {
    return '目前試吃（$date 開始）';
  }

  @override
  String get timelineCurrentTrialEmpty => '本次試吃暫無記錄。';

  @override
  String timelinePreviousTrialTitle(String startDate, String endDate) {
    return '過往試吃（$startDate – $endDate）';
  }

  @override
  String get timelinePreviousTrialEmpty => '本次試吃期間未新增記錄。';

  @override
  String get checkInEditAction => '編輯記錄';

  @override
  String get checkInDeleteAction => '刪除記錄';

  @override
  String get checkInDeleteConfirmTitle => '刪除這筆記錄？';

  @override
  String get checkInDeleteError => '無法刪除這筆記錄，請重試。';

  @override
  String get editCheckInTitle => '編輯記錄';

  @override
  String get editCheckInDiscardHint => '點擊取消以放棄變更。';

  @override
  String get editCheckInObservationsLabel => '身體感受';

  @override
  String get editCheckInIntensityLabel => '強度';

  @override
  String get editCheckInTimeLabel => '進食後時間';

  @override
  String get editCheckInSaveError => '無法儲存這筆記錄，請重試。';

  @override
  String get trialHistoryDetailDeletedFood => '已從食物庫刪除，歷史記錄已保留';

  @override
  String get trialHistoryDetailLoadError => '無法載入此次試吃的歷史。';

  @override
  String get trialHistoryDetailUnavailable => '此次試吃記錄已不存在。';

  @override
  String get trialHistoryDetailEmpty => '暫無記錄';

  @override
  String get historyEmptyTitle => '暫無已完成的試吃';

  @override
  String get historyEmptyBody => '完成的試吃及其結果會顯示在這裡。';

  @override
  String get historyFoodDeletedKept => '食物已刪除，歷史已保留';

  @override
  String get historyDeleteTrialConfirmTitle => '刪除這次試吃記錄？';

  @override
  String historyDeleteTrialConfirmMessage(String foodName) {
    return '將刪除 $foodName 的本次試吃及相關記錄，且無法復原。';
  }

  @override
  String get historyDeleteTrialError => '無法刪除本次試吃記錄，請重試。';

  @override
  String historyBulkDeleteConfirmTitle(int count) {
    return '刪除所選 $count 筆試吃記錄？';
  }

  @override
  String historyBulkDeleteConfirmMessage(int count) {
    return '將刪除所選 $count 筆試吃及其健康記錄，此操作無法復原。';
  }

  @override
  String get historyBulkDeleteError => '無法刪除所選試吃記錄，請重試。';

  @override
  String historyTodayAt(String time) {
    return '今天 $time';
  }

  @override
  String historyYesterdayAt(String time) {
    return '昨天 $time';
  }

  @override
  String historyDaysAgo(int days) {
    return '$days 天前';
  }

  @override
  String historyCheckInCountTooltip(int count) {
    return '$count 筆記錄';
  }

  @override
  String get statisticsTitle => '統計';

  @override
  String get statisticsEmptyTitle => '暫無統計資料';

  @override
  String get statisticsEmptyBody => '完成一次食物試吃後即可在此檢視結果。';

  @override
  String get statisticsTimeRangeSemantics => '時間範圍篩選';

  @override
  String get statisticsNoTrialsInRangeTitle => '該時段內暫無試吃';

  @override
  String get statisticsNoTrialsInRangeBody => '所選時間內沒有已完成的試吃，試試更長的時間範圍。';

  @override
  String get statisticsShowAllTime => '顯示全部時間';

  @override
  String get statisticsShowingAllTime => '已顯示全部時間';

  @override
  String get statisticsKpiTotalTrials => '試吃總數';

  @override
  String get statisticsKpiSuccessRate => '通過率';

  @override
  String get statisticsKpiCheckInsLogged => '記錄總數';

  @override
  String get statisticsKpiAvgCheckIns => '平均記錄數 / 次';

  @override
  String get statisticsOutcomeDistributionTitle => '結果分布';

  @override
  String statisticsOutcomeDistributionSemantics(int total, String summary) {
    return '共 $total 次試吃的結果分布：$summary。';
  }

  @override
  String get statisticsIntensityTitle => '各結果平均強度';

  @override
  String get statisticsIntensitySubtitle => '1–5 強度評分平均值';

  @override
  String statisticsRatedCheckInsCount(int count) {
    return '$count 筆帶評分記錄';
  }

  @override
  String get statisticsNoRatingsLogged => '暫無強度評分';

  @override
  String statisticsIntensityRowSemantics(
    String label,
    String average,
    String sampleNote,
  ) {
    return '$label，平均強度 $average（滿分 5），基於 $sampleNote';
  }

  @override
  String get statisticsTopObservationsTitle => '常見身體感受';

  @override
  String get statisticsTopObservationsSubtitle => '來自「需要留意」的試吃';

  @override
  String get statisticsTopObservationsEmpty => '來自「需要留意」試吃的身體感受會顯示在這裡。';

  @override
  String statisticsObservationLoggedSemantics(String tag, int count) {
    return '$tag，記錄了 $count 次';
  }

  @override
  String get statisticsReactionTimingTitle => '反應時間';

  @override
  String get statisticsReactionTimingSubtitle => '進食後出現時間（需要留意的試吃）';

  @override
  String get statisticsReactionTimingEmpty => '記錄進食後出現感受的時間，即可在此檢視分布。';

  @override
  String statisticsReactionTimingSemantics(String summary) {
    return '已記錄反應的時間分布：$summary。';
  }

  @override
  String statisticsReactionTimingEntrySemantics(String label, int percent) {
    return '$label：$percent%';
  }

  @override
  String get statisticsCategoryPerfTitle => '分類表現';

  @override
  String get statisticsCategoryPerfEmpty => '在幾個不同分類中完成試吃後即可在此對比。';

  @override
  String statisticsCategoryPerfSemantics(
    String categoryName,
    int percent,
    int successful,
    int total,
  ) {
    return '$categoryName，通過率 $percent%，$total 次中有 $successful 次順利通過';
  }

  @override
  String get onboardingTagline => '分階段安心重新引入食物，一次一種。';

  @override
  String get onboardingReconsentTitle => '我們更新了條款';

  @override
  String get onboardingReconsentTagline => '請查閱並重新確認服務條款與隱私權政策以繼續使用。';

  @override
  String get onboardingTrustPrivate => '預設本機私密';

  @override
  String get onboardingTrustNotMedical => '非醫療建議';

  @override
  String get onboardingAgreementHint => '請先同意條款以繼續。';

  @override
  String get onboardingAgeGateLabel => '出生年月';

  @override
  String onboardingAgeGateValue(String label, String month, int year) {
    return '$label：$year年$month';
  }

  @override
  String get onboardingAgeGateHint => '不會儲存，僅用於年齡確認。';

  @override
  String get onboardingAgeGateUnderageBody =>
      'Reintro Log 適用於 16 歲以上的使用者，請在符合年齡限制後再使用。';

  @override
  String get onboardingBirthMonthSemantics => '出生月份';

  @override
  String get onboardingBirthYearSemantics => '出生年份';

  @override
  String onboardingBirthYearRangeError(int minYear, int maxYear) {
    return '請輸入 $minYear 至 $maxYear 之間的年份。';
  }

  @override
  String get onboardingAgreeCheckboxSemantics => '同意服務條款與隱私權政策';

  @override
  String get onboardingGetStartedCta => '開始使用';

  @override
  String get onboardingGettingStartedSemantics => '正在進入';

  @override
  String get onboardingConsentSaveError => '無法儲存您的同意記錄，請重試。';

  @override
  String consentAgreementTemplate(String terms, String privacy) {
    return '我已閱讀並同意$terms與$privacy。';
  }

  @override
  String get tourTitle => 'Reintro Log 使用方式';

  @override
  String get tourSampleBadge => '範例';

  @override
  String get tourSampleFoodName => '燕麥';

  @override
  String get tourNextCheckInIn => '距下次記錄';

  @override
  String get tourPreviewSemantics => '進行中試吃範例：食物名稱、四個階段中的進度以及下次記錄倒數';

  @override
  String get tourFeatureGuidedTrialsTitle => '分階段引導試吃';

  @override
  String get tourFeatureGuidedTrialsBody => '每次引入一種食物，循序漸進遞增份量，並透過計時器提醒您記錄感受。';

  @override
  String get tourFeatureCheckInsTitle => '健康記錄';

  @override
  String get tourFeatureCheckInsBody => '幾秒鐘即可記下狀態：心情、身體感受、強度與時間，全部可選填。';

  @override
  String get tourFeaturePatternsTitle => '檢視試吃結果';

  @override
  String get tourFeaturePatternsBody => '統計圖表將已完成的試吃轉化為清晰的通過結果與平均強度。';

  @override
  String get tourReplayConsentNote => '您已同意服務條款與隱私權政策。';

  @override
  String tourReplayConsentNoteDated(String date) {
    return '您已於 $date 同意服務條款與隱私權政策。';
  }

  @override
  String get starterKitTitle => '建立您的食物庫';

  @override
  String get starterKitBody => '點擊幾種常見食物加入食物庫，之後可隨時修改。';

  @override
  String get starterKitSectionLabel => '常見首試食物';

  @override
  String get starterKitSectionHint => '點擊新增';

  @override
  String get starterKitAddOwnCta => '手動新增';

  @override
  String starterKitContinueCta(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已新增 $count 種，繼續',
      zero: '繼續',
    );
    return '$_temp0';
  }

  @override
  String starterKitCountLabel(int count) {
    return '已向食物庫新增 $count 種食物';
  }

  @override
  String starterKitProgressLabel(int added, int total) {
    return '已新增 $added / $total';
  }

  @override
  String starterKitAddedSnack(String foodName) {
    return '已將 $foodName 新增至食物庫。';
  }

  @override
  String get starterKitUndo => '復原';

  @override
  String starterKitUndoError(String foodName) {
    return '無法復原新增「$foodName」。';
  }

  @override
  String starterKitAddError(String foodName) {
    return '無法新增「$foodName」，請重試。';
  }

  @override
  String get starterKitFinishError => '無法完成設定，請重試。';

  @override
  String get starterKitFinishingSemantics => '正在完成設定';

  @override
  String get starterCatDairy => '乳製品';

  @override
  String get starterCatGluten => '麩質';

  @override
  String get starterCatEggs => '蛋類';

  @override
  String get starterCatNuts => '堅果';

  @override
  String get starterCatSoy => '大豆';

  @override
  String get starterCatNightshades => '茄科';

  @override
  String get starterCatLegumes => '豆類';

  @override
  String get starterFoodMilk => '牛奶';

  @override
  String get starterFoodCheese => '起司';

  @override
  String get starterFoodPasta => '義大利麵';

  @override
  String get starterFoodEggs => '雞蛋';

  @override
  String get starterFoodPeanuts => '花生';

  @override
  String get starterFoodAlmonds => '杏仁';

  @override
  String get starterFoodTofu => '豆腐';

  @override
  String get starterFoodTomatoes => '番茄';

  @override
  String get starterFoodChickpeas => '鷹嘴豆';

  @override
  String get firstTrialTitle => '開始第一次試吃';

  @override
  String get firstTrialBody => '選擇下方一種食物，開啟您的首次引導式重新引入。';

  @override
  String get firstTrialSkipCta => '稍後再開始';

  @override
  String get firstTrialEmptyFallback => '暫時沒有可選食物。您隨時可以從首頁開始試吃。';

  @override
  String get aboutVersionUnavailable => '版本無法使用';

  @override
  String aboutVersionLabel(String version) {
    return '版本 $version';
  }

  @override
  String get aboutWhatItDoesTitle => '應用程式簡介';

  @override
  String get aboutWhatItDoesBody =>
      'Reintro Log 協助您在排除飲食後逐步重新引入食物：按階段嘗試份量、記錄身體感受，找出適合自己的食物。';

  @override
  String get aboutMissionTitle => '資料如何儲存在本機';

  @override
  String get aboutMissionBody =>
      'Reintro Log 將您的食物清單、階段計時器與打卡紀錄儲存在您的裝置上，無需帳號，也不使用雲端同步。';

  @override
  String get aboutNotCertifiedTitle => '非認證醫療器材';

  @override
  String get aboutUncertifiedNotice =>
      '本應用程式未經 FDA、任何衛生部門或其他監管機構認證、許可或核准，僅作個人日誌工具使用。詳情請參閱服務條款。';

  @override
  String get aboutWellnessDisclaimer =>
      'Reintro Log 是一款個人飲食日誌，旨在協助您整理與記錄進食體驗。它並非評估工具，也不提供專業指導。在做出重大飲食或生活方式調整前，請務必諮詢合格的專業人士。';

  @override
  String get aboutLegalSectionLabel => '法律資訊';

  @override
  String get aboutTermsNavTitle => '服務條款';

  @override
  String get aboutPrivacyNavTitle => '隱私權政策';

  @override
  String get aboutSendFeedback => '傳送意見回饋';

  @override
  String get aboutFeedbackFallbackBody => '歡迎隨時聯繫我們：';

  @override
  String get aboutCopyEmailTooltip => '複製信箱';

  @override
  String get aboutEmailCopiedTooltip => '已複製信箱';

  @override
  String get devModeWarningTitle => '開啟開發者模式？';

  @override
  String get devModeWarningBody =>
      '開發者模式會將階段計時縮短至幾秒，跳過觀察反應所需的等待時間。請僅用於測試，切勿在真實試吃期間使用。';

  @override
  String get devModeWarningConfirm => '仍然開啟';

  @override
  String get devModeEnabled => '已開啟開發者模式。';

  @override
  String get devModeDisabled => '已關閉開發者模式。';

  @override
  String get devModeUpdateError => '無法更新開發者模式，請重試。';

  @override
  String devModeTapHint(int remaining) {
    return '再點擊 $remaining 次即可切換開發者模式。';
  }

  @override
  String legalLastUpdated(String date) {
    return '最後更新：$date';
  }

  @override
  String get legalCopyTextTooltip => '複製文字';

  @override
  String get legalEmailSupportTooltip => '寄信聯繫支援';

  @override
  String get notifPrimerTitle => '階段結束時提醒您';

  @override
  String get notifPrimerBody => '接收階段進度通知與每日記錄提醒，您隨時可以在設定中更改。';

  @override
  String get notifPrimerEnableCta => '開啟通知';

  @override
  String get notifPrimerNotNowCta => '暫不開啟';

  @override
  String get notifChannelStageName => '階段計時完成';

  @override
  String get notifChannelStageDesc => '食物試吃階段計時結束時傳送通知';

  @override
  String get notifChannelDailyName => '每日記錄提醒';

  @override
  String get notifChannelDailyDesc => '在 5 天觀察期內提醒您記錄當天感受';

  @override
  String get notifStageCompleteTitle => '階段已完成';

  @override
  String get notifStageCompleteBodyFallback => '階段計時已結束。現在可以進行簡短紀錄。';

  @override
  String notifStageCompleteBody(String stagePrompt) {
    return '階段計時已結束（$stagePrompt）。現在可以進行簡短紀錄。';
  }

  @override
  String get notifDailyReminderTitle => '該做今日記錄啦';

  @override
  String get notifDailyReminderBody => '花一點時間記下您今天的感受吧。';

  @override
  String get exportShareSubject => 'Reintro Log 匯出';

  @override
  String get csvColFood => '食物';

  @override
  String get csvColCategory => '分類';

  @override
  String get csvColTrialOutcome => '試吃結果';

  @override
  String get csvColTrialStarted => '試吃開始';

  @override
  String get csvColTrialEnded => '試吃結束';

  @override
  String get csvColCheckInDate => '記錄日期';

  @override
  String get csvColStage => '階段';

  @override
  String get csvColMood => '狀態';

  @override
  String get csvColObservationTags => '身體感受標籤';

  @override
  String get csvColNotes => '筆記';

  @override
  String get csvColIntensity => '強度 (1-5)';

  @override
  String get csvColTimeAfterEating => '進食後時間';

  @override
  String get importErrTooLarge => '該檔案體積過大，不是有效的 Reintro Log 備份。';

  @override
  String get importErrUnreadable => '無法將該檔案讀取為 Reintro Log 備份。';

  @override
  String get importErrReadFile => '無法讀取所選檔案。';

  @override
  String get importErrNotExport => '該檔案不是 Reintro Log 匯出檔案。';

  @override
  String get importErrNewerVersion => '此備份由更新版本的應用程式建立，請更新應用程式後重試。';

  @override
  String get importErrBadData => '此備份包含應用程式無法識別的資料。';

  @override
  String importErrMissingCategory(String detail) {
    return '此備份中的食物「$detail」參照了檔案中不存在的分類。';
  }

  @override
  String get importErrInvalidFormat => '此備份檔案格式無效。';

  @override
  String commonDateRange(String startDate, String endDate) {
    return '$startDate – $endDate';
  }

  @override
  String languageOptionWithSubtitleSemantics(String title, String subtitle) {
    return '$title，$subtitle';
  }

  @override
  String homeStageCheckInSummary(String mood, String when) {
    return '$mood，$when';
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
    return '$label：$value';
  }

  @override
  String statisticsOutcomeSliceSemantics(String label, String count) {
    return '$label：$count';
  }

  @override
  String statisticsLegendEntry(String label, String value) {
    return '$label（$value）';
  }

  @override
  String statisticsIntensityEmptyRowSemantics(String label, String note) {
    return '$label，$note';
  }

  @override
  String get aboutFeedbackEmailSubject => 'Reintro Log - 意見回饋 / 問題回報';

  @override
  String get aboutFeedbackVersionUnknown => '未知';

  @override
  String aboutFeedbackEmailBody(String version, String os) {
    return '應用程式版本：$version\n裝置系統：$os\n\n請在此描述您遇到的問題（請勿包含您希望保密的個人健康資訊）：\n';
  }

  @override
  String get commonListSeparator => '、';

  @override
  String statisticsCategoryPerfRatio(String successful, String total) {
    return '（$successful/$total）';
  }

  @override
  String notesCharacterCounterSemantics(String current, String max) {
    return '已輸入 $current/$max 個字元';
  }

  @override
  String get aboutLicensesNavTitle => '開源授權';

  @override
  String get licensesLoadError => '無法載入開源授權。';

  @override
  String get licensesOtherGroup => '其他';

  @override
  String get termsS1Heading => '1. 同意條款';

  @override
  String termsS1Body(String appName, String publisher) {
    return '下載或使用 $appName（以下簡稱「本應用程式」），即表示您同意本服務條款。如您不同意，請勿使用本應用程式。本應用程式由 $publisher（「我們」）發布。\n\n您必須年滿 16 歲方可使用本應用程式。在初始設定時，本應用程式會詢問您的出生年份與月份；若顯示您未滿 16 歲，將無法繼續。由於本應用程式從不詢問您的具體出生日期，此項檢查採取保守方式：僅在您年滿 16 歲的生日月份完全結束後方可通過。該檢查屬使用者自行聲明，繼續使用即表示您確認自己已年滿 16 歲。本應用程式不會儲存您輸入的內容，僅記錄是否已通過檢查。';
  }

  @override
  String get termsS2Heading => '2. 非醫療器材（僅供參考）';

  @override
  String termsS2Body(String appName) {
    return '$appName 僅用於個人紀錄保存，協助您在食物重新引入階段追蹤食物並記錄自身感受。\n\n本應用程式不提供醫療建議、診斷或治療，也不會治療、治癒或監測任何健康狀況。$appName 未經 FDA、任何衛生部或其他監管機構審查或核准，亦非醫療器材。\n\n在改變飲食之前（尤其是如果您有已知的過敏或不耐受情況），請務必諮詢合資格的醫療保健專業人員。如果發生醫療緊急情況或過敏反應，請立即停止使用本應用程式並尋求醫療救助。請勿在緊急健康情況下依賴本應用程式。';
  }

  @override
  String get termsS3Heading => '3. 不保證準確性';

  @override
  String get termsS3Body =>
      '本應用程式未經過任何臨床或飲食委員會的評估。我們不保證本應用程式或其教育內容完全準確、完整或適合您的具體情況。請結合您自身的判斷及醫療保健專業人員的建議。';

  @override
  String get termsS4Heading => '4. 您的責任';

  @override
  String get termsS4Body =>
      '您須對以下事項負責：(a) 您在應用程式內輸入資訊的準確性；(b) 您自身的飲食及生活方式決定；以及 (c) 妥善保護您的手機以及任何匯出或分享的檔案，因為您的資料儲存在裝置本機。您也同意不向他人將本應用程式虛假表述為經過認證的醫療工具。';

  @override
  String get termsS5Heading => '5. 免責聲明';

  @override
  String get termsS5Body =>
      '在法律允許的範圍內，本應用程式按「現狀」與「可用」基礎提供，不附帶任何明示或暗示的保證。我們不承諾本應用程式無錯誤、不中斷、絕對安全，或缺陷會被修復。本條款中的任何內容均不會剝奪您在強制性消費者保護法下享有的權利。';

  @override
  String get termsS6Heading => '6. 責任限制';

  @override
  String get termsS6Body =>
      '在法律允許的最大範圍內，我們不對因您使用本應用程式而產生的間接、附帶或後果性損害、資料或利潤損失，或您基於本應用程式作出的飲食或健康決定承擔責任。我們的總責任不超過以下兩項中的較高者：(A) 您在過去 12 個月內為本應用程式支付的金額，或 (B) 10 美元（\$10 USD）。\n\n本條款中的任何內容均不排除或限制依法不得排除或限制的責任，包括因過失導致的死亡或人身傷害責任、詐欺責任，或您在強制性消費者保護法下享有的任何權利。某些地區不允許某些排除條款，因此這些限制僅在您當地法律允許的範圍內適用。';

  @override
  String get termsS7Heading => '7. 您自己的飲食決定';

  @override
  String get termsS7Body =>
      '重新引入食物可能伴隨風險，包括可能出現過敏反應。本應用程式僅是一個記錄工具：內建的階段份量與計時器只是通用記錄範本，並非個人化的飲食或醫療指令，您關於飲食的一切決定均由您自己作出。請與合資格的醫療保健專業人員討論相關事宜。本節不限制您依法不可放棄的任何權利。';

  @override
  String get termsS8Heading => '8. 應用程式與條款的更新';

  @override
  String get termsS8Body =>
      '本應用程式可能隨時更新、更改或停止提供。本條款亦可能變更，頂部日期顯示最近一次更新。如果我們作出重大變更，本應用程式會要求您在繼續使用前查看並接受新條款。';

  @override
  String get termsS9Heading => '9. 停止使用';

  @override
  String get termsS9Body =>
      '您可以隨時停止使用本應用程式。刪除本應用程式會移除其儲存在您手機上的資料。本應用程式的資料不包含在裝置備份中，因此無法從裝置備份中還原（請參閱隱私權政策）。您匯出、儲存或分享的檔案在刪除本應用程式或資料時不會被刪除，由您自行管理。即使本應用程式日後停止服務，也不會影響已儲存在您裝置上的資料。';

  @override
  String get termsS10Heading => '10. 準據法';

  @override
  String get termsS10Body =>
      '本條款受馬來西亞法律管轄，但您所在國家/地區的強制性消費者保護法律優先適用並賦予您額外權利的情況除外。\n\n本條款及隱私權政策的譯文僅為方便閱讀而提供。若譯文與英文版本不一致，以英文版本為準，但您居住地法律另有規定者除外。';

  @override
  String get termsS11Heading => '11. 聯絡方式';

  @override
  String termsS11Body(String contactEmail) {
    return '如果您對本條款有任何疑問，請透過 $contactEmail 聯絡我們。';
  }

  @override
  String get privacyS1Heading => '1. 簡而言之';

  @override
  String privacyS1Body(String appName, String contactEmail, String publisher) {
    return '$appName 由 $publisher（「我們」）發布；您可以透過 $contactEmail 聯絡我們。\n\n截至本版本，$appName 不使用後端伺服器，也無需建立帳號，且本應用程式本身不存取網際網路。您輸入的一切內容均儲存在您的裝置本機。本政策說明您的資料目前存放於何處以及您如何控制它們。如果未來版本發生變更（例如新增聯網功能），我們會先更新本政策，並請您在繼續使用前重新查看。';
  }

  @override
  String get privacyS2Heading => '2. 您輸入的資料';

  @override
  String get privacyS2Body =>
      '本應用程式會儲存您新增的食物、打卡紀錄、備註與設定（包括您接受這些文件的紀錄及時間）。有關您感受的打卡紀錄與備註可能涉及健康資訊，請將其視為敏感資料。本應用程式不會請求或使用您的位置、姓名或聯絡方式，也不會從其他來源取得健康檔案。本應用程式內不含任何分析、廣告或追蹤工具，也不會透過網際網路傳送您的紀錄。除非您主動透過電子郵件寄送或分享給我們，否則我們絕不會收到您的任何紀錄。';

  @override
  String get privacyS3Heading => '3. 一切留在本機';

  @override
  String get privacyS3Body =>
      '在本版本中，您輸入的所有內容均儲存在裝置上的本機資料庫中。沒有後端伺服器，本應用程式也不會自動將您的資料同步至雲端或任何第三方。\n\n提醒功能由您手機的作業系統在本機處理，不涉及任何推播通知伺服器，您的打卡提醒直接在您的裝置上產生。\n\n您的手機、作業系統以及下載本應用程式的應用程式商店均獨立於本應用程式執行。例如，如果您在裝置上開啟了當機或使用情況分析功能，平台提供商（如 Google 或 Apple）可能會依據其自身的隱私權政策接收當機資訊。本應用程式不會自行傳送此類資訊，我們也無法控制。';

  @override
  String get privacyS4Heading => '4. 移轉您的資料';

  @override
  String get privacyS4Body =>
      '本應用程式自身允許資料離開手機的方式僅為：匯出或分享備份或試算表檔案（在「設定」的「資料與備份」部分，僅在您按下按鈕時發生），以及您選擇寄送給我們的任何電子郵件（見第 5 節）。匯入備份只會讀取您選擇的檔案，不會上傳任何內容。\n\n匯出檔案可能包含您記錄的敏感資訊（例如身體反應與感受），因此請慎重考慮儲存或分享的位置。一旦您建立了檔案，您須對檔案的儲存與分享位置承擔全部責任。\n\n為了分享檔案，本應用程式會先在自身的私有儲存空間中寫入一個暫存副本。本應用程式會在啟動時、產生新副本前以及您使用「刪除所有資料」時刪除舊的暫存副本。您已儲存到裝置或傳送到其他應用程式的檔案不受本應用程式控制，「刪除所有資料」不會將其移除。';

  @override
  String get privacyS5Heading => '5. 聯絡支援團隊';

  @override
  String privacyS5Body(String contactEmail) {
    return '如果您寄送電子郵件至 $contactEmail（例如使用「傳送意見回饋」按鈕），我們會收到您的電子郵件地址及您在郵件中選擇包含的內容。為協助排查問題，本應用程式會在草稿中預填您的作業系統名稱與應用程式版本，您可以在寄送前將其刪除。請勿在郵件中包含您希望保密的健康詳情。\n\n我們的電子郵件服務由 Google (Gmail) 提供，後者依據其自身條款處理郵件。我們僅將支援郵件用於回覆您及改進本應用程式。我們會在問題解決後最多保留 12 個月，隨後予以刪除。您可以隨時寫信至同一地址，要求我們提供您寄送郵件的副本、更正或刪除相關郵件。';
  }

  @override
  String get privacyS6Heading => '6. 一切由您掌控';

  @override
  String get privacyS6Body =>
      '由於您的資料存放在您的裝置上，您對其擁有直接控制權：\n\n• 直接在應用程式內檢視或編輯任何內容。\n• 隨時在「設定」中匯出完整副本。\n• 在「設定」中使用「刪除所有資料」以清除應用程式中的紀錄與設定。隨後本應用程式會重建資料庫檔案，確保已刪除的項目不會殘留。您已匯出或分享至別處的備份檔案不受影響。\n• 解除安裝本應用程式以移除手機上的資料。重要提示：由於沒有雲端同步，除非您先匯出，否則解除安裝將永久刪除您的食物日誌。\n\n裝置備份：本應用程式在 Android 與 iPhone 上均選擇退出裝置備份，因此其資料不包含在 Google、iCloud 或電腦備份中。如果您遺失、重設或更換手機，無法從裝置備份中還原您的日誌。請使用「設定」中的「備份所有資料」保留自己的副本，並將該檔案存放在安全位置。';

  @override
  String get privacyS7Heading => '7. 年齡要求';

  @override
  String privacyS7Body(String contactEmail) {
    return '本應用程式並非為 16 歲以下兒童設計。在初始設定時，本應用程式會詢問您的出生年份與月份以進行檢查。該資訊僅用於該次一次性檢查，絕不會儲存；本應用程式僅保留是否通過檢查的「是/否」紀錄。該檢查屬使用者自行聲明，我們無法核實。本應用程式沒有使用者帳號或使用者識別碼，我們也不會刻意收集任何 16 歲以下人士的個人資料。如果您認為有兒童向我們寄送了電子郵件，請聯絡 $contactEmail，我們會將其刪除。';
  }

  @override
  String get privacyS8Heading => '8. 保障安全';

  @override
  String get privacyS8Body =>
      '您的日誌儲存在裝置上本應用程式的私有儲存空間內的資料庫檔案中。它受您作業系統的應用程式沙盒保護、螢幕鎖定與裝置加密保護，但本應用程式未對該檔案單獨進行加密。因此，您資料的安全性很大程度上取決於您手機自身的安全。我們用心建構本應用程式，但無法保證遺失、共享或受損裝置上的資料，或您匯出、分享的檔案的安全性。';

  @override
  String get privacyS9Heading => '9. 您的權利';

  @override
  String privacyS9Body(String contactEmail) {
    return '對於本應用程式內的資料，您可以如上所述自行檢視、修改、匯出與刪除。對於您寄送給我們的電子郵件，您可以寫信至 $contactEmail 請求存取、更正或刪除。如果您所在地區的隱私權法賦予您其他權利（例如向當地資料保護機構申訴的權利），本政策中的任何內容均不會限制這些權利。';
  }

  @override
  String get privacyS10Heading => '10. 政策更新';

  @override
  String get privacyS10Body =>
      '本政策可能會不時更改。頂部日期顯示最近一次更新時間。如果變更是重大的，本應用程式會要求您在繼續使用前重新查看。您隨時可以在「關於」畫面檢視本政策。';

  @override
  String get privacyS11Heading => '11. 有疑問？';

  @override
  String privacyS11Body(String contactEmail) {
    return '如果您對自己的隱私權有任何疑問，可以寄送電子郵件至 $contactEmail。';
  }

  @override
  String get commonUndo => '復原';

  @override
  String get homeStageReferenceNote => '請按您的醫療保健專業人員的計畫調整。';

  @override
  String homeStageAdvancedSnack(int stageNumber, String stageLabel) {
    return '已進入第 $stageNumber 階段：$stageLabel。';
  }

  @override
  String get homeStageAdvancedCompleteSnack => '所有階段已完成。';

  @override
  String get homeUndoAdvanceError => '無法恢復上一階段。';

  @override
  String homeEarlierReactionSingleStage(int stageNumber) {
    return '第 $stageNumber 階段已記錄較早的不適反應。';
  }

  @override
  String homeEarlierReactionMultipleStages(String stages) {
    return '第 $stages 階段已記錄較早的不適反應。';
  }

  @override
  String get onboardingBirthYearHint => '例如 1990';
}
