import 'package:flutter/material.dart';
import 'package:flutter_application_8/calendarPage.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class CalendarApp extends StatefulWidget {
  CalendarApp({super.key});

  @override
  State<CalendarApp> createState() => CalendarAppState();
}

class CalendarAppState extends State<CalendarApp> {
  Locale locale = Locale('ru');

  void toggleLanguage() {
    setState(() {
      locale = locale.languageCode == 'ru' ? Locale('en') : Locale('ru');
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: locale,
      supportedLocales: [Locale('ru'), Locale('en')],
      localizationsDelegates: [GlobalMaterialLocalizations.delegate],
      debugShowCheckedModeBanner: false,
      title: 'Calendar',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: CalendarPage(onToggleLanguage: toggleLanguage),
    );
  }
}
 