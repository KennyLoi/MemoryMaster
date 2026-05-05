// ============================================
// Memory Master Landing Page - Language Switching
// ============================================

// Translation data
const translations = {
  en: {
    title: "Memory Master",
    tagline: "Memorize. Rebuild. Master.",
    description: "Memorize the colors, rebuild the grid, and beat tricky anomaly twists across 120 levels.",
    coming_soon: "Coming Soon",
    features_title: "Features",
    feature_1_title: "120 Levels",
    feature_1_desc: "Progress through 3 grid sizes: 2×2, 3×3, and 4×4. Each size brings new challenges!",
    feature_2_title: "Anomaly Twists",
    feature_2_desc: "Face mirror, rotation, countdown, and more color challenges that keep your brain guessing.",
    feature_3_title: "Daily Challenge",
    feature_3_desc: "Themed daily levels with Speed, Rotation, Complex modes and coin rewards.",
    feature_4_title: "Power-ups",
    feature_4_desc: "Reveal hints, extend time, lock correct squares, and more to help you succeed.",
    feature_5_title: "Streak Rewards",
    feature_5_desc: "Build win streaks to earn bonus coin multipliers up to 2×!",
    feature_6_title: "Multi-language",
    feature_6_desc: "Play in English, 简体中文, or 繁體中文 - your choice!",
    how_to_play_title: "How to Play",
    step_1_title: "Memorize",
    step_1_desc: "Study the colorful grid pattern carefully before it fades away.",
    step_2_title: "Rebuild",
    step_2_desc: "Select colors from the palette and tap squares to recreate the pattern.",
    step_3_title: "Master",
    step_3_desc: "Complete all 120 levels and conquer the anomaly challenges!",
    privacy_policy: "Privacy Policy",
    terms: "Terms of Service"
  },
  "zh-cn": {
    title: "记忆大师",
    tagline: "记住。重建。精通。",
    description: "记住颜色，重建网格，挑战120个关卡中的各种异常变化！",
    coming_soon: "即将推出",
    features_title: "游戏特色",
    feature_1_title: "120个关卡",
    feature_1_desc: "挑战3种网格尺寸：2×2、3×3和4×4。每种尺寸都有新挑战！",
    feature_2_title: "异常变化",
    feature_2_desc: "面对镜像、旋转、倒计时等挑战，让你的大脑不断猜测。",
    feature_3_title: "每日挑战",
    feature_3_desc: "主题每日关卡，包含速度、旋转、复杂模式和金币奖励。",
    feature_4_title: "道具加成",
    feature_4_desc: "揭示提示、延长时间、锁定正确方块等，助你成功。",
    feature_5_title: "连胜奖励",
    feature_5_desc: "建立连胜记录，获得高达2倍的金币奖励！",
    feature_6_title: "多语言支持",
    feature_6_desc: "支持English、简体中文、繁體中文三种语言！",
    how_to_play_title: "游戏玩法",
    step_1_title: "记忆",
    step_1_desc: "在图案消失前仔细观察彩色网格图案。",
    step_2_title: "重建",
    step_2_desc: "从调色板选择颜色，点击方块重新创建图案。",
    step_3_title: "精通",
    step_3_desc: "完成全部120个关卡，征服异常挑战！",
    privacy_policy: "隐私政策",
    terms: "服务条款"
  },
  "zh-tw": {
    title: "記憶大師",
    tagline: "記住。重建。精通。",
    description: "記住顏色，重建網格，挑戰120個關卡中的各種異常變化！",
    coming_soon: "即將推出",
    features_title: "遊戲特色",
    feature_1_title: "120個關卡",
    feature_1_desc: "挑戰3種網格尺寸：2×2、3×3和4×4。每種尺寸都有新挑戰！",
    feature_2_title: "異常變化",
    feature_2_desc: "面對鏡像、旋轉、倒計時等挑戰，讓你的大腦不斷猜測。",
    feature_3_title: "每日挑戰",
    feature_3_desc: "主題每日關卡，包含速度、旋轉、複雜模式和金幣獎勵。",
    feature_4_title: "道具加成",
    feature_4_desc: "揭示提示、延長時間、鎖定正確方塊等，助你成功。",
    feature_5_title: "連勝獎勵",
    feature_5_desc: "建立連勝記錄，獲得高達2倍的金幣獎勵！",
    feature_6_title: "多語言支援",
    feature_6_desc: "支援English、简体中文、繁體中文三種語言！",
    how_to_play_title: "遊戲玩法",
    step_1_title: "記憶",
    step_1_desc: "在圖案消失前仔細觀察彩色網格圖案。",
    step_2_title: "重建",
    step_2_desc: "從調色盤選擇顏色，點擊方塊重新建立圖案。",
    step_3_title: "精通",
    step_3_desc: "完成全部120個關卡，征服異常挑戰！",
    privacy_policy: "隱私政策",
    terms: "服務條款"
  }
};

// Current language
let currentLang = 'en';

// Initialize on DOM ready
document.addEventListener('DOMContentLoaded', function() {
  // Load saved language from localStorage
  const savedLang = localStorage.getItem('memory_master_lang');
  if (savedLang && translations[savedLang]) {
    currentLang = savedLang;
  } else {
    // Try to detect browser language
    const browserLang = navigator.language.toLowerCase();
    if (browserLang.includes('zh-cn') || browserLang === 'zh-hans') {
      currentLang = 'zh-cn';
    } else if (browserLang.includes('zh-tw') || browserLang.includes('zh-hk') || browserLang === 'zh-hant') {
      currentLang = 'zh-tw';
    }
  }
  
  // Apply initial language
  applyLanguage(currentLang);
  updateLanguageButtons(currentLang);
  
  // Add click handlers to language buttons
  const langButtons = document.querySelectorAll('.lang-btn');
  langButtons.forEach(button => {
    button.addEventListener('click', function() {
      const lang = this.getAttribute('data-lang');
      switchLanguage(lang);
    });
  });
});

// Switch language function
function switchLanguage(lang) {
  if (!translations[lang]) return;
  
  currentLang = lang;
  localStorage.setItem('memory_master_lang', lang);
  
  applyLanguage(lang);
  updateLanguageButtons(lang);
  
  // Update HTML lang attribute
  document.documentElement.lang = lang === 'zh-cn' ? 'zh-Hans' : (lang === 'zh-tw' ? 'zh-Hant' : 'en');
}

// Apply translations to all elements
function applyLanguage(lang) {
  const langData = translations[lang];
  if (!langData) return;
  
  // Find all elements with data-i18n attribute
  const elements = document.querySelectorAll('[data-i18n]');
  elements.forEach(element => {
    const key = element.getAttribute('data-i18n');
    if (langData[key]) {
      element.textContent = langData[key];
    }
  });
  
  // Update page title
  document.title = `${langData.title} - Color Pattern Memory Game`;
}

// Update language button active states
function updateLanguageButtons(activeLang) {
  const langButtons = document.querySelectorAll('.lang-btn');
  langButtons.forEach(button => {
    const buttonLang = button.getAttribute('data-lang');
    if (buttonLang === activeLang) {
      button.classList.add('active');
    } else {
      button.classList.remove('active');
    }
  });
}

// Smooth scroll for anchor links (if any)
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
  anchor.addEventListener('click', function(e) {
    e.preventDefault();
    const target = document.querySelector(this.getAttribute('href'));
    if (target) {
      target.scrollIntoView({
        behavior: 'smooth',
        block: 'start'
      });
    }
  });
});
