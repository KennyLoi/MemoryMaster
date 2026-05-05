import "package:flutter/material.dart";
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'dart:io' show Platform;
import 'dart:math';
import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:vibration/vibration.dart';
import 'package:device_preview/device_preview.dart';
import 'consent_service.dart';
import 'firebase_options.dart';
import 'purchase_service.dart';
import 'version_check_service.dart';
import 'locale_service.dart';

// Custom fade page route for smooth transitions
class FadePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  FadePageRoute({required this.page})
    : super(
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) => page,
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) {
              return FadeTransition(opacity: animation, child: child);
            },
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 300),
      );
}

// Language translations
class AppLocalizations {
  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appTitle': 'Memory Master',
      'startGame': 'Start Game',
      'understand': 'Got it!',
      'level': 'LEVEL',
      'memorize': '👀 Memorize',
      'seconds': 'seconds',
      'noTimeLimit': 'No Time Limit',
      'challenge': 'Challenge!',
      'colorSquares': '🎨 Color the squares!',
      'selectColor': 'Select a color and tap squares:',
      'hint': 'Hint',
      'submit': 'Submit',
      'perfect': '🎉 Perfect! Level %s Complete!',
      'notQuite': '😅 Not Quite!',
      'accuracy': 'Accuracy',
      'levelAccuracy': 'Level Accuracy',
      'overallAccuracy': 'Overall Accuracy',
      'nextLevel': 'Next Level',
      'retryLevel': 'Retry Level',
      'exit': 'Quit',
      'playAgain': 'Play Again',
      'nextLevelInfo': 'Next: Level %s (%sx%s grid)',
      'completedAll': '🏆 You completed all levels!',
      'hintLoading': 'Hint ad is loading, please wait...',
      'hintApplied': '💡 One square filled with correct color!',
      'allCorrect': 'All squares are already correct!',
      'yourAnswer': 'Your Answer',
      'correctAnswer': 'Correct Answer',
      'coins': 'Coins',
      'earnedCoins': '🪙 +10 Coins!',
      'alreadyCompleted': 'Level already completed',
      'buyCoins': 'Buy Coins',
      'shop': 'Shop',
      'chooseHintMethod': 'Choose Hint Method',
      // Motivational messages
      'perfectMemoryTop5': '🧠 Perfect memory! You\'re in the top 5%!',
      'flawlessExceptional': '⭐ Flawless! Your focus is exceptional!',
      'accuracy100Champion': '🎯 100% Accuracy! Memory champion level!',
      'perfectRecallNatural': '🏆 Perfect recall! You\'re a natural!',
      'impeccableRazorSharp': '✨ Impeccable! Your memory is razor-sharp!',
      'outstandingBetter95': '🌟 Outstanding! Better than 95% of players!',
      'excellentTop15': '💪 Excellent work! Top 15% performance!',
      'greatAboveAverage': '👍 Great job! Above average memory!',
      'goodKeepPracticing': '📈 Good effort! Keep practicing!',
      'notBadImproving': '🎮 Not bad! You\'re improving!',
      'everyAttemptStronger': '💡 Every attempt makes you stronger!',
      'watchAd': 'Watch Ad',
      'watchAdForDoubleCoins': 'Watch Ad for Double Coins',
      'useCoins': '-20 Coins',
      'notEnoughCoins': 'Not enough coins! You need 20 coins.',
      'noHintsRemaining': 'No hints remaining!',
      'hintsRemaining': 'Hints remaining',
      'currentCoins': 'Current coins',
      'coinUses': 'Coin Uses',
      'fillSquare': 'Fill Square',
      'hintDescription': 'Fill a correct block color',
      'extraTime': 'Extra Time',
      'extraTimeDescription': 'Add 5 seconds to memorization timer',
      'extraTimeOnlyMemorizing':
          'Extra time is only available during memorization phase',
      'extraTimeNotAvailable':
          'Extra time is not available for unlimited time levels',
      'extraTimeAdded': '⏰ +5 seconds added!',
      'gridSize': 'Grid Size',
      'baseMemorizingTime': 'Base Memorizing Time',
      'purchaseExtraTime': 'Purchase Extra Time',
      'extraTimePurchased': 'Extra Time Purchased',
      'startLevel': 'Start Level',
      'start': 'Start',
      'revealPattern': 'Reveal Pattern',
      'revealPatternDescription': 'Reveal the correct answer for 3 seconds',
      'revealPatternOnlyColoring':
          'Reveal pattern is only available during coloring phase',
      'patternAlreadyRevealed': 'Pattern is already being revealed',
      'patternRevealed': 'Pattern revealed for',
      'noCoinUsesAvailable': 'No coin uses available at this time',
      'settings': 'Settings',
      'bgm': 'Background Music',
      'soundEffects': 'Sound Effects',
      'vibration': 'Vibration',
      'language': 'Language',
      'credits': 'Credits',
      'creditsTitle': 'Credits',
      'bgmCredit': 'Background Music',
      'backgroundCredit': 'Background Animation',
      'soundEffectsCredit': 'Sound Effects',
      'thankYou': 'Thank you for playing!',
      'tutorial': 'How to Play',
      'tutorialTitle': '🎮 How to Play Memory Master',
      'anomalyGuide': 'Anomaly Guide',
      'anomalyGuideTitle': '📖 Anomaly Guide',
      'anomalyGuideSubtitle': 'Tap an anomaly to see its demo',
      'tutorialStep1Title': '1️⃣ Memorize Phase',
      'tutorialStep1':
          'Study the colored grid carefully. Remember the color of each square before time runs out!',
      'tutorialStep2Title': '2️⃣ Coloring Phase',
      'tutorialStep2':
          'The grid turns gray! Select colors from the palette and tap squares to recreate the pattern. Watch out for anomalies that may transform the pattern (mirror, rotate, etc.)!',
      'tutorialStep3Title': '3️⃣ Level Progression',
      'tutorialStep3':
          '120 levels across 3 grid sizes: 2×2 (Lv.1-40), 3×3 (Lv.41-80), 4×4 (Lv.81-120). New anomalies unlock every 5 levels!',
      'tutorialStep4Title': '🔥 Streak Bonus',
      'tutorialStep4':
          'Win consecutive levels to earn bonus coins! 1+ streak: 1.25×, 3+ streak: 1.5×, 5+ streak: 2× coins (max)!',
      'tutorialStep5Title': '💡 Power-ups',
      'tutorialStep5':
          'Use coins for hints (reveal a square) or reveal pattern. Watch ads for free hints!',
      'difficultyRise': '🔥 Difficulty Rise! 🔥',
      'difficultyRiseMessage':
          'You\'ve completed 10 unique levels! The challenge intensifies!',
      'endingTitle': '🎉 Congratulations! 🎉',
      'endingMessage': 'Thank you for playing Memory Master!',
      'endingSubMessage': 'Our journey hasn\'t stopped yet...',
      'endingQuote':
          'Every master was once a beginner. Every expert was once an amateur.',
      'backToHome': 'Back to Home',
      'continue': 'Continue',
      'about': 'About',
      'version': 'Version',
      'privacyPolicy': 'Privacy Policy',
      'termsOfService': 'Terms of Service',
      'aboutApp': 'About Memory Master',
      'aboutDescription':
          'Memory Master is a fun and challenging game designed to improve your memory and cognitive skills. Test your ability to remember and recreate color patterns across 120 unique levels!',
      'developer': 'Developer',
      'developerName': 'Color Vision Studio',
      'contact': 'Contact',
      'close': 'Close',
      'updateRequired': 'Update Required',
      'updateRequiredMessage':
          'A new version of Memory Master is available. Please update to continue playing.',
      'updateMandatory': 'You must update to continue playing.',
      'updateNow': 'Update Now',
      'updateLater': 'Update Later',
      'updateAvailable': 'Update Available',
      'updateAvailableMessage':
          'A new version is available! Update now to get the latest features and improvements.',
      'later': 'Later',
      'noNetworkConnection': 'No Network Connection. Please retry.',
      // Daily challenge
      'dailyChallenge': 'Daily Challenge',
      'dailyChallengeCompleted': 'Daily Challenge Completed ✓',
      'dailyChallengeComplete': '🎉 Daily Challenge Complete!',
      'dailyLevelTheme': 'Theme',
      'comeBackTomorrow': 'Come back tomorrow for a new challenge!',
      'dailyReward': 'Daily Reward',
      'dailyRewardMessage': 'You earned %s coins!',
      'finished': 'Finished',
      // Daily challenge themes
      'themeEasy': 'Easy',
      'themeSpeed': 'Speed',
      'themeComplex': 'Complex',
      'themeRotation': 'Rotation',
      'themeWarmUp': 'Warm-up',
      'themeUltimate': 'Ultimate',
      'themeRelaxed': 'Relaxed',
      'themeDaily': 'Daily',
      // Challenge modifiers
      'modifierMoreColors': 'More Colors 🎨',
      'modifierMirrorH': 'Mirror ↔',
      'modifierMirrorV': 'Mirror ↕',
      'modifierRotate90CW': 'Rotate 90° ↻',
      'modifierRotate90CCW': 'Rotate 90° ↺',
      'modifierRotate180CW': 'Rotate 180° ↻',
      'modifierRotate180CCW': 'Rotate 180° ↺',
      'modifierRotate270CW': 'Rotate 270° ↻',
      'modifierRotate270CCW': 'Rotate 270° ↺',
      'modifierCountdown': 'Countdown ⏱',
      'modifierAppear': 'Anomaly Appear!',
      // New power-ups
      'lockSquare': 'Lock Square',
      'lockSquareDescription': 'Lock a correctly placed block color',
      'lockOnlyColoring': 'Lock is only available during coloring phase',
      'noSquaresToLock': 'No correct squares to lock!',
      'squareLocked': '🔒 Square locked!',
      'slowMotionApplied': '🐌 Time extended!',
      'colorHint': 'Color Hint',
      'colorHintDescription': 'Select the most common color automatically',
      'colorHintOnlyColoring':
          'Color hint is only available during coloring phase',
      'colorHintApplied': '🎨 Most common color selected!',
      'squares': 'squares',
      // Anomaly descriptions
      'newAnomalyTitle': 'New Anomaly Unlocked!',
      'anomalyMoreColorsDesc':
          'Starting from this level, some rounds may have 9 or 12 colors instead of 6. Pay close attention to the expanded palette!',
      'anomalyMirrorHDesc':
          'The pattern may flip horizontally (left-right mirror) during the coloring phase. Think in reverse!',
      'anomalyMirrorVDesc':
          'The pattern may flip vertically (top-bottom mirror) during the coloring phase. Watch out for the flip!',
      'anomalyRotate90Desc':
          'The pattern may rotate 90 degrees during the coloring phase. Prepare for a quarter turn!',
      'anomalyRotate180Desc':
          'The pattern may rotate 180 degrees during the coloring phase. Everything will be upside down!',
      'anomalyRotate270Desc':
          'The pattern may rotate 270 degrees during the coloring phase. Almost a full rotation!',
      'anomalyCountdownDesc':
          'A time limit will appear during the coloring phase! Complete the pattern before time runs out!',
      'gridChange3x3Desc':
          'The grid expands to 3x3! All anomalies have been reset. Enjoy the fresh start before new challenges appear!',
      'gridChange4x4Desc':
          'The grid expands to 4x4! All anomalies have been reset again. Master the larger grid before anomalies return!',
      'gridChangeTitle': 'Grid Upgrade!',
      'gridChange3x3Title': '3x3 Grid 🔷',
      'gridChange4x4Title': '4x4 Grid 🔶',
      'anomaliesReset': 'Anomalies Reset',
      'tapToContinue': 'Tap to continue',
      'returnToLevels': 'Return to Levels',
      'purchased': 'Purchased',
      'gain': 'Gain',
      'demoButton': 'Demo',
      'demoBeforeLabel': 'Before',
      'demoAfterLabel': 'After',
    },
    'zh_CN': {
      'appTitle': '记忆大师',
      'startGame': '开始游戏',
      'understand': '明白了！',
      'level': '关卡',
      'memorize': '👀 记忆',
      'seconds': '秒',
      'noTimeLimit': '无时间限制',
      'challenge': '开始挑战！',
      'colorSquares': '🎨 给方块上色！',
      'selectColor': '选择颜色并点击方块：',
      'hint': '提示',
      'submit': '提交',
      'perfect': '🎉 完美！关卡 %s 完成！',
      'notQuite': '😅 差一点！',
      'accuracy': '准确率',
      'levelAccuracy': '关卡准确率',
      'overallAccuracy': '总体准确率',
      'nextLevel': '下一关',
      'retryLevel': '重试关卡',
      'exit': '返回',
      'playAgain': '再玩一次',
      'nextLevelInfo': '下一关：关卡 %s（%sx%s 网格）',
      'completedAll': '🏆 你完成了所有关卡！',
      'hintLoading': '提示广告加载中，请稍候...',
      'hintApplied': '💡 一个方块已填充正确颜色！',
      'allCorrect': '所有方块都已正确！',
      'yourAnswer': '你的答案',
      'correctAnswer': '正确答案',
      'coins': '金币',
      'earnedCoins': '🪙 +10 金币！',
      'alreadyCompleted': '关卡已完成',
      'buyCoins': '购买金币',
      'shop': '商店',
      'chooseHintMethod': '选择提示方式',
      // Motivational messages
      'perfectMemoryTop5': '🧠 完美记忆！你处于前5%！',
      'flawlessExceptional': '⭐ 无瑕疵！你的专注力非凡！',
      'accuracy100Champion': '🎯 100%准确！记忆冠军级别！',
      'perfectRecallNatural': '🏆 完美回忆！你是天生的！',
      'impeccableRazorSharp': '✨ 无可挑剔！你的记忆如刀锋般敏锐！',
      'outstandingBetter95': '🌟 出色！超越95%的玩家！',
      'excellentTop15': '💪 优秀！前15%的表现！',
      'greatAboveAverage': '👍 很棒！高于平均水平的记忆力！',
      'goodKeepPracticing': '📈 不错！继续练习！',
      'notBadImproving': '🎮 还不错！你在进步！',
      'everyAttemptStronger': '💡 每次尝试都让你更强大！',
      'watchAd': '观看广告',
      'watchAdForDoubleCoins': '观看广告获得双倍金币',
      'useCoins': '-20 金币',
      'notEnoughCoins': '金币不足！你需要 20 金币。',
      'noHintsRemaining': '没有剩余提示！',
      'hintsRemaining': '剩余提示',
      'currentCoins': '当前金币',
      'coinUses': '金币用途',
      'fillSquare': '填充方块',
      'hintDescription': '填充一个正确的方块颜色',
      'extraTime': '额外时间',
      'extraTimeDescription': '记忆时间增加5秒',
      'extraTimeOnlyMemorizing': '额外时间仅在记忆阶段可用',
      'extraTimeNotAvailable': '无时间限制关卡无法使用额外时间',
      'extraTimeAdded': '⏰ 已增加5秒！',
      'gridSize': '网格大小',
      'baseMemorizingTime': '基础记忆时间',
      'purchaseExtraTime': '购买额外时间',
      'extraTimePurchased': '已购买额外时间',
      'startLevel': '开始关卡',
      'start': '开始',
      'revealPattern': '显示图案',
      'revealPatternDescription': '显示正确答案3秒钟',
      'revealPatternOnlyColoring': '显示图案仅在填色时可用',
      'patternAlreadyRevealed': '图案正在显示中',
      'patternRevealed': '图案已显示',
      'noCoinUsesAvailable': '当前没有可用的金币用途',
      'settings': '设置',
      'bgm': '背景音乐',
      'soundEffects': '音效',
      'vibration': '震动',
      'language': '语言',
      'credits': '制作名单',
      'creditsTitle': '致谢',
      'bgmCredit': '背景音乐',
      'backgroundCredit': '背景动画',
      'soundEffectsCredit': '音效',
      'thankYou': '感谢游玩！',
      'tutorial': '游戏教程',
      'tutorialTitle': '🎮 记忆大师游戏教程',
      'anomalyGuide': '异变指南',
      'anomalyGuideTitle': '📖 异变指南',
      'anomalyGuideSubtitle': '点击异变查看演示',
      'tutorialStep1Title': '1️⃣ 记忆阶段',
      'tutorialStep1': '仔细观察彩色网格。在时间结束前记住每个方块的颜色！',
      'tutorialStep2Title': '2️⃣ 上色阶段',
      'tutorialStep2': '网格变成灰色！从调色板中选择颜色，点击方块重现图案。注意可能出现的异常效果（镜像、旋转等）！',
      'tutorialStep3Title': '3️⃣ 关卡进度',
      'tutorialStep3':
          '共120关，3种网格大小：2×2（1-40关）、3×3（41-80关）、4×4（81-120关）。每5关解锁新异常！',
      'tutorialStep4Title': '🔥 连胜奖励',
      'tutorialStep4': '连续通关可获得额外金币！1连胜：1.25倍，3连胜：1.5倍，5连胜：2倍（最高）！',
      'tutorialStep5Title': '💡 道具功能',
      'tutorialStep5': '使用金币获取提示（揭示方块）或显示图案。观看广告可免费获得提示！',
      'remaining': '剩余',
      'purchased': '已购买',
      'gain': '获得',
      'difficultyRise': '🔥 难度提升！ 🔥',
      'difficultyRiseMessage': '你已完成10个不同关卡！挑战升级！',
      'endingTitle': '🎉 恭喜你！🎉',
      'endingMessage': '感谢你游玩记忆大师！',
      'endingSubMessage': '我们的旅程还未结束...',
      'endingQuote': '每位大师都曾是初学者，每位专家都曾是业余者。',
      'backToHome': '返回主页',
      'continue': '继续',
      'about': '关于',
      'version': '版本',
      'privacyPolicy': '隐私政策',
      'termsOfService': '服务条款',
      'aboutApp': '关于记忆大师',
      'aboutDescription':
          '记忆大师是一款有趣且富有挑战性的游戏，旨在提高您的记忆力和认知能力。在120个独特关卡中测试您记忆和重现颜色图案的能力！',
      'developer': '开发者',
      'developerName': '色彩视觉工作室',
      'contact': '联系方式',
      'close': '关闭',
      'updateRequired': '需要更新',
      'updateRequiredMessage': '记忆大师有新版本可用。请更新以继续游戏。',
      'updateMandatory': '您必须更新才能继续游戏。',
      'updateNow': '立即更新',
      'updateLater': '稍后更新',
      'updateAvailable': '更新可用',
      'updateAvailableMessage': '有新版本可用！立即更新以获取最新功能和改进。',
      'later': '稍后',
      'noNetworkConnection': '无网络连接。请重试。',
      // Daily challenge
      'dailyChallenge': '每日挑战',
      'dailyChallengeCompleted': '每日挑战已完成 ✓',
      'dailyChallengeComplete': '🎉 每日挑战完成！',
      'dailyLevelTheme': '主题',
      'comeBackTomorrow': '明天再来挑战新的关卡！',
      'dailyReward': '每日奖励',
      'dailyRewardMessage': '你获得了 %s 金币！',
      'finished': '已完成',
      // Daily challenge themes
      'themeEasy': '简单',
      'themeSpeed': '速度',
      'themeComplex': '复杂',
      'themeRotation': '旋转',
      'themeWarmUp': '热身',
      'themeUltimate': '终极',
      'themeRelaxed': '轻松',
      'themeDaily': '每日',
      // Challenge modifiers
      'modifierMoreColors': '更多颜色 🎨',
      'modifierMirrorH': '水平镜像 ↔',
      'modifierMirrorV': '垂直镜像 ↕',
      'modifierRotate90CW': '顺时针旋转 90° ↻',
      'modifierRotate90CCW': '逆时针旋转 90° ↺',
      'modifierRotate180CW': '顺时针旋转 180° ↻',
      'modifierRotate180CCW': '逆时针旋转 180° ↺',
      'modifierRotate270CW': '顺时针旋转 270° ↻',
      'modifierRotate270CCW': '逆时针旋转 270° ↺',
      'modifierCountdown': '倒计时 ⏱',
      'modifierAppear': '異變出現！',
      // New power-ups
      'lockSquare': '锁定方块',
      'lockSquareDescription': '锁定一个正确放置的方块颜色',
      'lockOnlyColoring': '锁定仅在填色时可用',
      'noSquaresToLock': '没有可锁定的正确方块！',
      'squareLocked': '🔒 方块已锁定！',
      'squares': '个方块',
      // Anomaly descriptions
      'newAnomalyTitle': '新异变解锁！',
      'anomalyMoreColorsDesc': '从此关卡开始，某些回合可能会有9种或12种颜色，而不是6种。请密切关注扩展的调色板！',
      'anomalyMirrorHDesc': '填色时，图案可能会水平翻转（左右镜像）。要学会反向思考！',
      'anomalyMirrorVDesc': '填色时，图案可能会垂直翻转（上下镜像）。注意翻转！',
      'anomalyRotate90Desc': '填色时，图案可能会旋转90度。准备好迎接四分之一转！',
      'anomalyRotate180Desc': '填色时，图案可能会旋转180度。一切都会颠倒过来！',
      'anomalyRotate270Desc': '填色时，图案可能会旋转270度。几乎是完整的旋转！',
      'anomalyCountdownDesc': '填色时将出现时间限制！在时间耗尽之前完成图案！',
      'gridChange3x3Desc': '网格扩展为3x3！所有异变已重置。在新挑战出现之前享受这段轻松时光！',
      'gridChange4x4Desc': '网格扩展为4x4！所有异变再次重置。在异变回归之前掌握更大的网格！',
      'gridChange3x3Title': '3x3 网格 🔷',
      'gridChange4x4Title': '4x4 网格 🔶',
      'gridChangeTitle': '网格升级！',
      'anomaliesReset': '异变重置',
      'tapToContinue': '点击继续',
      'returnToLevels': '返回关卡',
      'demoButton': '演示',
      'demoBeforeLabel': '之前',
      'demoAfterLabel': '之后',
    },
    'zh_TW': {
      'appTitle': '記憶大師',
      'startGame': '開始遊戲',
      'understand': '明白了！',
      'level': '關卡',
      'memorize': '👀 記憶',
      'seconds': '秒',
      'noTimeLimit': '無時間限制',
      'challenge': '開始挑戰！',
      'colorSquares': '🎨 給方塊上色！',
      'selectColor': '選擇顏色並點擊方塊：',
      'hint': '提示',
      'submit': '提交',
      'perfect': '🎉 完美！關卡 %s 完成！',
      'notQuite': '😅 差一點！',
      'accuracy': '準確率',
      'levelAccuracy': '關卡準確率',
      'overallAccuracy': '總體準確率',
      'nextLevel': '下一關',
      'retryLevel': '重試關卡',
      'exit': '返回',
      'playAgain': '再玩一次',
      'nextLevelInfo': '下一關：關卡 %s（%sx%s 網格）',
      'completedAll': '🏆 你完成了所有關卡！',
      'hintLoading': '提示廣告載入中，請稍候...',
      'hintApplied': '💡 一個方塊已填充正確顏色！',
      'allCorrect': '所有方塊都已正確！',
      'yourAnswer': '你的答案',
      'correctAnswer': '正確答案',
      'coins': '金幣',
      'earnedCoins': '🪙 +10 金幣！',
      'alreadyCompleted': '關卡已完成',
      'buyCoins': '購買金幣',
      'shop': '商店',
      'chooseHintMethod': '選擇提示方式',
      // Motivational messages
      'perfectMemoryTop5': '🧠 完美記憶！你處於前5%！',
      'flawlessExceptional': '⭐ 無瑕疵！你的專注力非凡！',
      'accuracy100Champion': '🎯 100%準確！記憶冠軍級別！',
      'perfectRecallNatural': '🏆 完美回憶！你是天生的！',
      'impeccableRazorSharp': '✨ 無可挑剔！你的記憶如刀鋒般敏銳！',
      'outstandingBetter95': '🌟 出色！超越95%的玩家！',
      'excellentTop15': '💪 優秀！前15%的表現！',
      'greatAboveAverage': '👍 很棒！高於平均水平的記憶力！',
      'goodKeepPracticing': '📈 不錯！繼續練習！',
      'notBadImproving': '🎮 還不錯！你在進步！',
      'everyAttemptStronger': '💡 每次嘗試都讓你更強大！',
      'watchAd': '觀看廣告',
      'watchAdForDoubleCoins': '觀看廣告獲得雙倍金幣',
      'useCoins': '-20 金幣',
      'notEnoughCoins': '金幣不足！你需要 20 金幣。',
      'noHintsRemaining': '沒有剩餘提示！',
      'hintsRemaining': '剩餘提示',
      'currentCoins': '當前金幣',
      'coinUses': '金幣用途',
      'fillSquare': '填充方塊',
      'hintDescription': '填充一個正確的方塊顏色',
      'extraTime': '額外時間',
      'extraTimeDescription': '記憶時間增加5秒',
      'extraTimeOnlyMemorizing': '額外時間僅在記憶階段可用',
      'extraTimeNotAvailable': '無時間限制關卡無法使用額外時間',
      'extraTimeAdded': '⏰ 已增加5秒！',
      'gridSize': '網格大小',
      'baseMemorizingTime': '基礎記憶時間',
      'purchaseExtraTime': '購買額外時間',
      'extraTimePurchased': '已購買額外時間',
      'startLevel': '開始關卡',
      'start': '開始',
      'revealPattern': '顯示圖案',
      'revealPatternDescription': '顯示正確答案3秒鐘',
      'revealPatternOnlyColoring': '顯示圖案僅在填色時可用',
      'patternAlreadyRevealed': '圖案正在顯示中',
      'patternRevealed': '圖案已顯示',
      'noCoinUsesAvailable': '當前沒有可用的金幣用途',
      'settings': '設置',
      'bgm': '背景音樂',
      'soundEffects': '音效',
      'vibration': '震動',
      'language': '語言',
      'credits': '製作名單',
      'creditsTitle': '致謝',
      'bgmCredit': '背景音樂',
      'backgroundCredit': '背景動畫',
      'soundEffectsCredit': '音效',
      'thankYou': '感謝遊玩！',
      'tutorial': '遊戲教學',
      'tutorialTitle': '🎮 記憶大師遊戲教學',
      'anomalyGuide': '異變指南',
      'anomalyGuideTitle': '📖 異變指南',
      'anomalyGuideSubtitle': '點擊異變查看演示',
      'tutorialStep1Title': '1️⃣ 記憶階段',
      'tutorialStep1': '仔細觀察彩色網格。在時間結束前記住每個方塊的顏色！',
      'tutorialStep2Title': '2️⃣ 上色階段',
      'tutorialStep2': '網格變成灰色！從調色板中選擇顏色，點擊方塊重現圖案。注意可能出現的異常效果（鏡像、旋轉等）！',
      'tutorialStep3Title': '3️⃣ 關卡進度',
      'tutorialStep3':
          '共120關，3種網格大小：2×2（1-40關）、3×3（41-80關）、4×4（81-120關）。每5關解鎖新異常！',
      'tutorialStep4Title': '🔥 連勝獎勵',
      'tutorialStep4': '連續通關可獲得額外金幣！1連勝：1.25倍，3連勝：1.5倍，5連勝：2倍（最高）！',
      'tutorialStep5Title': '💡 道具功能',
      'tutorialStep5': '使用金幣獲取提示（揭示方塊）或顯示圖案。觀看廣告可免費獲得提示！',
      'remaining': '剩餘',
      'purchased': '已購買',
      'gain': '獲得',
      'difficultyRise': '🔥 難度提升！ 🔥',
      'difficultyRiseMessage': '你已完成10個不同關卡！挑戰升級！',
      'endingTitle': '🎉 恭喜你！🎉',
      'endingMessage': '感謝你遊玩記憶大師！',
      'endingSubMessage': '我們的旅程還未結束...',
      'endingQuote': '每位大師都曾是初學者，每位專家都曾是業餘者。',
      'backToHome': '返回主頁',
      'continue': '繼續',
      'about': '關於',
      'version': '版本',
      'privacyPolicy': '隱私權政策',
      'termsOfService': '服務條款',
      'aboutApp': '關於記憶大師',
      'aboutDescription':
          '記憶大師是一款有趣且富有挑戰性的遊戲，旨在提高您的記憶力和認知能力。在120個獨特關卡中測試您記憶和重現顏色圖案的能力！',
      'developer': '開發者',
      'developerName': '色彩視覺工作室',
      'contact': '聯絡方式',
      'close': '關閉',
      'updateRequired': '需要更新',
      'updateRequiredMessage': '記憶大師有新版本可用。請更新以繼續遊戲。',
      'updateMandatory': '您必須更新才能繼續遊戲。',
      'updateNow': '立即更新',
      'updateLater': '稍後更新',
      'updateAvailable': '更新可用',
      'updateAvailableMessage': '有新版本可用！立即更新以獲取最新功能和改進。',
      'later': '稍後',
      'noNetworkConnection': '無網路連線。請重試。',
      // Daily challenge
      'dailyChallenge': '每日挑戰',
      'dailyChallengeCompleted': '每日挑戰已完成 ✓',
      'dailyChallengeComplete': '🎉 每日挑戰完成！',
      'dailyLevelTheme': '主題',
      'comeBackTomorrow': '明天再來挑戰新的關卡！',
      'dailyReward': '每日獎勵',
      'dailyRewardMessage': '你獲得了 %s 金幣！',
      'finished': '已完成',
      // Daily challenge themes
      'themeEasy': '簡單',
      'themeSpeed': '速度',
      'themeComplex': '複雜',
      'themeRotation': '旋轉',
      'themeWarmUp': '熱身',
      'themeUltimate': '終極',
      'themeRelaxed': '輕鬆',
      'themeDaily': '每日',
      // Challenge modifiers
      'modifierMoreColors': '更多顏色 🎨',
      'modifierMirrorH': '水平鏡像 ↔',
      'modifierMirrorV': '垂直鏡像 ↕',
      'modifierRotate90CW': '順時針旋轉 90° ↻',
      'modifierRotate90CCW': '逆時針旋轉 90° ↺',
      'modifierRotate180CW': '順時針旋轉 180° ↻',
      'modifierRotate180CCW': '逆時針旋轉 180° ↺',
      'modifierRotate270CW': '順時針旋轉 270° ↻',
      'modifierRotate270CCW': '逆時針旋轉 270° ↺',
      'modifierCountdown': '倒計時 ⏱',
      'modifierAppear': '異變出現！',
      // New power-ups
      'lockSquare': '鎖定方塊',
      'lockSquareDescription': '鎖定一個正確放置的方塊顏色',
      'lockOnlyColoring': '鎖定僅在填色時可用',
      'noSquaresToLock': '沒有可鎖定的正確方塊！',
      'squareLocked': '🔒 方塊已鎖定！',
      'squares': '個方塊',
      // Anomaly descriptions
      'newAnomalyTitle': '新異變解鎖！',
      'anomalyMoreColorsDesc': '從此關卡開始，某些回合可能會有9種或12種顏色，而不是6種。請密切關注擴展的調色板！',
      'anomalyMirrorHDesc': '填色時，圖案可能會水平翻轉（左右鏡像）。要學會反向思考！',
      'anomalyMirrorVDesc': '填色時，圖案可能會垂直翻轉（上下鏡像）。注意翻轉！',
      'anomalyRotate90Desc': '填色時，圖案可能會旋轉90度。準備好迎接四分之一轉！',
      'anomalyRotate180Desc': '填色時，圖案可能會旋轉180度。一切都會顛倒過來！',
      'anomalyRotate270Desc': '填色時，圖案可能會旋轉270度。幾乎是完整的旋轉！',
      'anomalyCountdownDesc': '填色時將出現時間限制！在時間耗盡之前完成圖案！',
      'gridChange3x3Desc': '網格擴展為3x3！所有異變已重置。在新挑戰出現之前享受這段輕鬆時光！',
      'gridChange4x4Desc': '網格擴展為4x4！所有異變再次重置。在異變回歸之前掌握更大的網格！',
      'gridChange3x3Title': '3x3 網格 🔷',
      'gridChange4x4Title': '4x4 網格 🔶',
      'gridChangeTitle': '網格升級！',
      'anomaliesReset': '異變重置',
      'tapToContinue': '點擊繼續',
      'returnToLevels': '返回關卡',
      'demoButton': '演示',
      'demoBeforeLabel': '之前',
      'demoAfterLabel': '之後',
    },
  };

  static String currentLanguage = 'en';

  static String translate(String key, [List<String>? params]) {
    String text = _localizedValues[currentLanguage]?[key] ?? key;
    if (params != null) {
      for (int i = 0; i < params.length; i++) {
        text = text.replaceFirst('%s', params[i]);
      }
    }
    return text;
  }

  static void setLanguage(String lang) {
    currentLanguage = lang;
  }
}

// Sound Manager
class SoundManager {
  // Use a pool of players for each sound to allow overlapping playback
  static final Map<String, List<AudioPlayer>> _playerPools = {};
  static final Map<String, int> _currentPlayerIndex = {};
  static final Set<String> _initializingPools =
      {}; // Track pools being initialized
  static bool _isDisposed = false; // Track if manager has been disposed
  static const int _poolSize = 3; // Allow up to 3 overlapping sounds per type
  static final Set<AudioPlayer> _disposedPlayers =
      {}; // Track disposed players to avoid using them

  // Check if a player is valid and not disposed
  static bool _isPlayerValid(AudioPlayer? player) {
    if (player == null) return false;
    if (_disposedPlayers.contains(player)) return false;
    try {
      // Try to access player state - if it throws, player is disposed
      final _ = player.state;
      return true;
    } catch (e) {
      // Player is likely disposed
      _disposedPlayers.add(player);
      return false;
    }
  }

  static Future<void> playSound(String soundName) async {
    if (!_MyAppState.soundEffectsEnabled) return;
    if (_isDisposed) return; // Don't play if disposed

    try {
      // Check if pool is currently being initialized by another call
      if (_initializingPools.contains(soundName)) {
        // Skip this sound - pool is being initialized
        return;
      }

      // Initialize pool for this sound if it doesn't exist
      if (!_playerPools.containsKey(soundName)) {
        // Mark as initializing to prevent race conditions
        _initializingPools.add(soundName);

        try {
          _playerPools[soundName] = [];
          _currentPlayerIndex[soundName] = 0;

          // Create pool of players
          for (int i = 0; i < _poolSize; i++) {
            if (_isDisposed) break; // Stop if disposed during initialization

            AudioPlayer? player;
            try {
              player = AudioPlayer();
              await player.setPlayerMode(PlayerMode.lowLatency);
              await player.setAudioContext(
                AudioContext(
                  iOS: AudioContextIOS(
                    category: AVAudioSessionCategory.playback,
                    options: {AVAudioSessionOptions.mixWithOthers},
                  ),
                  android: AudioContextAndroid(
                    isSpeakerphoneOn: false,
                    stayAwake: false,
                    contentType: AndroidContentType.sonification,
                    usageType: AndroidUsageType.game,
                    audioFocus: AndroidAudioFocus.none,
                  ),
                ),
              );

              if (!_isDisposed && _isPlayerValid(player)) {
                _playerPools[soundName]!.add(player);
              } else {
                // Dispose player if it's invalid or disposed
                // Player is guaranteed to be non-null here due to flow analysis
                try {
                  player.dispose();
                } catch (e) {
                  debugPrint('Error disposing player during init: $e');
                }
              }
            } catch (e) {
              debugPrint(
                'Error initializing sound player $i for $soundName: $e',
              );
              // Dispose player if creation failed
              if (player != null) {
                try {
                  player.dispose();
                } catch (e2) {
                  debugPrint('Error disposing failed player: $e2');
                }
              }
            }
          }

          // If pool creation failed completely, remove the entry
          if (_playerPools[soundName]!.isEmpty) {
            _playerPools.remove(soundName);
            _currentPlayerIndex.remove(soundName);
          }
        } finally {
          _initializingPools.remove(soundName);
        }
      }

      if (_isDisposed) return; // Check again after initialization

      final pool = _playerPools[soundName];
      if (pool == null || pool.isEmpty) return;

      // Clean up any invalid players from the pool
      pool.removeWhere((player) => !_isPlayerValid(player));

      if (pool.isEmpty) {
        _playerPools.remove(soundName);
        _currentPlayerIndex.remove(soundName);
        return;
      }

      // Get next player in round-robin fashion
      final index = _currentPlayerIndex[soundName] ?? 0;
      final player = pool[index % pool.length];
      _currentPlayerIndex[soundName] = (index + 1) % pool.length;

      // Validate player before use
      if (!_isPlayerValid(player)) {
        // Remove invalid player and try next one
        pool.remove(player);
        _disposedPlayers.add(player);
        if (pool.isEmpty) {
          _playerPools.remove(soundName);
          _currentPlayerIndex.remove(soundName);
          return;
        }
        // Try with next player
        final nextIndex = _currentPlayerIndex[soundName] ?? 0;
        final nextPlayer = pool[nextIndex % pool.length];
        _currentPlayerIndex[soundName] = (nextIndex + 1) % pool.length;
        _playSoundAsync(nextPlayer, soundName);
        return;
      }

      // Play sound - use separate async to not block
      _playSoundAsync(player, soundName);
    } catch (e) {
      debugPrint('SoundManager error for $soundName: $e');
    }
  }

