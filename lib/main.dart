import 'package:first_app/models/form_model.dart';
import 'package:first_app/models/namecard_model.dart';
import 'package:first_app/page/P00_menu_pages.dart';
import 'package:first_app/page/P01_myhome_pages.dart';
import 'package:first_app/page/P02_listview_pages.dart';
import 'package:first_app/page/P03_form_pages.dart';
import 'package:first_app/page/P04_select_form_page.dart';
import 'package:first_app/page/P05_name_card_pages%20copy.dart';
import 'package:first_app/page/P06_post_pages.dart';
import 'package:first_app/page/P99_blank_pages.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => NamecardModel()),
        ChangeNotifierProvider(create: (context) => FormModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 98, 67, 55),
        ),
      ),
      initialRoute: '/0',
      routes: {
        '/0': (context) => MenuPage(),
        '/1': (context) => MyHomePage(title: 'Karamucho'),
        '/2': (context) => ListViewPage(),
        '/3': (context) => FormPage(),
        '/4': (context) => SelectFormPage(),
        '/5': (context) => NameCardPage(),
        '/6': (context) => PostPage(),
        '/7': (context) => BlankPage(),
      },
    );
  }
}
