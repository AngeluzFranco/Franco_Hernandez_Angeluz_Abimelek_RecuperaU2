import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/plantas_viewmodel.dart';
import 'viewmodels/theme_viewmodel.dart';
import 'views/listado_plantas_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Usar MultiProvider para proveer múltiples ViewModels
    return MultiProvider(
      providers: [
        // Provider para el ViewModel de Plantas
        ChangeNotifierProvider(
          create: (_) => PlantasViewModel(),
        ),
        // Provider para el ViewModel de Tema
        ChangeNotifierProvider(
          create: (_) => ThemeViewModel(),
        ),
      ],
      child: Consumer<ThemeViewModel>(
        builder: (context, themeViewModel, child) {
          return MaterialApp(
            title: 'Guía de Plantas',
            debugShowCheckedModeBanner: false,
            // Usar el tema del ThemeViewModel
            theme: themeViewModel.currentTheme,
            // Página inicial
            home: const ListadoPlantasScreen(),
          );
        },
      ),
    );
  }
}
