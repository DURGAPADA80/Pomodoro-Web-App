import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'notifiers.dart';
import 'package:pomodoro/screens/timer/timerscreen.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:pomodoro/screens/settings/settings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final timerNotifier = TimerNotifier();
  final breakNotifier = BreakNotifier();
  final cycleNotifier = CycleNotifier();
  await timerNotifier.loadValue();
  await breakNotifier.loadValue();
  await cycleNotifier.loadValue();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: timerNotifier),
        ChangeNotifierProvider.value(value: breakNotifier),
        ChangeNotifierProvider.value(value: cycleNotifier),
      ],
      child: const PomodoroApp(),
    ),
  );
}

class PomodoroApp extends StatefulWidget {
  const PomodoroApp({super.key});

  @override
  State<PomodoroApp> createState() => _MyAppState();
}

class _MyAppState extends State<PomodoroApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pomodoro  app',
      theme: ThemeData(
        scaffoldBackgroundColor: Color.fromARGB(21, 170, 202, 222),
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;

  final List<Widget> _widgetOptions = <Widget>[
    const TimerScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Color.fromARGB(24, 179, 209, 239),
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              color: Color.fromARGB(255, 197, 240, 212),
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SettingsPage()),
                  );
                },
                icon: const Icon(Icons.settings_rounded),
              ),
            ),
          ),
          Expanded(
            child: IndexedStack(
              index: _selectedIndex,
              children: _widgetOptions,
            ),
          ),
        ]),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
            color: Color.fromARGB(255, 136, 215, 163),
            boxShadow: [
              BoxShadow(blurRadius: 20, color: Colors.black.withOpacity(0.2))
            ]),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: GNav(
              tabActiveBorder:
                  Border.all(style: BorderStyle.solid, color: Colors.black),
              rippleColor: const Color.fromARGB(255, 11, 11, 11)!,
              hoverColor: const Color.fromARGB(255, 10, 10, 10)!,
              gap: 7,
              activeColor: Colors.black,
              iconSize: 24,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              duration: const Duration(milliseconds: 350),
              tabBackgroundColor: Color.fromARGB(255, 219, 203, 126),
              color: Colors.black,
              tabs: const [
                GButton(
                  icon: Icons.timer_rounded,
                  text: 'Timer',
                ),
              ],
              selectedIndex: _selectedIndex,
              onTabChange: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          ),
        ),
      ),
    );
  }
}