  static Future<void> _playSoundAsync(
    AudioPlayer player,
    String soundName,
  ) async {
    // Check disposed state and player validity before each operation
    if (_isDisposed) return;
    if (!_isPlayerValid(player)) {
      _disposedPlayers.add(player);
      return;
    }

    try {
      // Stop if playing, then play new sound
      // Check again after async operation
      if (!_isDisposed && _isPlayerValid(player)) {
        try {
          await player.stop();
        } catch (e) {
          debugPrint('Error stopping player for $soundName: $e');
          // If stop fails, player might be disposed
          _disposedPlayers.add(player);
          return;
        }
      }

      // Final check before playing
      if (!_isDisposed && _isPlayerValid(player)) {
        try {
          await player.play(AssetSource('sound_effect/$soundName'));
        } catch (e) {
          debugPrint('Error playing sound $soundName: $e');
          // If play fails, mark player as potentially invalid
          // Don't add to disposed set yet - might be temporary issue
        }
      }
    } catch (e) {
      debugPrint('Error in _playSoundAsync for $soundName: $e');
      // Mark player as potentially disposed if we get unexpected errors
      try {
        if (!_isPlayerValid(player)) {
          _disposedPlayers.add(player);
        }
      } catch (_) {
        // Player is definitely disposed
        _disposedPlayers.add(player);
      }
    }
  }

  static void dispose() {
    _isDisposed = true;
    _initializingPools.clear();

    for (var pool in _playerPools.values) {
      for (var player in pool) {
        try {
          if (_isPlayerValid(player)) {
            try {
              player.stop();
            } catch (e) {
              debugPrint('Error stopping player during dispose: $e');
            }
          }
        } catch (e) {
          debugPrint('Error checking player state during dispose: $e');
        }

        try {
          player.dispose();
          _disposedPlayers.add(player);
        } catch (e) {
          debugPrint('Error disposing player: $e');
        }
      }
    }
    _playerPools.clear();
    _currentPlayerIndex.clear();
  }

  // Reset disposed state (call when app restarts)
  static void reset() {
    _isDisposed = false;
    _disposedPlayers.clear();
  }
}

// Analytics Manager
class AnalyticsService {
  static final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;
  static final FirebaseAnalyticsObserver observer = FirebaseAnalyticsObserver(
    analytics: _analytics,
  );

  // Track level events
  static Future<void> logLevelStart(int level, int gridSize) async {
    try {
      await _analytics.logEvent(
        name: 'level_start',
        parameters: {'level': level, 'grid_size': gridSize},
      );
    } catch (e) {
      // Silently handle analytics errors to prevent app crashes
      debugPrint('Analytics error: $e');
    }
  }

  static Future<void> logLevelComplete(
    int level,
    double accuracy,
    bool perfect,
  ) async {
    try {
      await _analytics.logEvent(
        name: 'level_complete',
        parameters: {
          'level': level,
          'accuracy': accuracy,
          'perfect': perfect.toString(),
        },
      );
    } catch (e) {
      // Silently handle analytics errors to prevent app crashes
      debugPrint('Analytics error: $e');
    }
  }

  static Future<void> logLevelFailed(int level, double accuracy) async {
    try {
      await _analytics.logEvent(
        name: 'level_failed',
        parameters: {'level': level, 'accuracy': accuracy},
      );
    } catch (e) {
      // Silently handle analytics errors to prevent app crashes
      debugPrint('Analytics error: $e');
    }
  }

  // Track hint usage
  static Future<void> logHintUsed(String method, int level) async {
    try {
      await _analytics.logEvent(
        name: 'hint_used',
        parameters: {
          'method': method, // 'ad' or 'coins'
          'level': level,
        },
      );
    } catch (e) {
      // Silently handle analytics errors to prevent app crashes
      debugPrint('Analytics error: $e');
    }
  }

  // Track coin usage for various features
  static Future<void> logCoinUse(String useType, int level, int cost) async {
    try {
      await _analytics.logEvent(
        name: 'coin_use',
        parameters: {
          'use_type': useType, // 'hint', 'extra_time', 'reveal_pattern'
          'level': level,
          'cost': cost,
        },
      );
    } catch (e) {
      debugPrint('Analytics error: $e');
    }
  }

  // Track purchases
  static Future<void> logCoinPurchase(int coins, String price) async {
    try {
      await _analytics.logEvent(
        name: 'coin_purchase',
        parameters: {'coins': coins, 'price': price},
      );
    } catch (e) {
      // Silently handle analytics errors to prevent app crashes
      debugPrint('Analytics error: $e');
    }
  }

  // Track settings changes
  static Future<void> logSettingChanged(String setting, bool enabled) async {
    try {
      await _analytics.logEvent(
        name: 'setting_changed',
        parameters: {'setting': setting, 'enabled': enabled.toString()},
      );
    } catch (e) {
      // Silently handle analytics errors to prevent app crashes
      debugPrint('Analytics error: $e');
    }
  }

  static Future<void> logLanguageChanged(String language) async {
    try {
      await _analytics.logEvent(
        name: 'language_changed',
        parameters: {'language': language},
      );
    } catch (e) {
      // Silently handle analytics errors to prevent app crashes
      debugPrint('Analytics error: $e');
    }
  }

  // Track tutorial
  static Future<void> logTutorialOpened() async {
    try {
      await _analytics.logEvent(name: 'tutorial_opened');
    } catch (e) {
      // Silently handle analytics errors to prevent app crashes
      debugPrint('Analytics error: $e');
    }
  }

  // Track shop
  static Future<void> logShopOpened() async {
    try {
      await _analytics.logEvent(name: 'shop_opened');
    } catch (e) {
      // Silently handle analytics errors to prevent app crashes
      debugPrint('Analytics error: $e');
    }
  }

  // Track game completion
  static Future<void> logGameCompleted() async {
    try {
      await _analytics.logEvent(name: 'game_completed');
    } catch (e) {
      // Silently handle analytics errors to prevent app crashes
      debugPrint('Analytics error: $e');
    }
  }

  // Track user properties
  static Future<void> setTotalCoins(int coins) async {
    try {
      await _analytics.setUserProperty(
        name: 'total_coins',
        value: coins.toString(),
      );
    } catch (e) {
      // Silently handle analytics errors to prevent app crashes
      debugPrint('Analytics error: $e');
    }
  }

  static Future<void> setHighestLevel(int level) async {
    try {
      await _analytics.setUserProperty(
        name: 'highest_level',
        value: level.toString(),
      );
    } catch (e) {
      // Silently handle analytics errors to prevent app crashes
      debugPrint('Analytics error: $e');
    }
  }
}

// Global language notifier to trigger rebuilds across all pages
final ValueNotifier<String> languageNotifier = ValueNotifier<String>('en');

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock screen orientation to portrait only
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize Firebase
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    debugPrint('Firebase initialized successfully');
  } catch (e) {
    debugPrint('Firebase initialization error: $e');
    // Continue app execution even if Firebase fails
  }

  // Request App Tracking Transparency permission on iOS before initializing ads
  if (Platform.isIOS) {
    try {
      final status = await AppTrackingTransparency.trackingAuthorizationStatus;
      if (status == TrackingStatus.notDetermined) {
        // Wait a bit for the app to be ready before showing the dialog
        await Future.delayed(const Duration(milliseconds: 500));
        await AppTrackingTransparency.requestTrackingAuthorization();
      }
      debugPrint('ATT status: $status');
    } catch (e) {
      debugPrint('ATT request error: $e');
      // Continue app execution even if ATT fails
    }
  }

  // Initialize Mobile Ads
  try {
    await MobileAds.instance.initialize();
    debugPrint('Mobile Ads initialized successfully');
  } catch (e) {
    debugPrint('Mobile Ads initialization error: $e');
    // Continue app execution even if Mobile Ads fails
  }

  // Request user consent for GDPR/CCPA compliance (UMP SDK)
  try {
    await ConsentService().requestConsent();
    debugPrint('Consent request completed');
  } catch (e) {
    debugPrint('Consent request error: $e');
    // Continue app execution even if consent fails
  }

  runApp(
    DevicePreview(
      enabled: false, //kDebugMode, // Only enable in debug mode
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  static _MyAppState? of(BuildContext context) {
    return context.findAncestorStateOfType<_MyAppState>();
  }

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  static bool bgmEnabled = true;
  static bool soundEffectsEnabled = true;
  static bool vibrationEnabled = true;
  static final AudioPlayer _bgmPlayer = AudioPlayer();
  static bool _isBgmInitialized = false;
  bool _wasPlayingBeforeBackground = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    SoundManager.reset(); // Reset sound manager state on app start
    _loadSettingsAndInitializeBgm();
  }

  Future<void> _loadSettingsAndInitializeBgm() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Load language preference first
      final initialLanguage = await LocaleService.getInitialLanguage();
      AppLocalizations.setLanguage(initialLanguage);
      languageNotifier.value = initialLanguage;

      if (mounted) {
        setState(() {
          bgmEnabled = prefs.getBool('bgmEnabled') ?? true;
          soundEffectsEnabled = prefs.getBool('soundEffectsEnabled') ?? true;
          vibrationEnabled = prefs.getBool('vibrationEnabled') ?? true;
        });
      }
      await _initializeBgm();
    } catch (e) {
      debugPrint('Error loading settings: $e');
      // Continue app execution with default settings
      if (mounted) {
        setState(() {
          bgmEnabled = true;
          soundEffectsEnabled = true;
          vibrationEnabled = true;
        });
      }
    }
  }

  Future<void> _initializeBgm() async {
    if (_isBgmInitialized) return;
    _isBgmInitialized = true;

    try {
      // Validate player is still valid
      try {
        final _ = _bgmPlayer.state;
      } catch (e) {
        debugPrint('BGM player invalid during initialization: $e');
        return;
      }

      // Configure player for background music
      await _bgmPlayer.setReleaseMode(ReleaseMode.loop);
      await _bgmPlayer.setPlayerMode(PlayerMode.mediaPlayer);
      await _bgmPlayer.setVolume(1.0);

      if (bgmEnabled) {
        try {
          await _bgmPlayer.play(
            AssetSource(
              'music/game-music-puzzle-strategy-arcade-technology-301226.mp3',
            ),
          );
        } catch (e) {
          debugPrint('BGM play error during initialization: $e');
          // Continue app execution even if BGM fails
        }
      }
    } catch (e) {
      debugPrint('BGM initialization error: $e');
      // Continue app execution even if BGM fails
    }
  }

  static Future<void> toggleBgm(bool enabled) async {
    try {
      // Validate player state before operations
      try {
        final currentState = _bgmPlayer.state;
        if (enabled) {
          if (currentState == PlayerState.paused) {
            await _bgmPlayer.resume();
          } else if (currentState == PlayerState.stopped ||
              currentState == PlayerState.completed) {
            await _bgmPlayer.play(
              AssetSource(
                'music/game-music-puzzle-strategy-arcade-technology-301226.mp3',
              ),
            );
          }
        } else {
          if (currentState == PlayerState.playing) {
            await _bgmPlayer.pause();
          }
        }
      } catch (e) {
        debugPrint('Error checking BGM state in toggleBgm: $e');
        // If state check fails, try direct operations with error handling
        if (enabled) {
          try {
            await _bgmPlayer.resume();
          } catch (e2) {
            debugPrint('Error resuming BGM: $e2');
          }
        } else {
          try {
            await _bgmPlayer.pause();
          } catch (e2) {
            debugPrint('Error pausing BGM: $e2');
          }
        }
      }
    } catch (e) {
      debugPrint('Error in toggleBgm: $e');
    }
  }

  void setLanguage(String lang) async {
    // Save language preference to SharedPreferences
    await LocaleService.saveLanguage(lang);

    setState(() {
      AppLocalizations.setLanguage(lang);
      languageNotifier.value = lang; // Notify all listeners
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached) {
      // App is going to background - pause music if playing
      _pauseBgmIfPlaying();
    } else if (state == AppLifecycleState.resumed) {
      // App is coming back to foreground - resume music if it was playing
      _resumeBgmIfWasPlaying();
    }
  }

  Future<void> _pauseBgmIfPlaying() async {
    try {
      // Check if music is currently playing
      PlayerState? currentState;
      try {
        currentState = _bgmPlayer.state;
      } catch (e) {
        debugPrint('Error getting BGM state in _pauseBgmIfPlaying: $e');
        // If we can't get state, player might be disposed
        return;
      }

      debugPrint(
        'BGM pause check: Current state = $currentState, _wasPlayingBeforeBackground = $_wasPlayingBeforeBackground',
      );

      if (currentState == PlayerState.playing) {
        // Only pause if actually playing, and remember we were playing
        _wasPlayingBeforeBackground = true;
        try {
          await _bgmPlayer.pause();
          debugPrint('BGM paused: App went to background, flag set to true');
        } catch (e) {
          debugPrint('Error pausing BGM: $e');
          // Keep flag as true since we intended to pause
        }
      } else if (currentState == PlayerState.paused) {
        // Already paused - don't reset the flag, keep it as is
        // This handles multiple lifecycle state changes (paused -> inactive -> detached)
        debugPrint(
          'BGM already paused: Keeping flag as $_wasPlayingBeforeBackground',
        );
      } else {
        // Stopped or completed - reset flag only if we haven't already set it
        if (!_wasPlayingBeforeBackground) {
          _wasPlayingBeforeBackground = false;
          debugPrint(
            'BGM pause skipped: Not playing (state: $currentState), flag set to false',
          );
        } else {
          debugPrint(
            'BGM pause skipped: Not playing (state: $currentState), keeping flag as true',
          );
        }
      }
    } catch (e) {
      debugPrint('Error pausing BGM on background: $e');
      // Don't reset flag on error - might have been playing before
    }
  }

  Future<void> _resumeBgmIfWasPlaying() async {
    if (!_wasPlayingBeforeBackground) {
      debugPrint('BGM resume skipped: Music was not playing before background');
      return;
    }

    if (!bgmEnabled) {
      debugPrint('BGM resume skipped: BGM is disabled');
      _wasPlayingBeforeBackground = false;
      return;
    }

    try {
      // Check current player state with error handling
      PlayerState? currentState;
      try {
        currentState = _bgmPlayer.state;
      } catch (e) {
        debugPrint('Error getting BGM state in _resumeBgmIfWasPlaying: $e');
        // If we can't get state, player might be disposed
        _wasPlayingBeforeBackground = false;
        return;
      }

      debugPrint(
        'BGM resume attempt: Current state = $currentState, bgmEnabled = $bgmEnabled',
      );

      if (currentState == PlayerState.paused) {
        // Player is paused, use resume
        try {
          await _bgmPlayer.resume();
          debugPrint('BGM resumed: App returned to foreground');
          _wasPlayingBeforeBackground = false;
        } catch (e) {
          debugPrint('Error resuming BGM: $e');
          // Try to play from scratch if resume fails
          await _restartBgm();
        }
      } else if (currentState == PlayerState.stopped ||
          currentState == PlayerState.completed) {
        // Player was stopped, need to play again
        await _restartBgm();
      } else if (currentState == PlayerState.playing) {
        // Already playing - just reset flag
        debugPrint('BGM already playing: App returned to foreground');
        _wasPlayingBeforeBackground = false;
      } else {
        debugPrint('BGM resume skipped: Unexpected state $currentState');
        _wasPlayingBeforeBackground = false;
      }
    } catch (e) {
      debugPrint('Error resuming BGM on foreground: $e');
      // Try to play from scratch if resume fails
      await _restartBgm();
    }
  }

  Future<void> _restartBgm() async {
    try {
      await _bgmPlayer.play(
        AssetSource(
          'music/game-music-puzzle-strategy-arcade-technology-301226.mp3',
        ),
      );
      debugPrint('BGM restarted: App returned to foreground');
      _wasPlayingBeforeBackground = false;
    } catch (e) {
      debugPrint('Error restarting BGM: $e');
      _wasPlayingBeforeBackground = false;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    // Dispose BGM player safely
    try {
      _bgmPlayer.stop();
    } catch (e) {
      debugPrint('Error stopping BGM during dispose: $e');
    }
    try {
      _bgmPlayer.dispose();
    } catch (e) {
      debugPrint('Error disposing BGM player: $e');
    }
    // Dispose sound manager
    SoundManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      builder: DevicePreview.appBuilder,
      title: AppLocalizations.translate('appTitle'),
      theme: ThemeData(
        primarySwatch: Colors.purple,
        fontFamily: 'LXGWMarkerGothic',
        scaffoldBackgroundColor: Colors.black, // Fallback background color
        // Flutter will automatically fallback to system font if custom font fails to load
      ),
      home: const HomePage(),
      // Connect Firebase Analytics to track screen views automatically
      navigatorObservers: [AnalyticsService.observer],
      // Remove debug banner for cleaner screenshots
      debugShowCheckedModeBanner: false,
    );
  }
}

