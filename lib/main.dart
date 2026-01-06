import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/repositories/google_drive_repository.dart';
import 'presentation/providers/drive_provider.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DriveProvider(GoogleDriveRepository()),
      child: MaterialApp(
        title: 'Google Drive Images',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const HomeScreen(),
      ),
    );
  }
}