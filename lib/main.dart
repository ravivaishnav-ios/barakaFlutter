import 'package:barakaflutter/di/injector.dart';
import 'package:barakaflutter/features/uilayer/portfolio_bloc.dart';
import 'package:barakaflutter/features/uilayer/portfolio_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  init();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}



class _MyAppState extends State<MyApp> {
Locale _locale = Locale('en');
void _changeLanguage() {
    setState(() {
      if (_locale?.languageCode == 'en') {
        _locale = const Locale('ar');
      } else {
        _locale = const Locale('en');
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: _locale,
      // RTL support
      localizationsDelegates: const [
        DefaultWidgetsLocalizations.delegate,
        DefaultMaterialLocalizations.delegate,
        DefaultCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      home: BlocProvider(
        create: (_) => sl<PortfolioBloc>(),
        child: PortfolioPage(
          onLanguageChange: _changeLanguage,
          locale: _locale,
        ),
      ),
    );
  }
}
