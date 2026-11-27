import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/photo_provider.dart';
import 'screens/photo_list_screen.dart';
import 'services/photo_service.dart';

void main() => runApp(const PicsumApp());

class PicsumApp extends StatelessWidget {
  const PicsumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PhotoProvider(PhotoService())..loadInitial(),
      child: MaterialApp(
        title: 'Picsum Gallery',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.indigo,
          brightness: Brightness.light,
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.indigo,
          brightness: Brightness.dark,
        ),
        home: const PhotoListScreen(),
      ),
    );
  }
}
