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
      'tl': '',
    },
  },
  // Med
  {
    'qs8cw9tw': {
      'en': 'How are you feeling today?',
      'tl': '',
    },
    'b6l44900': {
      'en': 'Get Started',
      'tl': '',
    },
    '4lftmy6s': {
      'en': 'Add reminders for your medication, & track your inventory',
      'tl': '',
    },
    'dprpkmxf': {
      'en': 'Add first reminder',
      'tl': '',
    },
  },
  // Edu
  {
    'zozwjp4r': {
      'en': 'Education & Awareness',
      'tl': '',
    },
  },
  // OnBoard
  {
    'cp5jniws': {
      'en': 'Welcome to MedTrack!',
      'tl': '',
    },
    '6jrp0dvk': {
      'en':
          'Track your medications, set reminders, and stay on top of your health.',
      'tl': '',
    },
    'hicv9d0h': {
      'en': 'Next',
      'tl': '',
    },
    'mzymf340': {
      'en': 'Request necessary permissions',
      'tl': '',
    },
    '88dxx8nl': {
      'en':
          'We need access to notifications to send you reminders, & recommend the nearest pharmacies near you',
      'tl': '',
    },
    'wc2rjw2z': {
      'en': 'Next',
      'tl': '',
    },
    'esmao05z': {
      'en': 'All done!',
      'tl': '',
    },
    '9hysw5nb': {
      'en': 'Welcome to MedTrack!',
      'tl': '',
    },
    'nzarxdai': {
      'en': 'Home',
      'tl': '',
    },
    'qsx48mpf': {
      'en': 'Home',
      'tl': '',
    },
  },
  // AuthUserInfoForm
  {
    'vbi3yjm2': {
      'en': 'Personal Details',
      'tl': '',
    },
    '9z9li9yf': {
      'en': 'Setup Your personal details & app account',
      'tl': '',
    },
    'k4bm4lby': {
      'en': 'Full Name',
      'tl': '',
    },
    '4b3snz4a': {
      'en': 'Age',
      'tl': '',
    },
    'blyyl80c': {
      'en': 'Sex',
      'tl': '',
    },
    'e8nm7mvs': {
      'en': 'Male',
      'tl': '',
    },
    'e8gc9amy': {
      'en': 'Female',
      'tl': '',
    },
    'gt4guw83': {
      'en': 'Weight (kg)',
      'tl': '',
    },
    'ztzitao9': {
      'en': 'Height (cm)',
      'tl': '',
    },
    'hx5b09d4': {
      'en': 'Submit',
      'tl': '',
    },
  },
  // MedAsk
  {
    'jxtzcn9s': {
      'en': 'Set Medication Reminder',
      'tl': '',
    },
    'j8k1v5pp': {
      'en': 'Medication Name',
      'tl': '',
    },
    'dhbv2bv2': {
      'en': 'Dosage',
      'tl': '',
    },
    '8wy04g2n': {
      'en': 'Unit',
      'tl': '',
    },
    '7hd5moxi': {
      'en': 'Search...',
      'tl': '',
    },
    'ab5j1qo9': {
      'en': 'Option 1',
      'tl': '',
    },
    'jltwbiy6': {
      'en': 'Option 2',
      'tl': '',
    },
    'kg8udxjy': {
      'en': 'Option 3',
      'tl': '',
    },
    'wggwwu3y': {
      'en': 'Reminder Time',
      'tl': '',
    },
    '0gshpq7w': {
      'en': 'Select Time',
      'tl': '',
    },
    '6mg8wkfj': {
      'en': 'Set Reminder',
      'tl': '',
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
      'tl': '',
    },
    'fm4o02vw': {
      'en': 'Cancel',
      'tl': '',
    },
    'w9gulzwr': {
      'en': 'Confirm',
      'tl': '',
    },
  },
  // Miscellaneous
  {
    'g68bx16n': {
      'en': 'We need access to notifications to send you reminders.',
      'tl': '',
    },
    'igrdp7xp': {
      'en':
          'We need access to your location to recmmend the nearest pharmacies near you.',
      'tl': '',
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
