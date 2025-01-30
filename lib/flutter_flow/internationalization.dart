import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['en', 'tl'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? enText = '',
    String? tlText = '',
  }) =>
      [enText, tlText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // Home
  {
    'c3m9rhi3': {
      'en': 'How are you feeling today?',
      'tl': 'Ano ang pakiramdam mo ngayon?',
    },
    'm0ah3p8k': {
      'en': 'Emergency contacts',
      'tl': 'Ano ang pakiramdam mo ngayon?',
    },
    'jntalnzt': {
      'en': 'Home',
      'tl': 'Bahay',
    },
  },
  // Med
  {
    'qs8cw9tw': {
      'en': 'How are you feeling today?',
      'tl': 'Ano ang pakiramdam mo ngayon?',
    },
    'b6l44900': {
      'en': 'Get Started',
      'tl': 'Magsimula',
    },
    '4lftmy6s': {
      'en': 'Add reminders for your medication, & track your inventory',
      'tl':
          'Magdagdag ng mga paalala para sa iyong gamot, at subaybayan ang iyong imbentaryo',
    },
    'dprpkmxf': {
      'en': 'Add first reminder',
      'tl': 'Magdagdag ng unang paalala',
    },
    '5mhlskno': {
      'en': 'Med',
      'tl': 'Med',
    },
  },
  // Edu
  {
    'zozwjp4r': {
      'en': 'Education & Awareness',
      'tl': 'Edukasyon at Kamalayan',
    },
    'zdkqvu72': {
      'en': 'Education',
      'tl': 'Bahay',
    },
  },
  // OnBoard
  {
    'cp5jniws': {
      'en': 'Welcome to MedTrack!',
      'tl': 'Maligayang pagdating sa MedTrack!',
    },
    '6jrp0dvk': {
      'en':
          'Track your medications, set reminders, and stay on top of your health.',
      'tl':
          'Subaybayan ang iyong mga gamot, magtakda ng mga paalala, at manatili sa itaas ng iyong kalusugan.',
    },
    'hicv9d0h': {
      'en': 'Next',
      'tl': 'Susunod',
    },
    'mzymf340': {
      'en': 'Request necessary permissions',
      'tl': 'Humiling ng mga kinakailangang pahintulot',
    },
    '88dxx8nl': {
      'en':
          'We need access to notifications to send you reminders, & recommend the nearest pharmacies near you',
      'tl':
          'Kailangan namin ng access sa mga notification para magpadala sa iyo ng mga paalala, at magrekomenda ng mga pinakamalapit na parmasya na malapit sa iyo',
    },
    'wc2rjw2z': {
      'en': 'Next',
      'tl': 'Susunod',
    },
    'esmao05z': {
      'en': 'All done!',
      'tl': 'Tapos na lahat!',
    },
    '9hysw5nb': {
      'en': 'Welcome to MedTrack!',
      'tl': 'Maligayang pagdating sa MedTrack!',
    },
    'nzarxdai': {
      'en': 'Home',
      'tl': 'Bahay',
    },
    'qsx48mpf': {
      'en': 'Home',
      'tl': 'Bahay',
    },
  },
  // Welcome
  {
    '8l0jhn3x': {
      'en': 'Welcome',
      'tl': 'Maligayang pagdating',
    },
    'av8guic1': {
      'en': 'Home',
      'tl': 'Bahay',
    },
  },
  // Articles
  {
    'v6942wom': {
      'en': ' Glow Up: Taking Care of Your Skin',
      'tl': 'Glow Up: Pangangalaga sa Iyong Balat',
    },
    'x25u8qia': {
      'en':
          '### **1. Glow Up: Taking Care of Your Skin**  \nYour skin is your body’s largest organ and deserves some TLC! Start by staying hydrated—drink at least 8 glasses of water daily. Incorporate a balanced diet rich in antioxidants, such as berries, spinach, and nuts, to combat free radicals and promote healthy skin. \n\nDon’t forget sunscreen (SPF 30 or higher) to protect against harmful UV rays, even on cloudy days. \n\nFor a natural remedy, try applying aloe vera gel to soothe irritation or honey as a gentle moisturizer. \n\nRegular exfoliation (1-2 times a week) can also help remove dead skin cells and reveal a brighter complexion. Remember, consistency is key to achieving that healthy, radiant glow!  \n',
      'tl':
          '### **4. Muscle Mastery: Pagbuo at Pagpapanatili ng Lakas**  \nAng malalakas na kalamnan ay mahalaga para sa pangkalahatang kalusugan at kadaliang kumilos. \n\nIsama ang mga pagsasanay sa lakas tulad ng weightlifting, resistance band, o bodyweight exercises (hal., push-up, squats) sa iyong routine nang hindi bababa sa 2-3 beses sa isang linggo. \n\nAng mga pagkaing mayaman sa protina tulad ng mga itlog, lean meat, beans, at lentils ay mahalaga para sa pagkumpuni at paglaki ng kalamnan. Para sa paggaling, tiyaking nakakakuha ka ng sapat na tulog at manatiling hydrated. \n\nAng pag-stretch pagkatapos ng pag-eehersisyo ay maaaring makatulong na maiwasan ang pananakit at mapabuti ang kakayahang umangkop. \n\nKung nakakaranas ka ng pananakit ng kalamnan, ang isang mainit na paliguan o banayad na masahe ay maaaring makapagbigay ng ginhawa. Tandaan, ang pahinga at wastong nutrisyon ay kasinghalaga ng pag-eehersisyo mismo!',
    },
    'l6y4xcap': {
      'en': 'Heart Matters: Boosting Your Cardiovascular Health',
      'tl': 'Mahalaga sa Puso: Pagpapalakas ng Iyong Cardiovascular Health',
    },
    'ug6u0xy1': {
      'en':
          '### **2. Heart Matters: Boosting Your Cardiovascular Health**  \nYour heart works hard, so show it some love! \n\nRegular cardio exercises like brisk walking, jogging, or cycling can improve circulation and strengthen your heart. \n\nPair this with a diet low in saturated fats and high in omega-3s, found in foods like salmon, walnuts, and flaxseeds. Incorporate garlic into your meals, as it’s known to support heart health by reducing blood pressure and cholesterol. \n\nAdditionally, deep breathing exercises or yoga can help reduce stress, which is crucial for maintaining a healthy heart. \n\nDon’t forget to monitor your blood pressure regularly and consult your doctor for personalized advice.  \n',
      'tl':
          '### **4. Muscle Mastery: Pagbuo at Pagpapanatili ng Lakas**  \nAng malalakas na kalamnan ay mahalaga para sa pangkalahatang kalusugan at kadaliang kumilos. \n\nIsama ang mga pagsasanay sa lakas tulad ng weightlifting, resistance band, o bodyweight exercises (hal., push-up, squats) sa iyong routine nang hindi bababa sa 2-3 beses sa isang linggo. \n\nAng mga pagkaing mayaman sa protina tulad ng mga itlog, lean meat, beans, at lentils ay mahalaga para sa pagkumpuni at paglaki ng kalamnan. Para sa paggaling, tiyaking nakakakuha ka ng sapat na tulog at manatiling hydrated. \n\nAng pag-stretch pagkatapos ng pag-eehersisyo ay maaaring makatulong na maiwasan ang pananakit at mapabuti ang kakayahang umangkop. \n\nKung nakakaranas ka ng pananakit ng kalamnan, ang isang mainit na paliguan o banayad na masahe ay maaaring makapagbigay ng ginhawa. Tandaan, ang pahinga at wastong nutrisyon ay kasinghalaga ng pag-eehersisyo mismo!',
    },
    'q9a159ct': {
      'en': 'Joint Joy: Keeping Your Joints Healthy',
      'tl':
          'Pinagsanib na Kagalakan: Pagpapanatiling Malusog ang Iyong Mga Kasukasuan',
    },
    '6zh70dvg': {
      'en':
          '### **3. Joint Joy: Keeping Your Joints Healthy**  \nJoints are the unsung heroes of movement, so keep them in top shape! \n\nLow-impact exercises like swimming, yoga, or tai chi can improve flexibility and reduce stiffness. \n\nIncorporate anti-inflammatory foods like turmeric, ginger, and leafy greens into your diet to support joint health. For natural relief, try warm compresses or Epsom salt baths to ease discomfort and improve mobility. Stretching daily can also help maintain joint flexibility and prevent injuries. \n\nIf you experience persistent pain, consult a healthcare professional for tailored recommendations.  \n',
      'tl':
          '### **4. Muscle Mastery: Pagbuo at Pagpapanatili ng Lakas**  \nAng malalakas na kalamnan ay mahalaga para sa pangkalahatang kalusugan at kadaliang kumilos. \n\nIsama ang mga pagsasanay sa lakas tulad ng weightlifting, resistance band, o bodyweight exercises (hal., push-up, squats) sa iyong routine nang hindi bababa sa 2-3 beses sa isang linggo. \n\nAng mga pagkaing mayaman sa protina tulad ng mga itlog, lean meat, beans, at lentils ay mahalaga para sa pagkumpuni at paglaki ng kalamnan. Para sa paggaling, tiyaking nakakakuha ka ng sapat na tulog at manatiling hydrated. \n\nAng pag-stretch pagkatapos ng pag-eehersisyo ay maaaring makatulong na maiwasan ang pananakit at mapabuti ang kakayahang umangkop. \n\nKung nakakaranas ka ng pananakit ng kalamnan, ang isang mainit na paliguan o banayad na masahe ay maaaring makapagbigay ng ginhawa. Tandaan, ang pahinga at wastong nutrisyon ay kasinghalaga ng pag-eehersisyo mismo!',
    },
    'a1286pbc': {
      'en': 'Muscle Mastery: Building and Maintaining Strength',
      'tl': 'Muscle Mastery: Pagbuo at Pagpapanatili ng Lakas',
    },
    '3vkatgb8': {
      'en':
          '### **4. Muscle Mastery: Building and Maintaining Strength**  \nStrong muscles are essential for overall health and mobility. \n\nIncorporate strength training exercises like weightlifting, resistance bands, or bodyweight exercises (e.g., push-ups, squats) into your routine at least 2-3 times a week. \n\nProtein-rich foods like eggs, lean meat, beans, and lentils are crucial for muscle repair and growth. For recovery, ensure you’re getting enough sleep and staying hydrated. \n\nStretching after workouts can help prevent soreness and improve flexibility. \n\nIf you experience muscle pain, a warm bath or gentle massage can provide relief. Remember, rest and proper nutrition are just as important as the workout itself!  \n',
      'tl':
          '### **4. Muscle Mastery: Pagbuo at Pagpapanatili ng Lakas**  \nAng malalakas na kalamnan ay mahalaga para sa pangkalahatang kalusugan at kadaliang kumilos. \n\nIsama ang mga pagsasanay sa lakas tulad ng weightlifting, resistance band, o bodyweight exercises (hal., push-up, squats) sa iyong routine nang hindi bababa sa 2-3 beses sa isang linggo. \n\nAng mga pagkaing mayaman sa protina tulad ng mga itlog, lean meat, beans, at lentils ay mahalaga para sa pagkumpuni at paglaki ng kalamnan. Para sa paggaling, tiyaking nakakakuha ka ng sapat na tulog at manatiling hydrated. \n\nAng pag-stretch pagkatapos ng pag-eehersisyo ay maaaring makatulong na maiwasan ang pananakit at mapabuti ang kakayahang umangkop. \n\nKung nakakaranas ka ng pananakit ng kalamnan, ang isang mainit na paliguan o banayad na masahe ay maaaring makapagbigay ng ginhawa. Tandaan, ang pahinga at wastong nutrisyon ay kasinghalaga ng pag-eehersisyo mismo!',
    },
    'wfh0y58j': {
      'en': 'Articles',
      'tl': 'Mga artikulo',
    },
    'owgv1yra': {
      'en': 'Home',
      'tl': 'Bahay',
    },
  },
  // Settings
  {
    'jbr7iv2d': {
      'en': 'Settings',
      'tl': 'Mga setting',
    },
    '02e1k9gd': {
      'en': 'Notifications',
      'tl': 'Mga abiso',
    },
    '65qr99hz': {
      'en': 'Push Notifications',
      'tl': 'Mga Push Notification',
    },
    '4nz21lkg': {
      'en': 'Preferences',
      'tl': 'Mga Kagustuhan',
    },
    'rhfmjzkr': {
      'en': 'App Theme',
      'tl': 'Tema ng App',
    },
    'eu9mvad5': {
      'en': 'Language',
      'tl': 'Wika',
    },
    'wa8tj3i5': {
      'en': 'Select...',
      'tl': 'Pumili...',
    },
    'q31gixrh': {
      'en': 'Search...',
      'tl': 'Hanapin...',
    },
    'c8rck2d6': {
      'en': 'English',
      'tl': 'English',
    },
    'sh1ni7ya': {
      'en': 'Tagalog',
      'tl': 'Tagalog',
    },
    '6ho90gvw': {
      'en': 'Support',
      'tl': 'Suporta',
    },
    '32s0ry0n': {
      'en': 'Help Center',
      'tl': 'Help Center',
    },
    'k0vh7ovn': {
      'en': 'Contact Support',
      'tl': 'Makipag-ugnayan sa Suporta',
    },
    '813x3kbi': {
      'en': 'Terms of Service',
      'tl': 'Mga Tuntunin ng Serbisyo',
    },
    'gguf3vvt': {
      'en': 'Privacy Policy',
      'tl': 'Patakaran sa Privacy',
    },
  },
  // Intro
  {
    '45gdv7br': {
      'en': 'Intro',
      'tl': 'Intro',
    },
    'uxy3llrf': {
      'en': 'Home',
      'tl': 'Bahay',
    },
  },
  // Emergency
  {
    '739fv6wu': {
      'en': 'Emergency Contacts',
      'tl': '',
    },
    'sw8thdsy': {
      'en': 'Emergency Services',
      'tl': '',
    },
    '6dl770u4': {
      'en': 'Emergency - 911',
      'tl': '',
    },
    'rxtr379a': {
      'en': 'Police, Fire, Ambulance',
      'tl': '',
    },
    'iwerx4ac': {
      'en': 'Support Services',
      'tl': '',
    },
    'dr6ke2ui': {
      'en': 'Crisis Helpline',
      'tl': '',
    },
    'piwjizuj': {
      'en': '24/7 Support Available',
      'tl': '',
    },
    'l18q7c13': {
      'en': 'Would you like to add a new Contact?',
      'tl': '',
    },
    'aaqggsjj': {
      'en': 'Seems like you do not have any emergency contact yet',
      'tl': '',
    },
    'yx7qgqpz': {
      'en': 'Primary Contacts',
      'tl': '',
    },
    'oqarzvsv': {
      'en': 'Dr. Sarah Johnson',
      'tl': '',
    },
    'snl06c3v': {
      'en': 'Primary Care Physician',
      'tl': '',
    },
    '2kbljks8': {
      'en': 'Michael Smith',
      'tl': '',
    },
    'g8vkyd4b': {
      'en': 'Emergency Contact',
      'tl': '',
    },
    'iia18r42': {
      'en': 'Add New Contact',
      'tl': '',
    },
  },
  // AuthUserInfoForm
  {
    'vbi3yjm2': {
      'en': 'Personal Details',
      'tl': 'Mga Personal na Detalye',
    },
    '9z9li9yf': {
      'en': 'Setup Your personal details & app account',
      'tl': 'I-setup ang Iyong mga personal na detalye at app account',
    },
    'k4bm4lby': {
      'en': 'Full Name',
      'tl': 'Buong Pangalan',
    },
    '4b3snz4a': {
      'en': 'Age',
      'tl': 'Edad',
    },
    'blyyl80c': {
      'en': 'Sex',
      'tl': 'kasarian',
    },
    'e8nm7mvs': {
      'en': 'Male',
      'tl': 'Lalaki',
    },
    'e8gc9amy': {
      'en': 'Female',
      'tl': 'Babae',
    },
    'gt4guw83': {
      'en': 'Weight (kg)',
      'tl': 'Timbang (kg)',
    },
    'ztzitao9': {
      'en': 'Height (cm)',
      'tl': 'Taas (cm)',
    },
    'hx5b09d4': {
      'en': 'Submit',
      'tl': 'Isumite',
    },
  },
  // MedAsk
  {
    'vein7n87': {
      'en': 'Back',
      'tl': 'Bumalik',
    },
    'ujq5skfs': {
      'en': 'Set Medication Reminder',
      'tl': 'Itakda ang Paalala sa Gamot',
    },
    'wnjqwbdk': {
      'en': 'Which Medication would you like to set a reminder for?',
      'tl': 'Aling Gamot ang gusto mong lagyan ng paalala?',
    },
    'y849gz7i': {
      'en': 'Medication Name',
      'tl': 'Pangalan ng gamot',
    },
    'q2jr0axz': {
      'en': 'Dosage',
      'tl': 'Dosis',
    },
    'x0ot7tz7': {
      'en': 'Unit',
      'tl': 'Yunit',
    },
    'w9mrmled': {
      'en': 'Search...',
      'tl': 'Hanapin...',
    },
    'vwms9pz8': {
      'en': 'Option 1',
      'tl': 'Opsyon 1',
    },
    '8smznu1q': {
      'en': 'Option 2',
      'tl': 'Opsyon 2',
    },
    'o02j1wkl': {
      'en': 'Option 3',
      'tl': 'Opsyon 3',
    },
    '5xf92ffl': {
      'en': 'Reminder Time',
      'tl': 'Oras ng Paalala',
    },
    'e8bsnw1c': {
      'en': 'Select Time',
      'tl': 'Piliin ang Oras',
    },
    'ch3opv9u': {
      'en': 'Next',
      'tl': 'Susunod',
    },
    'zith5rza': {
      'en': 'How often do you take this medication',
      'tl': 'Gaano kadalas mo iniinom ang gamot na ito',
    },
    '7kfgq0ij': {
      'en': 'Once daily',
      'tl': 'Isang beses araw-araw',
    },
    'ree58my8': {
      'en': 'Twice daily',
      'tl': 'Dalawang beses araw-araw',
    },
    'cp0d6w9g': {
      'en': 'On demand',
      'tl': 'On demand',
    },
    '553n428r': {
      'en': 'Interval',
      'tl': 'Pagitan',
    },
    '4xv7l05m': {
      'en': 'e.g. once every day, or every 4 hours',
      'tl': 'hal. isang beses bawat araw, o bawat 4 na oras',
    },
    'y4co6ykw': {
      'en': 'Next',
      'tl': 'Susunod',
    },
    '4w4l5dq6': {
      'en': '',
      'tl': '',
    },
    'o5n5a6g4': {
      'en': 'When would you like to be reminded?',
      'tl': 'Kailan mo gustong mapaalalahanan?',
    },
    'gve2j7s3': {
      'en': 'Time',
      'tl': 'Oras',
    },
    'a059g70o': {
      'en': 'Time',
      'tl': 'Oras',
    },
    'a4g1rcsc': {
      'en': 'Dose',
      'tl': 'Dosis',
    },
    'r0czx7z4': {
      'en': 'Dose',
      'tl': 'Dosis',
    },
    'pi6teoe6': {
      'en': 'Save',
      'tl': 'I-save',
    },
  },
  // HeaderBar
  {
    'u2w8xnas': {
      'en': 'Hello, John!',
      'tl': '',
    },
  },
  // counter
  {
    '0nstjqse': {
      'en': 'Dose',
      'tl': 'Dosis',
    },
    'fm4o02vw': {
      'en': 'Cancel',
      'tl': 'Kanselahin',
    },
    'w9gulzwr': {
      'en': 'Confirm',
      'tl': 'Kumpirmahin',
    },
  },
  // SchedCard
  {
    '28j222uw': {
      'en': 'Remind every',
      'tl': '',
    },
    '50dyhkue': {
      'en': 'Option 1',
      'tl': '',
    },
    'pou8syug': {
      'en': 'Option 2',
      'tl': '',
    },
    'ey1cmbcf': {
      'en': 'Option 3',
      'tl': '',
    },
  },
  // MedCard
  {
    'mcjw5d8p': {
      'en': '[User medicine string]',
      'tl': '[User medicine string]',
    },
    '6kvezd7f': {
      'en': '[Medicine intake time]',
      'tl': '[Tagal ng pag-inom ng gamot]',
    },
  },
  // ReadArticle
  {
    'moicga4i': {
      'en': 'Close',
      'tl': 'Isara',
    },
  },
  // Miscellaneous
  {
    'g68bx16n': {
      'en': 'We need access to notifications to send you reminders.',
      'tl':
          'Kailangan namin ng access sa mga notification para magpadala sa iyo ng mga paalala.',
    },
    'igrdp7xp': {
      'en':
          'We need access to your location to recmmend the nearest pharmacies near you.',
      'tl':
          'Kailangan namin ng access sa iyong lokasyon upang irekomenda ang mga pinakamalapit na parmasya na malapit sa iyo.',
    },
    'wxqjea8f': {
      'en': '',
      'tl': '',
    },
    'fdfd9k6u': {
      'en': '',
      'tl': '',
    },
    'n0rpw7o1': {
      'en': '',
      'tl': '',
    },
    'er6gxhnl': {
      'en': '',
      'tl': '',
    },
    'qezs0oeg': {
      'en': '',
      'tl': '',
    },
    '4710pmdd': {
      'en': '',
      'tl': '',
    },
    'lhlpvrny': {
      'en': '',
      'tl': '',
    },
    'lgi4qarh': {
      'en': '',
      'tl': '',
    },
    'xljgfy62': {
      'en': '',
      'tl': '',
    },
    '4xlcnio8': {
      'en': '',
      'tl': '',
    },
    'othbgrgs': {
      'en': '',
      'tl': '',
    },
    'rcgcy3t3': {
      'en': '',
      'tl': '',
    },
    'i0o3ts0o': {
      'en': '',
      'tl': '',
    },
    'gvy8bfhw': {
      'en': '',
      'tl': '',
    },
    '0f8jcbvr': {
      'en': '',
      'tl': '',
    },
    'cqnbq3cs': {
      'en': '',
      'tl': '',
    },
    'zk4umgk0': {
      'en': '',
      'tl': '',
    },
    'fivx3qde': {
      'en': '',
      'tl': '',
    },
    '7mqssasc': {
      'en': '',
      'tl': '',
    },
    '5dgky46h': {
      'en': '',
      'tl': '',
    },
    '9zjwqor4': {
      'en': '',
      'tl': '',
    },
    'xyfnf0ee': {
      'en': '',
      'tl': '',
    },
    'k62pxvm4': {
      'en': '',
      'tl': '',
    },
    '2te37jfp': {
      'en': '',
      'tl': '',
    },
    'rh96pd1e': {
      'en': '',
      'tl': '',
    },
  },
].reduce((a, b) => a..addAll(b));
