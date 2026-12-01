import 'package:material_ui/material_ui.dart';

import 'screens/tela_splash.dart'; // Importando a tela de início

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color laranjaPrincipal = Color(0xFFF25C05);

    return MaterialApp(
      title: 'Patinha Cheia',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: laranjaPrincipal,
          primary: laranjaPrincipal,
          //background: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const TelaSplash(), // Chama a splash
    );
  }
}
