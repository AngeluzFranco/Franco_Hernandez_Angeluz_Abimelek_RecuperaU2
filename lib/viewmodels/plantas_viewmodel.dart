import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/planta.dart';

class PlantasViewModel extends ChangeNotifier {
  List<Planta> _plantas = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Planta> get plantas => _plantas;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Cargar plantas desde el archivo JSON
  Future<void> cargarPlantas() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Cargar el archivo JSON desde assets
      final String response =
          await rootBundle.loadString('assets/plantas.json');
      
      // Decodificar el JSON
      final List<dynamic> data = json.decode(response);
      
      // Convertir a lista de objetos Planta
      _plantas = data.map((json) => Planta.fromJson(json)).toList();
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Error al cargar las plantas: ${e.toString()}';
      notifyListeners();
    }
  }

  // Obtener una planta por índice
  Planta? obtenerPlanta(int index) {
    if (index >= 0 && index < _plantas.length) {
      return _plantas[index];
    }
    return null;
  }
}
