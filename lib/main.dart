import 'package:flutter/material.dart';
import 'package:hopon_hopoff_app/app.dart';
import 'package:flutter/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  const overlayStyle = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent, // trong suốt
    statusBarIconBrightness: Brightness.dark, // icon status bar màu đen
    systemNavigationBarColor: Colors.white, // nền trắng thanh điều hướng
    systemNavigationBarDividerColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.dark, // icon màu tối
  );

  // Áp dụng cấu hình
  SystemChrome.setSystemUIOverlayStyle(overlayStyle);
  runApp(const MyApp());
}
