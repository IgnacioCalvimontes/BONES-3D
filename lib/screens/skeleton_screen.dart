import 'package:flutter/material.dart';
import '../widgets/zygote_viewer.dart';

class SkeletonScreen extends StatelessWidget {
  const SkeletonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          '🦴 Anatomía 3D — Esqueleto',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            onPressed: () => _showHelp(context),
          ),
        ],
      ),
      body: const ZygoteViewer(),
    );
  }

  void _showHelp(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Cómo usar'),
        content: const Text(
          '• Arrastra para rotar el modelo\n'
          '• Pellizca para hacer zoom\n'
          '• Toca un hueso para ver su nombre\n'
          '• Usa el slider izquierdo para ver capas',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Entendido'),
          ),
        ],
      ),
    );
  }
}