import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:webview_flutter/webview_flutter.dart';

class Terrain3DPage extends StatefulWidget {
  const Terrain3DPage({super.key});

  @override
  State<Terrain3DPage> createState() => _Terrain3DPageState();
}

class _Terrain3DPageState extends State<Terrain3DPage> {
  WebViewController? _controller;

  @override
  void initState() {
    super.initState();
    // Solo inicializar WebView en plataformas móviles
    if (!kIsWeb && (defaultTargetPlatform == TargetPlatform.android || 
                     defaultTargetPlatform == TargetPlatform.iOS)) {
      _controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..loadFlutterAsset('assets/worldwind/index.html');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terreno 3D - Arequipa'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: _buildBody(),
    );
  }
  
  Widget _buildBody() {
    if (kIsWeb) {
      // Para web, mostrar una vista simulada
      return Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF87CEEB), // Azul cielo
              Color(0xFF228B22), // Verde bosque
            ],
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.terrain,
                size: 100,
                color: Colors.white,
              ),
              SizedBox(height: 20),
              Text(
                '🏔️ Vista 3D de Arequipa',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Simulación del terreno montañoso de Arequipa\ncon agricultura vertical integrada',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              Card(
                margin: EdgeInsets.all(20),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        '🌡️ Condiciones Actuales',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text('Temperatura: 22°C'),
                      Text('Humedad: 45%'),
                      Text('Altitud: 2,335 m'),
                      Text('Tipo de suelo: Volcánico'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    } else if (_controller != null) {
      // Para móviles, usar WebView
      return WebViewWidget(controller: _controller!);
    } else {
      // Para otras plataformas
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.terrain,
              size: 100,
              color: Colors.green,
            ),
            SizedBox(height: 20),
            Text(
              'Vista 3D no disponible en esta plataforma',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      );
    }
  }
}