// Home Page with Start Game Button
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Timer? _updateCheckTimer;

  @override
  void initState() {
    super.initState();
    languageNotifier.addListener(_onLanguageChanged);
    // Defer update checks until after the first frame is rendered
    // This ensures the UI appears immediately and prevents splash screen hang
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Check for app updates after UI is rendered
      _checkForUpdates();
      // Set up periodic update checks (every 6 hours)
      _startPeriodicUpdateChecks();
    });
  }

  void _showSettingsDialog() {
    Navigator.push(
      context,
      FadePageRoute(
        page: SettingsPage(
          onLanguageChanged: () {
            setState(
              () {},
            ); // Language is already set before this callback is called
          },
          onShowTutorial: () => showTutorialDialog(context),
        ),
      ),
    );
  }

  /// Checks if an update is required and shows a blocking dialog if needed
  /// Also checks for optional updates
  Future<void> _checkForUpdates() async {
    // Wait a bit for the UI to fully initialize
    await Future.delayed(const Duration(milliseconds: 1000));

    try {
      debugPrint('Starting version check...');

      // First check for mandatory updates with timeout
      bool updateRequired = false;
      try {
        updateRequired = await VersionCheckService.isUpdateRequired().timeout(
          const Duration(seconds: 8),
        );
      } on TimeoutException {
        debugPrint('Version check timed out - allowing app to continue');
        updateRequired = false; // Don't block app if check times out
      } catch (e) {
        debugPrint('Version check error: $e - allowing app to continue');
        updateRequired = false; // Don't block app on error
      }

      debugPrint('Version check result: updateRequired = $updateRequired');

      if (updateRequired && mounted) {
        debugPrint('Showing update required dialog...');
        _showUpdateRequiredDialog();
        return; // Don't check for optional updates if mandatory update is required
      }

      // Check for optional updates (only if no mandatory update is required)
      if (mounted) {
        await _checkForOptionalUpdate();
      }
    } catch (e, stackTrace) {
      debugPrint('Error checking for updates: $e');
      debugPrint('Stack trace: $stackTrace');
      // On error, allow app to continue (fail gracefully)
    }
  }

  /// Checks for optional updates and automatically triggers In-App Update if available
  Future<void> _checkForOptionalUpdate() async {
    try {
      debugPrint('Checking for optional updates...');

      // Always check Google Play In-App Update API directly
      // This detects updates based on versionCode (build number), not just version name
      // This is important for build-only updates (e.g., 1.0.11+18 → 1.0.11+19)
      await _tryInAppUpdate();

      // Also check Firebase Remote Config for version name-based updates
      // This is useful for major/minor version updates (e.g., 1.0.11 → 1.0.12)
      UpdateInfo? updateInfo;
      try {
        updateInfo = await VersionCheckService.checkForOptionalUpdate().timeout(
          const Duration(seconds: 8),
        );
      } on TimeoutException {
        debugPrint(
          'Remote Config update check timed out - continuing normally',
        );
        // Don't return - In-App Update API check already happened above
      } catch (e) {
        debugPrint('Remote Config update check error: $e');
        // Don't return - In-App Update API check already happened above
      }

      debugPrint('Remote Config update check result: $updateInfo');

      // If Remote Config also indicates an update, try In-App Update again
      // (In-App Update API might have already triggered, but this ensures we catch it)
      if (updateInfo != null && updateInfo.updateAvailable && mounted) {
        debugPrint(
          'Remote Config indicates update available: ${updateInfo.latestVersion}',
        );
        // In-App Update API already checked above, but check again if Remote Config says update available
        await _tryInAppUpdate();
      }
    } catch (e, stackTrace) {
      debugPrint('Error checking for optional updates: $e');
      debugPrint('Stack trace: $stackTrace');
    }
  }

  /// Automatically triggers Google Play In-App Update without asking user
  /// Uses immediate update if available, otherwise flexible update
  Future<void> _tryInAppUpdate() async {
    try {
      // Check if In-App Update is available with timeout to prevent hanging
      // Use a 5-second timeout to prevent blocking the UI
      AppUpdateInfo? updateInfo;
      try {
        updateInfo = await InAppUpdate.checkForUpdate().timeout(
          const Duration(seconds: 5),
        );
      } on TimeoutException {
        debugPrint('In-App Update check timed out - continuing app normally');
        return; // Exit early if timeout occurs
      } catch (e) {
        debugPrint('In-App Update check error: $e');
        return; // Exit early on any error
      }

      if (updateInfo.updateAvailability == UpdateAvailability.updateAvailable) {
        debugPrint('In-App Update is available - starting automatically');

        // Prefer immediate update (shows Google Play system dialog, user must accept)
        if (updateInfo.immediateUpdateAllowed) {
          debugPrint('Starting immediate update (automatic)');
          try {
            await InAppUpdate.performImmediateUpdate().timeout(
              const Duration(seconds: 10),
            );
          } catch (e) {
            debugPrint('Immediate update failed or timed out: $e');
            // Continue app execution
          }
          return;
        }

        // Fallback to flexible update (downloads in background automatically)
        if (updateInfo.flexibleUpdateAllowed) {
          debugPrint('Starting flexible update (automatic download)');
          try {
            final result = await InAppUpdate.startFlexibleUpdate().timeout(
              const Duration(seconds: 10),
            );

            if (result == AppUpdateResult.success) {
              debugPrint('Flexible update started - downloading in background');
              // Check periodically if update is downloaded and auto-complete
              _checkAndCompleteFlexibleUpdate();
            }
          } catch (e) {
            debugPrint('Flexible update failed or timed out: $e');
            // Continue app execution
          }
        }
      } else {
        debugPrint('No In-App Update available from Play Store');
        // If In-App Update not available, silently check Remote Config only
        // User will get update through normal Play Store updates
      }
    } catch (e) {
      debugPrint('In-App Update error: $e');
      // Silently fail - app continues normally
    }
  }

  /// Checks if flexible update is downloaded and completes it automatically
  Future<void> _checkAndCompleteFlexibleUpdate() async {
    try {
      // Check update status periodically (max 12 times = 1 minute)
      int checkCount = 0;
      Timer.periodic(const Duration(seconds: 5), (timer) async {
        checkCount++;
        if (checkCount > 12) {
          timer.cancel();
          return;
        }

        try {
          // Add timeout to prevent hanging
          AppUpdateInfo? updateInfo;
          try {
            updateInfo = await InAppUpdate.checkForUpdate().timeout(
              const Duration(seconds: 3),
            );
          } on TimeoutException {
            debugPrint('Update status check timed out');
            timer.cancel();
            return;
          } catch (e) {
            debugPrint('Error checking update status: $e');
            timer.cancel();
            return;
          }
          // Check if flexible update is ready to install
          // The update will be downloaded in background, we complete it when ready
          if (updateInfo.updateAvailability ==
              UpdateAvailability.updateAvailable) {
            // Try to complete if download finished
            try {
              await InAppUpdate.completeFlexibleUpdate().timeout(
                const Duration(seconds: 5),
              );
              debugPrint('Flexible update completed automatically');
              timer.cancel();
            } catch (e) {
              // Update not ready yet, continue checking
              debugPrint('Update not ready yet, continuing check...');
            }
          }
        } catch (e) {
          debugPrint('Error checking update status: $e');
          timer.cancel();
        }
      });
    } catch (e) {
      debugPrint('Error setting up update completion check: $e');
    }
  }

  /// Starts periodic update checks
  void _startPeriodicUpdateChecks() {
    // Check for updates every 6 hours
    _updateCheckTimer = Timer.periodic(const Duration(hours: 6), (timer) {
      if (mounted) {
        _checkForOptionalUpdate();
      }
    });
  }

  /// Shows a blocking dialog that requires the user to update
  void _showUpdateRequiredDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, // Cannot dismiss by tapping outside
      builder: (BuildContext context) {
        return PopScope(
          canPop: false, // Prevent back button from closing
          child: AlertDialog(
            title: Row(
              children: [
                const Icon(Icons.system_update, color: Colors.orange, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    AppLocalizations.translate('updateRequired'),
                    style: const TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.translate('updateRequiredMessage'),
                    style: const TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: Colors.blue,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          AppLocalizations.translate('updateMandatory'),
                          style: const TextStyle(
                            fontFamily: 'LXGWMarkerGothic',
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            actions: [
              // Only show "Update Now" button - make it mandatory
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.download),
                  label: Text(
                    AppLocalizations.translate('updateNow'),
                    style: const TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () async {
                    // Open Play Store
                    final playStoreUrl = VersionCheckService.getPlayStoreUrl();
                    final uri = Uri.parse(playStoreUrl);

                    try {
                      // Try market:// protocol first (opens Play Store app directly)
                      final packageName = 'io.kenny.memorymaster';
                      final marketUri = Uri.parse(
                        'market://details?id=$packageName',
                      );

                      if (await canLaunchUrl(marketUri)) {
                        await launchUrl(
                          marketUri,
                          mode: LaunchMode.externalApplication,
                        );
                      } else if (await canLaunchUrl(uri)) {
                        // Fallback to web URL
                        await launchUrl(
                          uri,
                          mode: LaunchMode.externalApplication,
                        );
                      }
                    } catch (e) {
                      debugPrint('Error launching Play Store: $e');
                      // Show error message
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Please update the app from Google Play Store',
                              style: const TextStyle(
                                fontFamily: 'LXGWMarkerGothic',
                              ),
                            ),
                          ),
                        );
                      }
                    }

                    // Keep dialog open - user must update
                    // The dialog will remain until they update and restart the app
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    languageNotifier.removeListener(_onLanguageChanged);
    _updateCheckTimer?.cancel();
    super.dispose();
  }

  void _onLanguageChanged() {
    setState(() {}); // Rebuild when language changes
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Fallback background color
      body: Stack(
        children: [
          // Lottie animation background with error handling
          Positioned.fill(
            child: Lottie.asset(
              'assets/animations/Background_shooting_star.json', // Fixed: Restored correct path
              fit: BoxFit.cover,
              repeat: true,
              errorBuilder: (context, error, stackTrace) {
                // Fallback to a gradient background if Lottie fails
                debugPrint(
                  'Lottie error: $error',
                ); // Log the error for debugging
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.purple.shade900,
                        Colors.purple.shade700,
                        Colors.deepPurple.shade900,
                        Colors.black,
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Settings button in top right
          Positioned(
            top: 40,
            right: 16,
            child: IconButton(
              icon: const Icon(Icons.settings, color: Colors.white),
              onPressed: _showSettingsDialog,
            ),
          ),
          // Content overlay
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 250,
                  height: 250,
                  child: Lottie.asset(
                    'assets/animations/working_brain.json', // Fixed: Restored correct path
                    fit: BoxFit.contain,
                    repeat: true,
                    errorBuilder: (context, error, stackTrace) {
                      // Fallback icon if Lottie fails
                      debugPrint(
                        'Lottie error: $error',
                      ); // Log the error for debugging
                      return const Icon(
                        Icons.psychology,
                        size: 200,
                        color: Colors.white,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  AppLocalizations.translate('appTitle'),
                  style: const TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        blurRadius: 10.0,
                        color: Colors.black45,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                const Padding(padding: EdgeInsets.symmetric(horizontal: 40)),
                const SizedBox(height: 50),
                ElevatedButton(
                  onPressed: () {
                    SoundManager.playSound(
                      'click-buttons-ui-menu-sounds-effects-button-7-203601.mp3',
                    );
                    Navigator.push(
                      context,
                      FadePageRoute(page: const LevelSelectionPage()),
                    ).then((_) {
                      // Rebuild the page when returning to refresh language
                      setState(() {});
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 20,
                    ),
                    textStyle: const TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 24,
                    ),
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.purple[700],
                    elevation: 8,
                  ),
                  child: Text(AppLocalizations.translate('startGame')),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Standalone Tutorial Dialog that can be called from any page
void showTutorialDialog(BuildContext context) {
  // Track analytics
  AnalyticsService.logTutorialOpened();

  showDialog(
    context: context,
    builder: (context) => ValueListenableBuilder<String>(
      valueListenable: languageNotifier,
      builder: (context, lang, _) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.9,
            maxHeight: MediaQuery.of(context).size.height * 0.85,
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white,
                Colors.purple.shade50,
                Colors.purple.shade100,
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.purple.shade300.withOpacity(0.8),
              width: 3,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.purple.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title with gradient effect
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [
                    Colors.purple.shade600,
                    Colors.purple.shade400,
                    Colors.purple.shade600,
                  ],
                ).createShader(bounds),
                child: Text(
                  AppLocalizations.translate('tutorialTitle'),
                  style: const TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.visible,
                  softWrap: true,
                ),
              ),
              const SizedBox(height: 24),
              // Content with styled step cards - scrollable
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Step 1
                      Container(
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.purple.shade50.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.purple.shade200.withOpacity(0.5),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.translate('tutorialStep1Title'),
                              style: TextStyle(
                                fontFamily: 'LXGWMarkerGothic',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppLocalizations.translate('tutorialStep1'),
                              style: TextStyle(
                                fontFamily: 'LXGWMarkerGothic',
                                fontSize: 14,
                                color: Colors.grey.shade700,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Step 2
                      Container(
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.purple.shade50.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.purple.shade200.withOpacity(0.5),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.translate('tutorialStep2Title'),
                              style: TextStyle(
                                fontFamily: 'LXGWMarkerGothic',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppLocalizations.translate('tutorialStep2'),
                              style: TextStyle(
                                fontFamily: 'LXGWMarkerGothic',
                                fontSize: 14,
                                color: Colors.grey.shade700,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Step 3
                      Container(
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.purple.shade50.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.purple.shade200.withOpacity(0.5),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.translate('tutorialStep3Title'),
                              style: TextStyle(
                                fontFamily: 'LXGWMarkerGothic',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppLocalizations.translate('tutorialStep3'),
                              style: TextStyle(
                                fontFamily: 'LXGWMarkerGothic',
                                fontSize: 14,
                                color: Colors.grey.shade700,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Step 4
                      Container(
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.purple.shade50.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.purple.shade200.withOpacity(0.5),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.translate('tutorialStep4Title'),
                              style: TextStyle(
                                fontFamily: 'LXGWMarkerGothic',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppLocalizations.translate('tutorialStep4'),
                              style: TextStyle(
                                fontFamily: 'LXGWMarkerGothic',
                                fontSize: 14,
                                color: Colors.grey.shade700,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Step 5
                      Container(
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.purple.shade50.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.purple.shade200.withOpacity(0.5),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.translate('tutorialStep5Title'),
                              style: TextStyle(
                                fontFamily: 'LXGWMarkerGothic',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppLocalizations.translate('tutorialStep5'),
                              style: TextStyle(
                                fontFamily: 'LXGWMarkerGothic',
                                fontSize: 14,
                                color: Colors.grey.shade700,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Styled button
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.purple.shade400, Colors.purple.shade600],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withOpacity(0.4),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    AppLocalizations.translate('understand'),
                    style: const TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

// Anomaly Guide Dialog - Shows all anomalies with their demos
void showAnomalyGuideDialog(BuildContext context) async {
  // Get player's current progress level
  final prefs = await SharedPreferences.getInstance();
  final completedList = prefs.getStringList('completedLevels') ?? [];
  final completedLevels = completedList
      .map((s) => int.tryParse(s) ?? 0)
      .toSet();
  int playerLevel = 1;
  for (int i = 1; i <= 120; i++) {
    if (i == 1 || completedLevels.contains(i - 1)) {
      playerLevel = i;
    } else {
      break;
    }
  }

  // Define all anomalies with their info and unlock levels
  final anomalies = [
    {
      'key': 'moreColors',
      'icon': '🎨',
      'nameKey': 'modifierMoreColors',
      'descKey': 'anomalyMoreColorsDesc',
      'isGridChange': false,
      'unlockLevel': 11,
      'primaryColor': Colors.amber,
      'secondaryColor': Colors.orange,
      'gradientColors': [
        const Color(0xFF4A3000), // dark amber
        const Color(0xFF3D2200), // dark orange
        const Color(0xFF331800), // dark deep orange
      ],
    },
    {
      'key': 'mirrorHorizontal',
      'icon': '↔️',
      'nameKey': 'modifierMirrorH',
      'descKey': 'anomalyMirrorHDesc',
      'isGridChange': false,
      'unlockLevel': 16,
      'primaryColor': Colors.cyan,
      'secondaryColor': Colors.teal,
      'gradientColors': [
        const Color(0xFF003040), // dark cyan
        const Color(0xFF002830), // dark teal
        const Color(0xFF001828), // dark blue
      ],
    },
    {
      'key': 'rotate90',
      'icon': '🔄',
      'nameKey': 'modifierRotate90CW',
      'descKey': 'anomalyRotate90Desc',
      'isGridChange': false,
      'unlockLevel': 21,
      'primaryColor': Colors.green,
      'secondaryColor': Colors.teal,
      'gradientColors': [
        const Color(0xFF0A3018), // dark green
        const Color(0xFF082820), // dark teal
        const Color(0xFF082028), // dark cyan
      ],
    },
    {
      'key': 'mirrorVertical',
      'icon': '↕️',
      'nameKey': 'modifierMirrorV',
      'descKey': 'anomalyMirrorVDesc',
      'isGridChange': false,
      'unlockLevel': 26,
      'primaryColor': Colors.purple,
      'secondaryColor': Colors.deepPurple,
      'gradientColors': [
        const Color(0xFF2A1040), // dark purple
        const Color(0xFF1A0830), // dark deep purple
        const Color(0xFF140828), // dark indigo
      ],
    },
    {
      'key': 'rotate180',
      'icon': '🔃',
      'nameKey': 'modifierRotate180CW',
      'descKey': 'anomalyRotate180Desc',
      'isGridChange': false,
      'unlockLevel': 31,
      'primaryColor': Colors.pink,
      'secondaryColor': Colors.red,
      'gradientColors': [
        const Color(0xFF401028), // dark pink
        const Color(0xFF380810), // dark red
        const Color(0xFF331808), // dark deep orange
      ],
    },
    {
      'key': 'countdown',
      'icon': '⏱️',
      'nameKey': 'modifierCountdown',
      'descKey': 'anomalyCountdownDesc',
      'isGridChange': false,
      'unlockLevel': 36,
      'primaryColor': Colors.red,
      'secondaryColor': Colors.orange,
      'gradientColors': [
        const Color(0xFF380810), // dark red
        const Color(0xFF3D2200), // dark orange
        const Color(0xFF4A3000), // dark amber
      ],
    },
    {
      'key': 'gridChange3x3',
      'icon': '🔷',
      'nameKey': 'gridChange3x3Title',
      'descKey': 'gridChange3x3Desc',
      'isGridChange': true,
      'unlockLevel': 41,
      'primaryColor': Colors.cyan,
      'secondaryColor': Colors.blue,
      'gradientColors': [
        const Color(0xFF003040), // dark cyan
        const Color(0xFF001840), // dark blue
        const Color(0xFF140828), // dark indigo
      ],
    },
    {
      'key': 'gridChange4x4',
      'icon': '🔶',
      'nameKey': 'gridChange4x4Title',
      'descKey': 'gridChange4x4Desc',
      'isGridChange': true,
      'unlockLevel': 81,
      'primaryColor': Colors.orange,
      'secondaryColor': Colors.deepOrange,
      'gradientColors': [
        const Color(0xFF3D2200), // dark orange
        const Color(0xFF331808), // dark deep orange
        const Color(0xFF380810), // dark red
      ],
    },
  ];

  showDialog(
    context: context,
    builder: (context) => ValueListenableBuilder<String>(
      valueListenable: languageNotifier,
      builder: (context, lang, _) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.9,
            maxHeight: MediaQuery.of(context).size.height * 0.85,
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.purple.shade900.withOpacity(0.95),
                Colors.deepPurple.shade900.withOpacity(0.9),
                Colors.indigo.shade900.withOpacity(0.85),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.purple.shade300.withOpacity(0.8),
              width: 3,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.purple.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [Colors.amber, Colors.orange, Colors.amber],
                ).createShader(bounds),
                child: Text(
                  AppLocalizations.translate('anomalyGuideTitle'),
                  style: const TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.translate('anomalyGuideSubtitle'),
                style: TextStyle(
                  fontFamily: 'LXGWMarkerGothic',
                  fontSize: 14,
                  color: Colors.white.withOpacity(0.7),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              // Anomaly list
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    children: anomalies.map((anomaly) {
                      final unlockLevel = anomaly['unlockLevel'] as int;
                      final isUnlocked = playerLevel >= unlockLevel;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: isUnlocked
                                ? () {
                                    _showSingleAnomalyDemo(
                                      context,
                                      anomalyKey: anomaly['key'] as String,
                                      anomalyName: AppLocalizations.translate(
                                        anomaly['nameKey'] as String,
                                      ),
                                      isGridChange:
                                          anomaly['isGridChange'] as bool,
                                      primaryColor:
                                          anomaly['primaryColor'] as Color,
                                      secondaryColor:
                                          anomaly['secondaryColor'] as Color,
                                      gradientColors:
                                          anomaly['gradientColors']
                                              as List<Color>,
                                    );
                                  }
                                : null,
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: isUnlocked
                                    ? Colors.white.withOpacity(0.1)
                                    : Colors.grey.shade900.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isUnlocked
                                      ? (anomaly['primaryColor'] as Color)
                                            .withOpacity(0.5)
                                      : Colors.grey.shade700.withOpacity(0.3),
                                  width: 1.5,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Opacity(
                                    opacity: isUnlocked ? 1.0 : 0.4,
                                    child: Text(
                                      anomaly['icon'] as String,
                                      style: const TextStyle(fontSize: 28),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          isUnlocked
                                              ? AppLocalizations.translate(
                                                  anomaly['nameKey'] as String,
                                                )
                                              : '???',
                                          style: TextStyle(
                                            fontFamily: 'LXGWMarkerGothic',
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: isUnlocked
                                                ? anomaly['primaryColor']
                                                      as Color
                                                : Colors.grey.shade500,
                                          ),
                                        ),
                                        if (!isUnlocked)
                                          Text(
                                            'Lv.$unlockLevel',
                                            style: TextStyle(
                                              fontFamily: 'LXGWMarkerGothic',
                                              fontSize: 12,
                                              color: Colors.grey.shade600,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  Icon(
                                    isUnlocked
                                        ? Icons.play_circle_outline
                                        : Icons.lock_outline,
                                    color: isUnlocked
                                        ? (anomaly['primaryColor'] as Color)
                                              .withOpacity(0.7)
                                        : Colors.grey.shade600,
                                    size: 28,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Close button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    AppLocalizations.translate('close'),
                    style: const TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

// Helper function to show a single anomaly demo
void _showSingleAnomalyDemo(
  BuildContext context, {
  required String anomalyKey,
  required String anomalyName,
  required bool isGridChange,
  required Color primaryColor,
  required Color secondaryColor,
  required List<Color> gradientColors,
}) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: primaryColor.withOpacity(0.8), width: 3),
          boxShadow: [
            BoxShadow(
              color: primaryColor.withOpacity(0.3),
              blurRadius: 20,
              spreadRadius: 5,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Title
            ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                colors: [primaryColor, secondaryColor, primaryColor],
              ).createShader(bounds),
              child: Text(
                anomalyName,
                style: const TextStyle(
                  fontFamily: 'LXGWMarkerGothic',
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            // Animated Demo Widget
            ModifierDemoWidget(
              modifierKey: anomalyKey,
              isGridChange: isGridChange,
              primaryColor: primaryColor,
            ),
            const SizedBox(height: 24),
            // Back button
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor.withOpacity(0.9),
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Text(
                AppLocalizations.translate('close'),
                style: const TextStyle(
                  fontFamily: 'LXGWMarkerGothic',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

// Standalone Credits Dialog that can be called from any page
void showCreditsDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.info_outline, color: Colors.purple),
          const SizedBox(width: 8),
          Expanded(child: Text(AppLocalizations.translate('creditsTitle'))),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppLocalizations.translate('bgmCredit'),
              style: const TextStyle(
                fontFamily: 'LXGWMarkerGothic',
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Music by Denis Pavlov from Pixabay',
              style: TextStyle(fontFamily: 'LXGWMarkerGothic', fontSize: 14),
            ),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.translate('backgroundCredit'),
              style: const TextStyle(
                fontFamily: 'LXGWMarkerGothic',
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Background by Rajan',
              style: TextStyle(fontFamily: 'LXGWMarkerGothic', fontSize: 14),
            ),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.translate('soundEffectsCredit'),
              style: const TextStyle(
                fontFamily: 'LXGWMarkerGothic',
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Sound Effect by Rusu Gabriel from Pixabay',
              style: TextStyle(fontFamily: 'LXGWMarkerGothic', fontSize: 14),
            ),
            const Text(
              'Sound Effect by Universfield from Pixabay',
              style: TextStyle(fontFamily: 'LXGWMarkerGothic', fontSize: 14),
            ),
            const Text(
              'Sound Effect by freesound_community from Pixabay',
              style: TextStyle(fontFamily: 'LXGWMarkerGothic', fontSize: 14),
            ),
            const Text(
              'Sound Effect by LIECIO from Pixabay',
              style: TextStyle(fontFamily: 'LXGWMarkerGothic', fontSize: 14),
            ),
            const Text(
              'Sound Effect by freesound_community from Pixabay Freepik Jiri Jan',
              style: TextStyle(fontFamily: 'LXGWMarkerGothic', fontSize: 14),
            ),
            const Text(
              'Icon by Jiri Jan',
              style: TextStyle(fontFamily: 'LXGWMarkerGothic', fontSize: 14),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                AppLocalizations.translate('thankYou'),
                style: const TextStyle(
                  fontFamily: 'LXGWMarkerGothic',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

// Settings Dialog
class _SettingsDialog extends StatefulWidget {
  final VoidCallback onLanguageChanged;
  final VoidCallback onShowTutorial;

  const _SettingsDialog({
    required this.onLanguageChanged,
    required this.onShowTutorial,
  });

  @override
  State<_SettingsDialog> createState() => _SettingsDialogState();
}

class _SettingsDialogState extends State<_SettingsDialog> {
  late bool _bgmEnabled;
  late bool _soundEffectsEnabled;
  late bool _vibrationEnabled;

  @override
  void initState() {
    super.initState();
    _bgmEnabled = _MyAppState.bgmEnabled;
    _soundEffectsEnabled = _MyAppState.soundEffectsEnabled;
    _vibrationEnabled = _MyAppState.vibrationEnabled;
  }

  Future<void> _updateSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final previousBgmEnabled = _MyAppState.bgmEnabled;
    final previousSoundEffectsEnabled = _MyAppState.soundEffectsEnabled;
    final previousVibrationEnabled = _MyAppState.vibrationEnabled;

    await prefs.setBool('bgmEnabled', _bgmEnabled);
    await prefs.setBool('soundEffectsEnabled', _soundEffectsEnabled);
    await prefs.setBool('vibrationEnabled', _vibrationEnabled);

    _MyAppState.bgmEnabled = _bgmEnabled;
    _MyAppState.soundEffectsEnabled = _soundEffectsEnabled;
    _MyAppState.vibrationEnabled = _vibrationEnabled;

    // Track analytics for settings changes
    if (previousBgmEnabled != _bgmEnabled) {
      AnalyticsService.logSettingChanged('bgm', _bgmEnabled);
      await _MyAppState.toggleBgm(_bgmEnabled);
    }
    if (previousSoundEffectsEnabled != _soundEffectsEnabled) {
      AnalyticsService.logSettingChanged('sound_effects', _soundEffectsEnabled);
    }
    if (previousVibrationEnabled != _vibrationEnabled) {
      AnalyticsService.logSettingChanged('vibration', _vibrationEnabled);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.settings, color: Colors.purple),
          const SizedBox(width: 8),
          Expanded(child: Text(AppLocalizations.translate('settings'))),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // BGM Switch
            SwitchListTile(
              title: Text(AppLocalizations.translate('bgm')),
              value: _bgmEnabled,
              onChanged: (value) {
                setState(() {
                  _bgmEnabled = value;
                });
                _updateSettings();
              },
              activeThumbColor: Colors.purple,
            ),
            const Divider(color: Colors.white54),
            // Sound Effects Switch
            SwitchListTile(
              title: Text(AppLocalizations.translate('soundEffects')),
              value: _soundEffectsEnabled,
              onChanged: (value) {
                setState(() {
                  _soundEffectsEnabled = value;
                });
                _updateSettings();
              },
              activeThumbColor: Colors.purple,
            ),
            const Divider(),
            // Vibration Switch
            SwitchListTile(
              title: Text(AppLocalizations.translate('vibration')),
              value: _vibrationEnabled,
              onChanged: (value) {
                setState(() {
                  _vibrationEnabled = value;
                });
                _updateSettings();
              },
              activeThumbColor: Colors.purple,
            ),
            const Divider(thickness: 2),
            const SizedBox(height: 16),
            // Language Selection
            Text(
              AppLocalizations.translate('language'),
              style: const TextStyle(
                fontFamily: 'LXGWMarkerGothic',
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _buildLanguageButton('en', 'English'),
            const SizedBox(height: 8),
            _buildLanguageButton('zh_CN', '简体中文'),
            const SizedBox(height: 8),
            _buildLanguageButton('zh_TW', '繁體中文'),
            const Divider(thickness: 2),
            const SizedBox(height: 12),
            // Tutorial Button
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                widget.onShowTutorial();
              },
              icon: const Icon(Icons.school, size: 20),
              label: Text(
                AppLocalizations.translate('tutorial'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Anomaly Guide Button
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                showAnomalyGuideDialog(context);
              },
              icon: const Icon(Icons.auto_awesome, size: 20),
              label: Text(
                AppLocalizations.translate('anomalyGuide'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // About Button
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                _showAboutDialog(context);
              },
              icon: const Icon(Icons.info_outline, size: 20),
              label: Text(
                AppLocalizations.translate('about'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Privacy Policy Button
            ElevatedButton.icon(
              onPressed: () {
                _openUrl('https://flutter-kenny.web.app/privacy-policy');
              },
              icon: const Icon(Icons.privacy_tip_outlined, size: 20),
              label: Text(
                AppLocalizations.translate('privacyPolicy'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Terms of Service Button
            ElevatedButton.icon(
              onPressed: () {
                _openUrl('https://flutter-kenny.web.app/terms');
              },
              icon: const Icon(Icons.description_outlined, size: 20),
              label: Text(
                AppLocalizations.translate('termsOfService'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      // If can't launch, show error dialog
      if (context.mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Error'),
            content: Text('Could not open URL: $url'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(AppLocalizations.translate('close')),
              ),
            ],
          ),
        );
      }
    }
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => ValueListenableBuilder<String>(
        valueListenable: languageNotifier,
        builder: (context, lang, _) => AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.info_outline, color: Colors.blue),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  AppLocalizations.translate('aboutApp'),
                  style: const TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppLocalizations.translate('aboutDescription'),
                  style: const TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),
                FutureBuilder<PackageInfo>(
                  future: PackageInfo.fromPlatform(),
                  builder: (context, snapshot) {
                    String version = '1.0.0';
                    if (snapshot.hasData) {
                      version = snapshot.data!.version;
                    }
                    return Row(
                      children: [
                        const Icon(Icons.info, color: Colors.purple, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          '${AppLocalizations.translate('version')}: $version',
                          style: const TextStyle(
                            fontFamily: 'LXGWMarkerGothic',
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.code, color: Colors.purple, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${AppLocalizations.translate('developer')}: ${AppLocalizations.translate('developerName')}',
                        style: const TextStyle(
                          fontFamily: 'LXGWMarkerGothic',
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.email, color: Colors.purple, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${AppLocalizations.translate('contact')}: colorvisionstudio68@gmail.com',
                        style: const TextStyle(
                          fontFamily: 'LXGWMarkerGothic',
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 10),
                Center(
                  child: Text(
                    '© ${DateTime.now().year} Color Vision Studio',
                    style: TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(AppLocalizations.translate('close')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageButton(String langCode, String langName) {
    final isSelected = AppLocalizations.currentLanguage == langCode;
    return ElevatedButton(
      onPressed: () {
        MyApp.of(context)?.setLanguage(langCode);
        AnalyticsService.logLanguageChanged(langCode);
        widget.onLanguageChanged();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? Colors.purple : Colors.grey[300],
        foregroundColor: isSelected ? Colors.white : Colors.black87,
        minimumSize: const Size(double.infinity, 45),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isSelected) ...[
            const Icon(Icons.check_circle, size: 20),
            const SizedBox(width: 8),
          ],
          Text(
            langName,
            style: const TextStyle(
              fontFamily: 'LXGWMarkerGothic',
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// Shopping Cart Page
class ShoppingCartPage extends StatefulWidget {
  final int coins;
  final PurchaseService purchaseService;
  final Function(int) onCoinsUpdated;
  final bool purchasesInitialized;

  const ShoppingCartPage({
    super.key,
    required this.coins,
    required this.purchaseService,
    required this.onCoinsUpdated,
    required this.purchasesInitialized,
  });

  @override
  State<ShoppingCartPage> createState() => _ShoppingCartPageState();
}

class _ShoppingCartPageState extends State<ShoppingCartPage>
    with WidgetsBindingObserver {
  late int _currentCoins;
  RewardedAd? _rewardedAd;
  bool _isLoadingRewardedAd = false;
  Timer? _adLoadTimeoutTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _currentCoins = widget.coins;
    AnalyticsService.logShopOpened();
    _loadRewardedAd();

    // Set system UI overlay style to make navigation bar transparent
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
      ),
    );

    // Set up purchase callbacks
    // Clear any existing callbacks first to prevent duplicate calls
    widget.purchaseService.onPurchaseSuccess = null;
    widget.purchaseService.onPurchaseError = null;

    widget.purchaseService.onPurchaseSuccess = (coins, productId) async {
      // Only handle purchase if this widget is still mounted
      if (!mounted) {
        debugPrint('ShoppingCartPage disposed, ignoring purchase success');
        return;
      }

      try {
        final prefs = await SharedPreferences.getInstance();
        final newCoins = _currentCoins + coins;
        setState(() {
          _currentCoins = newCoins;
        });
        widget.onCoinsUpdated(newCoins);
        final success = await prefs.setInt('coins', newCoins);
        if (!success) {
          debugPrint('Warning: Failed to save coins after purchase');
        }

        AnalyticsService.logCoinPurchase(coins, 'purchased');
        AnalyticsService.setTotalCoins(newCoins);
      } catch (e) {
        debugPrint('Error saving coins after purchase: $e');
      }

      // Show success message only if still mounted
      if (mounted) {
        try {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${AppLocalizations.translate('purchased')} $coins ${AppLocalizations.translate('coins')}!',
              ),
              backgroundColor: Colors.green,
            ),
          );
        } catch (e) {
          debugPrint('Error showing purchase success snackbar: $e');
        }
      }
    };

    widget.purchaseService.onPurchaseError = (error) {
      // Only handle error if this widget is still mounted
      if (!mounted) {
        debugPrint('ShoppingCartPage disposed, ignoring purchase error');
        return;
      }

      // Ensure purchase pending flag is reset when error occurs
      // The purchase service should have already reset it, but double-check
      if (widget.purchaseService.purchasePending) {
        debugPrint('Purchase error callback: resetting purchase pending flag');
        widget.purchaseService.resetPurchasePending();
      }

      // Don't show error for user cancellation
      if (error.toLowerCase().contains('cancel') ||
          error.toLowerCase().contains('user') ||
          error.toLowerCase().contains('cancelled')) {
        debugPrint('Purchase cancelled by user');
        return;
      }

      // Don't show error for network errors
      if (error.toLowerCase().contains('networkerror') ||
          error.toLowerCase().contains('billingresponse.networkerror') ||
          error.toLowerCase().contains('network error')) {
        debugPrint(
          'Purchase network error - not showing error message to user',
        );
        return;
      }

      if (mounted) {
        try {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Purchase failed: $error'),
              backgroundColor: Colors.red,
            ),
          );
        } catch (e) {
          debugPrint('Error showing purchase error snackbar: $e');
        }
      }
    };

    // Reset purchase pending flag when page is opened
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.purchaseService.purchasePending) {
        widget.purchaseService.resetPurchasePending();
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    // When app comes back to foreground, check if purchase is still pending
    // If so, reset it as the purchase dialog was likely dismissed
    if (state == AppLifecycleState.resumed) {
      if (widget.purchaseService.purchasePending) {
        debugPrint(
          'App resumed with purchase pending - resetting flag (likely cancelled)',
        );
        widget.purchaseService.resetPurchasePending();
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    // Restore default system UI overlay style
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);

    // Don't clear callbacks here as purchase might still be processing
    // The callbacks check mounted state, so they're safe

    // Reset purchase pending flag if page is closed while purchase is pending
    if (widget.purchaseService.purchasePending) {
      widget.purchaseService.resetPurchasePending();
    }

    // Dispose ad resources
    _adLoadTimeoutTimer?.cancel();
    _rewardedAd?.dispose();
    super.dispose();
  }

  void _loadRewardedAd() {
    if (_isLoadingRewardedAd) return;

    if (mounted) {
      setState(() {
        _isLoadingRewardedAd = true;
      });
    } else {
      _isLoadingRewardedAd = true;
    }

    // Cancel any existing timeout timer
    _adLoadTimeoutTimer?.cancel();

    // Set a timeout to reset loading flag if ad doesn't load within 30 seconds
    _adLoadTimeoutTimer = Timer(const Duration(seconds: 30), () {
      if (_isLoadingRewardedAd && mounted) {
        debugPrint(
          'Ad loading timed out after 30 seconds - resetting loading flag',
        );
        setState(() {
          _isLoadingRewardedAd = false;
        });
        // Retry after delay
        Future.delayed(const Duration(seconds: 3), () {
          if (mounted) {
            _loadRewardedAd();
          }
        });
      }
    });

    RewardedAd.load(
      // AdMob Rewarded Ad Unit ID (platform-specific)
      // TODO: Replace iOS test ID with production ID before release
      adUnitId: Platform.isIOS
          ? 'ca-app-pub-4808374470498019/1299410195' // iOS Production
          : 'ca-app-pub-4808374470498019/2054362392', // Android Production
      request: ConsentService().getAdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          // Cancel timeout timer since ad loaded successfully
          _adLoadTimeoutTimer?.cancel();
          if (mounted) {
            setState(() {
              _rewardedAd = ad;
              _isLoadingRewardedAd = false;
            });
          } else {
            _rewardedAd = ad;
            _isLoadingRewardedAd = false;
          }

          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              if (mounted) {
                setState(() {
                  _rewardedAd = null;
                  _isLoadingRewardedAd = true;
                });
              }
              _loadRewardedAd(); // Preload next ad
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              ad.dispose();
              if (mounted) {
                setState(() {
                  _rewardedAd = null;
                  _isLoadingRewardedAd = true;
                });
              }
              _loadRewardedAd();
            },
          );
        },
        onAdFailedToLoad: (error) {
          // Cancel timeout timer since we got a response (even if failed)
          _adLoadTimeoutTimer?.cancel();
          if (mounted) {
            setState(() {
              _isLoadingRewardedAd = false;
            });
          } else {
            _isLoadingRewardedAd = false;
          }
          debugPrint('Ad failed to load: $error');
          // Retry after delay
          Future.delayed(const Duration(seconds: 3), () {
            if (mounted) {
              _loadRewardedAd();
            }
          });
        },
      ),
    );
  }

  void _watchAdForCoins() {
    if (_rewardedAd == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.translate('hintLoading')),
            backgroundColor: Colors.orange,
          ),
        );
      }
      return;
    }

    final adToShow = _rewardedAd;
    _rewardedAd = null; // Clear reference so we can load next ad

    adToShow!.show(
      onUserEarnedReward: (ad, reward) async {
        // Award 20 coins
        final prefs = await SharedPreferences.getInstance();
        final newCoins = _currentCoins + 20;
        setState(() {
          _currentCoins = newCoins;
        });
        widget.onCoinsUpdated(newCoins);
        await prefs.setInt('coins', newCoins);
        AnalyticsService.setTotalCoins(newCoins);
        AnalyticsService.logCoinUse('watch_ad_shop', 0, 0);

        // Play coin sound
        SoundManager.playSound('collect-coin.mp3');

        // Show success message
        if (mounted) {
          try {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  '${AppLocalizations.translate('gain')} 20 ${AppLocalizations.translate('coins')}!',
                ),
                backgroundColor: Colors.green,
              ),
            );
          } catch (e) {
            debugPrint('Error showing ad reward success snackbar: $e');
          }
        }
      },
    );
  }

  String _getFallbackPrice(String productId) {
    switch (productId) {
      case 'coins_100':
        return '\$0.99';
      case 'coins_500':
        return '\$3.99';
      case 'coins_1000':
        return '\$6.99';
      case 'coins_5000':
        return '\$24.99';
      default:
        return '\$0.99';
    }
  }

  Widget _buildCoinPackage(String productId, int coins) {
    final product = widget.purchaseService.getProduct(productId);
    final String price = product?.price ?? _getFallbackPrice(productId);
    final String title = '$coins ${AppLocalizations.translate('coins')}';
    final bool isAvailable =
        widget.purchaseService.isAvailable && product != null;
    // Disable purchases if products couldn't be loaded (network error, etc.)
    final bool hasError = widget.purchaseService.queryError != null;

    return ValueListenableBuilder<bool>(
      valueListenable: widget.purchaseService.purchasePendingNotifier,
      builder: (context, purchasePending, child) {
        // Disable button if purchase is pending, products aren't available, or there's an error
        final bool isButtonDisabled =
            purchasePending || !isAvailable || hasError;

        return ElevatedButton(
          onPressed: isButtonDisabled
              ? null
              : () async {
                  // Only allow real purchases - no fallback for free coins
                  if (!isAvailable) {
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            AppLocalizations.translate('noNetworkConnection'),
                          ),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                    return;
                  }

                  SoundManager.playSound('collect-coin.mp3');

                  // Real purchase only
                  final success = await widget.purchaseService.buyProduct(
                    productId,
                  );
                  if (!success && mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          AppLocalizations.translate('noNetworkConnection'),
                        ),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.amber,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            disabledBackgroundColor: Colors.grey,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Icon(Icons.monetization_on, size: 24),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              if (purchasePending)
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              else
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.black.withOpacity(0.3),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            const Icon(Icons.shopping_cart, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                AppLocalizations.translate('shop'),
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        iconTheme: const IconThemeData(
          color: Colors.white,
          shadows: [
            Shadow(blurRadius: 10.0, color: Colors.black, offset: Offset(2, 2)),
          ],
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(color: Colors.transparent),
        child: Stack(
          children: [
            // Lottie animation background - covers full screen including behind system UI
            Positioned.fill(
              child: Lottie.asset(
                'assets/animations/Background_shooting_star.json',
                fit: BoxFit.cover,
                repeat: true,
                errorBuilder: (context, error, stackTrace) {
                  // Fallback to a gradient background if Lottie fails
                  debugPrint(
                    'Lottie error: $error',
                  ); // Log the error for debugging
                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.purple.shade900,
                          Colors.purple.shade700,
                          Colors.deepPurple.shade900,
                          Colors.black,
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            // Content overlay - SafeArea only for top, bottom padding handled manually
            SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: 16.0,
                  right: 16.0,
                  top: 16.0,
                  bottom: MediaQuery.of(context).padding.bottom + 16.0,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Text(
                      '${AppLocalizations.translate('coins')}: $_currentCoins',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (!widget.purchasesInitialized)
                      const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: CircularProgressIndicator(),
                      )
                    else if (widget.purchaseService.queryError != null)
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          AppLocalizations.translate('noNetworkConnection'),
                          style: TextStyle(
                            color: Colors.orange[700],
                            fontSize: 12,
                          ),
                        ),
                      ),
                    _buildCoinPackage('coins_100', 100),
                    const SizedBox(height: 12),
                    _buildCoinPackage('coins_500', 500),
                    const SizedBox(height: 12),
                    _buildCoinPackage('coins_1000', 1000),
                    const SizedBox(height: 12),
                    _buildCoinPackage('coins_5000', 5000),
                    const SizedBox(height: 20),
                    // Watch Ad for Coins button
                    ElevatedButton(
                      onPressed: (_rewardedAd == null && !_isLoadingRewardedAd)
                          ? null
                          : _isLoadingRewardedAd
                          ? null
                          : _watchAdForCoins,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        disabledBackgroundColor: Colors.grey,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                _isLoadingRewardedAd
                                    ? const SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : const Icon(
                                        Icons.play_circle_outline,
                                        size: 24,
                                      ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    _isLoadingRewardedAd
                                        ? '${AppLocalizations.translate('hintLoading').split(',')[0]}...'
                                        : AppLocalizations.translate('watchAd'),
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '20 ${AppLocalizations.translate('coins')}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Settings Page
class SettingsPage extends StatefulWidget {
  final VoidCallback onLanguageChanged;
  final VoidCallback onShowTutorial;

  const SettingsPage({
    super.key,
    required this.onLanguageChanged,
    required this.onShowTutorial,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late bool _bgmEnabled;
  late bool _soundEffectsEnabled;
  late bool _vibrationEnabled;

  @override
  void initState() {
    super.initState();
    _bgmEnabled = _MyAppState.bgmEnabled;
    _soundEffectsEnabled = _MyAppState.soundEffectsEnabled;
    _vibrationEnabled = _MyAppState.vibrationEnabled;
    // Listen to language changes to update UI immediately
    languageNotifier.addListener(_onLanguageChanged);
  }

  void _onLanguageChanged() {
    if (mounted) {
      setState(() {}); // Rebuild UI when language changes
    }
  }

  @override
  void dispose() {
    languageNotifier.removeListener(_onLanguageChanged);
    super.dispose();
  }

  Future<void> _updateSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final previousBgmEnabled = _MyAppState.bgmEnabled;
    final previousSoundEffectsEnabled = _MyAppState.soundEffectsEnabled;
    final previousVibrationEnabled = _MyAppState.vibrationEnabled;

    await prefs.setBool('bgmEnabled', _bgmEnabled);
    await prefs.setBool('soundEffectsEnabled', _soundEffectsEnabled);
    await prefs.setBool('vibrationEnabled', _vibrationEnabled);

    _MyAppState.bgmEnabled = _bgmEnabled;
    _MyAppState.soundEffectsEnabled = _soundEffectsEnabled;
    _MyAppState.vibrationEnabled = _vibrationEnabled;

    // Track analytics for settings changes
    if (previousBgmEnabled != _bgmEnabled) {
      AnalyticsService.logSettingChanged('bgm', _bgmEnabled);
      await _MyAppState.toggleBgm(_bgmEnabled);
    }
    if (previousSoundEffectsEnabled != _soundEffectsEnabled) {
      AnalyticsService.logSettingChanged('sound_effects', _soundEffectsEnabled);
    }
    if (previousVibrationEnabled != _vibrationEnabled) {
      AnalyticsService.logSettingChanged('vibration', _vibrationEnabled);
    }
  }

  Future<void> _openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      // If can't launch, show error dialog
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Error'),
            content: Text('Could not open URL: $url'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(AppLocalizations.translate('close')),
              ),
            ],
          ),
        );
      }
    }
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => ValueListenableBuilder<String>(
        valueListenable: languageNotifier,
        builder: (context, lang, _) => AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.info_outline, color: Colors.blue),
              const SizedBox(width: 8),
              Expanded(child: Text(AppLocalizations.translate('aboutApp'))),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppLocalizations.translate('aboutDescription'),
                  style: const TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),
                FutureBuilder<PackageInfo>(
                  future: PackageInfo.fromPlatform(),
                  builder: (context, snapshot) {
                    String version = '1.0.0';
                    if (snapshot.hasData) {
                      version = snapshot.data!.version;
                    }
                    return Row(
                      children: [
                        const Icon(Icons.info, color: Colors.purple, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          '${AppLocalizations.translate('version')}: $version',
                          style: const TextStyle(
                            fontFamily: 'LXGWMarkerGothic',
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.code, color: Colors.purple, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${AppLocalizations.translate('developer')}: ${AppLocalizations.translate('developerName')}',
                        style: const TextStyle(
                          fontFamily: 'LXGWMarkerGothic',
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.email, color: Colors.purple, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${AppLocalizations.translate('contact')}: colorvisionstudio68@gmail.com',
                        style: const TextStyle(
                          fontFamily: 'LXGWMarkerGothic',
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 10),
                Center(
                  child: Text(
                    '© ${DateTime.now().year} Color Vision Studio',
                    style: TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(AppLocalizations.translate('close')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageButton(String langCode, String langName) {
    final isSelected = AppLocalizations.currentLanguage == langCode;
    return ElevatedButton(
      onPressed: () {
        MyApp.of(context)?.setLanguage(langCode);
        AnalyticsService.logLanguageChanged(langCode);
        // Immediately update UI state
        setState(() {});
        widget.onLanguageChanged();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? Colors.purple : Colors.grey[300],
        foregroundColor: isSelected ? Colors.white : Colors.black87,
        minimumSize: const Size(double.infinity, 45),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isSelected) ...[
            const Icon(Icons.check_circle, size: 20),
            const SizedBox(width: 8),
          ],
          Text(
            langName,
            style: const TextStyle(
              fontFamily: 'LXGWMarkerGothic',
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.black.withOpacity(0.3),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            const Icon(Icons.settings, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                AppLocalizations.translate('settings'),
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        iconTheme: const IconThemeData(
          color: Colors.white,
          shadows: [
            Shadow(blurRadius: 10.0, color: Colors.black, offset: Offset(2, 2)),
          ],
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(color: Colors.transparent),
        child: Stack(
          children: [
            // Lottie animation background - covers full screen including behind system UI
            Positioned.fill(
              child: Lottie.asset(
                'assets/animations/Background_shooting_star.json',
                fit: BoxFit.cover,
                repeat: true,
                errorBuilder: (context, error, stackTrace) {
                  // Fallback to a gradient background if Lottie fails
                  debugPrint(
                    'Lottie error: $error',
                  ); // Log the error for debugging
                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.purple.shade900,
                          Colors.purple.shade700,
                          Colors.deepPurple.shade900,
                          Colors.black,
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            // Content overlay - SafeArea only for top, bottom padding handled manually
            SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: 16.0,
                  right: 16.0,
                  top: 16.0,
                  bottom: MediaQuery.of(context).padding.bottom + 16.0,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    // BGM Switch
                    SwitchListTile(
                      title: Text(
                        AppLocalizations.translate('bgm'),
                        style: const TextStyle(color: Colors.white),
                      ),
                      value: _bgmEnabled,
                      onChanged: (value) {
                        setState(() {
                          _bgmEnabled = value;
                        });
                        _updateSettings();
                      },
                      activeThumbColor: Colors.purple,
                    ),
                    const Divider(color: Colors.white54),
                    // Sound Effects Switch
                    SwitchListTile(
                      title: Text(
                        AppLocalizations.translate('soundEffects'),
                        style: const TextStyle(color: Colors.white),
                      ),
                      value: _soundEffectsEnabled,
                      onChanged: (value) {
                        setState(() {
                          _soundEffectsEnabled = value;
                        });
                        _updateSettings();
                      },
                      activeThumbColor: Colors.purple,
                    ),
                    const Divider(color: Colors.white54),
                    // Vibration Switch
                    SwitchListTile(
                      title: Text(
                        AppLocalizations.translate('vibration'),
                        style: const TextStyle(color: Colors.white),
                      ),
                      value: _vibrationEnabled,
                      onChanged: (value) {
                        setState(() {
                          _vibrationEnabled = value;
                        });
                        _updateSettings();
                      },
                      activeThumbColor: Colors.purple,
                    ),
                    const Divider(thickness: 2, color: Colors.white54),
                    const SizedBox(height: 16),
                    // Language Selection
                    Text(
                      AppLocalizations.translate('language'),
                      style: const TextStyle(
                        fontFamily: 'LXGWMarkerGothic',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLanguageButton('en', 'English'),
                    const SizedBox(height: 8),
                    _buildLanguageButton('zh_CN', '简体中文'),
                    const SizedBox(height: 8),
                    _buildLanguageButton('zh_TW', '繁體中文'),
                    const Divider(thickness: 2, color: Colors.white54),
                    const SizedBox(height: 12),
                    // Tutorial Button
                    ElevatedButton.icon(
                      onPressed: () {
                        widget.onShowTutorial();
                      },
                      icon: const Icon(Icons.school, size: 20),
                      label: Text(
                        AppLocalizations.translate('tutorial'),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.black,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Anomaly Guide Button
                    ElevatedButton.icon(
                      onPressed: () {
                        showAnomalyGuideDialog(context);
                      },
                      icon: const Icon(Icons.auto_awesome, size: 20),
                      label: Text(
                        AppLocalizations.translate('anomalyGuide'),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        foregroundColor: Colors.black,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // About Button
                    ElevatedButton.icon(
                      onPressed: () {
                        _showAboutDialog(context);
                      },
                      icon: const Icon(Icons.info_outline, size: 20),
                      label: Text(
                        AppLocalizations.translate('about'),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Privacy Policy Button
                    ElevatedButton.icon(
                      onPressed: () {
                        _openUrl(
                          'https://flutter-kenny.web.app/privacy-policy',
                        );
                      },
                      icon: const Icon(Icons.privacy_tip_outlined, size: 20),
                      label: Text(
                        AppLocalizations.translate('privacyPolicy'),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Terms of Service Button
                    ElevatedButton.icon(
                      onPressed: () {
                        _openUrl('https://flutter-kenny.web.app/terms');
                      },
                      icon: const Icon(Icons.description_outlined, size: 20),
                      label: Text(
                        AppLocalizations.translate('termsOfService'),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Credits Button
                    ElevatedButton.icon(
                      onPressed: () {
                        showCreditsDialog(context);
                      },
                      icon: const Icon(Icons.info_outline, size: 20),
                      label: Text(
                        AppLocalizations.translate('credits'),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Milestone levels where new anomalies are introduced or grid changes
const List<int> milestoneLevels = [
  // 2x2 grid anomalies (levels 1-40) - every 5 levels
  11, 16, 21, 26, 31, 36,
  // 3x3 grid starts (level 41) - anomalies reset
  41,
  // 3x3 grid anomalies (levels 41-80) - every 5 levels starting at effectiveLevel 11 (level 51)
  51, 56, 61, 66, 71,
  // 4x4 grid starts (level 81) - anomalies reset
  81,
  // 4x4 grid anomalies (levels 81-120) - every 5 levels starting at effectiveLevel 11 (level 91)
  91, 96, 101, 106, 111, 116,
];

bool isMilestoneLevel(int level) => milestoneLevels.contains(level);

// Check if this is a grid change level
bool isGridChangeLevel(int level) => level == 41 || level == 81;

// Get the grid size for a level
int getGridSize(int level) => level <= 40 ? 2 : (level <= 80 ? 3 : 4);

// Get anomaly info for a milestone level
Map<String, String> getAnomalyInfo(int level) {
  // Grid change levels
  if (level == 41) {
    return {
      'key': 'gridChange3x3',
      'icon': '🔷',
      'descKey': 'gridChange3x3Desc',
      'isGridChange': 'true',
    };
  }
  if (level == 81) {
    return {
      'key': 'gridChange4x4',
      'icon': '🔶',
      'descKey': 'gridChange4x4Desc',
      'isGridChange': 'true',
    };
  }

  // Normalize level to get anomaly type (same pattern repeats for each grid tier)
  int normalizedLevel;
  if (level <= 40) {
    normalizedLevel = level;
  } else if (level <= 80) {
    normalizedLevel = level - 40; // 51 -> 11, 61 -> 21, etc.
  } else {
    normalizedLevel = level - 80; // 91 -> 11, 101 -> 21, etc.
  }

  switch (normalizedLevel) {
    case 11:
      return {
        'key': 'moreColors',
        'icon': '🎨',
        'descKey': 'anomalyMoreColorsDesc',
      };
    case 16:
      return {
        'key': 'mirrorHorizontal',
        'icon': '↔️',
        'descKey': 'anomalyMirrorHDesc',
      };
    case 21:
      return {
        'key': 'rotate90',
        'icon': '🔄',
        'descKey': 'anomalyRotate90Desc',
      };
    case 26:
      return {
        'key': 'mirrorVertical',
        'icon': '↕️',
        'descKey': 'anomalyMirrorVDesc',
      };
    case 31:
      return {
        'key': 'rotate180',
        'icon': '🔃',
        'descKey': 'anomalyRotate180Desc',
      };
    case 36:
      return {
        'key': 'countdown',
        'icon': '⏱️',
        'descKey': 'anomalyCountdownDesc',
      };
    default:
      return {'key': '', 'icon': '', 'descKey': ''};
  }
}

// Planet Widget - Semi-realistic planet with gradients and glow
class PlanetWidget extends StatefulWidget {
  final int level;
  final bool isUnlocked;
  final bool isCompleted;
  final bool isCurrentLevel;
  final double size;
  final VoidCallback? onTap;
  final VoidCallback? onInfoTap;
  final bool isUnlocking;
  final double unlockAnimationProgress;

  const PlanetWidget({
    super.key,
    required this.level,
    required this.isUnlocked,
    required this.isCompleted,
    required this.isCurrentLevel,
    this.size = 70,
    this.onTap,
    this.onInfoTap,
    this.isUnlocking = false,
    this.unlockAnimationProgress = 0.0,
  });

  @override
  State<PlanetWidget> createState() => _PlanetWidgetState();
}

class _PlanetWidgetState extends State<PlanetWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _pulseAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    if (widget.isCurrentLevel && widget.isUnlocked) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(PlanetWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isCurrentLevel &&
        widget.isUnlocked &&
        !_pulseController.isAnimating) {
      _pulseController.repeat(reverse: true);
    } else if (!widget.isCurrentLevel && _pulseController.isAnimating) {
      _pulseController.stop();
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  int get level => widget.level;
  bool get isUnlocked => widget.isUnlocked;
  bool get isCompleted => widget.isCompleted;
  bool get isCurrentLevel => widget.isCurrentLevel;
  double get size => widget.size;
  VoidCallback? get onTap => widget.onTap;
  VoidCallback? get onInfoTap => widget.onInfoTap;

  // Planet type determines visual style
  int get _planetType => level % 12; // 12 different planet types

  // Get vibrant planet colors - much more colorful and diverse
  Map<String, dynamic> _getPlanetStyle() {
    // 12 unique planet types cycling through all levels
    final styles = [
      // Type 0: Lava Planet - fiery orange/red with glowing core
      {
        'colors': [
          const Color(0xFFFF6B35),
          const Color(0xFFFF0000),
          const Color(0xFF8B0000),
        ],
        'glowColor': const Color(0xFFFF4500),
        'hasGlowingCore': true,
        'coreColor': const Color(0xFFFFD700),
      },
      // Type 1: Ocean Planet - deep blue with wave patterns
      {
        'colors': [
          const Color(0xFF00D4FF),
          const Color(0xFF0099CC),
          const Color(0xFF004466),
        ],
        'glowColor': const Color(0xFF00BFFF),
        'hasWaves': true,
      },
      // Type 2: Toxic Planet - neon green with atmosphere
      {
        'colors': [
          const Color(0xFF39FF14),
          const Color(0xFF00CC00),
          const Color(0xFF004400),
        ],
        'glowColor': const Color(0xFF00FF00),
        'hasAtmosphere': true,
        'atmosphereColor': const Color(0xFF7FFF00),
      },
      // Type 3: Crystal Planet - purple/pink with shimmer
      {
        'colors': [
          const Color(0xFFFF69B4),
          const Color(0xFFDA70D6),
          const Color(0xFF8B008B),
        ],
        'glowColor': const Color(0xFFFF00FF),
        'hasShimmer': true,
      },
      // Type 4: Storm Planet - electric blue with lightning
      {
        'colors': [
          const Color(0xFF00FFFF),
          const Color(0xFF1E90FF),
          const Color(0xFF000080),
        ],
        'glowColor': const Color(0xFF00FFFF),
        'hasStorm': true,
      },
      // Type 5: Desert Planet - golden sand with dust
      {
        'colors': [
          const Color(0xFFFFD700),
          const Color(0xFFDAA520),
          const Color(0xFF8B4513),
        ],
        'glowColor': const Color(0xFFFFA500),
        'hasDust': true,
      },
      // Type 6: Nebula Planet - pink/purple cosmic clouds
      {
        'colors': [
          const Color(0xFFFF1493),
          const Color(0xFF9400D3),
          const Color(0xFF4B0082),
        ],
        'glowColor': const Color(0xFFFF00FF),
        'hasNebula': true,
      },
      // Type 7: Ice Planet - cyan/white with aurora
      {
        'colors': [
          const Color(0xFFE0FFFF),
          const Color(0xFF87CEEB),
          const Color(0xFF4169E1),
        ],
        'glowColor': const Color(0xFF00FFFF),
        'hasAurora': true,
        'auroraColor': const Color(0xFF00FF7F),
      },
      // Type 8: Emerald Planet - rich green jewel tones
      {
        'colors': [
          const Color(0xFF50C878),
          const Color(0xFF228B22),
          const Color(0xFF006400),
        ],
        'glowColor': const Color(0xFF00FF00),
        'hasGlowingCore': true,
        'coreColor': const Color(0xFF7CFC00),
      },
      // Type 9: Sunset Planet - orange/pink gradient
      {
        'colors': [
          const Color(0xFFFF7F50),
          const Color(0xFFFF6347),
          const Color(0xFFDC143C),
        ],
        'glowColor': const Color(0xFFFF4500),
        'hasAtmosphere': true,
        'atmosphereColor': const Color(0xFFFFB6C1),
      },
      // Type 10: Mystic Planet - deep purple with stars
      {
        'colors': [
          const Color(0xFF9370DB),
          const Color(0xFF8A2BE2),
          const Color(0xFF4B0082),
        ],
        'glowColor': const Color(0xFF9400D3),
        'hasStars': true,
      },
      // Type 11: Golden Planet - metallic gold shine
      {
        'colors': [
          const Color(0xFFFFD700),
          const Color(0xFFFFA500),
          const Color(0xFFB8860B),
        ],
        'glowColor': const Color(0xFFFFD700),
        'hasShimmer': true,
        'isMetallic': true,
      },
    ];

    return styles[_planetType];
  }

  List<Color> get _planetColors =>
      (_getPlanetStyle()['colors'] as List<Color>?) ??
      [Colors.grey, Colors.grey.shade700, Colors.grey.shade900];

  Color get _glowColor =>
      (_getPlanetStyle()['glowColor'] as Color?) ?? Colors.white;

  // More planets have rings - every 5th level, with varied styles
  bool get _hasRings => level % 5 == 0;

  // Ring color based on planet type
  Color get _ringColor {
    final type = _planetType;
    if (type == 0 || type == 5) return Colors.orange.shade300;
    if (type == 1 || type == 4) return Colors.cyan.shade300;
    if (type == 2) return Colors.green.shade300;
    if (type == 3 || type == 6) return Colors.pink.shade300;
    if (type == 7) return Colors.lightBlue.shade200;
    if (type == 8) return Colors.green.shade200;
    if (type == 9) return Colors.orange.shade200;
    if (type == 10) return Colors.purple.shade300;
    return Colors.amber.shade300;
  }

  // Some planets have moons
  bool get _hasMoon => level % 7 == 0;

  Color get _moonColor {
    if (_planetType <= 3) return Colors.grey.shade400;
    if (_planetType <= 7) return Colors.blueGrey.shade300;
    return Colors.amber.shade200;
  }

  @override
  Widget build(BuildContext context) {
    final colors = _planetColors;
    final style = _getPlanetStyle();
    final isMilestone = isMilestoneLevel(level);
    final actualSize = isMilestone ? size * 1.2 : size;

    // Calculate unlock animation values
    final double unlockScale = widget.isUnlocking
        ? 1.0 +
              (0.3 * widget.unlockAnimationProgress) // Scale from 1.0 to 1.3
        : 1.0;
    final double unlockGlowOpacity = widget.isUnlocking
        ? 0.4 +
              (0.6 * widget.unlockAnimationProgress) // Glow from 0.4 to 1.0
        : (widget.isUnlocked ? 0.4 : 0.0);
    final double unlockGlowSize = widget.isUnlocking
        ? 16 +
              (24 * widget.unlockAnimationProgress) // Glow size from 16 to 40
        : 16;

    return GestureDetector(
      onTap: isUnlocked ? onTap : null,
      child: SizedBox(
        width: actualSize + 50,
        height: actualSize + 50,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Outer atmosphere glow (animated for unlocking)
            if (isUnlocked || widget.isUnlocking)
              Container(
                width: actualSize + unlockGlowSize,
                height: actualSize + unlockGlowSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: _glowColor.withOpacity(unlockGlowOpacity),
                      blurRadius:
                          20 +
                          (10 *
                              (widget.isUnlocking
                                  ? widget.unlockAnimationProgress
                                  : 0.0)),
                      spreadRadius:
                          4 +
                          (6 *
                              (widget.isUnlocking
                                  ? widget.unlockAnimationProgress
                                  : 0.0)),
                    ),
                  ],
                ),
              ),

            // Pulsing glow for current level
            if (isCurrentLevel && isUnlocked)
              AnimatedBuilder(
                animation: _pulseAnimation,
                builder: (context, child) {
                  final value = _pulseAnimation.value;
                  return Container(
                    width: actualSize + 30 * value,
                    height: actualSize + 30 * value,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: _glowColor.withOpacity(0.6 * value),
                          blurRadius: 25 * value,
                          spreadRadius: 8 * value,
                        ),
                      ],
                    ),
                  );
                },
              ),

            // Moon (for every 7th level)
            if (_hasMoon && isUnlocked)
              Positioned(
                top: 5,
                right: 5,
                child: Container(
                  width: actualSize * 0.22,
                  height: actualSize * 0.22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      center: const Alignment(-0.3, -0.3),
                      colors: [
                        _moonColor,
                        _moonColor.withOpacity(0.7),
                        Colors.grey.shade800,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: _moonColor.withOpacity(0.3),
                        blurRadius: 4,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
              ),

            // Planet rings (for every 5th level) - Behind planet
            if (_hasRings && isUnlocked)
              Transform(
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..rotateX(1.1),
                alignment: Alignment.center,
                child: Container(
                  width: actualSize * 1.8,
                  height: actualSize * 0.5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(actualSize),
                    gradient: LinearGradient(
                      colors: [
                        _ringColor.withOpacity(0.1),
                        _ringColor.withOpacity(0.6),
                        _ringColor.withOpacity(0.8),
                        _ringColor.withOpacity(0.6),
                        _ringColor.withOpacity(0.1),
                      ],
                    ),
                    border: Border.all(
                      color: _ringColor.withOpacity(0.8),
                      width: 2,
                    ),
                  ),
                ),
              ),

            // Main planet body with unlock animation scale
            Transform.scale(
              scale: unlockScale,
              child: Container(
                width: actualSize,
                height: actualSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: (isUnlocked || widget.isUnlocking)
                      ? RadialGradient(
                          center: const Alignment(-0.3, -0.3),
                          radius: 0.85,
                          colors: widget.isUnlocking
                              ? [
                                  // Interpolate from grey to planet colors during unlock
                                  Color.lerp(
                                    Colors.grey.shade500,
                                    colors[0],
                                    widget.unlockAnimationProgress,
                                  )!,
                                  Color.lerp(
                                    Colors.grey.shade700,
                                    colors[1],
                                    widget.unlockAnimationProgress,
                                  )!,
                                  Color.lerp(
                                    Colors.grey.shade900,
                                    colors[2],
                                    widget.unlockAnimationProgress,
                                  )!,
                                ]
                              : colors,
                          stops: const [0.0, 0.5, 1.0],
                        )
                      : RadialGradient(
                          center: const Alignment(-0.3, -0.3),
                          radius: 0.8,
                          colors: [
                            Colors.grey.shade500,
                            Colors.grey.shade700,
                            Colors.grey.shade900,
                          ],
                        ),
                  boxShadow: [
                    // Inner shadow for depth
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(3, 3),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // Surface texture overlay
                    if (isUnlocked || widget.isUnlocking)
                      ClipOval(
                        child: CustomPaint(
                          size: Size(actualSize, actualSize),
                          painter: _PlanetTexturePainter(
                            level: level,
                            baseColor: widget.isUnlocking
                                ? Color.lerp(
                                    Colors.grey.shade700,
                                    colors[1],
                                    widget.unlockAnimationProgress,
                                  )!
                                : colors[1],
                            planetType: _planetType,
                            style: style,
                          ),
                        ),
                      ),

                    // Glowing core effect for certain planet types
                    if ((isUnlocked || widget.isUnlocking) &&
                        (style['hasGlowingCore'] == true))
                      Center(
                        child: Opacity(
                          opacity: widget.isUnlocking
                              ? widget.unlockAnimationProgress
                              : 1.0,
                          child: Container(
                            width: actualSize * 0.3,
                            height: actualSize * 0.3,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  (style['coreColor'] as Color?) ??
                                      Colors.white,
                                  (style['coreColor'] as Color?)?.withOpacity(
                                        0.5,
                                      ) ??
                                      Colors.white54,
                                  Colors.transparent,
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      ((style['coreColor'] as Color?) ??
                                              Colors.white)
                                          .withOpacity(
                                            0.6 *
                                                (widget.isUnlocking
                                                    ? widget
                                                          .unlockAnimationProgress
                                                    : 1.0),
                                          ),
                                  blurRadius: 15,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                    // Highlight reflection - larger and brighter
                    Positioned(
                      top: actualSize * 0.08,
                      left: actualSize * 0.12,
                      child: Container(
                        width: actualSize * 0.35,
                        height: actualSize * 0.18,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            actualSize * 0.15,
                          ),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.white.withOpacity(
                                widget.isUnlocking
                                    ? 0.1 +
                                          (0.4 * widget.unlockAnimationProgress)
                                    : (isUnlocked ? 0.5 : 0.1),
                              ),
                              Colors.white.withOpacity(
                                widget.isUnlocking
                                    ? 0.0 +
                                          (0.2 * widget.unlockAnimationProgress)
                                    : (isUnlocked ? 0.2 : 0.0),
                              ),
                              Colors.white.withOpacity(0.0),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Secondary highlight
                    if (isUnlocked || widget.isUnlocking)
                      Positioned(
                        top: actualSize * 0.25,
                        left: actualSize * 0.08,
                        child: Opacity(
                          opacity: widget.isUnlocking
                              ? widget.unlockAnimationProgress
                              : 1.0,
                          child: Container(
                            width: actualSize * 0.12,
                            height: actualSize * 0.08,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                actualSize * 0.05,
                              ),
                              color: Colors.white.withOpacity(0.3),
                            ),
                          ),
                        ),
                      ),

                    // Lock icon for locked planets (fade out during unlock)
                    if (!isUnlocked && !widget.isUnlocking)
                      Center(
                        child: Icon(
                          Icons.lock,
                          color: Colors.white.withOpacity(0.5),
                          size: actualSize * 0.35,
                        ),
                      ),
                    if (widget.isUnlocking &&
                        widget.unlockAnimationProgress < 0.5)
                      Center(
                        child: Icon(
                          Icons.lock,
                          color: Colors.white.withOpacity(
                            0.5 * (1.0 - widget.unlockAnimationProgress * 2),
                          ),
                          size: actualSize * 0.35,
                        ),
                      ),

                    // Completion checkmark with glow
                    if (isCompleted && isUnlocked)
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: actualSize * 0.32,
                          height: actualSize * 0.32,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.green.shade400,
                                Colors.green.shade700,
                              ],
                            ),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.green.withOpacity(0.5),
                                blurRadius: 6,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.check,
                            color: Colors.white,
                            size: actualSize * 0.18,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Level number label
            Positioned(
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isCurrentLevel
                        ? Colors.amber
                        : Colors.white.withOpacity(0.3),
                    width: isCurrentLevel ? 2 : 1,
                  ),
                ),
                child: Text(
                  '$level',
                  style: TextStyle(
                    color: isUnlocked ? Colors.white : Colors.grey,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Info button for milestone levels (only show if onInfoTap is provided)
            if (isMilestone && isUnlocked && onInfoTap != null)
              Positioned(
                top: 0,
                right: 0,
                child: GestureDetector(
                  onTap: onInfoTap,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.amber.shade700,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.amber.withOpacity(0.5),
                          blurRadius: 6,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.info_outline,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// Custom painter for planet surface texture - more diverse and colorful
class _PlanetTexturePainter extends CustomPainter {
  final int level;
  final Color baseColor;
  final int planetType;
  final Map<String, dynamic> style;

  _PlanetTexturePainter({
    required this.level,
    required this.baseColor,
    required this.planetType,
    required this.style,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(level); // Seeded random for consistent texture
    final paint = Paint()..style = PaintingStyle.fill;

    // Draw based on planet type
    switch (planetType) {
      case 0: // Lava Planet - volcanic cracks and lava flows
        _drawLavaTexture(canvas, size, random, paint);
        break;
      case 1: // Ocean Planet - wave patterns
        _drawOceanTexture(canvas, size, random, paint);
        break;
      case 2: // Toxic Planet - bubbling atmosphere
        _drawToxicTexture(canvas, size, random, paint);
        break;
      case 3: // Crystal Planet - sparkle effects
        _drawCrystalTexture(canvas, size, random, paint);
        break;
      case 4: // Storm Planet - swirling clouds
        _drawStormTexture(canvas, size, random, paint);
        break;
      case 5: // Desert Planet - sand dunes
        _drawDesertTexture(canvas, size, random, paint);
        break;
      case 6: // Nebula Planet - cosmic clouds
        _drawNebulaTexture(canvas, size, random, paint);
        break;
      case 7: // Ice Planet - ice crystals and aurora
        _drawIceTexture(canvas, size, random, paint);
        break;
      case 8: // Emerald Planet - lush terrain
        _drawEmeraldTexture(canvas, size, random, paint);
        break;
      case 9: // Sunset Planet - atmospheric bands
        _drawSunsetTexture(canvas, size, random, paint);
        break;
      case 10: // Mystic Planet - stars and magic
        _drawMysticTexture(canvas, size, random, paint);
        break;
      case 11: // Golden Planet - metallic sheen
        _drawGoldenTexture(canvas, size, random, paint);
        break;
    }
  }

  void _drawLavaTexture(Canvas canvas, Size size, Random random, Paint paint) {
    // Lava cracks
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 2;
    for (int i = 0; i < 4; i++) {
      final path = Path();
      final startX = random.nextDouble() * size.width;
      final startY = random.nextDouble() * size.height;
      path.moveTo(startX, startY);
      for (int j = 0; j < 3; j++) {
        path.lineTo(
          startX + (random.nextDouble() - 0.5) * size.width * 0.4,
          startY + random.nextDouble() * size.height * 0.3,
        );
      }
      paint.color = const Color(0xFFFF4500).withOpacity(0.6);
      canvas.drawPath(path, paint);
    }
    // Hot spots
    paint.style = PaintingStyle.fill;
    for (int i = 0; i < 5; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      paint.color = const Color(0xFFFFD700).withOpacity(0.4);
      canvas.drawCircle(Offset(x, y), random.nextDouble() * 8 + 3, paint);
    }
  }

  void _drawOceanTexture(Canvas canvas, Size size, Random random, Paint paint) {
    // Wave lines
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 1.5;
    for (int i = 0; i < 5; i++) {
      final y = size.height * (0.2 + i * 0.15);
      final path = Path();
      path.moveTo(0, y);
      for (double x = 0; x < size.width; x += 10) {
        path.lineTo(x, y + sin(x * 0.1 + i) * 5);
      }
      paint.color = Colors.white.withOpacity(0.15 + random.nextDouble() * 0.1);
      canvas.drawPath(path, paint);
    }
  }

  void _drawToxicTexture(Canvas canvas, Size size, Random random, Paint paint) {
    // Bubbles
    paint.style = PaintingStyle.fill;
    for (int i = 0; i < 8; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = random.nextDouble() * 6 + 2;
      paint.color = const Color(0xFF7FFF00).withOpacity(0.3);
      canvas.drawCircle(Offset(x, y), radius, paint);
      paint.color = Colors.white.withOpacity(0.2);
      canvas.drawCircle(
        Offset(x - radius * 0.3, y - radius * 0.3),
        radius * 0.3,
        paint,
      );
    }
  }

  void _drawCrystalTexture(
    Canvas canvas,
    Size size,
    Random random,
    Paint paint,
  ) {
    // Crystal sparkles
    paint.style = PaintingStyle.fill;
    for (int i = 0; i < 12; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      paint.color = Colors.white.withOpacity(0.5 + random.nextDouble() * 0.3);
      // Draw star shape
      final starSize = random.nextDouble() * 4 + 2;
      canvas.drawCircle(Offset(x, y), starSize * 0.5, paint);
      paint.strokeWidth = 1;
      paint.style = PaintingStyle.stroke;
      canvas.drawLine(Offset(x - starSize, y), Offset(x + starSize, y), paint);
      canvas.drawLine(Offset(x, y - starSize), Offset(x, y + starSize), paint);
      paint.style = PaintingStyle.fill;
    }
  }

  void _drawStormTexture(Canvas canvas, Size size, Random random, Paint paint) {
    // Swirling storm bands
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 3;
    for (int i = 0; i < 4; i++) {
      final path = Path();
      final y = size.height * (0.25 + i * 0.18);
      path.moveTo(0, y);
      for (double x = 0; x < size.width; x += 5) {
        path.lineTo(x, y + sin(x * 0.15 + i * 2) * 8);
      }
      paint.color = Colors.cyan.withOpacity(0.2 + random.nextDouble() * 0.15);
      canvas.drawPath(path, paint);
    }
    // Lightning bolts
    paint.color = Colors.white.withOpacity(0.4);
    paint.strokeWidth = 1.5;
    for (int i = 0; i < 2; i++) {
      final path = Path();
      var x = random.nextDouble() * size.width;
      var y = random.nextDouble() * size.height * 0.3;
      path.moveTo(x, y);
      for (int j = 0; j < 3; j++) {
        x += (random.nextDouble() - 0.5) * 15;
        y += random.nextDouble() * 15;
        path.lineTo(x, y);
      }
      canvas.drawPath(path, paint);
    }
  }

  void _drawDesertTexture(
    Canvas canvas,
    Size size,
    Random random,
    Paint paint,
  ) {
    // Sand dune lines
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 1.5;
    for (int i = 0; i < 6; i++) {
      final y = size.height * (0.15 + i * 0.14);
      final path = Path();
      path.moveTo(0, y);
      for (double x = 0; x < size.width; x += 8) {
        path.lineTo(x, y + sin(x * 0.08 + i) * 4);
      }
      paint.color = const Color(0xFFF4A460).withOpacity(0.25);
      canvas.drawPath(path, paint);
    }
  }

  void _drawNebulaTexture(
    Canvas canvas,
    Size size,
    Random random,
    Paint paint,
  ) {
    // Cosmic clouds
    paint.style = PaintingStyle.fill;
    for (int i = 0; i < 8; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = random.nextDouble() * 15 + 5;
      paint.color = (random.nextBool() ? Colors.pink : Colors.purple)
          .withOpacity(0.15);
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
    // Stars
    paint.color = Colors.white.withOpacity(0.6);
    for (int i = 0; i < 6; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      canvas.drawCircle(Offset(x, y), 1.5, paint);
    }
  }

  void _drawIceTexture(Canvas canvas, Size size, Random random, Paint paint) {
    // Ice cracks
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 1;
    paint.color = Colors.white.withOpacity(0.25);
    for (int i = 0; i < 5; i++) {
      final path = Path();
      final startX = random.nextDouble() * size.width;
      final startY = random.nextDouble() * size.height;
      path.moveTo(startX, startY);
      for (int j = 0; j < 3; j++) {
        path.lineTo(
          startX + (random.nextDouble() - 0.5) * 30,
          startY + (random.nextDouble() - 0.5) * 30,
        );
      }
      canvas.drawPath(path, paint);
    }
    // Aurora shimmer at top
    paint.style = PaintingStyle.fill;
    final auroraPath = Path();
    auroraPath.moveTo(size.width * 0.2, size.height * 0.1);
    auroraPath.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.05,
      size.width * 0.8,
      size.height * 0.15,
    );
    auroraPath.lineTo(size.width * 0.7, size.height * 0.25);
    auroraPath.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.15,
      size.width * 0.3,
      size.height * 0.2,
    );
    auroraPath.close();
    paint.color = const Color(0xFF00FF7F).withOpacity(0.2);
    canvas.drawPath(auroraPath, paint);
  }

  void _drawEmeraldTexture(
    Canvas canvas,
    Size size,
    Random random,
    Paint paint,
  ) {
    // Lush circular patterns
    paint.style = PaintingStyle.fill;
    for (int i = 0; i < 10; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = random.nextDouble() * 8 + 3;
      paint.color = const Color(0xFF228B22).withOpacity(0.2);
      canvas.drawCircle(Offset(x, y), radius, paint);
      paint.color = const Color(0xFF7CFC00).withOpacity(0.15);
      canvas.drawCircle(Offset(x, y), radius * 0.6, paint);
    }
  }

  void _drawSunsetTexture(
    Canvas canvas,
    Size size,
    Random random,
    Paint paint,
  ) {
    // Horizontal atmosphere bands
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 4;
    final colors = [Colors.orange, Colors.pink, Colors.red, Colors.deepOrange];
    for (int i = 0; i < 5; i++) {
      final y = size.height * (0.2 + i * 0.15);
      paint.color = colors[i % colors.length].withOpacity(0.2);
      canvas.drawLine(
        Offset(size.width * 0.05, y),
        Offset(size.width * 0.95, y + random.nextDouble() * 6 - 3),
        paint,
      );
    }
  }

  void _drawMysticTexture(
    Canvas canvas,
    Size size,
    Random random,
    Paint paint,
  ) {
    // Magical sparkles/stars
    paint.style = PaintingStyle.fill;
    for (int i = 0; i < 15; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final starSize = random.nextDouble() * 3 + 1;
      paint.color = Colors.white.withOpacity(0.4 + random.nextDouble() * 0.4);
      canvas.drawCircle(Offset(x, y), starSize, paint);
    }
    // Magic swirl
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 1.5;
    paint.color = Colors.purple.shade200.withOpacity(0.3);
    final path = Path();
    for (double t = 0; t < 4 * 3.14159; t += 0.1) {
      final r = size.width * 0.1 + t * 3;
      final x = size.width / 2 + cos(t) * r * 0.3;
      final y = size.height / 2 + sin(t) * r * 0.3;
      if (t == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, paint);
  }

  void _drawGoldenTexture(
    Canvas canvas,
    Size size,
    Random random,
    Paint paint,
  ) {
    // Metallic sheen lines
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 2;
    for (int i = 0; i < 4; i++) {
      final startY = size.height * (0.1 + i * 0.25);
      paint.color = Colors.white.withOpacity(0.2);
      canvas.drawLine(
        Offset(size.width * 0.1, startY),
        Offset(size.width * 0.9, startY + size.height * 0.1),
        paint,
      );
    }
    // Golden sparkles
    paint.style = PaintingStyle.fill;
    for (int i = 0; i < 8; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      paint.color = const Color(0xFFFFD700).withOpacity(0.4);
      canvas.drawCircle(Offset(x, y), random.nextDouble() * 3 + 1, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Painter for the path connecting planets (curved zigzag lines)
class _SpiralPathPainter extends CustomPainter {
  final List<Offset> planetPositions;
  final int currentLevel;
  final Set<int> completedLevels;
  final int? unlockingLevel;
  final double starAnimationProgress;

  _SpiralPathPainter({
    required this.planetPositions,
    required this.currentLevel,
    required this.completedLevels,
    this.unlockingLevel,
    this.starAnimationProgress = 0.0,
  });

  // Planet glow colors for gradient paths - ALL BRIGHT AND VIBRANT
  static const List<Color> _planetGlowColors = [
    Color(0xFFFF6633), // Lava - bright orange
    Color(0xFF33CCFF), // Ocean - bright cyan blue
    Color(0xFF33FF33), // Toxic - bright lime
    Color(0xFFFF33FF), // Crystal - bright magenta
    Color(0xFF33FFFF), // Storm - bright cyan
    Color(0xFFFFCC00), // Desert - bright gold
    Color(0xFFFF66CC), // Nebula - bright pink
    Color(0xFF66FFFF), // Ice - bright ice blue
    Color(0xFF66FF66), // Emerald - bright green
    Color(0xFFFF9933), // Sunset - bright orange
    Color(0xFFCC66FF), // Mystic - bright purple
    Color(0xFFFFFF33), // Golden - bright yellow
  ];

  Color _getGlowColor(int level) {
    return _planetGlowColors[(level - 1) % _planetGlowColors.length];
  }

  // Calculate point on cubic bezier curve at parameter t
  Offset _bezierPoint(
    Offset start,
    Offset cp1,
    Offset cp2,
    Offset end,
    double t,
  ) {
    final oneMinusT = 1 - t;
    final x =
        oneMinusT * oneMinusT * oneMinusT * start.dx +
        3 * oneMinusT * oneMinusT * t * cp1.dx +
        3 * oneMinusT * t * t * cp2.dx +
        t * t * t * end.dx;
    final y =
        oneMinusT * oneMinusT * oneMinusT * start.dy +
        3 * oneMinusT * oneMinusT * t * cp1.dy +
        3 * oneMinusT * t * t * cp2.dy +
        t * t * t * end.dy;
    return Offset(x, y);
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (planetPositions.length < 2) return;

    final paint = Paint()..style = PaintingStyle.fill;

    // Convert bottom-based positions to canvas coordinates (y=0 at top)
    Offset toCanvasCoords(Offset pos) {
      return Offset(pos.dx, size.height - pos.dy);
    }

    // Draw star-step dotted paths between adjacent planets
    for (int i = 0; i < planetPositions.length - 1; i++) {
      final start = toCanvasCoords(planetPositions[i]);
      final end = toCanvasCoords(planetPositions[i + 1]);
      final level = i + 1;

      // Control points for cubic bezier
      final third = (end.dy - start.dy) / 3;
      final cp1 = Offset(start.dx, start.dy + third);
      final cp2 = Offset(end.dx, start.dy + third * 2);

      final startColor = _getGlowColor(level);
      final endColor = _getGlowColor(level + 1);

      final isCompleted = completedLevels.contains(level);
      final isUnlocked = level < currentLevel || isCompleted;

      // Number of dots along the path
      const int numDots = 8;

      // Check if this path leads to the unlocking level
      final bool isPathToUnlocking =
          unlockingLevel != null && level == unlockingLevel! - 1;

      for (int j = 1; j < numDots; j++) {
        final t = j / numDots;
        final pos = _bezierPoint(start, cp1, cp2, end, t);
        final color = Color.lerp(startColor, endColor, t)!;

        // Calculate brightness multiplier
        double brightnessMult;

        if (isCompleted) {
          brightnessMult = 1.0;
        } else if (isPathToUnlocking) {
          // For stars on path to unlocking level, animate sequentially
          // Calculate which stars should be lit based on animation progress
          final double starIndex = (j - 1) / (numDots - 1); // 0.0 to 1.0
          final double litThreshold = starAnimationProgress;

          if (starIndex <= litThreshold) {
            // This star should be lit - animate from dim to bright
            final double localProgress = (starIndex / litThreshold).clamp(
              0.0,
              1.0,
            );
            // Interpolate from dim (0.2) to bright (0.7)
            brightnessMult = 0.2 + (0.7 - 0.2) * localProgress;
          } else {
            // This star hasn't lit up yet - keep it dim
            brightnessMult = 0.2;
          }
        } else if (isUnlocked) {
          brightnessMult = 0.7;
        } else {
          // Locked level - dim stars
          brightnessMult = 0.2;
        }

        // Large outer glow
        paint.color = color.withOpacity(0.25 * brightnessMult);
        canvas.drawCircle(pos, 12, paint);

        // Medium glow
        paint.color = color.withOpacity(0.5 * brightnessMult);
        canvas.drawCircle(pos, 7, paint);

        // Core dot
        paint.color = color.withOpacity(brightnessMult);
        canvas.drawCircle(pos, 4, paint);

        // White sparkle center
        paint.color = Colors.white.withOpacity(0.9 * brightnessMult);
        canvas.drawCircle(pos, 2, paint);

        // Star rays for every other dot (all paths get rays now)
        if (j % 2 == 0) {
          final rayPaint = Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5
            ..color = color.withOpacity(0.6 * brightnessMult);
          const rayLength = 8.0;
          // Draw 4 rays
          canvas.drawLine(
            Offset(pos.dx - rayLength, pos.dy),
            Offset(pos.dx + rayLength, pos.dy),
            rayPaint,
          );
          canvas.drawLine(
            Offset(pos.dx, pos.dy - rayLength),
            Offset(pos.dx, pos.dy + rayLength),
            rayPaint,
          );
        }
      }
    }

    // Draw larger glowing milestone orbs at path midpoints for ALL paths
    for (int i = 0; i < planetPositions.length - 1; i++) {
      final start = toCanvasCoords(planetPositions[i]);
      final end = toCanvasCoords(planetPositions[i + 1]);
      final level = i + 1;

      final isCompleted = completedLevels.contains(level);
      final isUnlocked = level < currentLevel || isCompleted;

      // Check if this is the milestone star for the unlocking level
      final bool isMilestoneForUnlocking =
          unlockingLevel != null && level == unlockingLevel! - 1;

      double brightnessMult;
      if (isCompleted) {
        brightnessMult = 1.0;
      } else if (isMilestoneForUnlocking) {
        // Animate the milestone star based on animation progress
        // The milestone star lights up at the end of the sequence
        if (starAnimationProgress >= 1.0) {
          brightnessMult = 0.7; // Fully lit
        } else {
          brightnessMult = 0.2; // Still dim
        }
      } else if (isUnlocked) {
        brightnessMult = 0.7;
      } else {
        brightnessMult = 0.2; // Dimmed for locked levels
      }

      // Calculate midpoint on the curve
      final third = (end.dy - start.dy) / 3;
      final cp1 = Offset(start.dx, start.dy + third);
      final cp2 = Offset(end.dx, start.dy + third * 2);
      final mid = _bezierPoint(start, cp1, cp2, end, 0.5);

      final color = Color.lerp(
        _getGlowColor(level),
        _getGlowColor(level + 1),
        0.5,
      )!;

      // Large outer glow
      paint.color = color.withOpacity(0.2 * brightnessMult);
      canvas.drawCircle(mid, 18, paint);

      // Medium glow
      paint.color = color.withOpacity(0.4 * brightnessMult);
      canvas.drawCircle(mid, 12, paint);

      // Inner glow
      paint.color = color.withOpacity(0.7 * brightnessMult);
      canvas.drawCircle(mid, 7, paint);

      // Bright core
      paint.color = Colors.white.withOpacity(0.9 * brightnessMult);
      canvas.drawCircle(mid, 4, paint);

      // Draw star shape
      final starPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = color.withOpacity(0.8 * brightnessMult);
      const starRayLength = 14.0;
      // 4 main rays
      canvas.drawLine(
        Offset(mid.dx - starRayLength, mid.dy),
        Offset(mid.dx + starRayLength, mid.dy),
        starPaint,
      );
      canvas.drawLine(
        Offset(mid.dx, mid.dy - starRayLength),
        Offset(mid.dx, mid.dy + starRayLength),
        starPaint,
      );
      // 4 diagonal rays (shorter)
      const diagLength = 10.0;
      starPaint.strokeWidth = 1.5;
      canvas.drawLine(
        Offset(mid.dx - diagLength, mid.dy - diagLength),
        Offset(mid.dx + diagLength, mid.dy + diagLength),
        starPaint,
      );
      canvas.drawLine(
        Offset(mid.dx + diagLength, mid.dy - diagLength),
        Offset(mid.dx - diagLength, mid.dy + diagLength),
        starPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SpiralPathPainter oldDelegate) =>
      oldDelegate.currentLevel != currentLevel ||
      oldDelegate.completedLevels != completedLevels ||
      oldDelegate.unlockingLevel != unlockingLevel ||
      oldDelegate.starAnimationProgress != starAnimationProgress;
}

// Modifier Demo Widget - Shows animated before/after demonstration for modifiers
class ModifierDemoWidget extends StatefulWidget {
  final String modifierKey;
  final bool isGridChange;
  final Color primaryColor;

  const ModifierDemoWidget({
    super.key,
    required this.modifierKey,
    required this.isGridChange,
    required this.primaryColor,
  });

  @override
  State<ModifierDemoWidget> createState() => _ModifierDemoWidgetState();
}

class _ModifierDemoWidgetState extends State<ModifierDemoWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  // Demo colors for the grid
  static const List<Color> _demoColors = [
    Color(0xFFE53935), // Red
    Color(0xFF1E88E5), // Blue
    Color(0xFF43A047), // Green
    Color(0xFFFDD835), // Yellow
    Color(0xFF8E24AA), // Purple
    Color(0xFFFF9800), // Orange
    Color(0xFF00ACC1), // Cyan
    Color(0xFFE91E63), // Pink
    Color(0xFF7CB342), // Lime
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    // Start animation with delay, then loop
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        _animationController.forward();
      }
    });

    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 1000), () {
          if (mounted) {
            _animationController.reverse();
          }
        });
      } else if (status == AnimationStatus.dismissed) {
        Future.delayed(const Duration(milliseconds: 1000), () {
          if (mounted) {
            _animationController.forward();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Before/After labels and grids
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Before grid
            Column(
              children: [
                Text(
                  AppLocalizations.translate('demoBeforeLabel'),
                  style: const TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 8),
                _buildBeforeGrid(),
              ],
            ),
            // Arrow
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return Opacity(
                    opacity: 0.5 + (_animation.value * 0.5),
                    child: const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      size: 32,
                    ),
                  );
                },
              ),
            ),
            // After grid (animated)
            Column(
              children: [
                Text(
                  AppLocalizations.translate('demoAfterLabel'),
                  style: const TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 8),
                _buildAfterGrid(),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBeforeGrid() {
    if (widget.isGridChange) {
      return _buildGridChangeBeforeGrid();
    }
    return _buildStandardGrid(_get2x2Colors());
  }

  Widget _buildAfterGrid() {
    switch (widget.modifierKey) {
      case 'moreColors':
        return _buildMoreColorsDemo();
      case 'mirrorHorizontal':
        return _buildMirrorHorizontalDemo();
      case 'mirrorVertical':
        return _buildMirrorVerticalDemo();
      case 'rotate90':
        return _buildRotate90Demo();
      case 'rotate180':
        return _buildRotate180Demo();
      case 'countdown':
        return _buildCountdownDemo();
      case 'gridChange3x3':
        return _buildGridExpand3x3Demo();
      case 'gridChange4x4':
        return _buildGridExpand4x4Demo();
      default:
        return _buildStandardGrid(_get2x2Colors());
    }
  }

  List<Color> _get2x2Colors() {
    return _demoColors.sublist(0, 4);
  }

  List<Color> _get3x3Colors() {
    return _demoColors.sublist(0, 9);
  }

  Widget _buildStandardGrid(List<Color> colors) {
    final gridSize = colors.length == 4 ? 2 : 3;
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: gridSize,
            crossAxisSpacing: 2,
            mainAxisSpacing: 2,
          ),
          itemCount: colors.length,
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: colors[index],
                borderRadius: BorderRadius.circular(4),
              ),
            );
          },
        ),
      ),
    );
  }

  // Mirror Horizontal: flip left-right
  Widget _buildMirrorHorizontalDemo() {
    final colors = _get2x2Colors();
    // Mirrored: swap columns [0,1] -> [1,0], [2,3] -> [3,2]
    final mirroredColors = [colors[1], colors[0], colors[3], colors[2]];

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        // Use scaleX animation: 1 -> 0 -> 1, swap colors at midpoint
        final scaleX = _animation.value < 0.5
            ? 1.0 -
                  (_animation.value * 2) // 1 -> 0
            : (_animation.value - 0.5) * 2; // 0 -> 1
        final showMirrored = _animation.value >= 0.5;

        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()..scale(scaleX, 1.0, 1.0),
          child: _buildStandardGrid(showMirrored ? mirroredColors : colors),
        );
      },
    );
  }

  // Mirror Vertical: flip top-bottom
  Widget _buildMirrorVerticalDemo() {
    final colors = _get2x2Colors();
    // Mirrored: swap rows [0,1] -> [2,3], [2,3] -> [0,1]
    final mirroredColors = [colors[2], colors[3], colors[0], colors[1]];

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        // Use scaleY animation: 1 -> 0 -> 1, swap colors at midpoint
        final scaleY = _animation.value < 0.5
            ? 1.0 -
                  (_animation.value * 2) // 1 -> 0
            : (_animation.value - 0.5) * 2; // 0 -> 1
        final showMirrored = _animation.value >= 0.5;

        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()..scale(1.0, scaleY, 1.0),
          child: _buildStandardGrid(showMirrored ? mirroredColors : colors),
        );
      },
    );
  }

  // Rotate 90 degrees
  Widget _buildRotate90Demo() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.rotate(
          angle: _animation.value * (3.14159 / 2), // 90 degrees
          child: _buildStandardGrid(_get2x2Colors()),
        );
      },
    );
  }

  // Rotate 180 degrees
  Widget _buildRotate180Demo() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.rotate(
          angle: _animation.value * 3.14159, // 180 degrees
          child: _buildStandardGrid(_get2x2Colors()),
        );
      },
    );
  }

  // More Colors: show palette expanding
  Widget _buildMoreColorsDemo() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildStandardGrid(_get2x2Colors()),
            const SizedBox(height: 8),
            // Palette indicator
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < 6; i++)
                  Container(
                    width: 10,
                    height: 10,
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    decoration: BoxDecoration(
                      color: _demoColors[i % _demoColors.length],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                // Extra colors that fade in
                for (int i = 6; i < 9; i++)
                  Opacity(
                    opacity: _animation.value,
                    child: Container(
                      width: 10,
                      height: 10,
                      margin: const EdgeInsets.symmetric(horizontal: 1),
                      decoration: BoxDecoration(
                        color: _demoColors[i % _demoColors.length],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }

  // Countdown: show timer overlay
  Widget _buildCountdownDemo() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            _buildStandardGrid(_get2x2Colors()),
            // Timer overlay
            Opacity(
              opacity: _animation.value,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 50,
                        height: 50,
                        child: CircularProgressIndicator(
                          value: 1 - _animation.value,
                          strokeWidth: 4,
                          backgroundColor: Colors.white24,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            widget.primaryColor,
                          ),
                        ),
                      ),
                      Text(
                        '${(8 * (1 - _animation.value)).ceil()}',
                        style: const TextStyle(
                          fontFamily: 'LXGWMarkerGothic',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Grid change demos
  Widget _buildGridChangeBeforeGrid() {
    if (widget.modifierKey == 'gridChange4x4') {
      return _buildStandardGrid(_get3x3Colors());
    }
    return _buildStandardGrid(_get2x2Colors());
  }

  Widget _buildGridExpand3x3Demo() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final size = 60 + (_animation.value * 20); // 60 -> 80
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
              ),
              itemCount: 9,
              itemBuilder: (context, index) {
                // Original 2x2 cells are at positions 0, 1, 3, 4 (top-left 2x2)
                // New cells that fade in are: 2, 5, 6, 7, 8
                final row = index ~/ 3;
                final col = index % 3;
                final isNewCell =
                    row == 2 || col == 2; // right column or bottom row
                return Opacity(
                  opacity: isNewCell ? _animation.value : 1.0,
                  child: Container(
                    decoration: BoxDecoration(
                      color: _demoColors[index % _demoColors.length],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildGridExpand4x4Demo() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final size = 70 + (_animation.value * 20); // 70 -> 90
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
              ),
              itemCount: 16,
              itemBuilder: (context, index) {
                // New cells in 4x4 that weren't in 3x3 fade in
                final row = index ~/ 4;
                final col = index % 4;
                final isNewCell = row == 3 || col == 3;
                return Opacity(
                  opacity: isNewCell ? _animation.value : 1.0,
                  child: Container(
                    decoration: BoxDecoration(
                      color: _demoColors[index % _demoColors.length],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

// Level Selection Page
class LevelSelectionPage extends StatefulWidget {
  const LevelSelectionPage({super.key});

  @override
  State<LevelSelectionPage> createState() => _LevelSelectionPageState();
}

class _LevelSelectionPageState extends State<LevelSelectionPage>
    with TickerProviderStateMixin {
  final int _maxLevel = 120;
  late ScrollController _scrollController;
  bool _isLoading = true;
  int _coins = 0;
  final PurchaseService _purchaseService = PurchaseService();
  bool _purchasesInitialized = false;
  Set<int> _completedLevels = {};
  Set<int> _seenAnomalyLevels = {};

  // Daily level state
  bool _hasPlayedDailyLevelToday = false;
  int _dailyLevelSeed = 0;
  DailyLevelConfig? _dailyLevelConfig;

  // Animation state for level unlock
  int? _unlockingLevel;
  int? _previousUnlockedLevel;
  late AnimationController _starAnimationController;
  late AnimationController _planetAnimationController;
  late Animation<double> _starAnimation;
  late Animation<double> _planetAnimation;

  // Layout constants
  static const double _planetSize = 70.0;
  static const double _verticalSpacing = 120.0;

  @override
  void initState() {
    super.initState();

    // Initialize animation controllers
    _starAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _planetAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _starAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _starAnimationController, curve: Curves.easeOut),
    );

    _planetAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _planetAnimationController,
        curve: Curves.easeOut,
      ),
    );

    // Listen to star animation completion to start planet animation
    _starAnimationController.addStatusListener((status) {
      if (status == AnimationStatus.completed && _unlockingLevel != null) {
        _planetAnimationController.forward();
      }
    });

    // Listen to planet animation completion to reset state
    _planetAnimationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) {
            setState(() {
              _unlockingLevel = null;
            });
          }
        });
      }
    });

    // Listen to language changes to update UI immediately
    languageNotifier.addListener(_onLanguageChanged);

    _initializeGameData();
    _checkDailyLevelAvailability();
  }

  void _onLanguageChanged() {
    if (mounted) {
      setState(() {}); // Rebuild UI when language changes
    }
  }

  Future<void> _checkDailyLevelAvailability() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();

    final lastPlayedString = prefs.getString('lastDailyLevelDate');
    DateTime? lastPlayedDate;

    if (lastPlayedString != null) {
      try {
        lastPlayedDate = DateTime.parse(lastPlayedString);
      } catch (e) {
        debugPrint('Error parsing lastDailyLevelDate: $e');
        lastPlayedDate = null;
      }
    }

    // Check if it's a new day
    final playerLevel = _getLatestUnlockedLevel();
    if (lastPlayedDate == null || !_isSameDay(lastPlayedDate, now)) {
      _hasPlayedDailyLevelToday = false;
      _dailyLevelSeed = _generateDailySeed();
      _dailyLevelConfig = _generateDailyLevelConfig(
        _dailyLevelSeed,
        playerLevel,
      );
    } else {
      _hasPlayedDailyLevelToday = true;
      _dailyLevelSeed = _generateDailySeed();
      _dailyLevelConfig = _generateDailyLevelConfig(
        _dailyLevelSeed,
        playerLevel,
      );
    }

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _initializeGameData() async {
    await Future.wait([
      _loadCoins(),
      _loadCompletedLevels(),
      _loadSeenAnomalies(),
    ]);

    // Initialize purchases in background
    _initializePurchases();

    if (!mounted) return;

    // Always scroll to the latest unlocked level
    double initialOffset = 0.0;
    try {
      initialOffset = _calculateInitialOffset();
    } catch (e) {
      debugPrint('Error calculating initial offset: $e');
    }

    _scrollController = ScrollController(initialScrollOffset: initialOffset);

    setState(() {
      _isLoading = false;
    });

    // Scroll to latest unlocked level after widget tree is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _scrollToLatestLevel();
        _checkForNewUnlockedLevel();
      }
    });

    // Check for unseen anomaly popup after frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _checkAndShowAnomalyPopup();
    });
  }

  void _checkForNewUnlockedLevel() {
    final currentUnlocked = _getLatestUnlockedLevel();

    // If we have a previous unlocked level and it's different from current
    if (_previousUnlockedLevel != null &&
        currentUnlocked > _previousUnlockedLevel! &&
        _unlockingLevel == null) {
      // New level unlocked - start animation
      setState(() {
        _unlockingLevel = currentUnlocked;
      });

      // Reset animation controllers
      _starAnimationController.reset();
      _planetAnimationController.reset();

      // Start star animation
      _starAnimationController.forward();
    }
  }

  Future<void> _loadSeenAnomalies() async {
    final prefs = await SharedPreferences.getInstance();
    final seenList = prefs.getStringList('seenAnomalyLevels') ?? [];
    _seenAnomalyLevels = seenList
        .map((s) => int.tryParse(s))
        .whereType<int>()
        .toSet();
  }

  Future<void> _saveSeenAnomaly(int level) async {
    _seenAnomalyLevels.add(level);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'seenAnomalyLevels',
      _seenAnomalyLevels.map((e) => e.toString()).toList(),
    );
  }

  void _checkAndShowAnomalyPopup() {
    final currentLevel = _getLatestUnlockedLevel();
    // Check if current level is a milestone and hasn't been seen
    if (isMilestoneLevel(currentLevel) &&
        !_seenAnomalyLevels.contains(currentLevel)) {
      // Mark as seen immediately to prevent multiple triggers
      _saveSeenAnomaly(currentLevel);
      _showAnomalyInfoDialog(currentLevel, isFirstTime: true);
    }
  }

  // Show the modifier demo dialog with animated visual demonstration
  void _showModifierDemoDialog({
    required String modifierKey,
    required String modifierName,
    required bool isGridChange,
    required int level,
    required bool isFirstTime,
    required Color primaryColor,
    required Color secondaryColor,
    required List<Color> gradientColors,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: primaryColor.withOpacity(0.8), width: 3),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [primaryColor, secondaryColor, primaryColor],
                ).createShader(bounds),
                child: Text(
                  modifierName,
                  style: const TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
              // Animated Demo Widget
              ModifierDemoWidget(
                modifierKey: modifierKey,
                isGridChange: isGridChange,
                primaryColor: primaryColor,
              ),
              const SizedBox(height: 24),
              // Tap to Continue button
              ElevatedButton(
                onPressed: () async {
                  Navigator.pop(context);
                  // After popup is dismissed, handle post-demo logic
                  if (isFirstTime) {
                    await Future.delayed(const Duration(milliseconds: 300));
                    if (!mounted) return;

                    await _loadCompletedLevels();
                    if (!mounted) return;

                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        Future.delayed(const Duration(milliseconds: 300), () {
                          if (mounted) {
                            _scrollToLatestLevel();
                          }
                        });
                      });
                    });
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor.withOpacity(0.9),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Text(
                  AppLocalizations.translate('tapToContinue'),
                  style: const TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAnomalyInfoDialog(
    int level, {
    bool isFirstTime = false,
    bool playSuccessSound = false,
  }) {
    final anomalyInfo = getAnomalyInfo(level);
    if (anomalyInfo['key']!.isEmpty) return;

    // Play success sound if dialog appears during memorizing phase (when isFirstTime is true)
    if (isFirstTime || playSuccessSound) {
      SoundManager.playSound('success-1-6297.mp3');
    }

    final bool isGridChange = anomalyInfo['isGridChange'] == 'true';

    // Get the modifier name for anomaly levels
    String modifierName = '';
    if (!isGridChange) {
      // Normalize level to get the correct modifier name
      int normalizedLevel;
      if (level <= 40) {
        normalizedLevel = level;
      } else if (level <= 80) {
        normalizedLevel = level - 40;
      } else {
        normalizedLevel = level - 80;
      }

      switch (normalizedLevel) {
        case 11:
          modifierName = AppLocalizations.translate('modifierMoreColors');
          break;
        case 16:
          modifierName = AppLocalizations.translate('modifierMirrorH');
          break;
        case 21:
          modifierName = AppLocalizations.translate('modifierRotate90CW');
          break;
        case 26:
          modifierName = AppLocalizations.translate('modifierMirrorV');
          break;
        case 31:
          modifierName = AppLocalizations.translate('modifierRotate180CW');
          break;
        case 36:
          modifierName = AppLocalizations.translate('modifierCountdown');
          break;
      }
    }

    // Different colors for grid change vs anomaly
    final Color primaryColor = isGridChange ? Colors.cyan : Colors.amber;
    final Color secondaryColor = isGridChange ? Colors.blue : Colors.orange;
    final List<Color> gradientColors = isGridChange
        ? [Colors.blue.shade900, Colors.cyan.shade800]
        : [Colors.purple.shade900, Colors.deepPurple.shade800];

    showDialog(
      context: context,
      barrierDismissible: !isFirstTime,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: primaryColor.withOpacity(0.8), width: 3),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title with glow effect
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [primaryColor, secondaryColor, primaryColor],
                ).createShader(bounds),
                child: Text(
                  isGridChange
                      ? AppLocalizations.translate('gridChangeTitle')
                      : AppLocalizations.translate('newAnomalyTitle'),
                  style: const TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
              // Icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [primaryColor.withOpacity(0.8), secondaryColor],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.5),
                      blurRadius: 15,
                      spreadRadius: 3,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    anomalyInfo['icon']!,
                    style: const TextStyle(fontSize: 40),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Name/Title
              Text(
                isGridChange
                    ? '${getGridSize(level)}x${getGridSize(level)} Grid'
                    : modifierName,
                style: const TextStyle(
                  fontFamily: 'LXGWMarkerGothic',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              // Anomalies reset badge for grid change
              if (isGridChange) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.green.shade400, width: 1),
                  ),
                  child: Text(
                    AppLocalizations.translate('anomaliesReset'),
                    style: TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 12,
                      color: Colors.green.shade300,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              // Description
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  AppLocalizations.translate(anomalyInfo['descKey']!),
                  style: const TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 14,
                    color: Colors.white70,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
              // Level indicator
              Text(
                '${AppLocalizations.translate('level')} $level',
                style: TextStyle(
                  fontFamily: 'LXGWMarkerGothic',
                  fontSize: 16,
                  color: primaryColor.withOpacity(0.8),
                ),
              ),
              const SizedBox(height: 16),
              // Demo button - opens animated demo dialog
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  // Show the demo dialog
                  _showModifierDemoDialog(
                    modifierKey: anomalyInfo['key']!,
                    modifierName: isGridChange
                        ? '${getGridSize(level)}x${getGridSize(level)} Grid'
                        : modifierName,
                    isGridChange: isGridChange,
                    level: level,
                    isFirstTime: isFirstTime,
                    primaryColor: primaryColor,
                    secondaryColor: secondaryColor,
                    gradientColors: gradientColors,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor.withOpacity(0.9),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Text(
                  AppLocalizations.translate('demoButton'),
                  style: const TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  double _calculateInitialOffset() {
    final latestUnlocked = _getLatestUnlockedLevel();
    // Calculate position in spiral layout (from bottom)
    // +100 accounts for the bottom padding in _calculatePlanetPosition
    final targetY = (latestUnlocked - 1) * _verticalSpacing + 100;

    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final safePaddingTop = mediaQuery.padding.top;
    final safePaddingBottom = mediaQuery.padding.bottom;
    final viewportHeight = screenHeight - safePaddingTop - safePaddingBottom;

    // Total content height
    final totalHeight = _maxLevel * _verticalSpacing + 200;

    // With reverse: true, scroll offset 0 shows the bottom (level 1)
    // To center the target level: scroll to targetY minus half viewport
    final targetOffset = targetY - viewportHeight / 2 + _planetSize / 2;

    final maxScrollExtent = max(0.0, totalHeight - viewportHeight);
    return targetOffset.clamp(0.0, maxScrollExtent);
  }

  void _scrollToLatestLevel() {
    if (!mounted) return;

    if (!_scrollController.hasClients) {
      // If scroll controller is not attached yet, wait for next frame
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _scrollToLatestLevel();
      });
      return;
    }

    // Use the same calculation as _calculateInitialOffset to ensure consistency
    // _calculateInitialOffset() already accounts for reverse scrolling, so use it directly
    final targetOffset = _calculateInitialOffset();
    final maxScrollExtent = _scrollController.position.maxScrollExtent;

    _scrollController.animateTo(
      targetOffset.clamp(0.0, maxScrollExtent),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _loadCoins() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        _coins = prefs.getInt('coins') ?? 0;
      });
    }
  }

  Future<void> _loadCompletedLevels() async {
    final prefs = await SharedPreferences.getInstance();
    // Don't call setState here as it's called inside _initializeGameData flow or we handle it there
    // But since _loadCompletedLevels is async and awaited, we can just update the variable
    // However, if it's called later, we might need setState.
    // Let's keep setState for safety, or just return the set.
    // Since we await it in initialize, setState will trigger a rebuild but _isLoading is true, so no visual change.
    if (mounted) {
      setState(() {
        try {
          final completedList = prefs.getStringList('completedLevels') ?? [];
          _completedLevels = completedList
              .map((s) {
                try {
                  return int.parse(s);
                } catch (e) {
                  debugPrint('Error parsing level number: $s, error: $e');
                  return null;
                }
              })
              .whereType<int>()
              .toSet();

          // Load previous unlocked level from storage to detect new unlocks
          final storedPreviousLevel = prefs.getInt('lastUnlockedLevel');
          final currentUnlocked = _getLatestUnlockedLevel();

          if (storedPreviousLevel != null &&
              currentUnlocked > storedPreviousLevel) {
            // A new level was unlocked - store this for next time
            _previousUnlockedLevel = storedPreviousLevel;
            prefs.setInt('lastUnlockedLevel', currentUnlocked);
          } else {
            // First time or no change - just store current level
            _previousUnlockedLevel = storedPreviousLevel ?? currentUnlocked;
            if (storedPreviousLevel == null) {
              prefs.setInt('lastUnlockedLevel', currentUnlocked);
            }
          }
        } catch (e) {
          debugPrint('Error loading completed levels: $e');
          _completedLevels = {};
        }
      });
    }
  }

  // Daily Level Helper Functions
  int _generateDailySeed() {
    final now = DateTime.now();
    return now.year * 10000 + now.month * 100 + now.day;
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  // Get modifiers that the player has unlocked based on their current level
  List<ChallengeModifier> _getUnlockedModifiers(int playerLevel) {
    // Normalize to effective level within tier (modifiers reset at each grid tier)
    int effectiveLevel;
    if (playerLevel <= 40) {
      effectiveLevel = playerLevel;
    } else if (playerLevel <= 80) {
      effectiveLevel = playerLevel - 40;
    } else {
      effectiveLevel = playerLevel - 80;
    }

    List<ChallengeModifier> unlocked = [];
    if (effectiveLevel >= 11) unlocked.add(ChallengeModifier.moreColors);
    if (effectiveLevel >= 16) unlocked.add(ChallengeModifier.mirrorHorizontal);
    if (effectiveLevel >= 21) unlocked.add(ChallengeModifier.rotate90);
    if (effectiveLevel >= 26) unlocked.add(ChallengeModifier.mirrorVertical);
    if (effectiveLevel >= 31) unlocked.add(ChallengeModifier.rotate180);
    if (effectiveLevel >= 36) unlocked.add(ChallengeModifier.countdown);
    return unlocked;
  }

  // Calculate coin reward based on actual difficulty (grid size, modifiers, color count)
  int _calculateDailyCoinReward(
    int gridSize,
    List<ChallengeModifier> modifiers,
    int colorCount,
  ) {
    // Base reward by grid size
    int base = gridSize == 2 ? 20 : (gridSize == 3 ? 40 : 60);

    // Bonus per active modifier (+12 each)
    int modifierBonus = modifiers.length * 12;

    // Extra bonus for more colors
    int colorBonus = 0;
    if (modifiers.contains(ChallengeModifier.moreColors)) {
      colorBonus = colorCount >= 12 ? 15 : 8;
    }

    return base + modifierBonus + colorBonus;
  }

  DailyLevelConfig _generateDailyLevelConfig(int seed, int playerLevel) {
    final now = DateTime.now();
    final dayOfWeek = now.weekday; // 1 = Monday, 7 = Sunday

    // Get player's unlocked modifiers
    final unlockedModifiers = _getUnlockedModifiers(playerLevel);

    // Define base configurations for each day (theme, grid, time, intended modifiers)
    int gridSize;
    int memorizationTime;
    List<ChallengeModifier> baseModifiers;
    int baseColorCount;
    String theme;

    switch (dayOfWeek) {
      case 1: // Monday - Easy
        gridSize = 2;
        memorizationTime = 10;
        baseModifiers = [];
        baseColorCount = 6;
        theme = 'themeEasy';
        break;
      case 2: // Tuesday - Speed
        gridSize = 3;
        memorizationTime = 6;
        baseModifiers = [ChallengeModifier.countdown];
        baseColorCount = 6;
        theme = 'themeSpeed';
        break;
      case 3: // Wednesday - Complex
        gridSize = 3;
        memorizationTime = 12;
        baseModifiers = [
          ChallengeModifier.moreColors,
          ChallengeModifier.mirrorHorizontal,
        ];
        baseColorCount = 9;
        theme = 'themeComplex';
        break;
      case 4: // Thursday - Rotation
        gridSize = 3;
        memorizationTime = 10;
        baseModifiers = [ChallengeModifier.rotate90];
        baseColorCount = 6;
        theme = 'themeRotation';
        break;
      case 5: // Friday - Warm-up
        gridSize = 4;
        memorizationTime = 15;
        baseModifiers = [];
        baseColorCount = 6;
        theme = 'themeWarmUp';
        break;
      case 6: // Saturday - Ultimate
        gridSize = 4;
        memorizationTime = 12;
        baseModifiers = [
          ChallengeModifier.moreColors,
          ChallengeModifier.mirrorHorizontal,
          ChallengeModifier.rotate90,
        ];
        baseColorCount = 12;
        theme = 'themeUltimate';
        break;
      case 7: // Sunday - Relaxed
        gridSize = 2;
        memorizationTime = 15;
        baseModifiers = [];
        baseColorCount = 6;
        theme = 'themeRelaxed';
        break;
      default:
        gridSize = 3;
        memorizationTime = 10;
        baseModifiers = [];
        baseColorCount = 6;
        theme = 'themeDaily';
    }

    // Cap grid size based on player's progression
    // Levels 1-40: 2x2, Levels 41-80: 3x3, Levels 81+: 4x4
    int maxGridSize;
    if (playerLevel <= 40) {
      maxGridSize = 2;
    } else if (playerLevel <= 80) {
      maxGridSize = 3;
    } else {
      maxGridSize = 4;
    }
    gridSize = min(gridSize, maxGridSize);

    // Filter modifiers to only include unlocked ones
    final activeModifiers = baseModifiers
        .where((m) => unlockedModifiers.contains(m))
        .toList();

    // Adjust color count if moreColors modifier was filtered out
    int colorCount = baseColorCount;
    if (baseModifiers.contains(ChallengeModifier.moreColors) &&
        !activeModifiers.contains(ChallengeModifier.moreColors)) {
      colorCount = 6; // Reset to base color count
    }

    // Calculate coin reward based on actual difficulty
    final coinReward = _calculateDailyCoinReward(
      gridSize,
      activeModifiers,
      colorCount,
    );

    return DailyLevelConfig(
      gridSize: gridSize,
      memorizationTime: memorizationTime,
      modifiers: activeModifiers,
      colorCount: colorCount,
      coinReward: coinReward,
      theme: theme,
    );
  }

  bool _isLevelUnlocked(int level) {
    // TODO: TESTING MODE - Remove this line to restore normal level progression
    // return true; // All levels unlocked for testing

    // Level 1 is always unlocked
    if (level == 1) return true;
    // Level N+1 is unlocked if level N is completed
    return _completedLevels.contains(level - 1);
  }

  //
  int _getLatestUnlockedLevel() {
    // Level 1 is always unlocked
    int latestUnlocked = 1;
    // Find the highest consecutive unlocked level
    for (int level = 1; level <= _maxLevel; level++) {
      if (_isLevelUnlocked(level)) {
        latestUnlocked = level;
      } else {
        break; // Stop at first locked level
      }
    }
    return latestUnlocked;
  }

  Future<void> _initializePurchases() async {
    _purchaseService.onPurchaseSuccess = (coins, productId) async {
      try {
        final prefs = await SharedPreferences.getInstance();
        if (mounted) {
          setState(() {
            _coins += coins;
          });
        }
        final success = await prefs.setInt('coins', _coins);
        if (!success) {
          debugPrint('Warning: Failed to save coins after purchase');
        }

        AnalyticsService.logCoinPurchase(coins, 'purchased');
        AnalyticsService.setTotalCoins(_coins);
      } catch (e) {
        debugPrint('Error saving coins after purchase: $e');
      }

      // Note: Purchase callbacks are now handled by ShoppingCartPage
      // This callback is kept for backward compatibility but doesn't navigate
      // since purchases happen on the ShoppingCartPage
      if (mounted) {
        // Reload coins when purchase completes (in case user returns to this page)
        _loadCoins();
      }
    };

    _purchaseService.onPurchaseError = (error) {
      // Note: Purchase errors are now handled by ShoppingCartPage
      // This callback is kept for backward compatibility
      debugPrint('Purchase error in LevelSelectionPage: $error');
    };

    await _purchaseService.initialize();
    if (mounted) {
      setState(() {
        _purchasesInitialized = true;
      });
    }
  }

  @override
  void dispose() {
    languageNotifier.removeListener(_onLanguageChanged);
    _scrollController.dispose();
    _starAnimationController.dispose();
    _planetAnimationController.dispose();
    super.dispose();
  }

  // Helper method to get planet style based on level (matching PlanetWidget logic)
  Map<String, dynamic> _getPlanetStyleForLevel(int level) {
    final planetType = level % 12; // 12 different planet types
    final styles = [
      // Type 0: Lava Planet - fiery orange/red with glowing core
      {
        'colors': [
          const Color(0xFFFF6B35),
          const Color(0xFFFF0000),
          const Color(0xFF8B0000),
        ],
        'glowColor': const Color(0xFFFF4500),
        'hasGlowingCore': true,
        'coreColor': const Color(0xFFFFD700),
      },
      // Type 1: Ocean Planet - deep blue with wave patterns
      {
        'colors': [
          const Color(0xFF00D4FF),
          const Color(0xFF0099CC),
          const Color(0xFF004466),
        ],
        'glowColor': const Color(0xFF00BFFF),
        'hasWaves': true,
      },
      // Type 2: Toxic Planet - neon green with atmosphere
      {
        'colors': [
          const Color(0xFF39FF14),
          const Color(0xFF00CC00),
          const Color(0xFF004400),
        ],
        'glowColor': const Color(0xFF00FF00),
        'hasAtmosphere': true,
        'atmosphereColor': const Color(0xFF7FFF00),
      },
      // Type 3: Crystal Planet - purple/pink with shimmer
      {
        'colors': [
          const Color(0xFFFF69B4),
          const Color(0xFFDA70D6),
          const Color(0xFF8B008B),
        ],
        'glowColor': const Color(0xFFFF00FF),
        'hasShimmer': true,
      },
      // Type 4: Storm Planet - electric blue with lightning
      {
        'colors': [
          const Color(0xFF00FFFF),
          const Color(0xFF1E90FF),
          const Color(0xFF000080),
        ],
        'glowColor': const Color(0xFF00FFFF),
        'hasStorm': true,
      },
      // Type 5: Desert Planet - golden sand with dust
      {
        'colors': [
          const Color(0xFFFFD700),
          const Color(0xFFDAA520),
          const Color(0xFF8B4513),
        ],
        'glowColor': const Color(0xFFFFA500),
        'hasDust': true,
      },
      // Type 6: Nebula Planet - pink/purple cosmic clouds
      {
        'colors': [
          const Color(0xFFFF1493),
          const Color(0xFF9400D3),
          const Color(0xFF4B0082),
        ],
        'glowColor': const Color(0xFFFF00FF),
        'hasNebula': true,
      },
      // Type 7: Ice Planet - cyan/white with aurora
      {
        'colors': [
          const Color(0xFFE0FFFF),
          const Color(0xFF87CEEB),
          const Color(0xFF4169E1),
        ],
        'glowColor': const Color(0xFF00FFFF),
        'hasAurora': true,
        'auroraColor': const Color(0xFF00FF7F),
      },
      // Type 8: Emerald Planet - rich green jewel tones
      {
        'colors': [
          const Color(0xFF50C878),
          const Color(0xFF228B22),
          const Color(0xFF006400),
        ],
        'glowColor': const Color(0xFF00FF00),
        'hasGlowingCore': true,
        'coreColor': const Color(0xFF7CFC00),
      },
      // Type 9: Sunset Planet - orange/pink gradient
      {
        'colors': [
          const Color(0xFFFF7F50),
          const Color(0xFFFF6347),
          const Color(0xFFDC143C),
        ],
        'glowColor': const Color(0xFFFF4500),
        'hasAtmosphere': true,
        'atmosphereColor': const Color(0xFFFFB6C1),
      },
      // Type 10: Mystic Planet - deep purple with stars
      {
        'colors': [
          const Color(0xFF9370DB),
          const Color(0xFF8A2BE2),
          const Color(0xFF4B0082),
        ],
        'glowColor': const Color(0xFF9400D3),
        'hasStars': true,
      },
      // Type 11: Golden Planet - metallic gold shine
      {
        'colors': [
          const Color(0xFFFFD700),
          const Color(0xFFFFA500),
          const Color(0xFFB8860B),
        ],
        'glowColor': const Color(0xFFFFD700),
        'hasShimmer': true,
        'isMetallic': true,
      },
    ];
    return styles[planetType];
  }

  Future<int?> _showLevelStartDialog(int level) async {
    int purchasedExtraTime = 0;

    // Calculate level information
    final gridSize = getGridSize(level);
    final baseMemorizingTime = _getMemorizationTime(level, anomalyCount: 0);

    // Get planet style for this level
    final planetStyle = _getPlanetStyleForLevel(level);
    final planetColors = planetStyle['colors'] as List<Color>;
    final glowColor = planetStyle['glowColor'] as Color;

    final result = await showDialog<int?>(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.85),
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.black, Colors.grey.shade900, Colors.black],
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: glowColor.withOpacity(0.5), width: 2),
              boxShadow: [
                BoxShadow(
                  color: glowColor.withOpacity(0.3),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                children: [
                  // Background glow effect
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: Alignment.topCenter,
                          radius: 1.5,
                          colors: [
                            glowColor.withOpacity(0.1),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Content
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Planet header
                      Container(
                        padding: const EdgeInsets.only(top: 24, bottom: 16),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Outer glow
                            Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: glowColor.withOpacity(0.4),
                                    blurRadius: 30,
                                    spreadRadius: 10,
                                  ),
                                ],
                              ),
                            ),
                            // Planet widget
                            PlanetWidget(
                              level: level,
                              isUnlocked: true,
                              isCompleted: false,
                              isCurrentLevel: false,
                              size: 80,
                              onTap: null,
                              onInfoTap:
                                  null, // Remove notification button for new anomaly/grid size
                            ),
                          ],
                        ),
                      ),
                      // Level title
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          '${AppLocalizations.translate('level')} $level',
                          style: TextStyle(
                            fontFamily: 'LXGWMarkerGothic',
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                color: glowColor.withOpacity(0.8),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Scrollable content
                      Flexible(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Level information card
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      planetColors[1].withOpacity(0.2),
                                      planetColors[2].withOpacity(0.1),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: glowColor.withOpacity(0.4),
                                    width: 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: glowColor.withOpacity(0.2),
                                      blurRadius: 10,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.grid_view,
                                          color: glowColor,
                                          size: 24,
                                        ),
                                        const SizedBox(width: 12),
                                        Flexible(
                                          child: Text(
                                            '${AppLocalizations.translate('gridSize')}: ${gridSize}x$gridSize',
                                            style: TextStyle(
                                              fontFamily: 'LXGWMarkerGothic',
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.timer,
                                          color: glowColor,
                                          size: 24,
                                        ),
                                        const SizedBox(width: 12),
                                        Flexible(
                                          child: Text(
                                            '${AppLocalizations.translate('baseMemorizingTime')}: ${baseMemorizingTime}s',
                                            style: TextStyle(
                                              fontFamily: 'LXGWMarkerGothic',
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              // Coin balance card
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Colors.amber.withOpacity(0.2),
                                      Colors.orange.withOpacity(0.1),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: Colors.amber.withOpacity(0.5),
                                    width: 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.amber.withOpacity(0.3),
                                      blurRadius: 15,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.account_balance_wallet,
                                      color: Colors.amber,
                                      size: 28,
                                    ),
                                    const SizedBox(width: 12),
                                    Flexible(
                                      child: Text(
                                        '${AppLocalizations.translate('currentCoins')}: $_coins',
                                        style: TextStyle(
                                          fontFamily: 'LXGWMarkerGothic',
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.amber,
                                          shadows: [
                                            Shadow(
                                              color: Colors.amber.withOpacity(
                                                0.5,
                                              ),
                                              blurRadius: 8,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              // Extra time option
                              _buildCoinUseOptionForDialog(
                                icon: Icons.more_time,
                                title:
                                    '+5 ${AppLocalizations.translate('seconds')}',
                                description: AppLocalizations.translate(
                                  'extraTimeDescription',
                                ),
                                cost: 15,
                                coins: _coins,
                                planetColors: planetColors,
                                glowColor: glowColor,
                                onTap: () {
                                  const int cost = 15;
                                  if (_coins < cost) {
                                    return; // Can't afford
                                  }
                                  SoundManager.playSound(
                                    'click-buttons-ui-menu-sounds-effects-button-7-203601.mp3',
                                  );
                                  setState(() {
                                    purchasedExtraTime += 5;
                                    _coins -= cost;
                                  });
                                  setDialogState(() {});
                                  _saveCoins();
                                  AnalyticsService.setTotalCoins(_coins);
                                  AnalyticsService.logCoinUse(
                                    'extra_time_pre_level',
                                    level,
                                    cost,
                                  );
                                  SoundManager.playSound('collect-coin.mp3');
                                },
                              ),
                              if (purchasedExtraTime > 0) ...[
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Colors.green.withOpacity(0.2),
                                        Colors.green.shade700.withOpacity(0.1),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: Colors.green.withOpacity(0.5),
                                      width: 1.5,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.green.withOpacity(0.3),
                                        blurRadius: 15,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.check_circle,
                                        color: Colors.green,
                                        size: 28,
                                      ),
                                      const SizedBox(width: 12),
                                      Flexible(
                                        child: Text(
                                          '${AppLocalizations.translate('extraTimePurchased')}: +${purchasedExtraTime}s',
                                          style: TextStyle(
                                            fontFamily: 'LXGWMarkerGothic',
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.green,
                                            shadows: [
                                              Shadow(
                                                color: Colors.green.withOpacity(
                                                  0.5,
                                                ),
                                                blurRadius: 8,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ),
                      // Buttons
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Close button
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.grey.withOpacity(0.5),
                                    width: 1.5,
                                  ),
                                ),
                                child: TextButton(
                                  onPressed: () {
                                    SoundManager.playSound(
                                      'click-buttons-ui-menu-sounds-effects-button-7-203601.mp3',
                                    );
                                    Navigator.of(context).pop(null);
                                  },
                                  style: TextButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    AppLocalizations.translate('close'),
                                    style: const TextStyle(
                                      fontFamily: 'LXGWMarkerGothic',
                                      fontSize: 16,
                                      color: Colors.white70,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Start button
                            Expanded(
                              flex: 2,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [planetColors[0], planetColors[1]],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: glowColor.withOpacity(0.5),
                                      blurRadius: 15,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: ElevatedButton(
                                  onPressed: () {
                                    SoundManager.playSound(
                                      'click-buttons-ui-menu-sounds-effects-button-7-203601.mp3',
                                    );
                                    Navigator.of(
                                      context,
                                    ).pop(purchasedExtraTime);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.play_arrow,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        AppLocalizations.translate(
                                          'startLevel',
                                        ),
                                        style: const TextStyle(
                                          fontFamily: 'LXGWMarkerGothic',
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    return result;
  }

  int _getMemorizationTime(int level, {int anomalyCount = 0}) {
    int baseTime;
    int anomalyBonus;

    // Tier 1: 2x2 grid (Levels 1-80)
    if (level <= 80) {
      anomalyBonus = 2 * anomalyCount; // +2s per anomaly for 2x2
      if (level <= 10) {
        baseTime = 8;
      } else if (level <= 20) {
        baseTime = 7;
      } else if (level <= 40) {
        baseTime = 6;
      } else if (level <= 60) {
        baseTime = 5;
      } else {
        baseTime = 4;
      }
    }
    // Tier 2: 3x3 grid (Levels 81-160)
    else if (level <= 160) {
      anomalyBonus = 3 * anomalyCount; // +3s per anomaly for 3x3
      int effectiveLevel = level - 80;
      if (effectiveLevel <= 10) {
        baseTime = 14;
      } else if (effectiveLevel <= 30) {
        baseTime = 12;
      } else if (effectiveLevel <= 60) {
        baseTime = 10;
      } else {
        baseTime = 8;
      }
    }
    // Tier 3: 4x4 grid (Levels 161-240)
    else {
      anomalyBonus = 4 * anomalyCount; // +4s per anomaly for 4x4
      int effectiveLevel = level - 160;
      if (effectiveLevel <= 10) {
        baseTime = 20;
      } else if (effectiveLevel <= 40) {
        baseTime = 16;
      } else if (effectiveLevel <= 60) {
        baseTime = 14;
      } else {
        baseTime = 12;
      }
    }

    return baseTime + anomalyBonus;
  }

  Future<void> _saveCoins() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final success = await prefs.setInt('coins', _coins);
      if (!success) {
        debugPrint('Warning: Failed to save coins');
      }
      AnalyticsService.setTotalCoins(_coins);
    } catch (e) {
      debugPrint('Error saving coins: $e');
    }
  }

  Widget _buildCoinUseOptionForDialog({
    required IconData icon,
    required String title,
    required String description,
    required int cost,
    required int coins,
    required VoidCallback onTap,
    bool enabled = true,
    List<Color>? planetColors,
    Color? glowColor,
  }) {
    final bool canAfford = coins >= cost && enabled;
    final bool usePlanetTheme = planetColors != null && glowColor != null;
    final effectiveGlowColor = glowColor ?? Colors.blue;
    final effectivePlanetColors =
        planetColors ??
        [Colors.blue, Colors.blue.shade700, Colors.blue.shade900];

    return InkWell(
      onTap: canAfford ? onTap : null,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          gradient: usePlanetTheme
              ? (canAfford
                    ? LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          effectivePlanetColors[1].withOpacity(0.15),
                          effectivePlanetColors[2].withOpacity(0.1),
                        ],
                      )
                    : LinearGradient(
                        colors: [
                          Colors.grey.shade800.withOpacity(0.3),
                          Colors.grey.shade900.withOpacity(0.2),
                        ],
                      ))
              : null,
          color: usePlanetTheme
              ? null
              : (canAfford ? Colors.blue.shade50 : Colors.grey.shade100),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: usePlanetTheme
                ? (canAfford
                      ? effectiveGlowColor.withOpacity(0.4)
                      : Colors.grey.withOpacity(0.3))
                : (canAfford ? Colors.blue.shade200 : Colors.grey.shade300),
            width: 1.5,
          ),
          boxShadow: usePlanetTheme && canAfford
              ? [
                  BoxShadow(
                    color: effectiveGlowColor.withOpacity(0.2),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: usePlanetTheme
                  ? (canAfford ? effectiveGlowColor : Colors.grey.shade600)
                  : (canAfford ? Colors.blue : Colors.grey),
              size: 28,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: usePlanetTheme
                          ? (canAfford ? Colors.white : Colors.grey.shade400)
                          : (canAfford ? Colors.black87 : Colors.grey),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 12,
                      color: usePlanetTheme
                          ? (canAfford ? Colors.white70 : Colors.grey.shade500)
                          : (canAfford ? Colors.grey.shade700 : Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                gradient: canAfford
                    ? LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Colors.amber, Colors.orange.shade700],
                      )
                    : null,
                color: canAfford ? null : Colors.grey.shade700,
                borderRadius: BorderRadius.circular(12),
                boxShadow: canAfford
                    ? [
                        BoxShadow(
                          color: Colors.amber.withOpacity(0.4),
                          blurRadius: 8,
                          spreadRadius: 1,
                        ),
                      ]
                    : null,
              ),
              child: Text(
                '$cost',
                style: const TextStyle(
                  fontFamily: 'LXGWMarkerGothic',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _startLevel(int level) async {
    SoundManager.playSound(
      'click-buttons-ui-menu-sounds-effects-button-7-203601.mp3',
    );

    // Show level start dialog and get purchased extra time
    final purchasedExtraTime = await _showLevelStartDialog(level);

    // If dialog was closed (null), don't navigate to game page
    if (purchasedExtraTime == null || !mounted) return;

    Navigator.pushReplacement(
      context,
      FadePageRoute(
        page: ColorMemoryGamePage(
          startLevel: level,
          purchasedExtraTime: purchasedExtraTime,
        ),
      ),
    );
  }

  Widget _buildDailyLevelCard() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _startDailyLevel(),
        borderRadius: BorderRadius.circular(_planetSize / 2),
        child: Container(
          width: _planetSize,
          height: _planetSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              center: Alignment.topLeft,
              radius: 1.2,
              colors: [
                const Color(0xFF87CEEB), // Sky blue (oceans)
                const Color(0xFF4169E1), // Royal blue (deep oceans)
                const Color(0xFF228B22), // Forest green (continents)
                const Color(0xFF006400), // Dark green (landmasses)
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(
                  0xFF00BFFF,
                ).withOpacity(0.6), // Blue glow (Earth atmosphere)
                blurRadius: 15,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Stack(
            children: [
              // Earth continents pattern (simplified)
              // Continent shapes (green patches)
              Positioned(
                top: 15,
                left: 20,
                child: Container(
                  width: 18,
                  height: 12,
                  decoration: BoxDecoration(
                    color: const Color(0xFF228B22).withOpacity(0.7),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              Positioned(
                top: 30,
                right: 15,
                child: Container(
                  width: 15,
                  height: 20,
                  decoration: BoxDecoration(
                    color: const Color(0xFF228B22).withOpacity(0.7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              Positioned(
                bottom: 25,
                left: 25,
                child: Container(
                  width: 20,
                  height: 15,
                  decoration: BoxDecoration(
                    color: const Color(0xFF228B22).withOpacity(0.7),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              // White clouds/ice caps
              Positioned(
                top: 5,
                left: 30,
                child: Container(
                  width: 12,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
              Positioned(
                bottom: 8,
                right: 25,
                child: Container(
                  width: 10,
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
              // Content overlay
              Center(
                child: Text(
                  AppLocalizations.translate('dailyChallenge'),
                  style: TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.0,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.7),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<int?> _showDailyLevelStartDialog() async {
    if (_dailyLevelConfig == null) return null;

    int purchasedExtraTime = 0;
    final config = _dailyLevelConfig!;

    // Earth-like colors for daily challenge
    final earthColors = [
      const Color(0xFF87CEEB), // Sky blue
      const Color(0xFF4169E1), // Royal blue
      const Color(0xFF228B22), // Forest green
    ];
    final earthGlowColor = const Color(0xFF00BFFF); // Blue glow

    final result = await showDialog<int?>(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.85),
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.black, Colors.grey.shade900, Colors.black],
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: earthGlowColor.withOpacity(0.5),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: earthGlowColor.withOpacity(0.3),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                children: [
                  // Background glow effect
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: Alignment.topCenter,
                          radius: 1.5,
                          colors: [
                            earthGlowColor.withOpacity(0.1),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Content
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Daily challenge header
                      Container(
                        padding: const EdgeInsets.only(top: 24, bottom: 16),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Outer glow
                            Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: earthGlowColor.withOpacity(0.4),
                                    blurRadius: 30,
                                    spreadRadius: 10,
                                  ),
                                ],
                              ),
                            ),
                            // Earth-like planet widget
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  center: Alignment.topLeft,
                                  radius: 1.2,
                                  colors: earthColors,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: earthGlowColor.withOpacity(0.5),
                                    blurRadius: 15,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: Stack(
                                children: [
                                  // Continent shapes
                                  Positioned(
                                    top: 15,
                                    left: 20,
                                    child: Container(
                                      width: 18,
                                      height: 12,
                                      decoration: BoxDecoration(
                                        color: const Color(
                                          0xFF228B22,
                                        ).withOpacity(0.7),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 30,
                                    right: 15,
                                    child: Container(
                                      width: 15,
                                      height: 20,
                                      decoration: BoxDecoration(
                                        color: const Color(
                                          0xFF228B22,
                                        ).withOpacity(0.7),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 25,
                                    left: 25,
                                    child: Container(
                                      width: 20,
                                      height: 15,
                                      decoration: BoxDecoration(
                                        color: const Color(
                                          0xFF228B22,
                                        ).withOpacity(0.7),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),
                                  // Clouds
                                  Positioned(
                                    top: 5,
                                    left: 30,
                                    child: Container(
                                      width: 12,
                                      height: 8,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.6),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Daily Challenge title
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: ShaderMask(
                          shaderCallback: (bounds) => LinearGradient(
                            colors: [
                              const Color(0xFF87CEEB), // Sky blue
                              const Color(0xFF4169E1), // Royal blue
                              const Color(0xFF228B22), // Forest green
                            ],
                          ).createShader(bounds),
                          child: Text(
                            AppLocalizations.translate('dailyChallenge'),
                            style: TextStyle(
                              fontFamily: 'LXGWMarkerGothic',
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  color: earthGlowColor.withOpacity(0.8),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Theme subtitle
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          '${AppLocalizations.translate('dailyLevelTheme')}: ${AppLocalizations.translate(config.theme)}',
                          style: TextStyle(
                            fontFamily: 'LXGWMarkerGothic',
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Scrollable content
                      Flexible(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Daily challenge information card
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      earthColors[1].withOpacity(0.2),
                                      earthColors[2].withOpacity(0.1),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: earthGlowColor.withOpacity(0.4),
                                    width: 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: earthGlowColor.withOpacity(0.2),
                                      blurRadius: 10,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.grid_view,
                                          color: earthGlowColor,
                                          size: 24,
                                        ),
                                        const SizedBox(width: 12),
                                        Flexible(
                                          child: Text(
                                            '${AppLocalizations.translate('gridSize')}: ${config.gridSize}x${config.gridSize}',
                                            style: const TextStyle(
                                              fontFamily: 'LXGWMarkerGothic',
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.timer,
                                          color: earthGlowColor,
                                          size: 24,
                                        ),
                                        const SizedBox(width: 12),
                                        Flexible(
                                          child: Text(
                                            '${AppLocalizations.translate('baseMemorizingTime')}: ${config.memorizationTime}s',
                                            style: const TextStyle(
                                              fontFamily: 'LXGWMarkerGothic',
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (config.modifiers.isNotEmpty) ...[
                                      const SizedBox(height: 16),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.auto_awesome,
                                            color: earthGlowColor,
                                            size: 24,
                                          ),
                                          const SizedBox(width: 12),
                                          Flexible(
                                            child: Text(
                                              config.modifiers
                                                  .map((m) {
                                                    switch (m) {
                                                      case ChallengeModifier
                                                          .moreColors:
                                                        return AppLocalizations.translate(
                                                          'modifierMoreColors',
                                                        );
                                                      case ChallengeModifier
                                                          .mirrorHorizontal:
                                                        return AppLocalizations.translate(
                                                          'modifierMirrorH',
                                                        );
                                                      case ChallengeModifier
                                                          .mirrorVertical:
                                                        return AppLocalizations.translate(
                                                          'modifierMirrorV',
                                                        );
                                                      case ChallengeModifier
                                                          .rotate90:
                                                        return AppLocalizations.translate(
                                                          'modifierRotate90CW',
                                                        );
                                                      case ChallengeModifier
                                                          .rotate180:
                                                        return AppLocalizations.translate(
                                                          'modifierRotate180CW',
                                                        );
                                                      case ChallengeModifier
                                                          .countdown:
                                                        return AppLocalizations.translate(
                                                          'modifierCountdown',
                                                        );
                                                      default:
                                                        return '';
                                                    }
                                                  })
                                                  .where((s) => s.isNotEmpty)
                                                  .join(' + '),
                                              style: const TextStyle(
                                                fontFamily: 'LXGWMarkerGothic',
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                    const SizedBox(height: 16),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.monetization_on,
                                          color: Colors.amber,
                                          size: 24,
                                        ),
                                        const SizedBox(width: 12),
                                        Flexible(
                                          child: Text(
                                            '${AppLocalizations.translate('dailyReward')}: +${config.coinReward} ${AppLocalizations.translate('coins')}',
                                            style: const TextStyle(
                                              fontFamily: 'LXGWMarkerGothic',
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.amber,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              // Coin balance card
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Colors.amber.withOpacity(0.2),
                                      Colors.orange.withOpacity(0.1),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: Colors.amber.withOpacity(0.5),
                                    width: 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.amber.withOpacity(0.3),
                                      blurRadius: 15,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.account_balance_wallet,
                                      color: Colors.amber,
                                      size: 28,
                                    ),
                                    const SizedBox(width: 12),
                                    Flexible(
                                      child: Text(
                                        '${AppLocalizations.translate('currentCoins')}: $_coins',
                                        style: TextStyle(
                                          fontFamily: 'LXGWMarkerGothic',
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.amber,
                                          shadows: [
                                            Shadow(
                                              color: Colors.amber.withOpacity(
                                                0.5,
                                              ),
                                              blurRadius: 8,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              // Extra time option
                              _buildCoinUseOptionForDialog(
                                icon: Icons.more_time,
                                title:
                                    '+5 ${AppLocalizations.translate('seconds')}',
                                description: AppLocalizations.translate(
                                  'extraTimeDescription',
                                ),
                                cost: 15,
                                coins: _coins,
                                planetColors: earthColors,
                                glowColor: earthGlowColor,
                                onTap: () {
                                  const int cost = 15;
                                  if (_coins < cost) {
                                    return;
                                  }
                                  SoundManager.playSound(
                                    'click-buttons-ui-menu-sounds-effects-button-7-203601.mp3',
                                  );
                                  setState(() {
                                    purchasedExtraTime += 5;
                                    _coins -= cost;
                                  });
                                  setDialogState(() {});
                                  _saveCoins();
                                  AnalyticsService.setTotalCoins(_coins);
                                  AnalyticsService.logCoinUse(
                                    'extra_time_pre_daily',
                                    0,
                                    cost,
                                  );
                                  SoundManager.playSound('collect-coin.mp3');
                                },
                              ),
                              if (purchasedExtraTime > 0) ...[
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Colors.green.withOpacity(0.2),
                                        Colors.green.shade700.withOpacity(0.1),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: Colors.green.withOpacity(0.5),
                                      width: 1.5,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.green.withOpacity(0.3),
                                        blurRadius: 15,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.check_circle,
                                        color: Colors.green,
                                        size: 28,
                                      ),
                                      const SizedBox(width: 12),
                                      Flexible(
                                        child: Text(
                                          '${AppLocalizations.translate('extraTimePurchased')}: +${purchasedExtraTime}s',
                                          style: TextStyle(
                                            fontFamily: 'LXGWMarkerGothic',
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.green,
                                            shadows: [
                                              Shadow(
                                                color: Colors.green.withOpacity(
                                                  0.5,
                                                ),
                                                blurRadius: 8,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ),
                      // Buttons
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Close button
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.grey.withOpacity(0.5),
                                    width: 1.5,
                                  ),
                                ),
                                child: TextButton(
                                  onPressed: () {
                                    SoundManager.playSound(
                                      'click-buttons-ui-menu-sounds-effects-button-7-203601.mp3',
                                    );
                                    Navigator.of(context).pop(null);
                                  },
                                  style: TextButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    AppLocalizations.translate('close'),
                                    style: const TextStyle(
                                      fontFamily: 'LXGWMarkerGothic',
                                      fontSize: 16,
                                      color: Colors.white70,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Start button
                            Expanded(
                              flex: 2,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: _hasPlayedDailyLevelToday
                                      ? null
                                      : LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            earthColors[0],
                                            earthColors[1],
                                          ],
                                        ),
                                  color: _hasPlayedDailyLevelToday
                                      ? Colors.grey.shade700
                                      : null,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: _hasPlayedDailyLevelToday
                                      ? null
                                      : [
                                          BoxShadow(
                                            color: earthGlowColor.withOpacity(
                                              0.5,
                                            ),
                                            blurRadius: 15,
                                            spreadRadius: 2,
                                          ),
                                        ],
                                ),
                                child: ElevatedButton(
                                  onPressed: _hasPlayedDailyLevelToday
                                      ? null
                                      : () {
                                          SoundManager.playSound(
                                            'click-buttons-ui-menu-sounds-effects-button-7-203601.mp3',
                                          );
                                          Navigator.of(
                                            context,
                                          ).pop(purchasedExtraTime);
                                        },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        _hasPlayedDailyLevelToday
                                            ? Icons.check_circle
                                            : Icons.play_arrow,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        _hasPlayedDailyLevelToday
                                            ? AppLocalizations.translate(
                                                'finished',
                                              )
                                            : AppLocalizations.translate(
                                                'startLevel',
                                              ),
                                        style: const TextStyle(
                                          fontFamily: 'LXGWMarkerGothic',
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    return result;
  }

  Future<void> _startDailyLevel() async {
    if (_dailyLevelConfig == null) {
      debugPrint('Daily level config is null, cannot start.');
      return;
    }

    debugPrint('Showing daily level dialog...');
    SoundManager.playSound(
      'click-buttons-ui-menu-sounds-effects-button-7-203601.mp3',
    );

    // Show daily level start dialog and get purchased extra time
    final purchasedExtraTime = await _showDailyLevelStartDialog();

    // If dialog was closed (null), don't navigate to game page
    if (purchasedExtraTime == null || !mounted) return;

    final completed = await Navigator.push(
      context,
      FadePageRoute(
        page: ColorMemoryGamePage(
          startLevel: 0,
          purchasedExtraTime: purchasedExtraTime,
          isDailyLevel: true,
          dailySeed: _dailyLevelSeed,
          dailyConfig: _dailyLevelConfig,
        ),
      ),
    );

    if (completed == true && mounted) {
      // Mark as completed
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        'lastDailyLevelDate',
        DateTime.now().toIso8601String(),
      );

      setState(() {
        _hasPlayedDailyLevelToday = true;
      });

      // Reload coins in case reward was given
      await _loadCoins();
    }
  }

  // Calculate position for a level - alternating right, left, right, left...
  Offset _calculatePlanetPosition(
    int level,
    double centerX,
    double screenWidth,
  ) {
    // Calculate the center of right half and left half
    final quarterWidth = screenWidth / 4;

    // Odd levels (1, 3, 5...) on right side, even levels (2, 4, 6...) on left side
    final isRightSide = level % 2 == 1;
    final x = isRightSide ? centerX + quarterWidth : centerX - quarterWidth;
    final y = (level - 1) * _verticalSpacing + 100; // 100 is bottom padding
    return Offset(x, y);
  }

  void _showSettingsDialog() {
    Navigator.push(
      context,
      FadePageRoute(
        page: SettingsPage(
          onLanguageChanged: () {
            setState(
              () {},
            ); // Language is already set before this callback is called
          },
          onShowTutorial: () => showTutorialDialog(context),
        ),
      ),
    );
  }

  void _showShop() {
    Navigator.push(
      context,
      FadePageRoute(
        page: ShoppingCartPage(
          coins: _coins,
          purchaseService: _purchaseService,
          purchasesInitialized: _purchasesInitialized,
          onCoinsUpdated: (newCoins) {
            setState(() {
              _coins = newCoins;
            });
          },
        ),
      ),
    ).then((_) {
      // Reload coins when returning from shop page
      _loadCoins();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Colors.purple)),
      );
    }

    final screenWidth = MediaQuery.of(context).size.width;
    final centerX = screenWidth / 2;
    final totalHeight = _maxLevel * _verticalSpacing + 200;
    final currentLevel = _getLatestUnlockedLevel();

    // Pre-calculate all planet positions for the path painter
    final planetPositions = List.generate(
      _maxLevel,
      (index) => _calculatePlanetPosition(index + 1, centerX, screenWidth),
    );

    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          AppLocalizations.translate('level'),
          style: const TextStyle(
            fontFamily: 'LXGWMarkerGothic',
            color: Colors.white,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                blurRadius: 10.0,
                color: Colors.black45,
                offset: Offset(2, 2),
              ),
            ],
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: _showShop,
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: _showSettingsDialog,
          ),
        ],
        iconTheme: const IconThemeData(
          color: Colors.white,
          shadows: [
            Shadow(blurRadius: 10.0, color: Colors.black, offset: Offset(2, 2)),
          ],
        ),
      ),
      body: Stack(
        children: [
          // Lottie animation background
          Positioned.fill(
            child: Lottie.asset(
              'assets/animations/Background_shooting_star.json',
              fit: BoxFit.cover,
              repeat: true,
              errorBuilder: (context, error, stackTrace) {
                debugPrint('Lottie error: $error');
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.purple.shade900,
                        Colors.purple.shade700,
                        Colors.deepPurple.shade900,
                        Colors.black,
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Spiral layout with planets
          SafeArea(
            child: SingleChildScrollView(
              controller: _scrollController,
              reverse: true, // Scroll from bottom (level 1) to top (level 120)
              child: SizedBox(
                width: screenWidth,
                height: totalHeight,
                child: Stack(
                  children: [
                    // Path connecting planets
                    Positioned.fill(
                      child: AnimatedBuilder(
                        animation: _starAnimation,
                        builder: (context, child) {
                          return CustomPaint(
                            painter: _SpiralPathPainter(
                              planetPositions: planetPositions,
                              currentLevel: currentLevel,
                              completedLevels: _completedLevels,
                              unlockingLevel: _unlockingLevel,
                              starAnimationProgress: _starAnimation.value,
                            ),
                          );
                        },
                      ),
                    ),
                    // Planet widgets
                    ...List.generate(_maxLevel, (index) {
                      final level = index + 1;
                      final position = planetPositions[index];
                      final isUnlocked = _isLevelUnlocked(level);
                      final isCompleted = _completedLevels.contains(level);
                      final isCurrentLevel = level == currentLevel;

                      final bool isUnlocking = _unlockingLevel == level;

                      return Positioned(
                        left: position.dx - (_planetSize + 40) / 2,
                        bottom: position.dy - (_planetSize + 40) / 2,
                        child: AnimatedBuilder(
                          animation: _planetAnimation,
                          builder: (context, child) {
                            return PlanetWidget(
                              level: level,
                              isUnlocked: isUnlocked,
                              isCompleted: isCompleted,
                              isCurrentLevel: isCurrentLevel,
                              size: _planetSize,
                              onTap: () => _startLevel(level),
                              onInfoTap: isMilestoneLevel(level)
                                  ? () => _showAnomalyInfoDialog(level)
                                  : null,
                              isUnlocking: isUnlocking,
                              unlockAnimationProgress: isUnlocking
                                  ? _planetAnimation.value
                                  : 0.0,
                            );
                          },
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
          // Daily Level Button (top-left, same size as planets) - placed after planets to be on top
          if (_dailyLevelConfig != null)
            Positioned(top: 100, left: 16, child: _buildDailyLevelCard()),
        ],
      ),
    );
  }
}

// Color Memory Game Page
class ColorMemoryGamePage extends StatefulWidget {
  final int startLevel;
  final int purchasedExtraTime;
  final bool isDailyLevel;
  final int? dailySeed;
  final DailyLevelConfig? dailyConfig;

  const ColorMemoryGamePage({
    super.key,
    this.startLevel = 1,
    this.purchasedExtraTime = 0,
    this.isDailyLevel = false,
    this.dailySeed,
    this.dailyConfig,
  }) : assert(
         !isDailyLevel || (dailySeed != null && dailyConfig != null),
         'Daily level requires seed and config',
       );

  @override
  State<ColorMemoryGamePage> createState() => _ColorMemoryGamePageState();
}

class ColorSection {
  final Color originalColor;
  Color currentColor;
  final int index;

  ColorSection({
    required this.originalColor,
    required this.currentColor,
    required this.index,
  });
}

enum GamePhase { memorizing, coloring, finished }

// Challenge modifiers for varied gameplay
enum ChallengeModifier {
  none,
  moreColors,
  mirrorHorizontal,
  mirrorVertical,
  rotate90,
  rotate180,
  countdown,
}

// Daily Level Configuration
class DailyLevelConfig {
  final int gridSize;
  final int memorizationTime;
  final List<ChallengeModifier> modifiers;
  final int colorCount;
  final int coinReward;
  final String theme;

  DailyLevelConfig({
    required this.gridSize,
    required this.memorizationTime,
    required this.modifiers,
    required this.colorCount,
    required this.coinReward,
    required this.theme,
  });
}

class _CountdownDialog extends StatefulWidget {
  final int initialCount;
  final VoidCallback onComplete;

  const _CountdownDialog({
    required this.initialCount,
    required this.onComplete,
  });

  @override
  State<_CountdownDialog> createState() => _CountdownDialogState();
}

class _CountdownDialogState extends State<_CountdownDialog> {
  late int _count;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _count = widget.initialCount;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_count > 1) {
        setState(() {
          _count--;
        });
      } else {
        timer.cancel();
        widget.onComplete();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Material(
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(24),
          margin: const EdgeInsets.only(bottom: 40, left: 40, right: 40),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppLocalizations.translate('patternRevealed'),
                style: const TextStyle(
                  fontFamily: 'LXGWMarkerGothic',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                '$_count',
                style: const TextStyle(
                  fontFamily: 'LXGWMarkerGothic',
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ColorMemoryGamePageState extends State<ColorMemoryGamePage>
    with TickerProviderStateMixin {
  int _currentLevel = 1;
  int _memorizingTime = 5;
  int _purchasedExtraTime = 0; // Extra time purchased in level start dialog
  Timer? _phaseTimer;
  Timer? _backgroundTimer;
  GamePhase _gamePhase = GamePhase.memorizing;
  List<ColorSection> _sections = [];
  List<ColorSection>? _savedSections; // Save the pattern for retry
  RewardedAd? _rewardedAd;
  bool _isLoadingRewardedAd = false;
  Timer? _adLoadTimeoutTimer;
  int _hintsRemaining = 0;
  int _maxHints = 0;
  int _coins = 0;
  Set<int> _completedLevels = {};
  final PurchaseService _purchaseService = PurchaseService();
  bool _purchasesInitialized = false;
  // Overall accuracy tracking
  int _totalGameplayAttempts = 0;
  int _totalCorrectGuesses = 0;
  // Store last result for re-showing dialog after ad
  bool _lastCoinsEarned = false;
  int _lastCoinReward = 0;
  final bool _isShowingDoubleCoinsAd = false;
  bool _doubleCoinsRewardEarned = false;
  // Track if ad was dismissed early

  // Coin use features
  bool _isPatternRevealed = false;
  Timer? _patternRevealTimer;

  // Challenge modifier system (supports multiple modifiers)
  List<ChallengeModifier> _activeModifiers = [];

  // Countdown modifier timer for coloring phase
  int _countdownTimeLeft = 0;
  int _countdownTimeLimit = 0;
  Timer? _countdownTimer;

  // Timer pause state for memorizing phase
  bool _isTimerPaused = false;

  // More Colors modifier - determines color count for the level
  int _moreColorsCount =
      6; // Base: 6 colors, with modifier: 9 (70%) or 12 (30%)

  // Rotation direction - 50% clockwise, 50% anticlockwise
  bool _isRotationClockwise = true;

  // Streak and combo system
  int _perfectStreak = 0;

  // New power-up states
  final Set<int> _lockedSquares = {}; // Squares locked as correct

  // Background animation
  late AnimationController _animationController;
  Animation<Color?>? _bgColor1;
  Animation<Color?>? _bgColor2;
  int _colorIndex = 0;

  // Animation controllers for dynamic gameplay
  late AnimationController _phaseTransitionController;
  late AnimationController _gridFadeController;
  late AnimationController _answerRevealController;
  late AnimationController _colorPaletteController;
  late AnimationController _patternRevealController;

  // Animation values
  Animation<double>? _phaseTransitionOpacity;
  Animation<double>? _phaseTransitionScale;
  Animation<double>? _gridFadeAnimation;
  Animation<double>? _colorPaletteScale;
  Animation<double>? _patternRevealOpacity;

  // Track animations for individual cells
  final Map<int, AnimationController> _cellScaleControllers = {};
  final Map<int, AnimationController> _cellPaintControllers = {};

  // Answer checking state
  bool _isRevealingAnswer = false;
  bool _isCheckingAnswer = false; // Guard against race conditions
  final Map<int, bool> _cellCorrectness = {};
  final List<List<Color>> _backgroundColorSets = [
    [Colors.grey.shade200, Colors.grey.shade400],
    [Colors.purple.shade100, Colors.blue.shade100],
    [Colors.pink.shade100, Colors.orange.shade100],
    [Colors.cyan.shade100, Colors.teal.shade100],
    [Colors.yellow.shade100, Colors.lime.shade100],
  ];

  // Grid size override for daily levels
  int? _overrideGridSize;

  // Level system: more sections as level increases
  // 2x2: 1-40, 3x3: 41-80, 4x4: 81-120
  int get _gridSize {
    if (_overrideGridSize != null) {
      return _overrideGridSize!;
    }
    return _currentLevel <= 40
        ? 2
        : _currentLevel <= 80
        ? 3
        : 4;
  }

  int get _maxLevel => 120;

  // Memorization time based on level, grid size, and active anomalies
  int _getMemorizationTime(int level, {int anomalyCount = 0}) {
    int baseTime;
    int anomalyBonus;

    // Tier 1: 2x2 grid (Levels 1-40)
    if (level <= 40) {
      anomalyBonus = 2 * anomalyCount; // +2s per anomaly for 2x2
      if (level <= 10) {
        baseTime = 8;
      } else if (level <= 20) {
        baseTime = 7;
      } else if (level <= 30) {
        baseTime = 6;
      } else {
        baseTime = 5;
      }
    }
    // Tier 2: 3x3 grid (Levels 41-80)
    else if (level <= 80) {
      anomalyBonus = 3 * anomalyCount; // +3s per anomaly for 3x3
      int effectiveLevel = level - 40;
      if (effectiveLevel <= 10) {
        baseTime = 14;
      } else if (effectiveLevel <= 30) {
        baseTime = 12;
      } else {
        baseTime = 10;
      }
    }
    // Tier 3: 4x4 grid (Levels 81-120)
    else {
      anomalyBonus = 4 * anomalyCount; // +4s per anomaly for 4x4
      int effectiveLevel = level - 80;
      if (effectiveLevel <= 10) {
        baseTime = 20;
      } else if (effectiveLevel <= 30) {
        baseTime = 16;
      } else {
        baseTime = 14;
      }
    }

    return baseTime + anomalyBonus;
  }

  // Calculate coin reward based on level
  // Levels 1-20: 5 coins each
  // Then increase by 5 coins every 20 levels
  int _getCoinReward(int level) {
    if (level <= 20) {
      return 5;
    }
    // For level >= 21: 5 + 5 * (number of 20-level blocks after level 20)
    // Level 21-40: 5 + 5*1 = 10
    // Level 41-60: 5 + 5*2 = 15
    // Level 61-80: 5 + 5*3 = 20
    // etc.
    int blocksAfter20 = ((level - 21) ~/ 20) + 1;
    return 5 + (5 * blocksAfter20);
  }

  // Color palette - all available colors
  final List<Color> _allColors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.yellow,
    Colors.orange,
    Colors.purple,
    Colors.pink,
    Colors.teal,
    Colors.cyan,
    Colors.lime,
    Colors.indigo,
    Colors.amber,
  ];

  // Get available colors based on moreColors modifier
  // Base: 6 colors, with moreColors modifier: 9 (70%) or 12 (30%)
  List<Color> get _availableColors {
    return _allColors.sublist(0, _moreColorsCount);
  }

  Color? _selectedPaintColor;

  @override
  void initState() {
    super.initState();
    _currentLevel = widget.startLevel;
    _purchasedExtraTime = widget.purchasedExtraTime;
    // _memorizingTime will be set in _initializeGame() after modifiers are selected
    _maxHints = (_gridSize * _gridSize) ~/ 2;
    _hintsRemaining = _maxHints;
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Initialize animation controllers for dynamic gameplay
    _phaseTransitionController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _gridFadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _answerRevealController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _colorPaletteController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _patternRevealController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    // Setup phase transition animations
    _phaseTransitionOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _phaseTransitionController,
        curve: Curves.easeInOut,
      ),
    );
    _phaseTransitionScale = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(
        parent: _phaseTransitionController,
        curve: Curves.easeInOut,
      ),
    );

    // Setup grid fade animation
    _gridFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _gridFadeController, curve: Curves.easeIn),
    );

    // Setup color palette animation
    _colorPaletteScale = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(
        parent: _colorPaletteController,
        curve: Curves.elasticOut,
      ),
    );

    // Setup pattern reveal animation
    _patternRevealOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _patternRevealController,
        curve: Curves.easeInOut,
      ),
    );

    _updateBackgroundColors();
    _startBackgroundTimer();
    _loadRewardedAd();
    _loadCoinsAndProgressThenInitialize();
    _initializePurchases();

    // Start grid fade-in animation
    _gridFadeController.forward();
  }

  Future<void> _loadCoins() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _coins = prefs.getInt('coins') ?? 0;
    });
  }

  Future<void> _loadCoinsAndProgressThenInitialize() async {
    await _loadCoinsAndProgress();
    _initializeGame();
  }

  Future<void> _loadCoinsAndProgress() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      try {
        _coins = prefs.getInt('coins') ?? 0;
        final completedList = prefs.getStringList('completedLevels') ?? [];
        _completedLevels = completedList
            .map((s) {
              try {
                return int.parse(s);
              } catch (e) {
                debugPrint('Error parsing level number: $s, error: $e');
                return null;
              }
            })
            .whereType<int>()
            .toSet();
        // Load overall accuracy tracking
        _totalGameplayAttempts = prefs.getInt('totalGameplayAttempts') ?? 0;
        _totalCorrectGuesses = prefs.getInt('totalCorrectGuesses') ?? 0;
        // Load perfect streak
        _perfectStreak = prefs.getInt('perfectStreak') ?? 0;
      } catch (e) {
        debugPrint('Error loading coins and progress: $e');
        _coins = 0;
        _completedLevels = {};
        _totalGameplayAttempts = 0;
        _totalCorrectGuesses = 0;
        _perfectStreak = 0;
      }
    });
  }

  Future<void> _saveCoins() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final success = await prefs.setInt('coins', _coins);
      if (!success) {
        debugPrint('Warning: Failed to save coins');
      }
    } catch (e) {
      debugPrint('Error saving coins: $e');
    }
  }

  Future<void> _saveCompletedLevel(int level) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _completedLevels.add(level);
      final success = await prefs.setStringList(
        'completedLevels',
        _completedLevels.map((l) => l.toString()).toList(),
      );
      if (!success) {
        debugPrint('Warning: Failed to save completed level $level');
      }
    } catch (e) {
      debugPrint('Error saving completed level: $e');
    }
  }

  Future<void> _initializePurchases() async {
    _purchaseService.onPurchaseSuccess = (coins, productId) async {
      try {
        final prefs = await SharedPreferences.getInstance();
        setState(() {
          _coins += coins;
        });
        final success = await prefs.setInt('coins', _coins);
        if (!success) {
          debugPrint('Warning: Failed to save coins after purchase');
        }

        AnalyticsService.logCoinPurchase(coins, 'purchased');
        AnalyticsService.setTotalCoins(_coins);
      } catch (e) {
        debugPrint('Error saving coins after purchase: $e');
      }

      // Note: Purchase callbacks are now handled by ShoppingCartPage
      // This callback is kept for backward compatibility but doesn't navigate
      // since purchases happen on the ShoppingCartPage
      if (mounted) {
        // Reload coins when purchase completes (in case user returns to this page)
        _loadCoins();
      }
    };

    _purchaseService.onPurchaseError = (error) {
      // Note: Purchase errors are now handled by ShoppingCartPage
      // This callback is kept for backward compatibility
      debugPrint('Purchase error in ColorMemoryGamePage: $error');
    };

    await _purchaseService.initialize();
    setState(() {
      _purchasesInitialized = true;
    });
  }

  void _startBackgroundTimer() {
    _backgroundTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (mounted) {
        setState(() {
          if (_gamePhase == GamePhase.memorizing) {
            _colorIndex = 0; // Keep grayscale during memorization
          } else {
            _colorIndex = (_colorIndex + 1) % _backgroundColorSets.length;
          }
        });
        _updateBackgroundColors();
      }
    });
  }

  void _updateBackgroundColors() {
    final colors = _backgroundColorSets[_colorIndex];
    _bgColor1 = ColorTween(
      begin: _bgColor1?.value ?? colors[0],
      end: colors[0],
    ).animate(_animationController);
    _bgColor2 = ColorTween(
      begin: _bgColor2?.value ?? colors[1],
      end: colors[1],
    ).animate(_animationController);
    _animationController.forward(from: 0);
  }

  // Select challenge modifiers based on level progression
  // Anomalies reset at each grid tier change (41, 81) and reintroduce every 5 levels
  // Tier 1 (2x2): 1-10 no modifiers, 11-40 progressive modifiers (every 5 levels)
  // Tier 2 (3x3): 41-45 no modifiers, 46-80 progressive modifiers (every 5 levels)
  // Tier 3 (4x4): 81-85 no modifiers, 86-120 progressive modifiers (every 5 levels)
  // Probabilities scale within each 5-level block and reset at new anomaly milestones:
  // - Block start (11, 16, 21, 26, 31, 36...): 35% none, 55% single, 8% double, 2% triple
  // - Block end (15, 20, 25, 30, 35, 40...):   5% none, 45% single, 30% double, 20% triple
  List<ChallengeModifier> _selectChallengeModifiers() {
    // Calculate the "effective level" within current tier for modifier availability
    int effectiveLevel;
    if (_currentLevel <= 40) {
      effectiveLevel = _currentLevel; // Tier 1: levels 1-40
    } else if (_currentLevel <= 80) {
      effectiveLevel = _currentLevel - 40; // Tier 2: 41->1, 51->11, etc.
    } else {
      effectiveLevel = _currentLevel - 80; // Tier 3: 81->1, 91->11, etc.
    }

    // No modifiers in first 10 levels of 2x2 tier, first 10 effective levels of 3x3/4x4 tiers
    if (effectiveLevel < 11 && _currentLevel <= 40) {
      return [];
    }
    if (effectiveLevel < 11 && _currentLevel > 40) {
      return [];
    }

    final random = Random();

    // Calculate progress within each 5-level block (resets at 11, 16, 21, 26, 31, 36)
    // blockStart: 11, 16, 21, 26, 31, 36
    final blockStart = ((effectiveLevel - 11) ~/ 5) * 5 + 11;
    final progress =
        (effectiveLevel - blockStart) / 4.0; // 0.0 to 1.0 within 5-level block

    // Interpolate probabilities based on progress within each 5-level block
    // Start (11, 16, 21, 26, 31, 36...): 35% none, 55% single, 8% double, 2% triple
    // End (15, 20, 25, 30, 35, 40...):   5% none, 45% single, 30% double, 20% triple
    final probNone = 0.35 - (0.30 * progress); // 35% -> 5%
    final probSingle = 0.55 - (0.10 * progress); // 55% -> 45%
    final probDouble = 0.08 + (0.22 * progress); // 8% -> 30%
    // probTriple = remaining (2% -> 20%)

    final roll = random.nextDouble();
    int modifierCount;
    if (roll < probNone) {
      modifierCount = 0;
    } else if (roll < probNone + probSingle) {
      modifierCount = 1;
    } else if (roll < probNone + probSingle + probDouble) {
      modifierCount = 2;
    } else {
      modifierCount = 3;
    }

    if (modifierCount == 0) return [];

    // Build available modifiers based on effective level (one new modifier every 5 levels)
    List<ChallengeModifier> availableModifiers = [];

    // All tiers use same thresholds: modifiers at 11, 16, 21, 26, 31, 36
    // Level 11+ (effective): More Colors (9 colors: 70%, 12 colors: 30%)
    if (effectiveLevel >= 11) {
      availableModifiers.add(ChallengeModifier.moreColors);
    }
    // Level 16+ (effective): Mirror Horizontal
    if (effectiveLevel >= 16) {
      availableModifiers.add(ChallengeModifier.mirrorHorizontal);
    }
    // Level 21+ (effective): Rotate 90°
    if (effectiveLevel >= 21) {
      availableModifiers.add(ChallengeModifier.rotate90);
    }
    // Level 26+ (effective): Mirror Vertical
    if (effectiveLevel >= 26) {
      availableModifiers.add(ChallengeModifier.mirrorVertical);
    }
    // Level 31+ (effective): Rotate 180°
    if (effectiveLevel >= 31) {
      availableModifiers.add(ChallengeModifier.rotate180);
    }
    // Level 36+ (effective): Countdown (time limit in coloring phase)
    if (effectiveLevel >= 36) {
      availableModifiers.add(ChallengeModifier.countdown);
    }

    // Can't have more modifiers than available
    modifierCount = min(modifierCount, availableModifiers.length);

    // Select modifiers with weighted probability (newer anomalies appear more often)
    // Weight increases with index: 1st=1, 2nd=2, 3rd=3, etc.
    // Newest anomaly has highest weight
    List<ChallengeModifier> selectedModifiers = [];
    List<ChallengeModifier> remainingModifiers = List.from(availableModifiers);

    for (int i = 0; i < modifierCount; i++) {
      if (remainingModifiers.isEmpty) break;

      // Calculate weights: newer modifiers (higher index) have higher weight
      List<int> weights = [];
      for (int j = 0; j < remainingModifiers.length; j++) {
        // Find original index in availableModifiers to determine weight
        int originalIndex = availableModifiers.indexOf(remainingModifiers[j]);
        weights.add(originalIndex + 1); // Weight: 1, 2, 3, 4, 5, 6, 7
      }

      // Calculate total weight
      int totalWeight = weights.reduce((a, b) => a + b);

      // Random weighted selection
      int roll = random.nextInt(totalWeight);
      int cumulative = 0;
      int selectedIndex = 0;

      for (int j = 0; j < weights.length; j++) {
        cumulative += weights[j];
        if (roll < cumulative) {
          selectedIndex = j;
          break;
        }
      }

      selectedModifiers.add(remainingModifiers[selectedIndex]);
      remainingModifiers.removeAt(selectedIndex);
    }

    return selectedModifiers;
  }

  // Apply all active modifiers to transform the pattern for coloring phase
  void _applyModifierForColoring() {
    if (_activeModifiers.isEmpty) return;

    final gridSize = _gridSize;

    // Apply each modifier in sequence
    for (final modifier in _activeModifiers) {
      _applySingleModifier(modifier, gridSize);
    }
  }

  void _applySingleModifier(ChallengeModifier modifier, int gridSize) {
    switch (modifier) {
      case ChallengeModifier.moreColors:
        // More colors doesn't transform pattern - just affects color palette
        break;
      case ChallengeModifier.mirrorHorizontal:
        // Flip horizontally (swap left-right)
        for (int row = 0; row < gridSize; row++) {
          for (int col = 0; col < gridSize ~/ 2; col++) {
            int leftIdx = row * gridSize + col;
            int rightIdx = row * gridSize + (gridSize - 1 - col);
            _swapOriginalColors(leftIdx, rightIdx);
          }
        }
        break;
      case ChallengeModifier.mirrorVertical:
        // Flip vertically (swap top-bottom)
        for (int row = 0; row < gridSize ~/ 2; row++) {
          for (int col = 0; col < gridSize; col++) {
            int topIdx = row * gridSize + col;
            int bottomIdx = (gridSize - 1 - row) * gridSize + col;
            _swapOriginalColors(topIdx, bottomIdx);
          }
        }
        break;
      case ChallengeModifier.rotate90:
        // Clockwise 90° = 1 rotation, Anticlockwise 90° = 3 rotations
        _rotatePattern(_isRotationClockwise ? 1 : 3);
        break;
      case ChallengeModifier.rotate180:
        // 180° is the same in both directions
        _rotatePattern(2);
        break;
      case ChallengeModifier.countdown:
        // Countdown doesn't transform pattern - timer starts in coloring phase
        break;
      default:
        break;
    }
  }

  void _swapOriginalColors(int idx1, int idx2) {
    final temp = _sections[idx1].originalColor;
    _sections[idx1] = ColorSection(
      originalColor: _sections[idx2].originalColor,
      currentColor: _sections[idx1].currentColor,
      index: idx1,
    );
    _sections[idx2] = ColorSection(
      originalColor: temp,
      currentColor: _sections[idx2].currentColor,
      index: idx2,
    );
  }

  void _rotatePattern(int times) {
    final gridSize = _gridSize;
    for (int t = 0; t < times; t++) {
      List<Color> newColors = List.filled(_sections.length, Colors.grey);
      for (int row = 0; row < gridSize; row++) {
        for (int col = 0; col < gridSize; col++) {
          int oldIdx = row * gridSize + col;
          int newRow = col;
          int newCol = gridSize - 1 - row;
          int newIdx = newRow * gridSize + newCol;
          newColors[newIdx] = _sections[oldIdx].originalColor;
        }
      }
      for (int i = 0; i < _sections.length; i++) {
        _sections[i] = ColorSection(
          originalColor: newColors[i],
          currentColor: _sections[i].currentColor,
          index: i,
        );
      }
    }
  }

  String _getModifierDisplayName() {
    if (_activeModifiers.isEmpty) return '';

    return _activeModifiers
        .map((modifier) {
          switch (modifier) {
            case ChallengeModifier.moreColors:
              return AppLocalizations.translate('modifierMoreColors');
            case ChallengeModifier.mirrorHorizontal:
              return AppLocalizations.translate('modifierMirrorH');
            case ChallengeModifier.mirrorVertical:
              return AppLocalizations.translate('modifierMirrorV');
            case ChallengeModifier.rotate90:
              return AppLocalizations.translate(
                _isRotationClockwise
                    ? 'modifierRotate90CW'
                    : 'modifierRotate90CCW',
              );
            case ChallengeModifier.rotate180:
              return AppLocalizations.translate(
                _isRotationClockwise
                    ? 'modifierRotate180CW'
                    : 'modifierRotate180CCW',
              );
            case ChallengeModifier.countdown:
              return AppLocalizations.translate('modifierCountdown');
            default:
              return '';
          }
        })
        .where((s) => s.isNotEmpty)
        .join(' + ');
  }

  // Get countdown time limit based on grid size
  int _getCountdownTimeLimit() {
    switch (_gridSize) {
      case 2:
        return 8; // 2x2: 8 seconds
      case 3:
        return 18; // 3x3: 18 seconds
      case 4:
        return 32; // 4x4: 32 seconds
      default:
        return 8;
    }
  }

  void _startCountdownTimer() {
    if (!_activeModifiers.contains(ChallengeModifier.countdown)) return;

    _countdownTimeLimit = _getCountdownTimeLimit();
    _countdownTimeLeft = _countdownTimeLimit;
    _countdownTimer?.cancel();

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      // Stop timer if widget disposed, game phase changed, or already checking answer
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_gamePhase != GamePhase.coloring || _isCheckingAnswer) {
        timer.cancel();
        return;
      }

      setState(() {
        _countdownTimeLeft--;
      });

      // Play warning sound for last 5 seconds
      if (_countdownTimeLeft <= 5 && _countdownTimeLeft > 0) {
        SoundManager.playSound('count_beep.mp3');
      }

      // Time's up - auto-submit
      if (_countdownTimeLeft <= 0) {
        timer.cancel();
        SoundManager.playSound('ending_beep.mp3');
        _checkAnswer();
      }
    });
  }

  void _initializeDailyLevel() {
    // Cancel all active timers
    _countdownTimer?.cancel();
    _phaseTimer?.cancel();

    // Reset challenge modifier state
    _countdownTimeLeft = 0;
    _lockedSquares.clear();
    _isCheckingAnswer = false;

    final config = widget.dailyConfig!;
    final seed = widget.dailySeed!;
    final random = Random(seed);

    // Use daily config settings
    _activeModifiers = config.modifiers;
    _memorizingTime = config.memorizationTime;
    _moreColorsCount = config.colorCount;
    _overrideGridSize = config.gridSize;

    // Determine rotation direction (50% clockwise, 50% anticlockwise)
    _isRotationClockwise = random.nextBool();

    // Generate deterministic pattern using seed
    _sections = [];
    final colorsForLevel = _allColors.sublist(0, config.colorCount);

    int totalSections = config.gridSize * config.gridSize;
    for (int i = 0; i < totalSections; i++) {
      final color = colorsForLevel[random.nextInt(colorsForLevel.length)];
      _sections.add(
        ColorSection(originalColor: color, currentColor: color, index: i),
      );
    }

    // Save the pattern for potential retry
    _savedSections = _sections
        .map(
          (s) => ColorSection(
            originalColor: s.originalColor,
            currentColor: s.originalColor,
            index: s.index,
          ),
        )
        .toList();

    // NOTE: Do NOT apply modifiers here - they should only be applied
    // when _startColoringPhase() is called, same as regular levels.
    // Applying them here would cause double application (once here, once in coloring phase).

    _gamePhase = GamePhase.memorizing;

    // Show modifier announcements if there are active modifiers
    if (_activeModifiers.isNotEmpty) {
      _showModifierAnnouncements().then((_) {
        _startMemorizingPhase();
      });
    } else {
      _startMemorizingPhase();
    }
  }

  void _initializeGame({bool useNewPattern = true}) {
    // Cancel all active timers
    _countdownTimer?.cancel();
    _phaseTimer?.cancel();

    // Reset challenge modifier state
    _countdownTimeLeft = 0;
    _lockedSquares.clear();
    _isCheckingAnswer = false; // Reset race condition guard

    // Check if this is a daily level
    if (widget.isDailyLevel &&
        widget.dailyConfig != null &&
        widget.dailySeed != null) {
      _initializeDailyLevel();
      return;
    }

    if (useNewPattern) {
      // Select challenge modifiers for this level
      _activeModifiers = _selectChallengeModifiers();

      // Calculate memorization time based on level and anomaly count
      _memorizingTime = _getMemorizationTime(
        _currentLevel,
        anomalyCount: _activeModifiers.length,
      );

      // Add purchased extra time to memorization time
      _memorizingTime += _purchasedExtraTime;
      // Reset purchased extra time after adding it
      _purchasedExtraTime = 0;

      // Determine color count based on moreColors modifier
      final random = Random();
      if (_activeModifiers.contains(ChallengeModifier.moreColors)) {
        // 70% chance for 9 colors, 30% chance for 12 colors
        _moreColorsCount = random.nextDouble() < 0.70 ? 9 : 12;
      } else {
        _moreColorsCount = 6; // Base: 6 colors
      }

      // Determine rotation direction (50% clockwise, 50% anticlockwise)
      _isRotationClockwise = random.nextBool();

      // Generate a new pattern
      _sections = [];

      // Get colors available for current level
      final colorsForLevel = _availableColors;

      int totalSections = _gridSize * _gridSize;
      for (int i = 0; i < totalSections; i++) {
        final color = colorsForLevel[random.nextInt(colorsForLevel.length)];
        _sections.add(
          ColorSection(originalColor: color, currentColor: color, index: i),
        );
      }

      // Save the pattern for potential retry
      _savedSections = _sections
          .map(
            (s) => ColorSection(
              originalColor: s.originalColor,
              currentColor: s.originalColor,
              index: s.index,
            ),
          )
          .toList();
    } else {
      // Use the saved pattern (retry)
      if (_savedSections != null) {
        _sections = _savedSections!
            .map(
              (s) => ColorSection(
                originalColor: s.originalColor,
                currentColor: s.originalColor,
                index: s.index,
              ),
            )
            .toList();
      }
      // Recalculate memorization time for retry (same anomaly count)
      _memorizingTime = _getMemorizationTime(
        _currentLevel,
        anomalyCount: _activeModifiers.length,
      );
    }

    // Add purchased extra time to memorization time
    _memorizingTime += _purchasedExtraTime;
    // Reset purchased extra time after adding it
    _purchasedExtraTime = 0;

    _gamePhase = GamePhase.memorizing;

    // Show modifier announcements if there are active modifiers
    if (_activeModifiers.isNotEmpty && useNewPattern) {
      _showModifierAnnouncements().then((_) {
        _startMemorizingPhase();
      });
    } else {
      _startMemorizingPhase();
    }

    // Track level start in analytics
    if (useNewPattern) {
      AnalyticsService.logLevelStart(_currentLevel, _gridSize);
    }
  }

  // Show modifier announcements one by one
  Future<void> _showModifierAnnouncements() async {
    for (int i = 0; i < _activeModifiers.length; i++) {
      final modifier = _activeModifiers[i];
      final modifierName = _getSingleModifierName(modifier);

      if (!mounted) return;

      // Play success sound effect when modifier announcement appears
      SoundManager.playSound('success-1-6297.mp3');

      await showDialog(
        context: context,
        barrierDismissible: false,
        barrierColor: Colors.black54,
        builder: (dialogContext) {
          // Auto-dismiss after 2 seconds
          Future.delayed(const Duration(seconds: 2), () {
            if (Navigator.canPop(dialogContext)) {
              Navigator.pop(dialogContext);
            }
          });

          return Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
              margin: const EdgeInsets.symmetric(horizontal: 32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple.shade700, Colors.purple.shade500],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.4),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.auto_awesome, color: Colors.amber, size: 48),
                  const SizedBox(height: 16),
                  Text(
                    AppLocalizations.translate('modifierAppear'),
                    style: const TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    modifierName,
                    style: const TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (_activeModifiers.length > 1) ...[
                    const SizedBox(height: 12),
                    Text(
                      '${i + 1} / ${_activeModifiers.length}',
                      style: const TextStyle(
                        fontFamily: 'LXGWMarkerGothic',
                        fontSize: 14,
                        color: Colors.white54,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      );

      // Small delay between modifiers
      if (i < _activeModifiers.length - 1) {
        await Future.delayed(const Duration(milliseconds: 300));
      }
    }
  }

  String _getSingleModifierName(ChallengeModifier modifier) {
    switch (modifier) {
      case ChallengeModifier.moreColors:
        return AppLocalizations.translate('modifierMoreColors');
      case ChallengeModifier.mirrorHorizontal:
        return AppLocalizations.translate('modifierMirrorH');
      case ChallengeModifier.mirrorVertical:
        return AppLocalizations.translate('modifierMirrorV');
      case ChallengeModifier.rotate90:
        return AppLocalizations.translate(
          _isRotationClockwise ? 'modifierRotate90CW' : 'modifierRotate90CCW',
        );
      case ChallengeModifier.rotate180:
        return AppLocalizations.translate(
          _isRotationClockwise ? 'modifierRotate180CW' : 'modifierRotate180CCW',
        );
      case ChallengeModifier.countdown:
        return AppLocalizations.translate('modifierCountdown');
      default:
        return '';
    }
  }

  void _startMemorizingPhase() {
    // For unlimited time levels, don't start a timer
    if (_memorizingTime == -1) {
      return; // Player will manually proceed by tapping button
    }

    // Reset pause state
    _isTimerPaused = false;

    _phaseTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      // Skip countdown if paused or widget disposed
      if (_isTimerPaused) return;
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (_memorizingTime > 1) {
        // Play countdown beep for last 3 seconds
        if (_memorizingTime <= 4) {
          SoundManager.playSound('count_beep.mp3');
        }
        setState(() {
          _memorizingTime--;
        });
      } else {
        timer.cancel();
        setState(() {
          _memorizingTime = 0;
        });
        SoundManager.playSound('ending_beep.mp3');
        _startColoringPhase();
      }
    });
  }

  void _pauseMemorizingTimer() {
    if (_gamePhase != GamePhase.memorizing || _memorizingTime == -1) return;
    setState(() {
      _isTimerPaused = true;
    });
  }

  void _resumeMemorizingTimer() {
    if (!_isTimerPaused) return;
    setState(() {
      _isTimerPaused = false;
    });
  }

  void _startColoringPhase() {
    // Cancel any active pattern reveal timer
    _patternRevealTimer?.cancel();

    // Apply challenge modifier transformation before coloring phase
    _applyModifierForColoring();

    // Start phase transition animation
    _phaseTransitionController.forward().then((_) {
      setState(() {
        _gamePhase = GamePhase.coloring;
        _colorIndex = 1; // Start with colorful backgrounds
        _hintsRemaining = _maxHints; // Reset hints for this attempt
        _isPatternRevealed = false; // Reset pattern reveal state
        // Convert all sections to grayscale with animation
        for (var section in _sections) {
          section.currentColor = Colors.grey.shade400;
        }
      });
      _updateBackgroundColors();
      // Reset and restart transition animation
      _phaseTransitionController.reset();
      _gridFadeController.reset();
      _gridFadeController.forward();

      // Start countdown timer if countdown modifier is active
      _startCountdownTimer();
    });
  }

  void _startEarly() {
    // Cancel the memorizing phase timer
    _phaseTimer?.cancel();
    // Play sound
    SoundManager.playSound(
      'click-buttons-ui-menu-sounds-effects-button-7-203601.mp3',
    );
    // Start coloring phase
    _startColoringPhase();
  }

  void _paintSection(int index) {
    if (_gamePhase != GamePhase.coloring ||
        _selectedPaintColor == null ||
        _isPatternRevealed ||
        _isCheckingAnswer) {
      return;
    }

    // Can't paint locked squares
    if (_lockedSquares.contains(index)) return;

    SoundManager.playSound('paint_sound.mp3');

    // Get or create scale animation controller for this cell
    if (!_cellScaleControllers.containsKey(index)) {
      _cellScaleControllers[index] = AnimationController(
        duration: const Duration(milliseconds: 200),
        vsync: this,
      );
    }

    // Get or create paint animation controller for this cell
    if (!_cellPaintControllers.containsKey(index)) {
      _cellPaintControllers[index] = AnimationController(
        duration: const Duration(milliseconds: 300),
        vsync: this,
      );
    }

    // Animate scale feedback
    _cellScaleControllers[index]!.forward(from: 0.0).then((_) {
      _cellScaleControllers[index]!.reverse();
    });

    // Animate paint fill
    _cellPaintControllers[index]!.forward(from: 0.0);

    setState(() {
      _sections[index].currentColor = _selectedPaintColor!;
    });
  }

  void _checkAnswer() async {
    // Guard against race conditions - prevent multiple calls
    if (_isCheckingAnswer || _gamePhase == GamePhase.finished) {
      return;
    }
    _isCheckingAnswer = true;

    // Cancel countdown timer if active
    _countdownTimer?.cancel();

    int correctColors = 0;
    _cellCorrectness.clear();

    // Calculate correctness for each cell
    for (var section in _sections) {
      final isCorrect = section.currentColor == section.originalColor;
      _cellCorrectness[section.index] = isCorrect;
      if (isCorrect) {
        correctColors++;
      }
    }

    double accuracy = (correctColors / _sections.length) * 100;
    bool won = accuracy == 100.0;

    // Start answer reveal animation
    setState(() {
      _isRevealingAnswer = true;
    });

    // Animate cells revealing one by one
    _answerRevealController.reset();
    await _answerRevealController.forward();

    // Stagger the reveal of each cell
    for (int i = 0; i < _sections.length; i++) {
      await Future.delayed(Duration(milliseconds: 50 + (i * 30)));
      if (mounted) {
        setState(() {
          // Trigger rebuild to show correctness indicator
        });
      }
    }

    // Wait a bit before showing result dialog
    await Future.delayed(const Duration(milliseconds: 500));

    // Increment total gameplay attempts
    _totalGameplayAttempts++;
    if (won) {
      _totalCorrectGuesses++;
    }

    // Save overall accuracy tracking
    await _saveOverallAccuracy();

    // Update streak
    if (won) {
      _perfectStreak++;
      await _saveStreak();
    } else {
      _perfectStreak = 0;
      await _saveStreak();
    }

    setState(() {
      _gamePhase = GamePhase.finished;
      _isRevealingAnswer = false;
    });

    // Store result for potential re-show after ad
    _lastCoinsEarned = false; // Will be set in _showResultDialog
    _lastCoinReward = 0;
    _showResultDialog(won, accuracy);
  }

  // Get streak multiplier for coin rewards (max 2x)
  double _getStreakMultiplier() {
    // Progressive multiplier capped at 2.0x (double coins)
    if (_perfectStreak >= 5) return 2.0; // 5+ streak: 2x (max)
    if (_perfectStreak >= 3) return 1.5; // 3-4 streak: 1.5x
    if (_perfectStreak >= 1) return 1.25; // 1-2 streak: 1.25x
    return 1.0;
  }

  Future<void> _saveStreak() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('perfectStreak', _perfectStreak);
    } catch (e) {
      debugPrint('Error saving streak: $e');
    }
  }

  Future<void> _saveOverallAccuracy() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('totalGameplayAttempts', _totalGameplayAttempts);
      await prefs.setInt('totalCorrectGuesses', _totalCorrectGuesses);
    } catch (e) {
      debugPrint('Error saving overall accuracy: $e');
    }
  }

  String _getMotivationalMessage(double accuracy, int level) {
    if (accuracy == 100.0) {
      // Perfect score messages - rotate based on level
      final perfectMessageKeys = [
        'perfectMemoryTop5',
        'flawlessExceptional',
        'accuracy100Champion',
        'perfectRecallNatural',
        'impeccableRazorSharp',
        'outstandingBetter95',
      ];
      return AppLocalizations.translate(
        perfectMessageKeys[level % perfectMessageKeys.length],
      );
    } else if (accuracy >= 90) {
      return AppLocalizations.translate('excellentTop15');
    } else if (accuracy >= 80) {
      return AppLocalizations.translate('greatAboveAverage');
    } else if (accuracy >= 70) {
      return AppLocalizations.translate('goodKeepPracticing');
    } else if (accuracy >= 60) {
      return AppLocalizations.translate('notBadImproving');
    } else {
      return AppLocalizations.translate('everyAttemptStronger');
    }
  }

  Future<void> _vibrateOnSuccess() async {
    // Only vibrate if vibration is enabled in settings
    if (!_MyAppState.vibrationEnabled) {
      debugPrint('Vibration skipped: disabled in settings');
      return;
    }

    // Check if device supports vibration before attempting to vibrate
    final hasVibrator = await Vibration.hasVibrator();
    debugPrint('Vibration check: hasVibrator=$hasVibrator');
    if (hasVibrator == true) {
      debugPrint('Vibrating on level success (200ms)');
      Vibration.vibrate(duration: 200);
    } else {
      debugPrint('Vibration skipped: device does not support vibration');
    }
  }

  // Helper method to get planet style based on level (matching PlanetWidget logic)
  Map<String, dynamic> _getPlanetStyleForLevel(int level) {
    final planetType = level % 12; // 12 different planet types
    final styles = [
      // Type 0: Lava Planet - fiery orange/red with glowing core
      {
        'colors': [
          const Color(0xFFFF6B35),
          const Color(0xFFFF0000),
          const Color(0xFF8B0000),
        ],
        'glowColor': const Color(0xFFFF4500),
        'hasGlowingCore': true,
        'coreColor': const Color(0xFFFFD700),
      },
      // Type 1: Ocean Planet - deep blue with wave patterns
      {
        'colors': [
          const Color(0xFF00D4FF),
          const Color(0xFF0099CC),
          const Color(0xFF004466),
        ],
        'glowColor': const Color(0xFF00BFFF),
        'hasWaves': true,
      },
      // Type 2: Toxic Planet - neon green with atmosphere
      {
        'colors': [
          const Color(0xFF39FF14),
          const Color(0xFF00CC00),
          const Color(0xFF004400),
        ],
        'glowColor': const Color(0xFF00FF00),
        'hasAtmosphere': true,
        'atmosphereColor': const Color(0xFF7FFF00),
      },
      // Type 3: Crystal Planet - purple/pink with shimmer
      {
        'colors': [
          const Color(0xFFFF69B4),
          const Color(0xFFDA70D6),
          const Color(0xFF8B008B),
        ],
        'glowColor': const Color(0xFFFF00FF),
        'hasShimmer': true,
      },
      // Type 4: Storm Planet - electric blue with lightning
      {
        'colors': [
          const Color(0xFF00FFFF),
          const Color(0xFF1E90FF),
          const Color(0xFF000080),
        ],
        'glowColor': const Color(0xFF00FFFF),
        'hasStorm': true,
      },
      // Type 5: Desert Planet - golden sand with dust
      {
        'colors': [
          const Color(0xFFFFD700),
          const Color(0xFFDAA520),
          const Color(0xFF8B4513),
        ],
        'glowColor': const Color(0xFFFFA500),
        'hasDust': true,
      },
      // Type 6: Nebula Planet - pink/purple cosmic clouds
      {
        'colors': [
          const Color(0xFFFF1493),
          const Color(0xFF9400D3),
          const Color(0xFF4B0082),
        ],
        'glowColor': const Color(0xFFFF00FF),
        'hasNebula': true,
      },
      // Type 7: Ice Planet - cyan/white with aurora
      {
        'colors': [
          const Color(0xFFE0FFFF),
          const Color(0xFF87CEEB),
          const Color(0xFF4169E1),
        ],
        'glowColor': const Color(0xFF00FFFF),
        'hasAurora': true,
        'auroraColor': const Color(0xFF00FF7F),
      },
      // Type 8: Emerald Planet - rich green jewel tones
      {
        'colors': [
          const Color(0xFF50C878),
          const Color(0xFF228B22),
          const Color(0xFF006400),
        ],
        'glowColor': const Color(0xFF00FF00),
        'hasGlowingCore': true,
        'coreColor': const Color(0xFF7CFC00),
      },
      // Type 9: Sunset Planet - orange/pink gradient
      {
        'colors': [
          const Color(0xFFFF7F50),
          const Color(0xFFFF6347),
          const Color(0xFFDC143C),
        ],
        'glowColor': const Color(0xFFFF4500),
        'hasAtmosphere': true,
        'atmosphereColor': const Color(0xFFFFB6C1),
      },
      // Type 10: Mystic Planet - deep purple with stars
      {
        'colors': [
          const Color(0xFF9370DB),
          const Color(0xFF8A2BE2),
          const Color(0xFF4B0082),
        ],
        'glowColor': const Color(0xFF9400D3),
        'hasStars': true,
      },
      // Type 11: Golden Planet - metallic gold shine
      {
        'colors': [
          const Color(0xFFFFD700),
          const Color(0xFFFFA500),
          const Color(0xFFB8860B),
        ],
        'glowColor': const Color(0xFFFFD700),
        'hasShimmer': true,
        'isMetallic': true,
      },
    ];
    return styles[planetType];
  }

  // Helper method to generate light shades from a color for dialog backgrounds
  Color _lightenColor(Color color, double amount) {
    assert(amount >= 0 && amount <= 1);
    return Color.fromARGB(
      color.alpha,
      ((color.red + (255 - color.red) * amount).round()).clamp(0, 255),
      ((color.green + (255 - color.green) * amount).round()).clamp(0, 255),
      ((color.blue + (255 - color.blue) * amount).round()).clamp(0, 255),
    );
  }

  void _showResultDialog(bool won, double accuracy, {bool adWatched = false}) {
    // Play sound based on result
    if (won) {
      SoundManager.playSound('success-1-6297.mp3');
      // Vibrate on successful level completion
      _vibrateOnSuccess();
    } else {
      SoundManager.playSound('lose.mp3');
    }

    // Track analytics
    if (won) {
      AnalyticsService.logLevelComplete(_currentLevel, accuracy, true);
      AnalyticsService.setHighestLevel(_currentLevel);
    } else {
      AnalyticsService.logLevelFailed(_currentLevel, accuracy);
    }

    // Award coins only on first success (only on first show, not when re-showing after ad)
    bool earnedCoins = false;
    int coinReward = 0;
    final bool isFirstCompletion = !_completedLevels.contains(_currentLevel);

    if (won && !adWatched) {
      // Handle daily level completion
      if (widget.isDailyLevel && widget.dailyConfig != null) {
        // Daily level: award daily config reward
        coinReward = widget.dailyConfig!.coinReward;
        setState(() {
          _coins += coinReward;
          earnedCoins = true;
        });
        _saveCoins();
        AnalyticsService.setTotalCoins(_coins);
        _lastCoinsEarned = true;
        _lastCoinReward = coinReward;
        // Play coin sound after a short delay
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) {
            SoundManager.playSound('collect-coin.mp3');
          }
        });
        // Mark daily level as completed (will be saved when returning to level selection)
      } else {
        // Regular level: Only award coins if this is the first time completing this level
        if (isFirstCompletion) {
          int baseReward = _getCoinReward(_currentLevel);
          double multiplier = _getStreakMultiplier();
          coinReward = (baseReward * multiplier).round();

          setState(() {
            _coins += coinReward;
            earnedCoins = true;
          });
          _saveCoins();
          AnalyticsService.setTotalCoins(_coins);
          // Store that coins were earned for potential re-show after ad
          _lastCoinsEarned = true;
          _lastCoinReward = coinReward;
          // Play coin sound after a short delay
          Future.delayed(const Duration(milliseconds: 300), () {
            if (mounted) {
              SoundManager.playSound('collect-coin.mp3');
            }
          });
        } else {
          _lastCoinsEarned = false;
          _lastCoinReward = 0;
        }
        // Always save completed level (even if coins weren't awarded)
        _saveCompletedLevel(_currentLevel);
      }
    } else if (won && adWatched) {
      // When re-showing after ad, use the stored coin reward info
      if (_lastCoinsEarned) {
        coinReward = _lastCoinReward;
        earnedCoins = true;
      }
    }

    // Calculate overall accuracy for success dialog
    double overallAccuracy = 0.0;
    if (won && _totalGameplayAttempts > 0) {
      overallAccuracy = (_totalCorrectGuesses / _totalGameplayAttempts) * 100;
    }

    // Get planet style for this level to use level-consistent colors
    // For daily challenge, use Earth colors
    final List<Color> planetColors;
    final Color glowColor;
    if (widget.isDailyLevel) {
      planetColors = [
        const Color(0xFF87CEEB), // Sky blue
        const Color(0xFF4169E1), // Royal blue
        const Color(0xFF228B22), // Forest green
      ];
      glowColor = const Color(0xFF00BFFF); // Blue glow
    } else {
      final planetStyle = _getPlanetStyleForLevel(_currentLevel);
      planetColors = planetStyle['colors'] as List<Color>;
      glowColor = planetStyle['glowColor'] as Color;
    }

    // Create animation controller for dialog entrance
    final dialogController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    final fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: dialogController, curve: Curves.easeOut));
    final scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: dialogController, curve: Curves.easeOut));

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        dialogController.forward();
        return FadeTransition(
          opacity: fadeAnimation,
          child: ScaleTransition(
            scale: scaleAnimation,
            child: Builder(
              builder: (dialogContext) {
                // Determine colors based on win/loss using level's planet colors
                // Success: Use bright colors (first color in array, glowColor)
                // Fail: Use dark colors (last color in array)
                final Color primaryColor = won
                    ? planetColors[0] // Brightest color for success
                    : planetColors[planetColors.length -
                          1]; // Darkest color for fail
                final Color secondaryColor = won
                    ? glowColor // Glow color for success
                    : Color.fromARGB(
                        (planetColors[planetColors.length - 1].alpha * 0.7)
                            .round(),
                        (planetColors[planetColors.length - 1].red * 0.8)
                            .round(),
                        (planetColors[planetColors.length - 1].green * 0.8)
                            .round(),
                        (planetColors[planetColors.length - 1].blue * 0.8)
                            .round(),
                      ); // Muted darker version for fail
                final List<Color> gradientColors = won
                    ? [
                        Colors.white,
                        _lightenColor(planetColors[0], 0.95),
                        _lightenColor(planetColors[0], 0.90),
                      ]
                    : [
                        Colors.white,
                        _lightenColor(
                          planetColors[planetColors.length - 1],
                          0.95,
                        ),
                        _lightenColor(
                          planetColors[planetColors.length - 1],
                          0.92,
                        ),
                      ];

                return Dialog(
                  backgroundColor: Colors.transparent,
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.9,
                      maxHeight: MediaQuery.of(context).size.height * 0.85,
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: gradientColors,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: primaryColor.withOpacity(0.8),
                        width: 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: primaryColor.withOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Title with gradient effect (only show for success)
                        if (won)
                          ShaderMask(
                            shaderCallback: (bounds) => LinearGradient(
                              colors: [
                                primaryColor,
                                secondaryColor,
                                primaryColor,
                              ],
                            ).createShader(bounds),
                            child: Text(
                              widget.isDailyLevel
                                  ? AppLocalizations.translate(
                                      'dailyChallengeComplete',
                                    )
                                  : AppLocalizations.translate('perfect', [
                                      '$_currentLevel',
                                    ]),
                              style: const TextStyle(
                                fontFamily: 'LXGWMarkerGothic',
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.visible,
                              softWrap: true,
                            ),
                          ),
                        if (won) const SizedBox(height: 12),
                        // Content
                        Flexible(
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                if (won) ...[
                                  // Success dialog: Show only overall accuracy
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _lightenColor(
                                        planetColors[0],
                                        0.95,
                                      ).withOpacity(0.7),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: _lightenColor(
                                          planetColors[0],
                                          0.85,
                                        ).withOpacity(0.5),
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.star,
                                          color: planetColors[0],
                                          size: 24,
                                        ),
                                        const SizedBox(width: 8),
                                        Flexible(
                                          child: Text(
                                            '${AppLocalizations.translate('overallAccuracy')}: ${overallAccuracy.toStringAsFixed(1)}%',
                                            style: TextStyle(
                                              fontFamily: 'LXGWMarkerGothic',
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.grey.shade900,
                                            ),
                                            textAlign: TextAlign.center,
                                            overflow: TextOverflow.visible,
                                            softWrap: true,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ] else ...[
                                  // Fail dialog: Show only level-wise accuracy
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _lightenColor(
                                        planetColors[planetColors.length - 1],
                                        0.95,
                                      ).withOpacity(0.7),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: _lightenColor(
                                          planetColors[planetColors.length - 1],
                                          0.85,
                                        ).withOpacity(0.5),
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.trending_up,
                                          color:
                                              planetColors[planetColors.length -
                                                  1],
                                          size: 20,
                                        ),
                                        const SizedBox(width: 8),
                                        Flexible(
                                          child: Text(
                                            '${AppLocalizations.translate('levelAccuracy')}: ${accuracy.toStringAsFixed(1)}%',
                                            style: TextStyle(
                                              fontFamily: 'LXGWMarkerGothic',
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.grey.shade900,
                                            ),
                                            textAlign: TextAlign.center,
                                            overflow: TextOverflow.visible,
                                            softWrap: true,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                                if (won) ...[
                                  const SizedBox(height: 12),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: overallAccuracy >= 80
                                          ? Colors.green.shade50.withOpacity(
                                              0.5,
                                            )
                                          : Colors.blue.shade50.withOpacity(
                                              0.5,
                                            ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      _getMotivationalMessage(
                                        overallAccuracy,
                                        _currentLevel,
                                      ),
                                      style: TextStyle(
                                        fontFamily: 'LXGWMarkerGothic',
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.grey.shade800,
                                      ),
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.visible,
                                      softWrap: true,
                                    ),
                                  ),
                                ],
                                if (earnedCoins)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 12),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.amber.shade300,
                                            Colors.amber.shade500,
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: Colors.amber.shade600,
                                          width: 2,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.amber.withOpacity(
                                              0.3,
                                            ),
                                            blurRadius: 8,
                                            spreadRadius: 1,
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Text(
                                            '🪙',
                                            style: TextStyle(fontSize: 24),
                                          ),
                                          const SizedBox(width: 8),
                                          Flexible(
                                            child: Text(
                                              adWatched
                                                  ? '+${coinReward * 2} ${AppLocalizations.translate('coins')}! ($coinReward × 2)'
                                                  : '+$coinReward ${AppLocalizations.translate('coins')}!',
                                              style: TextStyle(
                                                fontFamily: 'LXGWMarkerGothic',
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.grey.shade900,
                                              ),
                                              textAlign: TextAlign.center,
                                              overflow: TextOverflow.visible,
                                              softWrap: true,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                if (won) const SizedBox(height: 12),
                                if (!won)
                                  SizedBox(height: _gridSize == 4 ? 6 : 8),
                                // Show both player's answer and correct answer if player lost
                                if (!won)
                                  Column(
                                    children: [
                                      // Player's Answer
                                      Container(
                                        padding: EdgeInsets.all(
                                          _gridSize == 4 ? 8 : 10,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.7),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color: Colors.grey.shade300,
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Column(
                                          children: [
                                            Text(
                                              AppLocalizations.translate(
                                                'yourAnswer',
                                              ),
                                              style: TextStyle(
                                                fontFamily: 'LXGWMarkerGothic',
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.grey.shade900,
                                              ),
                                            ),
                                            const SizedBox(height: 7),
                                            SizedBox(
                                              width: _gridSize == 4 ? 120 : 140,
                                              height: _gridSize == 4
                                                  ? 120
                                                  : 140,
                                              child: GridView.builder(
                                                physics:
                                                    const NeverScrollableScrollPhysics(),
                                                gridDelegate:
                                                    SliverGridDelegateWithFixedCrossAxisCount(
                                                      crossAxisCount: _gridSize,
                                                      crossAxisSpacing: 2,
                                                      mainAxisSpacing: 2,
                                                    ),
                                                itemCount: _sections.length,
                                                itemBuilder: (context, index) {
                                                  final section =
                                                      _sections[index];
                                                  final isCorrect =
                                                      section.currentColor ==
                                                      section.originalColor;
                                                  return Container(
                                                    decoration: BoxDecoration(
                                                      color:
                                                          section.currentColor,
                                                      border: Border.all(
                                                        color: isCorrect
                                                            ? Colors
                                                                  .green
                                                                  .shade600
                                                            : Colors
                                                                  .red
                                                                  .shade600,
                                                        width: 2,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            4,
                                                          ),
                                                    ),
                                                    child: Stack(
                                                      children: [
                                                        if (isCorrect)
                                                          const Center(
                                                            child: Icon(
                                                              Icons
                                                                  .check_circle,
                                                              color:
                                                                  Colors.white,
                                                              size: 14,
                                                            ),
                                                          )
                                                        else
                                                          const Center(
                                                            child: Icon(
                                                              Icons.close,
                                                              color:
                                                                  Colors.white,
                                                              size: 14,
                                                            ),
                                                          ),
                                                      ],
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: _gridSize == 4 ? 8 : 10),
                                      // Correct Answer
                                      Container(
                                        padding: EdgeInsets.all(
                                          _gridSize == 4 ? 8 : 10,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.7),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color: Colors.grey.shade300,
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Column(
                                          children: [
                                            Text(
                                              AppLocalizations.translate(
                                                'correctAnswer',
                                              ),
                                              style: TextStyle(
                                                fontFamily: 'LXGWMarkerGothic',
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.grey.shade900,
                                              ),
                                            ),
                                            const SizedBox(height: 7),
                                            SizedBox(
                                              width: _gridSize == 4 ? 120 : 140,
                                              height: _gridSize == 4
                                                  ? 120
                                                  : 140,
                                              child: GridView.builder(
                                                physics:
                                                    const NeverScrollableScrollPhysics(),
                                                gridDelegate:
                                                    SliverGridDelegateWithFixedCrossAxisCount(
                                                      crossAxisCount: _gridSize,
                                                      crossAxisSpacing: 2,
                                                      mainAxisSpacing: 2,
                                                    ),
                                                itemCount: _sections.length,
                                                itemBuilder: (context, index) {
                                                  final section =
                                                      _sections[index];
                                                  return Container(
                                                    decoration: BoxDecoration(
                                                      color:
                                                          section.originalColor,
                                                      border: Border.all(
                                                        color: Colors
                                                            .grey
                                                            .shade400,
                                                        width: 1,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            4,
                                                          ),
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                if (won && _currentLevel < _maxLevel)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 10),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.blue.shade50.withOpacity(
                                          0.7,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: Colors.blue.shade200
                                              .withOpacity(0.5),
                                          width: 1,
                                        ),
                                      ),
                                      child: Text(
                                        AppLocalizations.translate(
                                          'nextLevelInfo',
                                          [
                                            '${_currentLevel + 1}',
                                            '${_currentLevel + 1 <= 60
                                                ? 2
                                                : _currentLevel + 1 <= 120
                                                ? 3
                                                : _currentLevel + 1 <= 180
                                                ? 4
                                                : 5}',
                                            '${_currentLevel + 1 <= 60
                                                ? 2
                                                : _currentLevel + 1 <= 120
                                                ? 3
                                                : _currentLevel + 1 <= 180
                                                ? 4
                                                : 5}',
                                          ],
                                        ),
                                        style: TextStyle(
                                          fontFamily: 'LXGWMarkerGothic',
                                          fontSize: 14,
                                          color: Colors.grey.shade800,
                                        ),
                                        textAlign: TextAlign.center,
                                        overflow: TextOverflow.visible,
                                        softWrap: true,
                                      ),
                                    ),
                                  ),
                                if (won && _currentLevel == _maxLevel)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 10),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.amber.shade300,
                                            Colors.amber.shade500,
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: Colors.amber.shade600,
                                          width: 2,
                                        ),
                                      ),
                                      child: Text(
                                        AppLocalizations.translate(
                                          'completedAll',
                                        ),
                                        style: TextStyle(
                                          fontFamily: 'LXGWMarkerGothic',
                                          fontSize: 16,
                                          color: Colors.grey.shade900,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                        overflow: TextOverflow.visible,
                                        softWrap: true,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Action buttons
                        if (!won)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.grey.shade400,
                                        Colors.grey.shade600,
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.3),
                                        blurRadius: 8,
                                        spreadRadius: 1,
                                      ),
                                    ],
                                  ),
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.pop(dialogContext);
                                      _awardDoubleCoinsIfEarned();
                                      Navigator.pushReplacement(
                                        context,
                                        FadePageRoute(
                                          page: const LevelSelectionPage(),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      shadowColor: Colors.transparent,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 14,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Text(
                                      AppLocalizations.translate('exit'),
                                      style: const TextStyle(
                                        fontFamily: 'LXGWMarkerGothic',
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.orange.shade400,
                                        Colors.orange.shade600,
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.orange.withOpacity(0.3),
                                        blurRadius: 8,
                                        spreadRadius: 1,
                                      ),
                                    ],
                                  ),
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.pop(dialogContext);
                                      _awardDoubleCoinsIfEarned();
                                      _retryLevel();
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      shadowColor: Colors.transparent,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 14,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Text(
                                      AppLocalizations.translate('retryLevel'),
                                      style: const TextStyle(
                                        fontFamily: 'LXGWMarkerGothic',
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        if (won && _currentLevel == _maxLevel)
                          Column(
                            children: [
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.orange.shade400,
                                      Colors.orange.shade600,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.orange.withOpacity(0.3),
                                      blurRadius: 8,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(dialogContext);
                                    _awardDoubleCoinsIfEarned();
                                    _retryLevel();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    AppLocalizations.translate('retryLevel'),
                                    style: const TextStyle(
                                      fontFamily: 'LXGWMarkerGothic',
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.purple.shade400,
                                      Colors.purple.shade600,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.purple.withOpacity(0.3),
                                      blurRadius: 8,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(dialogContext);
                                    _awardDoubleCoinsIfEarned();
                                    AnalyticsService.logGameCompleted();
                                    Navigator.pushReplacement(
                                      context,
                                      FadePageRoute(page: const EndingPage()),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    '${AppLocalizations.translate('continue')} →',
                                    style: const TextStyle(
                                      fontFamily: 'LXGWMarkerGothic',
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        if (won && _currentLevel < _maxLevel)
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.purple.shade400,
                                  Colors.purple.shade600,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.purple.withOpacity(0.3),
                                  blurRadius: 8,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.pop(dialogContext);
                                _awardDoubleCoinsIfEarned();
                                // For daily levels, return completion status
                                if (widget.isDailyLevel && won) {
                                  Navigator.pop(context, true);
                                } else {
                                  Navigator.pushReplacement(
                                    context,
                                    FadePageRoute(
                                      page: const LevelSelectionPage(),
                                    ),
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                AppLocalizations.translate('continue'),
                                style: const TextStyle(
                                  fontFamily: 'LXGWMarkerGothic',
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _retryLevel() {
    setState(() {
      // _memorizingTime will be set in _initializeGame()
      _maxHints = (_gridSize * _gridSize) ~/ 2;
      _hintsRemaining = _maxHints;
      _purchasedExtraTime = 0; // Reset purchased extra time for retry
    });
    _initializeGame(useNewPattern: false); // Reuse the same pattern
  }

  void _loadRewardedAd() {
    if (_isLoadingRewardedAd) return;

    _isLoadingRewardedAd = true;

    // Cancel any existing timeout timer
    _adLoadTimeoutTimer?.cancel();

    // Set a timeout to reset loading flag if ad doesn't load within 30 seconds
    _adLoadTimeoutTimer = Timer(const Duration(seconds: 30), () {
      if (_isLoadingRewardedAd && mounted) {
        debugPrint(
          'Ad loading timed out after 30 seconds - resetting loading flag',
        );
        _isLoadingRewardedAd = false;
        // Retry after delay
        Future.delayed(const Duration(seconds: 3), () {
          if (mounted) {
            _loadRewardedAd();
          }
        });
      }
    });

    RewardedAd.load(
      // AdMob Rewarded Ad Unit ID (platform-specific)
      // TODO: Replace iOS test ID with production ID before release
      adUnitId: Platform.isIOS
          ? 'ca-app-pub-4808374470498019/1299410195' // iOS Production
          : 'ca-app-pub-4808374470498019/2054362392', // Android Production
      request: ConsentService().getAdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          // Cancel timeout timer since ad loaded successfully
          _adLoadTimeoutTimer?.cancel();
          _rewardedAd = ad;
          _isLoadingRewardedAd = false;

          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              // This callback will be overridden for double coins ads
              // Only handle if not a double coins ad
              if (!_isShowingDoubleCoinsAd) {
                ad.dispose();
                _loadRewardedAd(); // Preload next ad
              }
              // If it's a double coins ad, the overridden callback will handle it
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              // This callback will be overridden for double coins ads
              // Only handle if not a double coins ad
              if (!_isShowingDoubleCoinsAd) {
                ad.dispose();
                _loadRewardedAd();
              }
              // If it's a double coins ad, the overridden callback will handle it
            },
          );
        },
        onAdFailedToLoad: (error) {
          // Cancel timeout timer since we got a response (even if failed)
          _adLoadTimeoutTimer?.cancel();
          _isLoadingRewardedAd = false;
          debugPrint('Ad failed to load: $error');
          // Retry after delay
          Future.delayed(const Duration(seconds: 3), () {
            if (mounted) {
              _loadRewardedAd();
            }
          });
        },
      ),
    );
  }

  void _showHint() {
    // Show coin use menu instead of hint selection dialog
    _showCoinUseMenu();
  }

  // Award double coins if ad was fully watched (called when dialog is dismissed)
  void _awardDoubleCoinsIfEarned() {
    if (!mounted) return; // Don't proceed if widget is disposed
    if (_doubleCoinsRewardEarned) {
      // Award additional coins equal to the level reward (doubling the total)
      int coinReward = _getCoinReward(_currentLevel);
      setState(() {
        _coins += coinReward;
      });
      _saveCoins();
      AnalyticsService.setTotalCoins(_coins);
      AnalyticsService.logCoinUse('double_coins_ad', _currentLevel, 0);
      // Play coin sound
      if (mounted) {
        SoundManager.playSound('collect-coin.mp3');
      }

      // Reset flags
      _doubleCoinsRewardEarned = false;
    }
  }

  void _useCoinsForHint() {
    if (!mounted) return; // Don't proceed if widget is disposed
    if (_coins < 20) {
      if (mounted) {
        _showCenterMessage(AppLocalizations.translate('notEnoughCoins'));
      }
      return;
    }

    setState(() {
      _coins -= 20;
    });
    _saveCoins();
    AnalyticsService.setTotalCoins(_coins);
    AnalyticsService.logHintUsed('coins', _currentLevel);
    AnalyticsService.logCoinUse('hint', _currentLevel, 20);
    _revealOneCorrectSquare();
  }

  void _revealOneCorrectSquare() {
    if (!mounted) return; // Don't proceed if widget is disposed
    // Find a random incorrect square and fill it
    final incorrectIndices = <int>[];
    for (int i = 0; i < _sections.length; i++) {
      if (_sections[i].currentColor != _sections[i].originalColor) {
        incorrectIndices.add(i);
      }
    }

    if (incorrectIndices.isNotEmpty) {
      final random = Random();
      final randomIndex =
          incorrectIndices[random.nextInt(incorrectIndices.length)];
      setState(() {
        _sections[randomIndex].currentColor =
            _sections[randomIndex].originalColor;
        _hintsRemaining--;
      });

      // Play paint sound for the hint
      if (mounted) {
        SoundManager.playSound('paint_sound.mp3');
        _showCenterMessage(
          '${AppLocalizations.translate('hintApplied')} ($_hintsRemaining/$_maxHints ${AppLocalizations.translate('remaining')})',
        );
      }
    } else {
      if (mounted) {
        _showCenterMessage(AppLocalizations.translate('allCorrect'));
      }
    }
  }

  void _useCoinsToRevealPattern() {
    if (!mounted) return; // Don't proceed if widget is disposed
    if (_gamePhase != GamePhase.coloring) {
      if (mounted) {
        _showCenterMessage(
          AppLocalizations.translate('revealPatternOnlyColoring'),
        );
      }
      return;
    }

    if (_isPatternRevealed) {
      if (mounted) {
        _showCenterMessage(
          AppLocalizations.translate('patternAlreadyRevealed'),
        );
      }
      return;
    }

    const int cost = 50;
    // Duration based on grid size: 2s for 2x2, 3s for 3x3, 4s for 4x4, 5s for 5x5
    final int durationSeconds = _gridSize + 1;

    if (_coins < cost) {
      if (mounted) {
        _showCenterMessage(AppLocalizations.translate('notEnoughCoins'));
      }
      return;
    }

    if (!mounted) return; // Check again before setState
    setState(() {
      _coins -= cost;
      _isPatternRevealed = true;
    });
    _saveCoins();
    AnalyticsService.setTotalCoins(_coins);
    AnalyticsService.logCoinUse('reveal_pattern', _currentLevel, cost);

    // Store current painted state before revealing (all non-grey colors)
    final Map<int, Color> paintedState = {};
    for (int i = 0; i < _sections.length; i++) {
      final currentColor = _sections[i].currentColor;
      // Store any color that's not grey (user has painted it)
      if (currentColor != Colors.grey.shade400) {
        paintedState[i] = currentColor;
      }
    }

    // Start pattern reveal animation with fade-in
    _patternRevealController.reset();
    _patternRevealController.forward();

    // Temporarily show the original pattern
    setState(() {
      for (var section in _sections) {
        section.currentColor = section.originalColor;
      }
    });

    // Hide pattern after duration with fade-out
    _patternRevealTimer?.cancel();
    _patternRevealTimer = Timer(Duration(seconds: durationSeconds), () {
      if (mounted && _gamePhase == GamePhase.coloring) {
        _patternRevealController.reverse().then((_) {
          if (mounted && _gamePhase == GamePhase.coloring) {
            setState(() {
              _isPatternRevealed = false;
              // Restore: painted sections get their painted color, unpainted get grey
              for (int i = 0; i < _sections.length; i++) {
                if (paintedState.containsKey(i)) {
                  // Restore the color the user painted
                  _sections[i].currentColor = paintedState[i]!;
                } else {
                  // Restore to grey (unpainted)
                  _sections[i].currentColor = Colors.grey.shade400;
                }
              }
            });
          }
        });
      }
    });

    // Show countdown dialog
    _showCountdownDialog(durationSeconds);
  }

  // New power-up: Lock a correctly placed square
  void _useCoinsToLockSquare() {
    if (_gamePhase != GamePhase.coloring) {
      _showCenterMessage(AppLocalizations.translate('lockOnlyColoring'));
      return;
    }

    // Find squares that are correctly colored but not yet locked
    final correctUnlockedIndices = <int>[];
    for (int i = 0; i < _sections.length; i++) {
      if (_sections[i].currentColor == _sections[i].originalColor &&
          !_lockedSquares.contains(i) &&
          _sections[i].currentColor != Colors.grey.shade400) {
        correctUnlockedIndices.add(i);
      }
    }

    if (correctUnlockedIndices.isEmpty) {
      _showCenterMessage(AppLocalizations.translate('noSquaresToLock'));
      return;
    }

    const int cost = 25;
    if (_coins < cost) {
      _showCenterMessage(AppLocalizations.translate('notEnoughCoins'));
      return;
    }

    // Lock one random correct square
    final random = Random();
    final indexToLock =
        correctUnlockedIndices[random.nextInt(correctUnlockedIndices.length)];

    if (!mounted) return; // Don't proceed if widget is disposed
    setState(() {
      _coins -= cost;
      _lockedSquares.add(indexToLock);
    });
    _saveCoins();
    AnalyticsService.setTotalCoins(_coins);
    AnalyticsService.logCoinUse('lock_square', _currentLevel, cost);

    if (mounted) {
      SoundManager.playSound('success-1-6297.mp3');
      _showCenterMessage(AppLocalizations.translate('squareLocked'));
    }
  }

  void _showCoinUseMenu() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lightbulb, color: Colors.amber, size: 28),
            const SizedBox(width: 12),
            Text(
              AppLocalizations.translate('hint'),
              style: const TextStyle(
                fontFamily: 'LXGWMarkerGothic',
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.amber.shade200),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.account_balance_wallet,
                      color: Colors.amber,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${AppLocalizations.translate('currentCoins')}: $_coins',
                      style: const TextStyle(
                        fontFamily: 'LXGWMarkerGothic',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Hint option (coloring phase)
              if (_gamePhase == GamePhase.coloring)
                _buildCoinUseOption(
                  icon: Icons.format_paint,
                  title: _hintsRemaining > 0
                      ? '${AppLocalizations.translate('fillSquare')} ($_hintsRemaining)'
                      : AppLocalizations.translate('fillSquare'),
                  description: AppLocalizations.translate('hintDescription'),
                  cost: 20,
                  enabled: _hintsRemaining > 0,
                  onTap: () {
                    Navigator.pop(context);
                    _useCoinsForHint();
                  },
                ),
              // Lock Square option (coloring phase) - 25 coins
              if (_gamePhase == GamePhase.coloring)
                _buildCoinUseOption(
                  icon: Icons.lock,
                  title: AppLocalizations.translate('lockSquare'),
                  description: AppLocalizations.translate(
                    'lockSquareDescription',
                  ),
                  cost: 25,
                  onTap: () {
                    Navigator.pop(context);
                    _useCoinsToLockSquare();
                  },
                ),
              // Reveal Pattern option (coloring phase) - 50 coins
              if (_gamePhase == GamePhase.coloring && !_isPatternRevealed)
                _buildCoinUseOption(
                  icon: Icons.visibility,
                  title: AppLocalizations.translate('revealPattern'),
                  description: AppLocalizations.translate(
                    'revealPatternDescription',
                  ),
                  cost: 50,
                  onTap: () {
                    Navigator.pop(context);
                    _useCoinsToRevealPattern();
                  },
                ),
              if (_gamePhase == GamePhase.finished)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    AppLocalizations.translate('noCoinUsesAvailable'),
                    style: const TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 14,
                      color: Colors.grey,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              AppLocalizations.translate('close'),
              style: const TextStyle(
                fontFamily: 'LXGWMarkerGothic',
                fontSize: 16,
              ),
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              _showShop();
            },
            icon: const Icon(Icons.shopping_cart, size: 20),
            label: Text(
              AppLocalizations.translate('buyCoins'),
              style: const TextStyle(
                fontFamily: 'LXGWMarkerGothic',
                fontSize: 16,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoinUseOption({
    required IconData icon,
    required String title,
    required String description,
    required int cost,
    required VoidCallback onTap,
    bool enabled = true,
  }) {
    final bool canAfford = _coins >= cost && enabled;
    return InkWell(
      onTap: canAfford ? onTap : null,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: canAfford ? Colors.blue.shade50 : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: canAfford ? Colors.blue.shade200 : Colors.grey.shade300,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: canAfford ? Colors.blue : Colors.grey, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: canAfford ? Colors.black87 : Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 12,
                      color: canAfford ? Colors.grey.shade700 : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: canAfford ? Colors.amber : Colors.grey,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '$cost',
                style: const TextStyle(
                  fontFamily: 'LXGWMarkerGothic',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCountdownDialog(int durationSeconds) {
    // Show the dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black26,
      builder: (context) => _CountdownDialog(
        initialCount: durationSeconds,
        onComplete: () {
          Navigator.of(context).pop();
        },
      ),
    );
  }

  void _showCenterMessage(String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black26,
      builder: (context) => Align(
        alignment: Alignment.bottomCenter,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(24),
            margin: const EdgeInsets.only(bottom: 40, left: 40, right: 40),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message,
                  style: const TextStyle(
                    fontFamily: 'LXGWMarkerGothic',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    AppLocalizations.translate('understand'),
                    style: const TextStyle(
                      fontFamily: 'LXGWMarkerGothic',
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _phaseTimer?.cancel();
    _backgroundTimer?.cancel();
    _patternRevealTimer?.cancel();
    _adLoadTimeoutTimer?.cancel();
    _countdownTimer?.cancel();
    _animationController.dispose();
    _phaseTransitionController.dispose();
    _gridFadeController.dispose();
    _answerRevealController.dispose();
    _colorPaletteController.dispose();
    _patternRevealController.dispose();
    // Dispose cell animation controllers
    for (var controller in _cellScaleControllers.values) {
      controller.dispose();
    }
    for (var controller in _cellPaintControllers.values) {
      controller.dispose();
    }
    _cellScaleControllers.clear();
    _cellPaintControllers.clear();
    _rewardedAd?.dispose();
    super.dispose();
  }

  void _showSettingsDialog() {
    // Pause timer during settings navigation
    final wasInMemorizingPhase =
        _gamePhase == GamePhase.memorizing && _memorizingTime > 0;
    if (wasInMemorizingPhase) {
      _pauseMemorizingTimer();
    }

    Navigator.push(
      context,
      FadePageRoute(
        page: SettingsPage(
          onLanguageChanged: () {
            setState(
              () {},
            ); // Language is already set before this callback is called
          },
          onShowTutorial: () => showTutorialDialog(context),
        ),
      ),
    ).then((_) {
      // Resume timer when returning from settings
      if (wasInMemorizingPhase && mounted) {
        _resumeMemorizingTimer();
      }
    });
  }

  void _showShop() {
    // Pause timer during shop navigation
    final wasInMemorizingPhase =
        _gamePhase == GamePhase.memorizing && _memorizingTime > 0;
    if (wasInMemorizingPhase) {
      _pauseMemorizingTimer();
    }

    Navigator.push(
      context,
      FadePageRoute(
        page: ShoppingCartPage(
          coins: _coins,
          purchaseService: _purchaseService,
          purchasesInitialized: _purchasesInitialized,
          onCoinsUpdated: (newCoins) {
            setState(() {
              _coins = newCoins;
            });
          },
        ),
      ),
    ).then((_) {
      // Reload coins when returning from shop page
      _loadCoins();
      // Resume timer when returning from shop
      if (wasInMemorizingPhase && mounted) {
        _resumeMemorizingTimer();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            AppLocalizations.translate('appTitle'),
            style: const TextStyle(
              fontFamily: 'LXGWMarkerGothic',
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 21,
              shadows: [
                Shadow(
                  blurRadius: 10.0,
                  color: Colors.black,
                  offset: Offset(2, 2),
                ),
              ],
            ),
          ),
        ),
        centerTitle: true,
        titleSpacing: 0,
        elevation: 0,
        backgroundColor: Colors.black.withOpacity(0.3),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: _showSettingsDialog,
          ),
        ],
        iconTheme: const IconThemeData(
          color: Colors.white,
          shadows: [
            Shadow(blurRadius: 10.0, color: Colors.black, offset: Offset(2, 2)),
          ],
        ),
      ),
      body: Stack(
        children: [
          // Lottie animation background
          Positioned.fill(
            child: Lottie.asset(
              'assets/animations/Background_shooting_star.json',
              fit: BoxFit.cover,
              repeat: true,
              errorBuilder: (context, error, stackTrace) {
                // Fallback to a gradient background if Lottie fails
                debugPrint(
                  'Lottie error: $error',
                ); // Log the error for debugging
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.purple.shade900,
                        Colors.purple.shade700,
                        Colors.deepPurple.shade900,
                        Colors.black,
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Content overlay
          SafeArea(
            child: Container(
              margin: EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 4),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.8),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Level and Phase Display
                  Column(
                    children: [
                      // Level and Streak Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (widget.isDailyLevel)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    const Color(0xFF87CEEB), // Sky blue
                                    const Color(0xFF4169E1), // Royal blue
                                    const Color(0xFF228B22), // Forest green
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFF00BFFF,
                                    ).withOpacity(0.5),
                                    blurRadius: 8,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    AppLocalizations.translate(
                                      'dailyChallenge',
                                    ),
                                    style: const TextStyle(
                                      fontFamily: 'LXGWMarkerGothic',
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            Text(
                              '⭐ ${AppLocalizations.translate('level')} $_currentLevel',
                              style: const TextStyle(
                                fontFamily: 'LXGWMarkerGothic',
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.purple,
                              ),
                            ),
                          if (_perfectStreak > 0) ...[
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Colors.orange, Colors.red],
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.local_fire_department,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '$_perfectStreak',
                                    style: const TextStyle(
                                      fontFamily: 'LXGWMarkerGothic',
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      // Modifier indicator
                      if (_activeModifiers.isNotEmpty)
                        Container(
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width * 0.9,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.deepPurple.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.deepPurple.withOpacity(0.5),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.shuffle,
                                color: Colors.deepPurple,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  _getModifierDisplayName(),
                                  style: const TextStyle(
                                    fontFamily: 'LXGWMarkerGothic',
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.deepPurple,
                                  ),
                                  overflow: TextOverflow.visible,
                                  softWrap: true,
                                ),
                              ),
                            ],
                          ),
                        ),
                      const SizedBox(height: 8),
                      if (_gamePhase == GamePhase.memorizing) ...[
                        Text(
                          AppLocalizations.translate('memorize'),
                          style: const TextStyle(
                            fontFamily: 'LXGWMarkerGothic',
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.green,
                          ),
                        ),
                        // Show memorization countdown timer
                        if (_memorizingTime > 0) ...[
                          const SizedBox(height: 8),
                          Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: _isTimerPaused
                                    ? Colors.blue.withOpacity(0.7)
                                    : _memorizingTime <= 3
                                    ? Colors.red.withOpacity(0.8)
                                    : _memorizingTime <= 5
                                    ? Colors.orange.withOpacity(0.7)
                                    : Colors.green.withOpacity(0.7),
                                borderRadius: BorderRadius.circular(12),
                                boxShadow:
                                    _memorizingTime <= 3 && !_isTimerPaused
                                    ? [
                                        BoxShadow(
                                          color: Colors.red.withOpacity(0.5),
                                          blurRadius: 10,
                                          spreadRadius: 2,
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    _isTimerPaused ? Icons.pause : Icons.timer,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '$_memorizingTime',
                                    style: TextStyle(
                                      fontFamily: 'LXGWMarkerGothic',
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ] else if (_gamePhase == GamePhase.coloring) ...[
                        Text(
                          AppLocalizations.translate('colorSquares'),
                          style: const TextStyle(
                            fontFamily: 'LXGWMarkerGothic',
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.green,
                          ),
                        ),
                        // Show countdown timer if countdown modifier is active
                        if (_activeModifiers.contains(
                          ChallengeModifier.countdown,
                        )) ...[
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _countdownTimeLeft <= 5
                                  ? Colors.red.withOpacity(0.8)
                                  : Colors.orange.withOpacity(0.7),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.timer,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '$_countdownTimeLeft',
                                  style: TextStyle(
                                    fontFamily: 'LXGWMarkerGothic',
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Game Grid
                  Expanded(
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: AnimatedBuilder(
                        animation: Listenable.merge([
                          _gridFadeController,
                          _patternRevealController,
                          _phaseTransitionController,
                        ]),
                        builder: (context, child) {
                          final gridOpacity = _gridFadeAnimation?.value ?? 1.0;
                          final patternOpacity = _isPatternRevealed
                              ? (_patternRevealOpacity?.value ?? 1.0)
                              : 1.0;
                          final phaseOpacity =
                              _phaseTransitionOpacity?.value ?? 1.0;
                          final phaseScale =
                              _phaseTransitionScale?.value ?? 1.0;
                          return Opacity(
                            opacity:
                                gridOpacity * patternOpacity * phaseOpacity,
                            child: Transform.scale(
                              scale: phaseScale,
                              child: child,
                            ),
                          );
                        },
                        child: GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: _gridSize,
                                crossAxisSpacing: 4,
                                mainAxisSpacing: 4,
                              ),
                          itemCount: _sections.length,
                          itemBuilder: (context, index) {
                            // Get animation controllers for this cell
                            final scaleController =
                                _cellScaleControllers[index];
                            final paintController =
                                _cellPaintControllers[index];

                            // Create scale animation if controller exists
                            Animation<double>? scaleAnimation;
                            if (scaleController != null) {
                              scaleAnimation =
                                  Tween<double>(begin: 1.0, end: 1.15).animate(
                                    CurvedAnimation(
                                      parent: scaleController,
                                      curve: Curves.easeOut,
                                    ),
                                  );
                            }

                            // Create paint fill animation if controller exists
                            Animation<double>? paintAnimation;
                            if (paintController != null) {
                              paintAnimation =
                                  Tween<double>(begin: 0.0, end: 1.0).animate(
                                    CurvedAnimation(
                                      parent: paintController,
                                      curve: Curves.easeInOut,
                                    ),
                                  );
                            }

                            final isLocked = _lockedSquares.contains(index);
                            // Hide pattern when timer is paused during memorizing phase
                            final displayColor =
                                (_isTimerPaused &&
                                    _gamePhase == GamePhase.memorizing)
                                ? Colors.grey.shade400
                                : _sections[index].currentColor;
                            final cellWidget = GestureDetector(
                              onTap:
                                  _isPatternRevealed ||
                                      isLocked ||
                                      _isCheckingAnswer
                                  ? null
                                  : () => _paintSection(index),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                curve: Curves.easeInOut,
                                decoration: BoxDecoration(
                                  color: displayColor,
                                  border: Border.all(
                                    color: isLocked
                                        ? Colors.amber
                                        : _isRevealingAnswer &&
                                              _cellCorrectness.containsKey(
                                                index,
                                              )
                                        ? (_cellCorrectness[index]!
                                              ? Colors.green
                                              : Colors.red)
                                        : Colors.black26,
                                    width: isLocked
                                        ? 3
                                        : _isRevealingAnswer &&
                                              _cellCorrectness.containsKey(
                                                index,
                                              )
                                        ? 3
                                        : 2,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: isLocked
                                      ? [
                                          BoxShadow(
                                            color: Colors.amber.withOpacity(
                                              0.5,
                                            ),
                                            blurRadius: 8,
                                            spreadRadius: 2,
                                          ),
                                        ]
                                      : paintAnimation != null &&
                                            paintAnimation.value > 0
                                      ? [
                                          BoxShadow(
                                            color: _sections[index].currentColor
                                                .withOpacity(
                                                  0.5 * paintAnimation.value,
                                                ),
                                            blurRadius:
                                                8 * paintAnimation.value,
                                            spreadRadius:
                                                2 * paintAnimation.value,
                                          ),
                                        ]
                                      : null,
                                ),
                                child: Stack(
                                  children: [
                                    // Paint fill animation overlay
                                    if (paintAnimation != null &&
                                        paintAnimation.value < 1.0)
                                      Positioned.fill(
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          child: Container(
                                            color: _selectedPaintColor
                                                ?.withOpacity(
                                                  0.3 *
                                                      (1 -
                                                          paintAnimation.value),
                                                ),
                                          ),
                                        ),
                                      ),
                                    // Locked indicator
                                    if (isLocked)
                                      const Center(
                                        child: Icon(
                                          Icons.lock,
                                          color: Colors.amber,
                                          size: 20,
                                        ),
                                      ),
                                    // Correctness indicator
                                    if (_isRevealingAnswer &&
                                        _cellCorrectness.containsKey(index))
                                      Center(
                                        child: AnimatedOpacity(
                                          opacity: _cellCorrectness[index]!
                                              ? 1.0
                                              : 0.7,
                                          duration: const Duration(
                                            milliseconds: 300,
                                          ),
                                          child: Icon(
                                            _cellCorrectness[index]!
                                                ? Icons.check_circle
                                                : Icons.close,
                                            color: Colors.black,
                                            size: 24,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );

                            // Wrap with scale animation if available
                            if (scaleAnimation != null) {
                              return AnimatedBuilder(
                                animation: scaleAnimation,
                                builder: (context, child) {
                                  return Transform.scale(
                                    scale: scaleAnimation!.value,
                                    child: cellWidget,
                                  );
                                },
                              );
                            }

                            return cellWidget;
                          },
                        ),
                      ),
                    ),
                  ),

                  // Color Palette (only show during coloring phase)
                  if (_gamePhase == GamePhase.coloring) ...[
                    const SizedBox(height: 16),
                    Text(
                      AppLocalizations.translate('selectColor'),
                      style: const TextStyle(
                        fontFamily: 'LXGWMarkerGothic',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      alignment: WrapAlignment.center,
                      children: _availableColors.map((color) {
                        bool isSelected = _selectedPaintColor == color;
                        return GestureDetector(
                          onTap: _isPatternRevealed
                              ? null
                              : () {
                                  setState(() {
                                    _selectedPaintColor = color;
                                  });
                                  // Animate color selection
                                  _colorPaletteController
                                      .forward(from: 0.0)
                                      .then((_) {
                                        _colorPaletteController.reverse();
                                      });
                                },
                          child: AnimatedBuilder(
                            animation: _colorPaletteController,
                            builder: (context, child) {
                              final scale = isSelected
                                  ? _colorPaletteScale?.value ?? 1.0
                                  : 1.0;
                              final glowIntensity = isSelected
                                  ? _colorPaletteController.value
                                  : 0.0;
                              return Transform.scale(
                                scale: scale,
                                child: Container(
                                  width: 42,
                                  height: 42,
                                  decoration: BoxDecoration(
                                    color: color,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isSelected
                                          ? Colors.black
                                          : Colors.transparent,
                                      width: 3,
                                    ),
                                    boxShadow: isSelected
                                        ? [
                                            BoxShadow(
                                              color: color.withOpacity(
                                                0.6 * (1 - glowIntensity),
                                              ),
                                              blurRadius:
                                                  10 + (6 * glowIntensity),
                                              spreadRadius:
                                                  2 + (1.5 * glowIntensity),
                                            ),
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.3,
                                              ),
                                              blurRadius: 6,
                                              spreadRadius: 1.5,
                                            ),
                                          ]
                                        : null,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: _showHint,
                          icon: const Icon(Icons.lightbulb, size: 20),
                          label: Text(
                            AppLocalizations.translate('hint'),
                            style: const TextStyle(
                              fontFamily: 'LXGWMarkerGothic',
                              fontSize: 16,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton.icon(
                          onPressed: _checkAnswer,
                          icon: const Icon(Icons.check_circle),
                          label: Text(
                            AppLocalizations.translate('submit'),
                            style: const TextStyle(
                              fontFamily: 'LXGWMarkerGothic',
                              fontSize: 18,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 16,
                            ),
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                  // Challenge button for unlimited time memorizing phase
                  if (_gamePhase == GamePhase.memorizing &&
                      _memorizingTime == -1) ...[
                    const SizedBox(height: 16),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          SoundManager.playSound(
                            'click-buttons-ui-menu-sounds-effects-button-7-203601.mp3',
                          );
                          _startColoringPhase();
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 38,
                            vertical: 16,
                          ),
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                        ),
                        child: Text(
                          AppLocalizations.translate('challenge'),
                          style: const TextStyle(
                            fontFamily: 'LXGWMarkerGothic',
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                  // Start button for timed memorizing phase
                  if (_gamePhase == GamePhase.memorizing &&
                      _memorizingTime > 0) ...[
                    const SizedBox(height: 16),
                    Center(
                      child: ElevatedButton.icon(
                        onPressed: _startEarly,
                        icon: const Icon(Icons.play_arrow, size: 20),
                        label: Text(
                          AppLocalizations.translate('start'),
                          style: const TextStyle(
                            fontFamily: 'LXGWMarkerGothic',
                            fontSize: 16,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Ending Page - Shown after completing all levels
class EndingPage extends StatefulWidget {
  const EndingPage({super.key});

  @override
  State<EndingPage> createState() => _EndingPageState();
}

class _EndingPageState extends State<EndingPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeInAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _fadeInAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );

    _controller.forward();

    // Play success sound
    SoundManager.playSound('success-1-6297.mp3');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Fallback background color
      body: Stack(
        children: [
          // Background animation
          Positioned.fill(
            child: Lottie.asset(
              'assets/animations/Background_shooting_star.json',
              fit: BoxFit.cover,
              repeat: true,
              errorBuilder: (context, error, stackTrace) {
                // Fallback to a gradient background if Lottie fails
                debugPrint(
                  'Lottie error: $error',
                ); // Log the error for debugging
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.purple.shade900,
                        Colors.purple.shade700,
                        Colors.deepPurple.shade900,
                        Colors.black,
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Content
          SafeArea(
            child: Center(
              child: FadeTransition(
                opacity: _fadeInAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Brain animation
                        // Brain animation
                        SizedBox(
                          width: 200,
                          height: 200,
                          child: Lottie.asset(
                            'assets/animations/working_brain.json',
                            fit: BoxFit.contain,
                            repeat: true,
                            errorBuilder: (context, error, stackTrace) {
                              // Fallback icon if Lottie fails
                              debugPrint(
                                'Lottie error: $error',
                              ); // Log the error for debugging
                              return const Icon(
                                Icons.psychology,
                                size: 200,
                                color: Colors.white,
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 30),
                        // Title
                        Text(
                          AppLocalizations.translate('endingTitle'),
                          style: const TextStyle(
                            fontFamily: 'LXGWMarkerGothic',
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                blurRadius: 10.0,
                                color: Colors.black45,
                                offset: Offset(2, 2),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        // Thank you message
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                AppLocalizations.translate('endingMessage'),
                                style: const TextStyle(
                                  fontFamily: 'LXGWMarkerGothic',
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.purple,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 15),
                              Text(
                                AppLocalizations.translate('endingSubMessage'),
                                style: const TextStyle(
                                  fontFamily: 'LXGWMarkerGothic',
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.deepPurple,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),
                        // Back to Home button
                        ElevatedButton.icon(
                          onPressed: () {
                            SoundManager.playSound(
                              'click-buttons-ui-menu-sounds-effects-button-7-203601.mp3',
                            );
                            Navigator.pushAndRemoveUntil(
                              context,
                              FadePageRoute(page: const HomePage()),
                              (route) => false,
                            );
                          },
                          icon: const Icon(Icons.home, size: 28),
                          label: Text(
                            AppLocalizations.translate('backToHome'),
                            style: const TextStyle(
                              fontFamily: 'LXGWMarkerGothic',
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 40,
                              vertical: 20,
                            ),
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.purple,
                            elevation: 8,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
