import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locales = context.supportedLocales;
    final current = context.locale;

    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr())),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('select_language'.tr(), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          DropdownButton<Locale>(
            value: current,
            items: locales.map((locale) => DropdownMenuItem(value: locale, child: Text(locale.languageCode.toUpperCase()))).toList(),
            onChanged: (Locale? l) {
              if (l != null) context.setLocale(l);
            },
          ),
          const SizedBox(height: 24),
          Text(tr('language_auto', args: [context.locale.languageCode])),
        ]),
      ),
    );
  }
}
