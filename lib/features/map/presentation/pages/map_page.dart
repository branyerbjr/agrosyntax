import 'package:flutter/material.dart';

import '../../application/usecases/load_parcelas.dart';
import '../../domain/repositories/map_repository.dart';
import '../../domain/entities/parcela.dart';
import '../../presentation/controllers/parcelas_controller.dart';
import '../../../../app/di.dart';
import '../widgets/arequipa_map_view.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  late final ParcelasController controller;

  @override
  void initState() {
    super.initState();
    final MapRepository repo = ServiceLocator.get<MapRepository>();
    controller = ParcelasController(LoadParcelas(repo));
    controller.fetch().then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final parcels = controller.state.parcelas;
    final loading = controller.state.loading;
    final error = controller.state.error;

    return Scaffold(
      appBar: AppBar(title: const Text('Mapa - Arequipa (demo)')),
      body: Column(
        children: [
          const SizedBox(height: 8),
          const Expanded(child: ArequipaMapView()),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Parcelas (stub)'),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => Navigator.of(context).pushNamed('/terrain3d'),
                      icon: const Icon(Icons.public),
                      label: const Text('Ver 3D'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (loading) const CircularProgressIndicator(),
                if (error != null) Text('Error: $error'),
                if (!loading)
                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      itemCount: parcels.length,
                      itemBuilder: (_, i) {
                        final Parcela p = parcels[i];
                        return ListTile(
                          title: Text(p.id),
                          subtitle: Text('lat: ${p.latitude}, lon: ${p.longitude}'),
                          trailing: const Icon(Icons.play_arrow),
                          onTap: () => Navigator.of(context).pushNamed('/game'),
                        );
                      },
                    ),
                  ),
              ],
            ),
          )
        ],
      ),
    );
  }
}


