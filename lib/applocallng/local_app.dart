class AppStrings {
  static Map<String, Map<String, String>> localizedValues = {
    'en': {
      'netValue': 'Net Value',
      'PNL': 'PnL(PnL%)',
    },
    'ar': {
      'netValue': 'صافي القيمة',
       'PNL': 'PnL(PnL%)',
    },
  };

  static String get(String key, String langCode) {
    return localizedValues[langCode]?[key] ?? key;
  }
}
