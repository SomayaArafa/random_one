import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:untitled10/bill_page.dart';
import 'package:untitled10/pin_page.dart';

void main()async {
  debugPaintSizeEnabled=false;
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: const [ Locale('en'),
        Locale('ar'),],
      path: 'assets/translations', // <-- change the path of the translation files
      fallbackLocale: const Locale( 'ar'),
        startLocale: const Locale('en'),
        child: const MyApp()
  ),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const BillPage(),
    );
  }
}

