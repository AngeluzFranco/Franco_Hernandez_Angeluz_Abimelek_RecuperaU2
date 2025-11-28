import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/plantas_viewmodel.dart';
import '../viewmodels/theme_viewmodel.dart';
import '../models/planta.dart';
import 'detalle_planta_screen.dart';

class ListadoPlantasScreen extends StatefulWidget {
  const ListadoPlantasScreen({Key? key}) : super(key: key);

  @override
  State<ListadoPlantasScreen> createState() => _ListadoPlantasScreenState();
}

class _ListadoPlantasScreenState extends State<ListadoPlantasScreen> {
  @override
  void initState() {
    super.initState();
    // Cargar plantas al iniciar la pantalla
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PlantasViewModel>(context, listen: false).cargarPlantas();
    });
  }

  @override
  Widget build(BuildContext context) {
    final plantasViewModel = Provider.of<PlantasViewModel>(context);
    final themeViewModel = Provider.of<ThemeViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Guía de Plantas'),
        actions: [
          // Switch para cambiar entre tema claro y oscuro
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                Icon(
                  themeViewModel.isDarkMode
                      ? Icons.dark_mode
                      : Icons.light_mode,
                ),
                Switch(
                  value: themeViewModel.isDarkMode,
                  onChanged: (value) {
                    themeViewModel.toggleTheme();
                  },
                  activeColor: Colors.white,
                ),
              ],
            ),
          ),
        ],
      ),
      body: _buildBody(plantasViewModel),
    );
  }

  Widget _buildBody(PlantasViewModel viewModel) {
    if (viewModel.isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Cargando plantas...'),
          ],
        ),
      );
    }

    if (viewModel.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 60,
            ),
            const SizedBox(height: 16),
            Text(
              viewModel.errorMessage!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                viewModel.cargarPlantas();
              },
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    if (viewModel.plantas.isEmpty) {
      return const Center(
        child: Text('No hay plantas disponibles'),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: viewModel.plantas.length,
      itemBuilder: (context, index) {
        final planta = viewModel.plantas[index];
        return _buildPlantaCard(planta, index);
      },
    );
  }

  Widget _buildPlantaCard(Planta planta, int index) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          // Navegar a la pantalla de detalle
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetallePlantaScreen(
                planta: planta,
              ),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Image.network(
                planta.imagen,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.local_florist,
                      size: 50,
                      color: Colors.grey,
                    ),
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    planta.nombre,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    planta.nombreCientifico,
                    style: TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey[600],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
