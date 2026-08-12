import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'providers/counter_provider.dart';
import 'screens/home_screen.dart';
import 'screens/overlay_screen.dart';

// 悬浮窗入口函数（必须是顶层函数）
@pragma('vm:entry-point')
void overlayMain() {
  runApp(
    ChangeNotifierProvider.value(
      value: CounterProvider(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: OverlayScreen(),
      ),
    ),
  );
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CounterProvider(),
      child: MaterialApp(
        title: '多乐够级记牌器',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
          fontFamily: 'Microsoft YaHei',
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
