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
  String get stagePromptHalfTeaspoon => '尝试 ½ 茶匙';

  @override
  String get stagePromptOneTeaspoon => '尝试 1 茶匙';

  @override
  String get stagePromptOneAndHalfTeaspoon => '尝试 1½ 茶匙';

  @override
  String get stagePromptFiveDayObservation => '尝试正常份量';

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
  String get foodDeleteActiveTrialBlocked => '该食物正在试吃中——请先结束或放弃当前试吃。';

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
    return '有 $count 种食物正在试吃中——请先结束或放弃对应试吃。';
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
  String get categoryDeleteInUse => '该分类下仍有食物——请先移动或删除这些食物。';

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
    return '有 $count 个分类下仍有食物——请先移动或删除对应食物。';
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
    return '$foodName — 记录时间轴';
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
  String get trialHistoryDetailDeletedFood => '已从食物库删除 — 历史记录已保留';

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
  String get historyFoodDeletedKept => '食物已删除 — 历史已保留';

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
  String get onboardingAgeGateHint => '不会保存——仅用于年龄确认。';

  @override
  String get onboardingAgeGateUnderageBody =>
      'Reintro Log 面向 16 岁及以上用户，请在满足年龄要求后再使用。';

  @override
  String get onboardingBirthMonthSemantics => '出生月份';

  @override
  String get onboardingBirthYearSemantics => '出生年份';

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
  String get tourFeaturePatternsTitle => '发现自身规律';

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
  String get firstTrialEmptyFallback => '暂时没有可选食物——您随时可以从首页开始试吃。';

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
  String get aboutMissionTitle => '我们的理念';

  @override
  String get aboutMissionBody =>
      'Reintro Log 让食物重新引入记录变得简单轻松。应用保持纯粹且私密，所有历史与记录仅存储在您的设备上。';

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
  String get notifPrimerDiscardHint => '请点击“开启”或“暂不开启”以继续。';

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
  String get notifStageCompleteBodyFallback => '阶段计时已结束，来快速记录一下感受吧！';

  @override
  String notifStageCompleteBody(String stagePrompt) {
    return '“$stagePrompt”已完成，来快速记录一下感受吧！';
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
    return '$mood — $when';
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
  String get legalEnglishOnlyNotice => '本法律文件目前仅提供英文版本。';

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
  String get stagePromptHalfTeaspoon => '嘗試 ½ 茶匙';

  @override
  String get stagePromptOneTeaspoon => '嘗試 1 茶匙';

  @override
  String get stagePromptOneAndHalfTeaspoon => '嘗試 1½ 茶匙';

  @override
  String get stagePromptFiveDayObservation => '嘗試正常份量';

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
  String get foodDeleteActiveTrialBlocked => '該食物正在試吃中——請先結束或放棄目前的試吃。';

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
    return '有 $count 種食物正在試吃中——請先結束或放棄對應試吃。';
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
  String get categoryDeleteInUse => '該分類下仍有食物——請先移動或刪除這些食物。';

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
    return '有 $count 個分類下仍有食物——請先移動或刪除對應食物。';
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
    return '$foodName — 記錄時間軸';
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
  String get trialHistoryDetailDeletedFood => '已從食物庫刪除 — 歷史記錄已保留';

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
  String get historyFoodDeletedKept => '食物已刪除 — 歷史已保留';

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
  String get onboardingAgeGateHint => '不會儲存——僅用於年齡確認。';

  @override
  String get onboardingAgeGateUnderageBody =>
      'Reintro Log 適用於 16 歲以上的使用者，請在符合年齡限制後再使用。';

  @override
  String get onboardingBirthMonthSemantics => '出生月份';

  @override
  String get onboardingBirthYearSemantics => '出生年份';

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
  String get tourFeaturePatternsTitle => '發現自身規律';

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
  String get firstTrialEmptyFallback => '暫時沒有可選食物——您隨時可以從首頁開始試吃。';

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
  String get aboutMissionTitle => '我們的理念';

  @override
  String get aboutMissionBody =>
      'Reintro Log 讓食物重新引入記錄變得簡單輕鬆。應用程式保持純粹且私密，所有歷史與記錄僅儲存在您的裝置上。';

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
  String get notifPrimerDiscardHint => '請點擊「開啟」或「暫不開啟」以繼續。';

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
  String get notifStageCompleteBodyFallback => '階段計時已結束，來快速記錄一下感受吧！';

  @override
  String notifStageCompleteBody(String stagePrompt) {
    return '「$stagePrompt」已完成，來快速記錄一下感受吧！';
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
    return '$mood — $when';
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
  String get legalEnglishOnlyNotice => '本法律文件目前僅提供英文版本。';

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
}
