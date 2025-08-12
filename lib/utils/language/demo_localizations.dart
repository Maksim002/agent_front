import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/foundation.dart';
import 'package:yaml/yaml.dart';

extension LocalizationExtension on String {
  String get language => DemoLocalizations.instance.getText(this);
}

class DemoLocalizations {
  static late DemoLocalizations instance;

  final Map<String, dynamic> _localizedStrings;

  DemoLocalizations(this._localizedStrings) {
    DemoLocalizations.instance = this;
  }

  static DemoLocalizations? of(BuildContext context) {
    return Localizations.of<DemoLocalizations>(context, DemoLocalizations);
  }

  String getText(String key) => _localizedStrings[key] ?? '[$key]';
}

class DemoLocalizationsDelegate extends LocalizationsDelegate<DemoLocalizations> {
  const DemoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ru'].contains(locale.languageCode);

  @override
  Future<DemoLocalizations> load(Locale locale) async {
    final yamlString = await rootBundle.loadString('assets/res/strings/${locale.languageCode}.yaml');
    final YamlMap yamlMap = loadYaml(yamlString);

    final Map<String, dynamic> map = Map<String, dynamic>.from(yamlMap);

    return SynchronousFuture(DemoLocalizations(map));
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<DemoLocalizations> old) => false;
}