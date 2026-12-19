import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'app_language.dart';

/// GHARAR Multi-Language Localization Engine
/// Supports English 🇬🇧, Türkçe 🇹🇷, العربية 🇸🇦, فارسی 🇮🇷, Deutsch 🇩🇪, Español 🇪🇸, Français 🇫🇷, Italiano 🇮🇹
/// Preserves warmth, emotional nuance, and romantic intimacy across all cultures and scripts (LTR & RTL).
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  bool get isRtl => locale.languageCode == 'ar' || locale.languageCode == 'fa';
  bool get isTurkish => locale.languageCode == 'tr';
  bool get isArabic => locale.languageCode == 'ar';
  bool get isFarsi => locale.languageCode == 'fa';
  bool get isGerman => locale.languageCode == 'de';
  bool get isSpanish => locale.languageCode == 'es';
  bool get isFrench => locale.languageCode == 'fr';
  bool get isItalian => locale.languageCode == 'it';

  TextDirection get textDirection =>
      isRtl ? TextDirection.rtl : TextDirection.ltr;

  static final Map<String, Map<String, String>> _localizedValues = {
    // ==========================================
    // 🇬🇧 ENGLISH
    // ==========================================
    'en': {
      'appName': 'GHARAR',
      'appTagline': 'A Sanctuary for Two',
      'welcomeBack': 'Welcome back',
      'save': 'Save',
      'cancel': 'Cancel',
      'close': 'Close',
      'streakDays': 'Days Connection Streak',
      'streakTitle': 'Connection Streak',
      'partner': 'Partner',
      'you': 'You',

      // Navigation

      // Onboarding
      'enterYourName': 'Enter your first name',
      'relationshipStage': 'Where is your relationship right now?',
      'stageDating': 'Dating & Exploring',
      'stageEngaged': 'Engaged & Planning',
      'stageNewlywed': 'Newlyweds (1st Years)',
      'stageLongTerm': 'Long-term Partners',
      'stageMarriedWithKids': 'Married with Children',
      'stageLongDistance': 'Long Distance Lovers',
      'goalDeeperConversations': 'Deeper Conversations',
      'goalSpontaneousRomance': 'Spontaneous Romance',
      'goalUnderstandingNeeds': 'Understanding Emotional Needs',
      'goalFuturePlanning': 'Aligning on Future Dreams',
      'goalFunAdventures': 'Playful Fun & Adventures',
      'goalConflictResolution': 'Gentle Conflict Resolution',

      // Partner Invite

      // Home Dashboard
      'daysUntil': 'days left',

      // Daily Question

      // Discover & Quizzes

      // Couple Activities

      // Memories & Journal

      // AI Relationship Companion "Noor"
      'noorTitle': 'Noor • Relationship Companion',

      // Profile & Settings
      'unlinkPartner': 'Unlink Partner',

      // Authentication & Apple ID
      'signInWithApple': 'Sign in with Apple',
      'emailHint': 'name@example.com',
      'passwordHint': 'Password (min. 6 characters)',
      'authContinue': 'Enter Sanctuary ➔',
      'signInTab': 'Sign In',
      'registerTab': 'New Account',
      'authAccountInfo': 'Connected Account',
      'signOutBtn': 'Sign Out',
      'signOutConfirm': 'Are you sure you want to sign out?',
      'emailRequired': 'Please enter your email address',
      'nameRequired': 'Please enter your name',
      'passwordRequired': 'Password must be at least 6 characters',
      'invalidEmail': 'Please enter a valid email address',
      'loginTitle': 'Login',
      'registerTitle': 'Create Account',
      'continueWithGoogle': 'Continue with Google',
      'continueAsGuest': 'Continue As Guest',
      'forgotPassword': 'Forgot Password?',
      'needAccount': 'Need an account? ',
      'alreadyHaveAccount': 'Already have an account? ',
      'or': 'or',
      // Distance mode, visual notes & home widget
      'distanceTitle': 'OUR DISTANCE',
      'distanceTogether': 'Close by',
      'distanceLong': 'Long distance',
      'togetherHeadline': 'Same city, same sky',
      'togetherRitualLabel': 'Tonight\'s tiny ritual',
      'togetherRitual1':
          'Cook one new recipe together, phones left in another room.',
      'togetherRitual2':
          'Take a 20-minute walk and share one thing that made you smile today.',
      'togetherRitual3':
          'Slow-dance in the kitchen to the first song you both loved.',
      'togetherRitual4':
          'Write three things you appreciate about each other and swap notes.',
      'togetherNextIdea': 'Another idea',
      'ldrPartnerTime': '{name} right now',
      'ldrSetTimezone': 'Set time zone',
      'ldrUntilMeeting': 'Until we meet',
      'ldrDaysLeft': '{days} days',
      'ldrMeetingToday': 'Today! 🎉',
      'ldrSetMeeting': 'Pick reunion date',
      'noteModeText': 'Write',
      'noteModeDraw': 'Handwrite',
      'noteModePhoto': 'Photo',
      'drawHint': 'Write or draw with your finger',
      'drawUndo': 'Undo',
      'drawClear': 'Clear',
      'photoCamera': 'Camera',
      'photoGallery': 'Gallery',
      'photoCaptionHint': 'Add a short caption (optional)',
      'visualNoteEmpty': 'Draw something or pick a photo first.',
      'visualNoteSaveError': 'Couldn\'t save your note. Please try again.',
      'photoPickError': 'Couldn\'t open the photo. Please try again.',
      'visualNoteSend': 'Send to their home screen 📲',
      'visualNoteSent':
          'Sent! It will appear on {name}\'s home screen widget 📲',
      'widgetFrom': 'From {name}',
      'widgetAddToHome': 'Add widget to home screen',
      // Navigation (3 tabs)
      'navToday': 'Today',
      'navExplore': 'Explore',
      'navUs': 'Us',
      'themeTitle': 'Appearance',
      'themeSystem': 'System',
      'themeLight': 'Light',
      'themeDark': 'Dark',
      'themeToggle': 'Switch light/dark theme',
      'unlinkBtn': 'Disconnect from partner',
      'unlinkConfirm':
          'Your partner will be removed from your shared space. You both keep the memories you have so far, and you get a new invite code.',
      'unlinkAction': 'Disconnect',
      'unlinkCancel': 'Cancel',
      'unlinkDone': 'Disconnected. Share your new code whenever you are ready.',
      'pairNeedsSignIn': 'Sign in with Google to connect with your partner.',
      'pairInvalidCode':
          "That code doesn't match any couple. Check it and try again.",
      'pairOwnCode':
          "That's your own code. Share it with your partner instead.",
      'pairCoupleFull': 'This couple already has two partners.',
      'pairFailed':
          "Couldn't connect right now. Check your internet and try again.",
      'pairOfflineHint':
          'Your partner can use this code once you sign in with Google.',
      'exploreGames': 'Games',
      'exploreDates': 'Dates',
      'exploreMemories': 'Memories',
      // Names
      'nameYou': 'You',
      'nameYourSoulmate': 'Your Soulmate',
      // Surprise generator
      'surpriseTitle': 'Romantic Surprise Generator',
      'surpriseSubtitle':
          'A gentle, spontaneous gesture to make your partner smile today!',
      'surpriseRollAnother': 'Roll Another Surprise 🎲',
      'surpriseKeepIdea': 'I Love This Idea, Close',
      'surpriseIdea1':
          'Write 3 reasons you love them on small sticky notes and place them in their shoe, laptop, and coat pocket.',
      'surpriseIdea2':
          'Prepare their favorite hot beverage exactly how they like it and serve it with a 5-minute shoulder massage.',
      'surpriseIdea3':
          'Create a secret 7-song playlist of melodies that tell the story of how you two met.',
      'surpriseIdea4':
          'Plan a 30-minute “silent dance” in the living room with fairy lights and no talking.',
      'surpriseIdea5':
          'Surprise them by taking complete charge of dinner and bedtime routines so they can take a long, serene bath.',
      'surpriseIdea6':
          'Leave a single fresh flower with a sweet handwritten note on the bathroom mirror.',
      'surpriseIdea7':
          'Blindfold your partner and give them a 3-course sensory taste test with strawberries, dark chocolate, and honey.',
      // Connection streak
      'streakActive':
          'Blooming! Days in a row you have nurtured your bond: {days} 🔥',
      'streakRestart':
          'A new streak starts today. Answer a question together 🌱',
      // Together since
      'togetherSince': 'Together since {date}',
      'togetherSinceEdit': 'Change the day you got together',
      // Days together
      'daysTogetherLabel': 'days together',
      'milestoneDays': 'Day {n}',
      'milestoneYears': 'Year {n}',
      'milestoneNext': 'Next: {milestone} • days left: {days}',
      'milestoneToday': 'Today: {milestone}! Celebrate each other 💛',
      // Deleting
      'deleteTitle': 'Delete?',
      'deleteConfirm':
          '“{item}” will be deleted for both of you. This can\'t be undone.',
      'deleteAction': 'Delete',
      // Journal search
      'journalSearchHint': 'Search your memories',
      'journalSearchClear': 'Clear search',
      'journalNoMatch': 'No memories match your search.',
      // On this day
      'flashbackTitle': 'On this day',
      'flashbackYearOne': '1 year ago',
      'flashbackYears': '{n} years ago',
      'flashbackMonthOne': '1 month ago',
      'flashbackMonths': '{n} months ago',
      // Special dates
      'dateAddTitle': 'Add a special date',
      'dateNameLabel': 'What are you counting down to?',
      'dateAnniversary': 'Anniversary',
      'dateBirthday': 'Birthday',
      'dateTrip': 'Trip',
      'dateNight': 'Date night',
      'dateMilestone': 'Milestone',
      'dateRepeats': 'Comes back every year',
      'dateOnce': 'Happens once',
      'dateStartCountdown': 'Start countdown ⏳',
      'datePast': 'past',
      // No special dates
      'datesEmpty':
          'No special dates yet. Add the next day you are looking forward to 💛',
      // Favorite questions
      'favorites': 'Favorites',
      'favoriteAdd': 'Add to favorites',
      'favoriteRemove': 'Remove from favorites',
      'favoritesEmpty':
          'No favorites yet. Tap the heart on a question you want to come back to.',
      // Us in numbers
      'statsTitle': 'Us in numbers',
      'statsAnswers': 'Questions you both answered',
      'statsMemories': 'Memories in your journal',
      'statsNotes': 'Love notes between you',
      'statsDates': 'Date ideas you tried',
      'statsChallenges': 'Challenges completed',
      'statsEmpty':
          'Your story starts here. These numbers grow with every moment you share 🌱',
    },

    // ==========================================
    // 🇹🇷 TURKISH
    // ==========================================
    'tr': {
      'appName': 'GHARAR',
      'appTagline': 'İki Kalbin Sığınağı',
      'welcomeBack': 'Tekrar hoş geldiniz',
      'save': 'Kaydet',
      'cancel': 'İptal',
      'close': 'Kapat',
      'streakDays': 'Günlük Bağlılık Serisi',
      'streakTitle': 'Bağlantı Serisi',
      'partner': 'Partner',
      'you': 'Sen',

      // Navigation

      // Onboarding
      'enterYourName': 'İsminizi girin',
      'relationshipStage': 'İlişkiniz şu an hangi evrede?',
      'stageDating': 'Flört & Birbirini Tanıma',
      'stageEngaged': 'Nişanlı & Evlilik Hazırlığı',
      'stageNewlywed': 'Yeni Evli (İlk Yıllar)',
      'stageLongTerm': 'Uzun Süreli Birliktelik',
      'stageMarriedWithKids': 'Çocuklu Evli Çift',
      'stageLongDistance': 'Uzak Mesafe İlişkisi',
      'goalDeeperConversations': 'Daha Derin Sohbetler',
      'goalSpontaneousRomance': 'Kendiliğinden Gelişen Romantizm',
      'goalUnderstandingNeeds': 'Duygusal İhtiyaçları Anlamak',
      'goalFuturePlanning': 'Gelecek Hayallerinde Uyum',
      'goalFunAdventures': 'Eğlenceli Maceralar & Oyunlar',
      'goalConflictResolution': 'Şefkatli İletişim & Çözüm',

      // Partner Invite

      // Home Dashboard
      'daysUntil': 'gün kaldı',

      // Daily Question

      // Discover & Quizzes

      // Couple Activities

      // Memories & Journal

      // AI Relationship Companion "Noor"
      'noorTitle': 'Noor • İlişki Yoldaşı',

      // Profile & Settings
      'unlinkPartner': 'Partner Bağını Kopar',

      // Authentication & Apple ID
      'signInWithApple': 'Apple ile Giriş Yap',
      'emailHint': 'ornek@eposta.com',
      'passwordHint': 'Şifre (en az 6 karakter)',
      'authContinue': 'Sığınağa Adım At ➔',
      'signInTab': 'Giriş Yap',
      'registerTab': 'Yeni Hesap',
      'authAccountInfo': 'Bağlı Hesap',
      'signOutBtn': 'Hesaptan Çıkış Yap',
      'signOutConfirm': 'Hesaptan çıkış yapmak istediğinizden emin misiniz?',
      'emailRequired': 'Lütfen e-posta adresinizi girin',
      'nameRequired': 'Lütfen adınızı girin',
      'passwordRequired': 'Şifre en az 6 karakter olmalıdır',
      'invalidEmail': 'Lütfen geçerli bir e-posta adresi girin',
      'loginTitle': 'Giriş Yap',
      'registerTitle': 'Hesap Oluştur',
      'continueWithGoogle': 'Google ile Devam Et',
      'continueAsGuest': 'Misafir Olarak Devam Et',
      'forgotPassword': 'Şifrenizi mi unuttunuz?',
      'needAccount': 'Hesabınız yok mu? ',
      'alreadyHaveAccount': 'Zaten bir hesabınız var mı? ',
      'or': 'veya',
      // Distance mode, visual notes & home widget
      'distanceTitle': 'ARAMIZDAKİ MESAFE',
      'distanceTogether': 'Yakın Mesafe',
      'distanceLong': 'Uzak Mesafe',
      'togetherHeadline': 'Aynı şehir, aynı gökyüzü',
      'togetherRitualLabel': 'Bu akşamın küçük ritüeli',
      'togetherRitual1':
          'Telefonları başka odaya bırakıp birlikte yeni bir tarif deneyin.',
      'togetherRitual2':
          '20 dakikalık bir yürüyüşe çıkın, bugün sizi gülümseten bir şeyi paylaşın.',
      'togetherRitual3':
          'İkinizin de ilk sevdiği şarkıyla mutfakta ağır ağır dans edin.',
      'togetherRitual4':
          'Birbirinizde sevdiğiniz üç şeyi yazıp kâğıtları değişin.',
      'togetherNextIdea': 'Başka fikir',
      'ldrPartnerTime': '{name} şu an',
      'ldrSetTimezone': 'Saat dilimini ayarla',
      'ldrUntilMeeting': 'Kavuşmaya',
      'ldrDaysLeft': '{days} gün',
      'ldrMeetingToday': 'Bugün! 🎉',
      'ldrSetMeeting': 'Buluşma tarihi seç',
      'noteModeText': 'Yaz',
      'noteModeDraw': 'El yazısı',
      'noteModePhoto': 'Fotoğraf',
      'drawHint': 'Parmağınla yaz ya da çiz',
      'drawUndo': 'Geri al',
      'drawClear': 'Temizle',
      'photoCamera': 'Kamera',
      'photoGallery': 'Galeri',
      'photoCaptionHint': 'Kısa bir not ekle (isteğe bağlı)',
      'visualNoteEmpty': 'Önce bir şey çiz ya da fotoğraf seç.',
      'visualNoteSaveError': 'Not kaydedilemedi. Lütfen tekrar dene.',
      'photoPickError': 'Fotoğraf açılamadı. Lütfen tekrar dene.',
      'visualNoteSend': 'Ana ekranına gönder 📲',
      'visualNoteSent': 'Gönderildi! {name} ana ekran widget’ında görecek 📲',
      'widgetFrom': 'Kimden: {name}',
      'widgetAddToHome': 'Widget’ı ana ekrana ekle',
      // Navigation (3 tabs)
      'navToday': 'Bugün',
      'navExplore': 'Keşfet',
      'navUs': 'Biz',
      'themeTitle': 'Görünüm',
      'themeSystem': 'Sistem',
      'themeLight': 'Açık',
      'themeDark': 'Koyu',
      'themeToggle': 'Açık/koyu temaya geç',
      'unlinkBtn': 'Partnerle bağlantıyı kopar',
      'unlinkConfirm':
          'Partnerin ortak alanınızdan çıkarılacak. İkiniz de şimdiye kadarki anılarınızı saklarsınız ve sana yeni bir davet kodu verilir.',
      'unlinkAction': 'Bağlantıyı kopar',
      'unlinkCancel': 'Vazgeç',
      'unlinkDone':
          'Bağlantı koparıldı. Hazır olduğunda yeni kodunu paylaşabilirsin.',
      'pairNeedsSignIn': 'Partnerinle bağlanmak için Google ile giriş yap.',
      'pairInvalidCode':
          'Bu kod hiçbir çifte ait değil. Kontrol edip tekrar dene.',
      'pairOwnCode': 'Bu senin kendi kodun. Onun yerine partnerinle paylaş.',
      'pairCoupleFull': 'Bu çiftte zaten iki partner var.',
      'pairFailed':
          'Şu an bağlanılamadı. İnternetini kontrol edip tekrar dene.',
      'pairOfflineHint':
          'Google ile giriş yaptığında partnerin bu kodu kullanabilir.',
      'exploreGames': 'Oyunlar',
      'exploreDates': 'Randevu',
      'exploreMemories': 'Anılar',
      // Names
      'nameYou': 'Sen',
      'nameYourSoulmate': 'Ruh Eşin',
      // Surprise generator
      'surpriseTitle': 'Romantik Sürpriz Çarkı',
      'surpriseSubtitle':
          'Partnerinizi bugün mutlu edecek tatlı, spontane bir jest!',
      'surpriseRollAnother': 'Yeni Bir Sürpriz Çek 🎲',
      'surpriseKeepIdea': 'Bu Fikri Beğendim, Kapat',
      'surpriseIdea1':
          'Onu neden sevdiğine dair 3 küçük not yazıp ayakkabısına, bilgisayarına ve ceket cebine gizlice iliştir.',
      'surpriseIdea2':
          'En sevdiği sıcak içeceği tam istediği kıvamda hazırla ve 5 dakikalık omuz masajıyla ikram et.',
      'surpriseIdea3':
          'Tanışma hikayenizi anlatan 7 şarkılık gizli bir romantik çalma listesi oluştur.',
      'surpriseIdea4':
          'Oturma odasında peri ışıklarını yakıp hiç konuşmadan 30 dakikalık sakin bir dans anı başlat.',
      'surpriseIdea5':
          'Akşam yemeği ve toparlanma işlerini tamamen üstlenerek partnerine sıcak, köpüklü ve dinlendirici bir banyo hediye et.',
      'surpriseIdea6':
          'Banyo aynasına ruj veya küçük bir not kağıdıyla gününü aydınlatacak tatlı bir sevgi sözcüğü bırak.',
      'surpriseIdea7':
          'Partnerinin gözlerini bağlayıp çilek, bitter çikolata ve bal gibi tatlarla 3 aşamalı duyusal bir tadım yaptır.',
      // Connection streak
      'streakActive':
          'Harika! {days} gündür her gün sevginizi besliyorsunuz. 🔥',
      'streakRestart':
          'Yeni bir seri bugün başlıyor. Bir soruyu birlikte yanıtlayın 🌱',
      // Together since
      'togetherSince': 'Birlikteliğimizin başlangıcı: {date}',
      'togetherSinceEdit': 'Birlikte olmaya başladığınız günü değiştir',
      // Days together
      'daysTogetherLabel': 'gündür birlikte',
      'milestoneDays': '{n}. gün',
      'milestoneYears': '{n}. yıl',
      'milestoneNext': 'Sıradaki: {milestone} • {days} gün kaldı',
      'milestoneToday': 'Bugün {milestone}! Birbirinizi kutlayın 💛',
      // Deleting
      'deleteTitle': 'Silinsin mi?',
      'deleteConfirm':
          '“{item}” ikiniz için de silinecek. Bu işlem geri alınamaz.',
      'deleteAction': 'Sil',
      // Journal search
      'journalSearchHint': 'Anılarınızda arayın',
      'journalSearchClear': 'Aramayı temizle',
      'journalNoMatch': 'Aramanızla eşleşen anı yok.',
      // On this day
      'flashbackTitle': 'Geçmişte bugün',
      'flashbackYearOne': '1 yıl önce',
      'flashbackYears': '{n} yıl önce',
      'flashbackMonthOne': '1 ay önce',
      'flashbackMonths': '{n} ay önce',
      // Special dates
      'dateAddTitle': 'Özel gün ekle',
      'dateNameLabel': 'Hangi günü bekliyorsunuz?',
      'dateAnniversary': 'Yıldönümü',
      'dateBirthday': 'Doğum günü',
      'dateTrip': 'Seyahat',
      'dateNight': 'Randevu',
      'dateMilestone': 'Dönüm noktası',
      'dateRepeats': 'Her yıl tekrarlanır',
      'dateOnce': 'Bir kez olur',
      'dateStartCountdown': 'Geri sayımı başlat ⏳',
      'datePast': 'geçti',
      // No special dates
      'datesEmpty':
          'Henüz özel gün yok. Heyecanla beklediğiniz bir sonraki günü ekleyin 💛',
      // Favorite questions
      'favorites': 'Favoriler',
      'favoriteAdd': 'Favorilere ekle',
      'favoriteRemove': 'Favorilerden çıkar',
      'favoritesEmpty':
          'Henüz favori yok. Geri dönmek istediğiniz sorunun kalbine dokunun.',
      // Us in numbers
      'statsTitle': 'Rakamlarla biz',
      'statsAnswers': 'İkinizin de yanıtladığı sorular',
      'statsMemories': 'Günlüğünüzdeki anılar',
      'statsNotes': 'Aranızdaki sevgi notları',
      'statsDates': 'Denediğiniz randevu fikirleri',
      'statsChallenges': 'Tamamlanan görevler',
      'statsEmpty':
          'Hikâyeniz burada başlıyor. Bu rakamlar paylaştığınız her anla büyür 🌱',
    },

    // ==========================================
    // 🇸🇦 ARABIC (العربية - RTL)
    // ==========================================
    'ar': {
      'appName': 'قرار',
      'appTagline': 'ملاذ لقلبين',
      'welcomeBack': 'أهلاً بكم من جديد',
      'save': 'حفظ',
      'cancel': 'إلغاء',
      'close': 'إغلاق',
      'streakDays': 'أيام التواصل المستمر',
      'streakTitle': 'سلسلة التقارب',
      'partner': 'الشريك',
      'you': 'أنت',

      // Navigation

      // Onboarding
      'enterYourName': 'أدخل اسمك الأول',
      'relationshipStage': 'ما هي مرحلة علاقتكما الآن؟',
      'stageDating': 'تعارف واستكشاف',
      'stageEngaged': 'مخطوبان وتخطيط للزواج',
      'stageNewlywed': 'حديثا الزواج (السنوات الأولى)',
      'stageLongTerm': 'شريكان منذ سنوات',
      'stageMarriedWithKids': 'متزوجان مع أطفال',
      'stageLongDistance': 'حب عبر المسافات',
      'goalDeeperConversations': 'محادثات أكثر عمقاً',
      'goalSpontaneousRomance': 'رومانسية عفوية',
      'goalUnderstandingNeeds': 'فهم الاحتياجات العاطفية',
      'goalFuturePlanning': 'تناغم في أحلام المستقبل',
      'goalFunAdventures': 'مرح ومغامرات مشتركة',
      'goalConflictResolution': 'تواصل لطيف وحل الخلافات',

      // Partner Invite

      // Home Dashboard
      'daysUntil': 'أيام متبقية',

      // Daily Question

      // Discover & Quizzes

      // Couple Activities

      // Memories & Journal

      // AI Relationship Companion "Noor"
      'noorTitle': 'نور • رفيق العلاقات',

      // Profile & Settings
      'unlinkPartner': 'فصل ارتباط الشريك',

      // Authentication & Apple ID
      'signInWithApple': 'تسجيل الدخول باستخدام Apple',
      'emailHint': 'name@example.com',
      'passwordHint': 'كلمة المرور (6 أحرف على الأقل)',
      'authContinue': 'الدخول إلى الملاذ ➔',
      'signInTab': 'تسجيل الدخول',
      'registerTab': 'حساب جديد',
      'authAccountInfo': 'الحساب المتصل',
      'signOutBtn': 'تسجيل الخروج',
      'signOutConfirm': 'هل أنت متأكد أنك تريد تسجيل الخروج؟',
      'emailRequired': 'يرجى إدخال عنوان البريد الإلكتروني',
      'nameRequired': 'يرجى إدخال اسمك',
      'passwordRequired': 'يجب أن تتكون كلمة المرور من 6 أحرف على الأقل',
      'invalidEmail': 'يرجى إدخال بريد إلكتروني صالح',
      // Distance mode, visual notes & home widget
      'distanceTitle': 'المسافة بيننا',
      'distanceTogether': 'قريبان',
      'distanceLong': 'عن بُعد',
      'togetherHeadline': 'المدينة نفسها، السماء نفسها',
      'togetherRitualLabel': 'طقس صغير لهذه الليلة',
      'togetherRitual1': 'اطبخا وصفة جديدة معاً واتركا الهواتف في غرفة أخرى.',
      'togetherRitual2': 'تمشّيا عشرين دقيقة وشاركا شيئاً أسعدكما اليوم.',
      'togetherRitual3': 'ارقصا ببطء في المطبخ على أول أغنية أحببتماها.',
      'togetherRitual4':
          'اكتبا ثلاثة أشياء تقدّرانها في بعضكما وتبادلا الأوراق.',
      'togetherNextIdea': 'فكرة أخرى',
      'ldrPartnerTime': '{name} الآن',
      'ldrSetTimezone': 'اضبط المنطقة الزمنية',
      'ldrUntilMeeting': 'حتى نلتقي',
      'ldrDaysLeft': '{days} يوم',
      'ldrMeetingToday': 'اليوم! 🎉',
      'ldrSetMeeting': 'اختر موعد اللقاء',
      'noteModeText': 'اكتب',
      'noteModeDraw': 'بخط اليد',
      'noteModePhoto': 'صورة',
      'drawHint': 'اكتب أو ارسم بإصبعك',
      'drawUndo': 'تراجع',
      'drawClear': 'مسح',
      'photoCamera': 'الكاميرا',
      'photoGallery': 'المعرض',
      'photoCaptionHint': 'أضف تعليقاً قصيراً (اختياري)',
      'visualNoteEmpty': 'ارسم شيئاً أو اختر صورة أولاً.',
      'visualNoteSaveError': 'تعذّر حفظ رسالتك. حاول مرة أخرى.',
      'photoPickError': 'تعذّر فتح الصورة. حاول مرة أخرى.',
      'visualNoteSend': 'أرسل إلى شاشته الرئيسية 📲',
      'visualNoteSent':
          'تم الإرسال! ستظهر في أداة {name} على الشاشة الرئيسية 📲',
      'widgetFrom': 'من {name}',
      'widgetAddToHome': 'أضف الأداة إلى الشاشة الرئيسية',
      // Navigation (3 tabs)
      'navToday': 'اليوم',
      'navExplore': 'اكتشف',
      'navUs': 'نحن',
      'themeTitle': 'المظهر',
      'themeSystem': 'النظام',
      'themeLight': 'فاتح',
      'themeDark': 'داكن',
      'themeToggle': 'التبديل بين الوضع الفاتح والداكن',
      'unlinkBtn': 'قطع الاتصال بالشريك',
      'unlinkConfirm':
          'ستتم إزالة شريكك من مساحتكما المشتركة. يحتفظ كل منكما بالذكريات حتى الآن، وستحصل على رمز دعوة جديد.',
      'unlinkAction': 'قطع الاتصال',
      'unlinkCancel': 'إلغاء',
      'unlinkDone': 'تم قطع الاتصال. شارك رمزك الجديد متى كنت مستعداً.',
      'pairNeedsSignIn': 'سجّل الدخول باستخدام Google للتواصل مع شريكك.',
      'pairInvalidCode':
          'هذا الرمز لا يطابق أي ثنائي. تحقق منه وحاول مرة أخرى.',
      'pairOwnCode': 'هذا رمزك الخاص. شاركه مع شريكك بدلاً من ذلك.',
      'pairCoupleFull': 'هذا الثنائي لديه شريكان بالفعل.',
      'pairFailed': 'تعذّر الاتصال الآن. تحقق من الإنترنت وحاول مرة أخرى.',
      'pairOfflineHint':
          'يمكن لشريكك استخدام هذا الرمز بعد تسجيل دخولك باستخدام Google.',
      'exploreGames': 'ألعاب',
      'exploreDates': 'مواعيد',
      'exploreMemories': 'ذكريات',
      // Names
      'nameYou': 'أنت',
      'nameYourSoulmate': 'توأم روحك',
      // Surprise generator
      'surpriseTitle': 'مولّد المفاجآت الرومانسية',
      'surpriseSubtitle':
          'لفتة رقيقة وعفوية ترسم الابتسامة على وجه شريكك اليوم!',
      'surpriseRollAnother': 'اسحب مفاجأة أخرى 🎲',
      'surpriseKeepIdea': 'أحببت هذه الفكرة، إغلاق',
      'surpriseIdea1':
          'اكتب 3 أسباب تجعلك تحب شريكك على أوراق لاصقة صغيرة وضعها في حذائه وحاسوبه وجيب معطفه.',
      'surpriseIdea2':
          'حضّر مشروبه الساخن المفضل تمامًا كما يحبه وقدّمه مع تدليك للكتفين لمدة 5 دقائق.',
      'surpriseIdea3': 'أنشئ سرًّا قائمة من 7 أغانٍ تروي قصة لقائكما الأول.',
      'surpriseIdea4':
          'خطّط لـ«رقصة صامتة» مدتها 30 دقيقة في غرفة المعيشة مع أضواء خافتة ومن دون كلام.',
      'surpriseIdea5':
          'تولَّ العشاء وروتين المساء بالكامل ليستمتع شريكك بحمّام طويل ومريح.',
      'surpriseIdea6':
          'اترك وردة طازجة مع رسالة لطيفة بخط يدك على مرآة الحمّام.',
      'surpriseIdea7':
          'اعصب عيني شريكك وقدّم له تذوقًا حسيًا من 3 مراحل بالفراولة والشوكولاتة الداكنة والعسل.',
      // Connection streak
      'streakActive':
          'رائع! عدد الأيام المتتالية التي رعيتما فيها حبكما: {days} 🔥',
      'streakRestart': 'سلسلة جديدة تبدأ اليوم. أجيبا عن سؤال معًا 🌱',
      // Together since
      'togetherSince': 'معًا منذ {date}',
      'togetherSinceEdit': 'تغيير يوم بداية علاقتكما',
      // Days together
      'daysTogetherLabel': 'يومًا معًا',
      'milestoneDays': 'اليوم {n}',
      'milestoneYears': 'السنة {n}',
      'milestoneNext': 'التالي: {milestone} • الأيام المتبقية: {days}',
      'milestoneToday': 'اليوم مناسبتكما: {milestone}! احتفلا ببعضكما 💛',
      // Deleting
      'deleteTitle': 'حذف؟',
      'deleteConfirm': 'سيُحذف «{item}» لديكما معًا، ولا يمكن التراجع عن ذلك.',
      'deleteAction': 'حذف',
      // Journal search
      'journalSearchHint': 'ابحثا في ذكرياتكما',
      'journalSearchClear': 'مسح البحث',
      'journalNoMatch': 'لا توجد ذكريات تطابق البحث.',
      // On this day
      'flashbackTitle': 'في مثل هذا اليوم',
      'flashbackYearOne': 'قبل سنة',
      'flashbackYears': 'عدد السنوات الماضية: {n}',
      'flashbackMonthOne': 'قبل شهر',
      'flashbackMonths': 'قبل {n} أشهر',
      // Special dates
      'dateAddTitle': 'إضافة يوم مميز',
      'dateNameLabel': 'ما اليوم الذي تنتظرانه؟',
      'dateAnniversary': 'ذكرى سنوية',
      'dateBirthday': 'عيد ميلاد',
      'dateTrip': 'رحلة',
      'dateNight': 'موعد غرامي',
      'dateMilestone': 'محطة مهمة',
      'dateRepeats': 'يتكرر كل عام',
      'dateOnce': 'يحدث مرة واحدة',
      'dateStartCountdown': 'ابدأ العد التنازلي ⏳',
      'datePast': 'مضى',
      // No special dates
      'datesEmpty': 'لا توجد أيام مميزة بعد. أضيفا اليوم الذي تتطلعان إليه 💛',
      // Favorite questions
      'favorites': 'المفضلة',
      'favoriteAdd': 'إضافة إلى المفضلة',
      'favoriteRemove': 'إزالة من المفضلة',
      'favoritesEmpty':
          'لا توجد أسئلة مفضلة بعد. اضغط على القلب بجانب سؤال تود العودة إليه.',
      // Us in numbers
      'statsTitle': 'نحن بالأرقام',
      'statsAnswers': 'أسئلة أجبتما عنها معًا',
      'statsMemories': 'ذكريات في يومياتكما',
      'statsNotes': 'رسائل الحب بينكما',
      'statsDates': 'أفكار مواعيد جربتماها',
      'statsChallenges': 'تحديات مكتملة',
      'statsEmpty':
          'قصتكما تبدأ هنا. تكبر هذه الأرقام مع كل لحظة تتشاركانها 🌱',
    },

    // ==========================================
    // 🇮🇷 FARSI / PERSIAN (فارسی - RTL)
    // ==========================================
    'fa': {
      'appName': 'قرار',
      'appTagline': 'پناهگاه دو قلب',
      'welcomeBack': 'خوش آمدید',
      'save': 'ذخیره',
      'cancel': 'انصراف',
      'close': 'بستن',
      'streakDays': 'روز زنجیره پیوند قلبی',
      'streakTitle': 'زنجیره همبستگی',
      'partner': 'یار',
      'you': 'تو',

      // Navigation

      // Onboarding
      'enterYourName': 'نام خود را وارد کنید',
      'relationshipStage': 'رابطه شما هم‌اکنون در چه مرحله‌ای است؟',
      'stageDating': 'آشنایی و دلدادگی',
      'stageEngaged': 'نامزدی و پیوند مهر',
      'stageNewlywed': 'نوپا در زندگی مشترک (سال‌های نخست)',
      'stageLongTerm': 'همسفران دیرین',
      'stageMarriedWithKids': 'همراهان زندگی با فرزند',
      'stageLongDistance': 'عشق در امتداد فاصله‌ها',
      'goalDeeperConversations': 'گفت‌وگوهای عمیق و دلنشین',
      'goalSpontaneousRomance': 'عاشقانه‌های بی‌بهانه و خودجوش',
      'goalUnderstandingNeeds': 'درک نیازهای عاطفی یکدیگر',
      'goalFuturePlanning': 'هم‌نوایی در آرزوهای آینده',
      'goalFunAdventures': 'شادی، بازی و ماجراهای مشترک',
      'goalConflictResolution': 'گفت‌وگوی آرام و حل مهربانانه دلخوری‌ها',

      // Partner Invite

      // Home Dashboard
      'daysUntil': 'روز باقی‌مانده',

      // Daily Question

      // Discover & Quizzes

      // Couple Activities

      // Memories & Journal

      // AI Relationship Companion "Noor"
      'noorTitle': 'نور • همدم روابط عاشقانه',

      // Profile & Settings
      'unlinkPartner': 'جداسازی پیوند یار',

      // Authentication & Apple ID
      'signInWithApple': 'ورود با اپل آیدی',
      'emailHint': 'name@example.com',
      'passwordHint': 'رمز عبور (حداقل ۶ کاراکتر)',
      'authContinue': 'ورود به پناهگاه ➔',
      'signInTab': 'ورود',
      'registerTab': 'حساب جدید',
      'authAccountInfo': 'حساب متصل',
      'signOutBtn': 'خروج از حساب',
      'signOutConfirm': 'آیا مطمئن هستید که می‌خواهید از حساب خود خارج شوید؟',
      'emailRequired': 'لطفاً آدرس ایمیل خود را وارد کنید',
      'nameRequired': 'لطفاً نام خود را وارد کنید',
      'passwordRequired': 'رمز عبور باید حداقل ۶ نویسه باشد',
      'invalidEmail': 'لطفاً یک آدرس ایمیل معتبر وارد کنید',
      // Distance mode, visual notes & home widget
      'distanceTitle': 'فاصله‌ی ما',
      'distanceTogether': 'نزدیک',
      'distanceLong': 'از راه دور',
      'togetherHeadline': 'یک شهر، یک آسمان',
      'togetherRitualLabel': 'آیین کوچک امشب',
      'togetherRitual1':
          'با هم یک دستور پخت تازه امتحان کنید و گوشی‌ها را در اتاق دیگری بگذارید.',
      'togetherRitual2':
          'بیست دقیقه قدم بزنید و از چیزی بگویید که امروز لبخندتان را ساخت.',
      'togetherRitual3':
          'با اولین آهنگی که هر دو دوستش داشتید، آرام در آشپزخانه برقصید.',
      'togetherRitual4':
          'سه چیزی را که در هم دوست دارید بنویسید و کاغذها را عوض کنید.',
      'togetherNextIdea': 'ایده‌ی دیگر',
      'ldrPartnerTime': '{name} همین حالا',
      'ldrSetTimezone': 'تنظیم منطقه‌ی زمانی',
      'ldrUntilMeeting': 'تا دیدار',
      'ldrDaysLeft': '{days} روز',
      'ldrMeetingToday': 'امروز! 🎉',
      'ldrSetMeeting': 'انتخاب تاریخ دیدار',
      'noteModeText': 'نوشتن',
      'noteModeDraw': 'دست‌نویس',
      'noteModePhoto': 'عکس',
      'drawHint': 'با انگشتت بنویس یا نقاشی کن',
      'drawUndo': 'برگرداندن',
      'drawClear': 'پاک کردن',
      'photoCamera': 'دوربین',
      'photoGallery': 'گالری',
      'photoCaptionHint': 'یک توضیح کوتاه اضافه کن (اختیاری)',
      'visualNoteEmpty': 'اول چیزی بکش یا عکسی انتخاب کن.',
      'visualNoteSaveError': 'یادداشتت ذخیره نشد. دوباره تلاش کن.',
      'photoPickError': 'عکس باز نشد. دوباره تلاش کن.',
      'visualNoteSend': 'ارسال به صفحه‌ی اصلی‌اش 📲',
      'visualNoteSent': 'ارسال شد! در ویجت صفحه‌ی اصلی {name} دیده می‌شود 📲',
      'widgetFrom': 'از طرف {name}',
      'widgetAddToHome': 'افزودن ویجت به صفحه‌ی اصلی',
      // Navigation (3 tabs)
      'navToday': 'امروز',
      'navExplore': 'کاوش',
      'navUs': 'ما',
      'themeTitle': 'ظاهر',
      'themeSystem': 'سیستم',
      'themeLight': 'روشن',
      'themeDark': 'تیره',
      'themeToggle': 'تغییر پوسته روشن/تیره',
      'unlinkBtn': 'قطع ارتباط با همراه',
      'unlinkConfirm':
          'همراهت از فضای مشترک‌تان حذف می‌شود. هر دو خاطرات تا امروز را نگه می‌دارید و یک کد دعوت جدید می‌گیری.',
      'unlinkAction': 'قطع ارتباط',
      'unlinkCancel': 'انصراف',
      'unlinkDone':
          'ارتباط قطع شد. هر وقت آماده بودی کد جدیدت را به اشتراک بگذار.',
      'pairNeedsSignIn': 'برای اتصال به همراهت با Google وارد شو.',
      'pairInvalidCode':
          'این کد به هیچ زوجی تعلق ندارد. بررسی کن و دوباره امتحان کن.',
      'pairOwnCode': 'این کد خودت است. آن را با همراهت به اشتراک بگذار.',
      'pairCoupleFull': 'این زوج از قبل دو همراه دارد.',
      'pairFailed':
          'الان اتصال ممکن نشد. اینترنتت را بررسی کن و دوباره امتحان کن.',
      'pairOfflineHint':
          'وقتی با Google وارد شوی، همراهت می\u200cتواند از این کد استفاده کند.',
      'exploreGames': 'بازی‌ها',
      'exploreDates': 'قرارها',
      'exploreMemories': 'خاطره‌ها',
      // Names
      'nameYou': 'تو',
      'nameYourSoulmate': 'نیمه‌ی گمشده‌ات',
      // Surprise generator
      'surpriseTitle': 'سازنده‌ی سورپرایز عاشقانه',
      'surpriseSubtitle':
          'یک حرکت لطیف و خودجوش تا امروز لبخند به لب همراهت بیاوری!',
      'surpriseRollAnother': 'یک سورپرایز دیگر 🎲',
      'surpriseKeepIdea': 'این ایده را دوست دارم، بستن',
      'surpriseIdea1':
          'سه دلیل دوست داشتنش را روی کاغذهای کوچک بنویس و در کفش، لپ‌تاپ و جیب کتش بگذار.',
      'surpriseIdea2':
          'نوشیدنی گرم محبوبش را دقیقاً همان‌طور که دوست دارد آماده کن و با یک ماساژ پنج‌دقیقه‌ای شانه تقدیمش کن.',
      'surpriseIdea3':
          'پنهانی یک فهرست پخش هفت‌آهنگی بساز که داستان آشنایی‌تان را روایت کند.',
      'surpriseIdea4':
          'یک «رقص بی‌صدا»ی سی‌دقیقه‌ای در اتاق نشیمن با ریسه‌های نور و بدون حرف زدن ترتیب بده.',
      'surpriseIdea5':
          'شام و کارهای شب را کامل به عهده بگیر تا همراهت بتواند یک حمام طولانی و آرام بگیرد.',
      'surpriseIdea6':
          'یک شاخه گل تازه با یادداشتی شیرین و دست‌نویس روی آینه‌ی حمام بگذار.',
      'surpriseIdea7':
          'چشم‌های همراهت را ببند و یک چشیدن حسی سه‌مرحله‌ای با توت‌فرنگی، شکلات تلخ و عسل برایش ترتیب بده.',
      // Connection streak
      'streakActive':
          'عالی! {days} روز پیاپی است که به عشقتان رسیدگی می‌کنید. 🔥',
      'streakRestart': 'امروز شروعی تازه است. با هم به یک پرسش پاسخ دهید 🌱',
      // Together since
      'togetherSince': 'با هم از {date}',
      'togetherSinceEdit': 'تغییر روز آغاز رابطه',
      // Days together
      'daysTogetherLabel': 'روز با هم',
      'milestoneDays': 'روز {n}',
      'milestoneYears': 'سال {n}',
      'milestoneNext': 'بعدی: {milestone} • {days} روز مانده',
      'milestoneToday': 'امروز: {milestone}! با هم جشن بگیرید 💛',
      // Deleting
      'deleteTitle': 'حذف شود؟',
      'deleteConfirm':
          '«{item}» برای هر دوی شما حذف می‌شود و قابل بازگشت نیست.',
      'deleteAction': 'حذف',
      // Journal search
      'journalSearchHint': 'جست‌وجو در خاطرات',
      'journalSearchClear': 'پاک کردن جست‌وجو',
      'journalNoMatch': 'خاطره‌ای با این جست‌وجو پیدا نشد.',
      // On this day
      'flashbackTitle': 'در چنین روزی',
      'flashbackYearOne': 'یک سال پیش',
      'flashbackYears': '{n} سال پیش',
      'flashbackMonthOne': 'یک ماه پیش',
      'flashbackMonths': '{n} ماه پیش',
      // Special dates
      'dateAddTitle': 'افزودن روز ویژه',
      'dateNameLabel': 'منتظر چه روزی هستید؟',
      'dateAnniversary': 'سالگرد',
      'dateBirthday': 'تولد',
      'dateTrip': 'سفر',
      'dateNight': 'قرار عاشقانه',
      'dateMilestone': 'نقطه‌ی عطف',
      'dateRepeats': 'هر سال تکرار می‌شود',
      'dateOnce': 'فقط یک بار',
      'dateStartCountdown': 'شروع شمارش معکوس ⏳',
      'datePast': 'گذشت',
      // No special dates
      'datesEmpty':
          'هنوز روز ویژه‌ای ندارید. روزی را که چشم‌به‌راهش هستید اضافه کنید 💛',
      // Favorite questions
      'favorites': 'موردعلاقه‌ها',
      'favoriteAdd': 'افزودن به موردعلاقه‌ها',
      'favoriteRemove': 'حذف از موردعلاقه‌ها',
      'favoritesEmpty':
          'هنوز پرسش موردعلاقه‌ای ندارید. روی قلب پرسشی بزنید که می‌خواهید به آن برگردید.',
      // Us in numbers
      'statsTitle': 'ما به روایت اعداد',
      'statsAnswers': 'پرسش‌هایی که هر دو پاسخ داده‌اید',
      'statsMemories': 'خاطره‌های دفترتان',
      'statsNotes': 'یادداشت‌های عاشقانه‌ی شما',
      'statsDates': 'ایده‌های قراری که امتحان کرده‌اید',
      'statsChallenges': 'چالش‌های انجام‌شده',
      'statsEmpty':
          'داستان شما از اینجا آغاز می‌شود. این عددها با هر لحظه‌ی مشترک بیشتر می‌شوند 🌱',
    },

    // ==========================================
    // 🇩🇪 GERMAN (Deutsch)
    // ==========================================
    'de': {
      'appName': 'GHARAR',
      'appTagline': 'Ein Zufluchtsort für Zwei',
      'welcomeBack': 'Willkommen zurück',
      'save': 'Speichern',
      'cancel': 'Abbrechen',
      'close': 'Schließen',
      'streakDays': 'Tage Liebes-Serie',
      'streakTitle': 'Verbindungs-Serie',
      'partner': 'Partner',
      'you': 'Du',

      // Navigation

      // Onboarding
      'enterYourName': 'Gib deinen Vornamen ein',
      'relationshipStage': 'Wo steht eure Beziehung gerade?',
      'stageDating': 'Dating & Kennenlernen',
      'stageEngaged': 'Verlobt & Hochzeitsplanung',
      'stageNewlywed': 'Frisch verheiratet (Erste Jahre)',
      'stageLongTerm': 'Langzeit-Partner',
      'stageMarriedWithKids': 'Verheiratet mit Kindern',
      'stageLongDistance': 'Fernbeziehung',
      'goalDeeperConversations': 'Tiefere Gespräche',
      'goalSpontaneousRomance': 'Spontane Romantik',
      'goalUnderstandingNeeds': 'Emotionale Bedürfnisse verstehen',
      'goalFuturePlanning': 'Zukunftsträume in Einklang bringen',
      'goalFunAdventures': 'Spielerischer Spaß & Abenteuer',
      'goalConflictResolution': 'Sanfte Konfliktlösung',

      // Partner Invite

      // Home Dashboard
      'daysUntil': 'Tage verbleibend',

      // Daily Question

      // Discover & Quizzes

      // Couple Activities

      // Memories & Journal

      // AI Relationship Companion "Noor"
      'noorTitle': 'Noor • Beziehungsbegleiter',

      // Profile & Settings
      'unlinkPartner': 'Partner-Verbindung trennen',

      // Authentication & Apple ID
      'signInWithApple': 'Mit Apple anmelden',
      'emailHint': 'name@beispiel.de',
      'passwordHint': 'Passwort (mind. 6 Zeichen)',
      'authContinue': 'Zufluchtsort betreten ➔',
      'signInTab': 'Anmelden',
      'registerTab': 'Neues Konto',
      'authAccountInfo': 'Verbundenes Konto',
      'signOutBtn': 'Abmelden',
      'signOutConfirm': 'Möchtest du dich wirklich abmelden?',
      'emailRequired': 'Bitte gib deine E-Mail-Adresse ein',
      'nameRequired': 'Bitte gib deinen Namen ein',
      'passwordRequired': 'Passwort muss mindestens 6 Zeichen lang sein',
      'invalidEmail': 'Bitte gib eine gültige E-Mail-Adresse ein',
      // Distance mode, visual notes & home widget
      'distanceTitle': 'UNSERE DISTANZ',
      'distanceTogether': 'Ganz nah',
      'distanceLong': 'Fernbeziehung',
      'togetherHeadline': 'Gleiche Stadt, gleicher Himmel',
      'togetherRitualLabel': 'Kleines Ritual für heute Abend',
      'togetherRitual1':
          'Kocht gemeinsam ein neues Rezept – die Handys bleiben im anderen Zimmer.',
      'togetherRitual2':
          'Macht einen 20-minütigen Spaziergang und erzählt, was euch heute zum Lächeln gebracht hat.',
      'togetherRitual3':
          'Tanzt langsam in der Küche zu dem ersten Lied, das ihr beide geliebt habt.',
      'togetherRitual4':
          'Schreibt drei Dinge auf, die ihr aneinander schätzt, und tauscht die Zettel.',
      'togetherNextIdea': 'Andere Idee',
      'ldrPartnerTime': '{name} gerade',
      'ldrSetTimezone': 'Zeitzone festlegen',
      'ldrUntilMeeting': 'Bis wir uns sehen',
      'ldrDaysLeft': '{days} Tage',
      'ldrMeetingToday': 'Heute! 🎉',
      'ldrSetMeeting': 'Wiedersehen planen',
      'noteModeText': 'Schreiben',
      'noteModeDraw': 'Handschrift',
      'noteModePhoto': 'Foto',
      'drawHint': 'Schreib oder zeichne mit dem Finger',
      'drawUndo': 'Rückgängig',
      'drawClear': 'Löschen',
      'photoCamera': 'Kamera',
      'photoGallery': 'Galerie',
      'photoCaptionHint': 'Kurze Bildunterschrift (optional)',
      'visualNoteEmpty': 'Zeichne zuerst etwas oder wähle ein Foto.',
      'visualNoteSaveError':
          'Deine Notiz konnte nicht gespeichert werden. Bitte versuche es erneut.',
      'photoPickError':
          'Das Foto konnte nicht geöffnet werden. Bitte versuche es erneut.',
      'visualNoteSend': 'Auf den Startbildschirm senden 📲',
      'visualNoteSent': 'Gesendet! Es erscheint im Widget von {name} 📲',
      'widgetFrom': 'Von {name}',
      'widgetAddToHome': 'Widget zum Startbildschirm hinzufügen',
      // Navigation (3 tabs)
      'navToday': 'Heute',
      'navExplore': 'Entdecken',
      'navUs': 'Wir',
      'themeTitle': 'Darstellung',
      'themeSystem': 'System',
      'themeLight': 'Hell',
      'themeDark': 'Dunkel',
      'themeToggle': 'Hell/Dunkel wechseln',
      'unlinkBtn': 'Verbindung zum Partner trennen',
      'unlinkConfirm':
          'Dein Partner wird aus eurem gemeinsamen Bereich entfernt. Ihr behaltet beide eure bisherigen Erinnerungen, und du bekommst einen neuen Einladungscode.',
      'unlinkAction': 'Trennen',
      'unlinkCancel': 'Abbrechen',
      'unlinkDone':
          'Getrennt. Teile deinen neuen Code, wann immer du bereit bist.',
      'pairNeedsSignIn':
          'Melde dich mit Google an, um dich mit deinem Partner zu verbinden.',
      'pairInvalidCode':
          'Dieser Code gehört zu keinem Paar. Prüfe ihn und versuche es erneut.',
      'pairOwnCode':
          'Das ist dein eigener Code. Teile ihn stattdessen mit deinem Partner.',
      'pairCoupleFull': 'Dieses Paar hat bereits zwei Partner.',
      'pairFailed':
          'Verbindung gerade nicht möglich. Prüfe dein Internet und versuche es erneut.',
      'pairOfflineHint':
          'Dein Partner kann diesen Code nutzen, sobald du dich mit Google anmeldest.',
      'exploreGames': 'Spiele',
      'exploreDates': 'Dates',
      'exploreMemories': 'Erinnerungen',
      // Names
      'nameYou': 'Du',
      'nameYourSoulmate': 'Dein Seelenverwandter',
      // Surprise generator
      'surpriseTitle': 'Romantischer Überraschungsgenerator',
      'surpriseSubtitle':
          'Eine zarte, spontane Geste, die deinen Schatz heute zum Lächeln bringt!',
      'surpriseRollAnother': 'Neue Überraschung ziehen 🎲',
      'surpriseKeepIdea': 'Diese Idee gefällt mir, schließen',
      'surpriseIdea1':
          'Schreibe auf kleine Zettel 3 Gründe, warum du deinen Schatz liebst, und verstecke sie in Schuh, Laptop und Manteltasche.',
      'surpriseIdea2':
          'Bereite das warme Lieblingsgetränk deines Schatzes genau richtig zu und serviere es mit einer 5-minütigen Schultermassage.',
      'surpriseIdea3':
          'Stelle heimlich eine Playlist aus 7 Liedern zusammen, die erzählen, wie ihr euch kennengelernt habt.',
      'surpriseIdea4':
          'Plant einen 30-minütigen „stillen Tanz“ im Wohnzimmer – mit Lichterketten und ohne ein Wort.',
      'surpriseIdea5':
          'Übernimm Abendessen und Abendroutine komplett, damit dein Schatz ein langes, entspannendes Bad genießen kann.',
      'surpriseIdea6':
          'Lege eine frische Blume mit einer süßen handgeschriebenen Nachricht an den Badezimmerspiegel.',
      'surpriseIdea7':
          'Verbinde deinem Schatz die Augen und veranstalte eine Geschmacksprobe in 3 Gängen mit Erdbeeren, Zartbitterschokolade und Honig.',
      // Connection streak
      'streakActive':
          'Wunderbar! Tage in Folge, an denen ihr eure Liebe gepflegt habt: {days} 🔥',
      'streakRestart':
          'Heute beginnt eine neue Serie. Beantwortet gemeinsam eine Frage 🌱',
      // Together since
      'togetherSince': 'Zusammen seit {date}',
      'togetherSinceEdit': 'Tag eures Zusammenkommens ändern',
      // Days together
      'daysTogetherLabel': 'Tage zusammen',
      'milestoneDays': 'Tag {n}',
      'milestoneYears': 'Jahr {n}',
      'milestoneNext': 'Als Nächstes: {milestone} • Tage übrig: {days}',
      'milestoneToday': 'Heute: {milestone}! Feiert einander 💛',
      // Deleting
      'deleteTitle': 'Löschen?',
      'deleteConfirm':
          '„{item}“ wird für euch beide gelöscht. Das kann nicht rückgängig gemacht werden.',
      'deleteAction': 'Löschen',
      // Journal search
      'journalSearchHint': 'Erinnerungen durchsuchen',
      'journalSearchClear': 'Suche löschen',
      'journalNoMatch': 'Keine Erinnerung passt zu deiner Suche.',
      // On this day
      'flashbackTitle': 'An diesem Tag',
      'flashbackYearOne': 'vor 1 Jahr',
      'flashbackYears': 'vor {n} Jahren',
      'flashbackMonthOne': 'vor 1 Monat',
      'flashbackMonths': 'vor {n} Monaten',
      // Special dates
      'dateAddTitle': 'Besonderen Tag hinzufügen',
      'dateNameLabel': 'Worauf freut ihr euch?',
      'dateAnniversary': 'Jahrestag',
      'dateBirthday': 'Geburtstag',
      'dateTrip': 'Reise',
      'dateNight': 'Date',
      'dateMilestone': 'Meilenstein',
      'dateRepeats': 'Kehrt jedes Jahr wieder',
      'dateOnce': 'Findet einmal statt',
      'dateStartCountdown': 'Countdown starten ⏳',
      'datePast': 'vorbei',
      // No special dates
      'datesEmpty':
          'Noch keine besonderen Tage. Fügt den nächsten Tag hinzu, auf den ihr euch freut 💛',
      // Favorite questions
      'favorites': 'Favoriten',
      'favoriteAdd': 'Zu Favoriten hinzufügen',
      'favoriteRemove': 'Aus Favoriten entfernen',
      'favoritesEmpty':
          'Noch keine Favoriten. Tippe auf das Herz einer Frage, zu der du zurückkehren möchtest.',
      // Us in numbers
      'statsTitle': 'Wir in Zahlen',
      'statsAnswers': 'Fragen, die ihr beide beantwortet habt',
      'statsMemories': 'Erinnerungen im Tagebuch',
      'statsNotes': 'Liebesnachrichten zwischen euch',
      'statsDates': 'Ausprobierte Date-Ideen',
      'statsChallenges': 'Geschaffte Challenges',
      'statsEmpty':
          'Eure Geschichte beginnt hier. Diese Zahlen wachsen mit jedem gemeinsamen Moment 🌱',
    },

    // ==========================================
    // 🇪🇸 SPANISH (Español)
    // ==========================================
    'es': {
      'appName': 'GHARAR',
      'appTagline': 'Un Santuario para Dos',
      'welcomeBack': 'Bienvenidos de nuevo',
      'save': 'Guardar',
      'cancel': 'Cancelar',
      'close': 'Cerrar',
      'streakDays': 'Días de Racha de Conexión',
      'streakTitle': 'Racha de Unión',
      'partner': 'Pareja',
      'you': 'Tú',

      // Navigation

      // Onboarding
      'enterYourName': 'Ingresa tu nombre',
      'relationshipStage': '¿En qué etapa está su relación hoy?',
      'stageDating': 'Saliendo & Conociéndonos',
      'stageEngaged': 'Comprometidos & Planeando boda',
      'stageNewlywed': 'Recién Casados (Primeros años)',
      'stageLongTerm': 'Pareja de largo camino',
      'stageMarriedWithKids': 'Casados con hijos',
      'stageLongDistance': 'Amor a distancia',
      'goalDeeperConversations': 'Conversaciones más profundas',
      'goalSpontaneousRomance': 'Romance espontáneo',
      'goalUnderstandingNeeds': 'Entender necesidades emocionales',
      'goalFuturePlanning': 'Alinear sueños del futuro',
      'goalFunAdventures': 'Aventuras divertidas y juegos',
      'goalConflictResolution': 'Resolución serena de conflictos',

      // Partner Invite

      // Home Dashboard
      'daysUntil': 'días restantes',

      // Daily Question

      // Discover & Quizzes

      // Couple Activities

      // Memories & Journal

      // AI Relationship Companion "Noor"
      'noorTitle': 'Noor • Acompañante de Pareja',

      // Profile & Settings
      'unlinkPartner': 'Desvincular Pareja',

      // Authentication & Apple ID
      'signInWithApple': 'Iniciar sesión con Apple',
      'emailHint': 'nombre@ejemplo.com',
      'passwordHint': 'Contraseña (mín. 6 caracteres)',
      'authContinue': 'Entrar al Santuario ➔',
      'signInTab': 'Iniciar sesión',
      'registerTab': 'Nueva cuenta',
      'authAccountInfo': 'Cuenta conectada',
      'signOutBtn': 'Cerrar sesión',
      'signOutConfirm': '¿Estás seguro de que deseas cerrar sesión?',
      'emailRequired': 'Por favor ingresa tu correo electrónico',
      'nameRequired': 'Por favor ingresa tu nombre',
      'passwordRequired': 'La contraseña debe tener al menos 6 caracteres',
      'invalidEmail': 'Por favor ingresa un correo válido',
      // Distance mode, visual notes & home widget
      'distanceTitle': 'NUESTRA DISTANCIA',
      'distanceTogether': 'Cerca',
      'distanceLong': 'A distancia',
      'togetherHeadline': 'Misma ciudad, mismo cielo',
      'togetherRitualLabel': 'El pequeño ritual de esta noche',
      'togetherRitual1':
          'Cocinad juntos una receta nueva, con los móviles en otra habitación.',
      'togetherRitual2':
          'Dad un paseo de 20 minutos y contad algo que os hizo sonreír hoy.',
      'togetherRitual3':
          'Bailad despacio en la cocina con la primera canción que os enamoró.',
      'togetherRitual4':
          'Escribid tres cosas que admiráis el uno del otro e intercambiad los papeles.',
      'togetherNextIdea': 'Otra idea',
      'ldrPartnerTime': '{name} ahora',
      'ldrSetTimezone': 'Configurar zona horaria',
      'ldrUntilMeeting': 'Hasta vernos',
      'ldrDaysLeft': '{days} días',
      'ldrMeetingToday': '¡Hoy! 🎉',
      'ldrSetMeeting': 'Elegir fecha del reencuentro',
      'noteModeText': 'Escribir',
      'noteModeDraw': 'A mano',
      'noteModePhoto': 'Foto',
      'drawHint': 'Escribe o dibuja con el dedo',
      'drawUndo': 'Deshacer',
      'drawClear': 'Borrar',
      'photoCamera': 'Cámara',
      'photoGallery': 'Galería',
      'photoCaptionHint': 'Añade un pie corto (opcional)',
      'visualNoteEmpty': 'Dibuja algo o elige una foto primero.',
      'visualNoteSaveError': 'No se pudo guardar tu nota. Inténtalo de nuevo.',
      'photoPickError': 'No se pudo abrir la foto. Inténtalo de nuevo.',
      'visualNoteSend': 'Enviar a su pantalla de inicio 📲',
      'visualNoteSent': '¡Enviado! Aparecerá en el widget de {name} 📲',
      'widgetFrom': 'De {name}',
      'widgetAddToHome': 'Añadir widget a la pantalla de inicio',
      // Navigation (3 tabs)
      'navToday': 'Hoy',
      'navExplore': 'Explorar',
      'navUs': 'Nosotros',
      'themeTitle': 'Apariencia',
      'themeSystem': 'Sistema',
      'themeLight': 'Claro',
      'themeDark': 'Oscuro',
      'themeToggle': 'Cambiar tema claro/oscuro',
      'unlinkBtn': 'Desconectar de tu pareja',
      'unlinkConfirm':
          'Tu pareja será eliminada de vuestro espacio compartido. Ambos conserváis los recuerdos hasta ahora y recibes un nuevo código de invitación.',
      'unlinkAction': 'Desconectar',
      'unlinkCancel': 'Cancelar',
      'unlinkDone': 'Desconectado. Comparte tu nuevo código cuando quieras.',
      'pairNeedsSignIn':
          'Inicia sesión con Google para conectar con tu pareja.',
      'pairInvalidCode':
          'Ese código no corresponde a ninguna pareja. Revísalo e inténtalo de nuevo.',
      'pairOwnCode': 'Ese es tu propio código. Compártelo con tu pareja.',
      'pairCoupleFull': 'Esta pareja ya tiene dos miembros.',
      'pairFailed':
          'No se pudo conectar ahora. Revisa tu internet e inténtalo de nuevo.',
      'pairOfflineHint':
          'Tu pareja podrá usar este código cuando inicies sesión con Google.',
      'exploreGames': 'Juegos',
      'exploreDates': 'Citas',
      'exploreMemories': 'Recuerdos',
      // Names
      'nameYou': 'Tú',
      'nameYourSoulmate': 'Tu alma gemela',
      // Surprise generator
      'surpriseTitle': 'Generador de Sorpresas Románticas',
      'surpriseSubtitle':
          '¡Un gesto tierno y espontáneo para hacer sonreír hoy a tu pareja!',
      'surpriseRollAnother': 'Otra sorpresa 🎲',
      'surpriseKeepIdea': 'Me encanta esta idea, cerrar',
      'surpriseIdea1':
          'Escribe 3 razones por las que amas a tu pareja en notitas adhesivas y escóndelas en su zapato, su portátil y el bolsillo de su abrigo.',
      'surpriseIdea2':
          'Prepara su bebida caliente favorita justo como le gusta y sírvela con un masaje de hombros de 5 minutos.',
      'surpriseIdea3':
          'Crea en secreto una lista de 7 canciones que cuenten la historia de cómo se conocieron.',
      'surpriseIdea4':
          'Organiza un «baile en silencio» de 30 minutos en el salón, con lucecitas y sin hablar.',
      'surpriseIdea5':
          'Encárgate por completo de la cena y de la rutina de la noche para que tu pareja pueda darse un baño largo y tranquilo.',
      'surpriseIdea6':
          'Deja una flor fresca con una nota dulce escrita a mano en el espejo del baño.',
      'surpriseIdea7':
          'Venda los ojos a tu pareja y ofrécele una cata sensorial de 3 pasos con fresas, chocolate negro y miel.',
      // Connection streak
      'streakActive':
          '¡Maravilloso! Días seguidos cuidando vuestro amor: {days} 🔥',
      'streakRestart':
          'Hoy empieza una nueva racha. Responded juntos a una pregunta 🌱',
      // Together since
      'togetherSince': 'Juntos desde: {date}',
      'togetherSinceEdit': 'Cambiar el día en que empezasteis',
      // Days together
      'daysTogetherLabel': 'días juntos',
      'milestoneDays': 'Día {n}',
      'milestoneYears': 'Año {n}',
      'milestoneNext': 'Próximo: {milestone} • días restantes: {days}',
      'milestoneToday': '¡Hoy: {milestone}! Celebraos 💛',
      // Deleting
      'deleteTitle': '¿Eliminar?',
      'deleteConfirm':
          '«{item}» se eliminará para los dos. Esta acción no se puede deshacer.',
      'deleteAction': 'Eliminar',
      // Journal search
      'journalSearchHint': 'Busca en vuestros recuerdos',
      'journalSearchClear': 'Borrar búsqueda',
      'journalNoMatch': 'Ningún recuerdo coincide con la búsqueda.',
      // On this day
      'flashbackTitle': 'Un día como hoy',
      'flashbackYearOne': 'hace 1 año',
      'flashbackYears': 'hace {n} años',
      'flashbackMonthOne': 'hace 1 mes',
      'flashbackMonths': 'hace {n} meses',
      // Special dates
      'dateAddTitle': 'Añadir una fecha especial',
      'dateNameLabel': '¿Qué día estáis esperando?',
      'dateAnniversary': 'Aniversario',
      'dateBirthday': 'Cumpleaños',
      'dateTrip': 'Viaje',
      'dateNight': 'Cita',
      'dateMilestone': 'Momento clave',
      'dateRepeats': 'Se repite cada año',
      'dateOnce': 'Ocurre una vez',
      'dateStartCountdown': 'Empezar la cuenta atrás ⏳',
      'datePast': 'pasado',
      // No special dates
      'datesEmpty':
          'Aún no hay fechas especiales. Añadid el próximo día que os hace ilusión 💛',
      // Favorite questions
      'favorites': 'Favoritas',
      'favoriteAdd': 'Añadir a favoritas',
      'favoriteRemove': 'Quitar de favoritas',
      'favoritesEmpty':
          'Aún no hay favoritas. Toca el corazón de una pregunta a la que quieras volver.',
      // Us in numbers
      'statsTitle': 'Nosotros en números',
      'statsAnswers': 'Preguntas que respondisteis los dos',
      'statsMemories': 'Recuerdos en vuestro diario',
      'statsNotes': 'Notas de amor entre vosotros',
      'statsDates': 'Ideas de citas que probasteis',
      'statsChallenges': 'Retos completados',
      'statsEmpty':
          'Vuestra historia empieza aquí. Estos números crecen con cada momento compartido 🌱',
    },

    // ==========================================
    // 🇫🇷 FRENCH (Français)
    // ==========================================
    'fr': {
      'appName': 'GHARAR',
      'appTagline': 'Un Sanctuaire pour Deux',
      'welcomeBack': 'Bon retour parmi nous',
      'save': 'Enregistrer',
      'cancel': 'Annuler',
      'close': 'Fermer',
      'streakDays': 'Jours de Série Amoureuse',
      'streakTitle': 'Série de Connexion',
      'partner': 'Partenaire',
      'you': 'Toi',

      // Navigation

      // Onboarding
      'enterYourName': 'Saisis ton prénom',
      'relationshipStage': 'Où en est votre relation aujourd’hui ?',
      'stageDating': 'Rencontre & Découverte',
      'stageEngaged': 'Fiancés & Préparation du mariage',
      'stageNewlywed': 'Jeunes Mariés (Premières années)',
      'stageLongTerm': 'Partenaires de longue date',
      'stageMarriedWithKids': 'Mariés avec enfants',
      'stageLongDistance': 'Amour à distance',
      'goalDeeperConversations': 'Conversations plus profondes',
      'goalSpontaneousRomance': 'Romantisme spontané',
      'goalUnderstandingNeeds': 'Comprendre les besoins émotionnels',
      'goalFuturePlanning': 'Harmoniser nos rêves d’avenir',
      'goalFunAdventures': 'Jeux complices & aventures',
      'goalConflictResolution': 'Communication douce & apaisement',

      // Partner Invite

      // Home Dashboard
      'daysUntil': 'jours restants',

      // Daily Question

      // Discover & Quizzes

      // Couple Activities

      // Memories & Journal

      // AI Relationship Companion "Noor"
      'noorTitle': 'Noor • Compagnon de Relation',

      // Profile & Settings
      'unlinkPartner': 'Dissocier le Partenaire',

      // Authentication & Apple ID
      'signInWithApple': 'Continuer avec Apple',
      'emailHint': 'prenom@exemple.com',
      'passwordHint': 'Mot de passe (min. 6 caractères)',
      'authContinue': 'Entrer dans le Sanctuaire ➔',
      'signInTab': 'Connexion',
      'registerTab': 'Nouveau compte',
      'authAccountInfo': 'Compte connecté',
      'signOutBtn': 'Se déconnecter',
      'signOutConfirm': 'Voulez-vous vraiment vous déconnecter ?',
      'emailRequired': 'Veuillez saisir votre adresse e-mail',
      'nameRequired': 'Veuillez saisir votre nom',
      'passwordRequired':
          'Le mot de passe doit comporter au moins 6 caractères',
      'invalidEmail': 'Veuillez saisir une adresse e-mail valide',
      // Distance mode, visual notes & home widget
      'distanceTitle': 'NOTRE DISTANCE',
      'distanceTogether': 'Tout près',
      'distanceLong': 'À distance',
      'togetherHeadline': 'Même ville, même ciel',
      'togetherRitualLabel': 'Le petit rituel de ce soir',
      'togetherRitual1':
          'Cuisinez ensemble une nouvelle recette, téléphones dans une autre pièce.',
      'togetherRitual2':
          'Faites une marche de 20 minutes et partagez ce qui vous a fait sourire aujourd\'hui.',
      'togetherRitual3':
          'Dansez lentement dans la cuisine sur la première chanson que vous avez aimée tous les deux.',
      'togetherRitual4':
          'Écrivez trois choses que vous appréciez l\'un chez l\'autre et échangez vos papiers.',
      'togetherNextIdea': 'Autre idée',
      'ldrPartnerTime': '{name} en ce moment',
      'ldrSetTimezone': 'Définir le fuseau horaire',
      'ldrUntilMeeting': 'Jusqu\'aux retrouvailles',
      'ldrDaysLeft': '{days} jours',
      'ldrMeetingToday': 'Aujourd\'hui ! 🎉',
      'ldrSetMeeting': 'Choisir la date des retrouvailles',
      'noteModeText': 'Écrire',
      'noteModeDraw': 'Manuscrit',
      'noteModePhoto': 'Photo',
      'drawHint': 'Écris ou dessine avec ton doigt',
      'drawUndo': 'Annuler',
      'drawClear': 'Effacer',
      'photoCamera': 'Appareil photo',
      'photoGallery': 'Galerie',
      'photoCaptionHint': 'Ajoute une courte légende (facultatif)',
      'visualNoteEmpty': 'Dessine quelque chose ou choisis d\'abord une photo.',
      'visualNoteSaveError': 'Impossible d\'enregistrer ta note. Réessaie.',
      'photoPickError': 'Impossible d\'ouvrir la photo. Réessaie.',
      'visualNoteSend': 'Envoyer sur son écran d\'accueil 📲',
      'visualNoteSent': 'Envoyé ! Visible dans le widget de {name} 📲',
      'widgetFrom': 'De {name}',
      'widgetAddToHome': 'Ajouter le widget à l\'écran d\'accueil',
      // Navigation (3 tabs)
      'navToday': 'Aujourd\'hui',
      'navExplore': 'Explorer',
      'navUs': 'Nous',
      'themeTitle': 'Apparence',
      'themeSystem': 'Système',
      'themeLight': 'Clair',
      'themeDark': 'Sombre',
      'themeToggle': 'Basculer thème clair/sombre',
      'unlinkBtn': 'Se déconnecter de ton partenaire',
      'unlinkConfirm':
          'Ton partenaire sera retiré de votre espace partagé. Vous gardez tous les deux vos souvenirs, et tu reçois un nouveau code d’invitation.',
      'unlinkAction': 'Déconnecter',
      'unlinkCancel': 'Annuler',
      'unlinkDone': 'Déconnecté. Partage ton nouveau code quand tu es prêt.',
      'pairNeedsSignIn':
          'Connecte-toi avec Google pour te relier à ton partenaire.',
      'pairInvalidCode':
          'Ce code ne correspond à aucun couple. Vérifie-le et réessaie.',
      'pairOwnCode':
          "C'est ton propre code. Partage-le plutôt avec ton partenaire.",
      'pairCoupleFull': 'Ce couple a déjà deux partenaires.',
      'pairFailed':
          'Connexion impossible pour le moment. Vérifie ta connexion et réessaie.',
      'pairOfflineHint':
          'Ton partenaire pourra utiliser ce code une fois que tu seras connecté avec Google.',
      'exploreGames': 'Jeux',
      'exploreDates': 'Sorties',
      'exploreMemories': 'Souvenirs',
      // Names
      'nameYou': 'Toi',
      'nameYourSoulmate': 'Ton âme sœur',
      // Surprise generator
      'surpriseTitle': 'Générateur de surprises romantiques',
      'surpriseSubtitle':
          'Un geste tendre et spontané pour faire sourire ton partenaire aujourd\'hui !',
      'surpriseRollAnother': 'Tirer une autre surprise 🎲',
      'surpriseKeepIdea': 'J\'adore cette idée, fermer',
      'surpriseIdea1':
          'Écris 3 raisons pour lesquelles tu l\'aimes sur des petits post-it et glisse-les dans sa chaussure, son ordinateur et la poche de son manteau.',
      'surpriseIdea2':
          'Prépare sa boisson chaude préférée exactement à son goût et sers-la avec un massage des épaules de 5 minutes.',
      'surpriseIdea3':
          'Crée en secret une playlist de 7 chansons qui racontent l\'histoire de votre rencontre.',
      'surpriseIdea4':
          'Organise une « danse silencieuse » de 30 minutes dans le salon, avec des guirlandes lumineuses et sans un mot.',
      'surpriseIdea5':
          'Prends entièrement en charge le dîner et le coucher pour que ton partenaire puisse profiter d\'un long bain apaisant.',
      'surpriseIdea6':
          'Laisse une fleur fraîche et un petit mot doux écrit à la main sur le miroir de la salle de bain.',
      'surpriseIdea7':
          'Bande les yeux de ton partenaire et offre-lui une dégustation sensorielle en 3 étapes : fraises, chocolat noir et miel.',
      // Connection streak
      'streakActive':
          'Magnifique ! Jours d\'affilée à nourrir votre amour : {days} 🔥',
      'streakRestart':
          'Une nouvelle série commence aujourd\'hui. Répondez ensemble à une question 🌱',
      // Together since
      'togetherSince': 'Ensemble depuis : {date}',
      'togetherSinceEdit': 'Modifier le jour de votre rencontre amoureuse',
      // Days together
      'daysTogetherLabel': 'jours ensemble',
      'milestoneDays': 'Jour {n}',
      'milestoneYears': 'Année {n}',
      'milestoneNext': 'À venir : {milestone} • jours restants : {days}',
      'milestoneToday': 'Aujourd\'hui : {milestone} ! Fêtez votre amour 💛',
      // Deleting
      'deleteTitle': 'Supprimer ?',
      'deleteConfirm':
          '« {item} » sera supprimé pour vous deux. Cette action est irréversible.',
      'deleteAction': 'Supprimer',
      // Journal search
      'journalSearchHint': 'Rechercher dans vos souvenirs',
      'journalSearchClear': 'Effacer la recherche',
      'journalNoMatch': 'Aucun souvenir ne correspond à la recherche.',
      // On this day
      'flashbackTitle': 'Ce jour-là',
      'flashbackYearOne': 'il y a 1 an',
      'flashbackYears': 'il y a {n} ans',
      'flashbackMonthOne': 'il y a 1 mois',
      'flashbackMonths': 'il y a {n} mois',
      // Special dates
      'dateAddTitle': 'Ajouter une date spéciale',
      'dateNameLabel': 'Quel jour attendez-vous ?',
      'dateAnniversary': 'Anniversaire de couple',
      'dateBirthday': 'Anniversaire',
      'dateTrip': 'Voyage',
      'dateNight': 'Rendez-vous',
      'dateMilestone': 'Étape',
      'dateRepeats': 'Revient chaque année',
      'dateOnce': 'N\'a lieu qu\'une fois',
      'dateStartCountdown': 'Lancer le compte à rebours ⏳',
      'datePast': 'passé',
      // No special dates
      'datesEmpty':
          'Pas encore de date spéciale. Ajoutez le prochain jour que vous attendez 💛',
      // Favorite questions
      'favorites': 'Favoris',
      'favoriteAdd': 'Ajouter aux favoris',
      'favoriteRemove': 'Retirer des favoris',
      'favoritesEmpty':
          'Pas encore de favoris. Touchez le cœur d\'une question à laquelle vous voulez revenir.',
      // Us in numbers
      'statsTitle': 'Nous en chiffres',
      'statsAnswers': 'Questions auxquelles vous avez répondu tous les deux',
      'statsMemories': 'Souvenirs dans votre journal',
      'statsNotes': 'Mots doux entre vous',
      'statsDates': 'Idées de rendez-vous essayées',
      'statsChallenges': 'Défis relevés',
      'statsEmpty':
          'Votre histoire commence ici. Ces chiffres grandissent à chaque moment partagé 🌱',
    },

    // ==========================================
    // 🇮🇹 ITALIAN (Italiano)
    // ==========================================
    'it': {
      'appName': 'GHARAR',
      'appTagline': 'Un Santuario per Due',
      'welcomeBack': 'Bentornati',
      'save': 'Salva',
      'cancel': 'Annulla',
      'close': 'Chiudi',
      'streakDays': 'Giorni di Intesa Continua',
      'streakTitle': 'Sequenza d’Amore',
      'partner': 'Partner',
      'you': 'Tu',

      // Navigation

      // Onboarding
      'enterYourName': 'Inserisci il tuo nome',
      'relationshipStage': 'A quale punto è la vostra storia?',
      'stageDating': 'Frequentazione & Conoscenza',
      'stageEngaged': 'Fidanzati & Progetti di nozze',
      'stageNewlywed': 'Sposi Novelli (Primi anni)',
      'stageLongTerm': 'Compagni di lunga data',
      'stageMarriedWithKids': 'Sposati con figli',
      'stageLongDistance': 'Amore a distanza',
      'goalDeeperConversations': 'Conversazioni più profonde',
      'goalSpontaneousRomance': 'Romanticismo spontaneo',
      'goalUnderstandingNeeds': 'Comprendere i bisogni del cuore',
      'goalFuturePlanning': 'Armonizzare i sogni del futuro',
      'goalFunAdventures': 'Giochi complici & avventure',
      'goalConflictResolution': 'Dialogo gentile e riconciliazione',

      // Partner Invite

      // Home Dashboard
      'daysUntil': 'giorni rimasti',

      // Daily Question

      // Discover & Quizzes

      // Couple Activities

      // Memories & Journal

      // AI Relationship Companion "Noor"
      'noorTitle': 'Noor • Guida di Coppia',

      // Profile & Settings
      'unlinkPartner': 'Scollega Partner',

      // Authentication & Apple ID
      'signInWithApple': 'Accedi con Apple',
      'emailHint': 'nome@esempio.it',
      'passwordHint': 'Password (almeno 6 caratteri)',
      'authContinue': 'Entra nel Santuario ➔',
      'signInTab': 'Accedi',
      'registerTab': 'Nuovo account',
      'authAccountInfo': 'Account connesso',
      'signOutBtn': 'Disconnetti',
      'signOutConfirm': 'Sei sicuro di voler uscire?',
      'emailRequired': 'Inserisci il tuo indirizzo e-mail',
      'nameRequired': 'Inserisci il tuo nome',
      'passwordRequired': 'La password deve contenere almeno 6 caratteri',
      'invalidEmail': 'Inserisci un indirizzo e-mail valido',
      // Distance mode, visual notes & home widget
      'distanceTitle': 'LA NOSTRA DISTANZA',
      'distanceTogether': 'Vicini',
      'distanceLong': 'A distanza',
      'togetherHeadline': 'Stessa città, stesso cielo',
      'togetherRitualLabel': 'Il piccolo rituale di stasera',
      'togetherRitual1':
          'Cucinate insieme una ricetta nuova, con i telefoni in un\'altra stanza.',
      'togetherRitual2':
          'Fate una passeggiata di 20 minuti e raccontatevi cosa vi ha fatto sorridere oggi.',
      'togetherRitual3':
          'Ballate lentamente in cucina sulla prima canzone che avete amato insieme.',
      'togetherRitual4':
          'Scrivete tre cose che apprezzate l\'uno dell\'altra e scambiatevi i bigliettini.',
      'togetherNextIdea': 'Un\'altra idea',
      'ldrPartnerTime': '{name} adesso',
      'ldrSetTimezone': 'Imposta fuso orario',
      'ldrUntilMeeting': 'Al prossimo incontro',
      'ldrDaysLeft': '{days} giorni',
      'ldrMeetingToday': 'Oggi! 🎉',
      'ldrSetMeeting': 'Scegli la data dell\'incontro',
      'noteModeText': 'Scrivi',
      'noteModeDraw': 'A mano',
      'noteModePhoto': 'Foto',
      'drawHint': 'Scrivi o disegna con il dito',
      'drawUndo': 'Annulla',
      'drawClear': 'Cancella',
      'photoCamera': 'Fotocamera',
      'photoGallery': 'Galleria',
      'photoCaptionHint': 'Aggiungi una breve didascalia (facoltativa)',
      'visualNoteEmpty': 'Prima disegna qualcosa o scegli una foto.',
      'visualNoteSaveError': 'Impossibile salvare la nota. Riprova.',
      'photoPickError': 'Impossibile aprire la foto. Riprova.',
      'visualNoteSend': 'Invia alla sua schermata Home 📲',
      'visualNoteSent': 'Inviato! Comparirà nel widget di {name} 📲',
      'widgetFrom': 'Da {name}',
      'widgetAddToHome': 'Aggiungi il widget alla schermata Home',
      // Navigation (3 tabs)
      'navToday': 'Oggi',
      'navExplore': 'Esplora',
      'navUs': 'Noi',
      'themeTitle': 'Aspetto',
      'themeSystem': 'Sistema',
      'themeLight': 'Chiaro',
      'themeDark': 'Scuro',
      'themeToggle': 'Cambia tema chiaro/scuro',
      'unlinkBtn': 'Disconnetti dal partner',
      'unlinkConfirm':
          'Il tuo partner verrà rimosso dal vostro spazio condiviso. Entrambi conservate i ricordi finora e ricevi un nuovo codice di invito.',
      'unlinkAction': 'Disconnetti',
      'unlinkCancel': 'Annulla',
      'unlinkDone': 'Disconnesso. Condividi il nuovo codice quando sei pronto.',
      'pairNeedsSignIn': 'Accedi con Google per collegarti al tuo partner.',
      'pairInvalidCode':
          'Questo codice non corrisponde a nessuna coppia. Controllalo e riprova.',
      'pairOwnCode':
          'Questo è il tuo codice. Condividilo invece con il tuo partner.',
      'pairCoupleFull': 'Questa coppia ha già due partner.',
      'pairFailed':
          'Impossibile collegarsi ora. Controlla la connessione e riprova.',
      'pairOfflineHint':
          'Il tuo partner potrà usare questo codice quando accedi con Google.',
      'exploreGames': 'Giochi',
      'exploreDates': 'Appuntamenti',
      'exploreMemories': 'Ricordi',
      // Names
      'nameYou': 'Tu',
      'nameYourSoulmate': 'La tua anima gemella',
      // Surprise generator
      'surpriseTitle': 'Generatore di sorprese romantiche',
      'surpriseSubtitle':
          'Un gesto dolce e spontaneo per far sorridere oggi il tuo partner!',
      'surpriseRollAnother': 'Un\'altra sorpresa 🎲',
      'surpriseKeepIdea': 'Adoro questa idea, chiudi',
      'surpriseIdea1':
          'Scrivi 3 motivi per cui ami il tuo partner su piccoli post-it e nascondili nella sua scarpa, nel portatile e nella tasca del cappotto.',
      'surpriseIdea2':
          'Prepara la sua bevanda calda preferita proprio come la preferisce e servila con un massaggio alle spalle di 5 minuti.',
      'surpriseIdea3':
          'Crea in segreto una playlist di 7 canzoni che raccontino la storia di come vi siete conosciuti.',
      'surpriseIdea4':
          'Organizza un «ballo silenzioso» di 30 minuti in salotto, con lucine e senza parlare.',
      'surpriseIdea5':
          'Occupati tu della cena e della routine serale, così il tuo partner potrà concedersi un lungo bagno rilassante.',
      'surpriseIdea6':
          'Lascia un fiore fresco con un dolce biglietto scritto a mano sullo specchio del bagno.',
      'surpriseIdea7':
          'Benda gli occhi al tuo partner e offrigli una degustazione sensoriale in 3 tappe con fragole, cioccolato fondente e miele.',
      // Connection streak
      'streakActive':
          'Splendido! Giorni di fila in cui avete curato il vostro amore: {days} 🔥',
      'streakRestart':
          'Oggi inizia una nuova serie. Rispondete insieme a una domanda 🌱',
      // Together since
      'togetherSince': 'Insieme dal {date}',
      'togetherSinceEdit': 'Cambia il giorno in cui vi siete messi insieme',
      // Days together
      'daysTogetherLabel': 'giorni insieme',
      'milestoneDays': 'Giorno {n}',
      'milestoneYears': 'Anno {n}',
      'milestoneNext': 'Prossimo: {milestone} • giorni mancanti: {days}',
      'milestoneToday': 'Oggi: {milestone}! Festeggiatevi 💛',
      // Deleting
      'deleteTitle': 'Eliminare?',
      'deleteConfirm':
          '“{item}” verrà eliminato per entrambi. L\'operazione non può essere annullata.',
      'deleteAction': 'Elimina',
      // Journal search
      'journalSearchHint': 'Cerca nei vostri ricordi',
      'journalSearchClear': 'Cancella ricerca',
      'journalNoMatch': 'Nessun ricordo corrisponde alla ricerca.',
      // On this day
      'flashbackTitle': 'In questo giorno',
      'flashbackYearOne': '1 anno fa',
      'flashbackYears': '{n} anni fa',
      'flashbackMonthOne': '1 mese fa',
      'flashbackMonths': '{n} mesi fa',
      // Special dates
      'dateAddTitle': 'Aggiungi una data speciale',
      'dateNameLabel': 'Quale giorno aspettate?',
      'dateAnniversary': 'Anniversario',
      'dateBirthday': 'Compleanno',
      'dateTrip': 'Viaggio',
      'dateNight': 'Appuntamento',
      'dateMilestone': 'Traguardo',
      'dateRepeats': 'Si ripete ogni anno',
      'dateOnce': 'Accade una volta',
      'dateStartCountdown': 'Avvia il conto alla rovescia ⏳',
      'datePast': 'passato',
      // No special dates
      'datesEmpty':
          'Ancora nessuna data speciale. Aggiungete il prossimo giorno che aspettate 💛',
      // Favorite questions
      'favorites': 'Preferite',
      'favoriteAdd': 'Aggiungi alle preferite',
      'favoriteRemove': 'Rimuovi dalle preferite',
      'favoritesEmpty':
          'Ancora nessuna preferita. Tocca il cuore di una domanda a cui vuoi tornare.',
      // Us in numbers
      'statsTitle': 'Noi in numeri',
      'statsAnswers': 'Domande a cui avete risposto entrambi',
      'statsMemories': 'Ricordi nel vostro diario',
      'statsNotes': 'Bigliettini d\'amore tra voi',
      'statsDates': 'Idee per appuntamenti provate',
      'statsChallenges': 'Sfide completate',
      'statsEmpty':
          'La vostra storia inizia qui. Questi numeri crescono con ogni momento condiviso 🌱',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ??
        _localizedValues['en']?[key] ??
        key;
  }

  String t(String key) => translate(key);

  bool hasKey(String key) =>
      _localizedValues[locale.languageCode]?.containsKey(key) ?? false;

  /// Translates [key] and fills `{placeholder}` tokens from [args].
  String format(String key, Map<String, String> args) {
    var text = translate(key);
    args.forEach((name, value) => text = text.replaceAll('{$name}', value));
    return text;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLanguage.supportedLanguages.any((l) => l.code == locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
