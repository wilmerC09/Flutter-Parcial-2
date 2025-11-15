import 'package:flutter/material.dart';
import 'package:segundo_parcial/model/dragonball_model.dart';

class DragonBallDetailScreen extends StatelessWidget {
  static const String name = 'dragonball_detail_screen';

  final DragonballModel character;

  const DragonBallDetailScreen({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: Text(character.name.toUpperCase()),
        backgroundColor: Colors.orangeAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Imagen principal
            Center(
              child: Image.network(
                character.image,
                height: size.height * 0.30,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 20),

            // Nombre + ID
            Text(
              "${character.name.toUpperCase()} (#${character.id})",
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Raza - Género
            Text(
              "${character.race} | ${character.gender}",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 10),

            // Ki y Max Ki
            Text(
              "KI: ${character.ki}  |  Max KI: ${character.maxKi}",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.deepOrange,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Descripción
            const Text(
              "Descripción",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              character.description,
              textAlign: TextAlign.justify,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 30),

            // Transformaciones
            const Text(
              "Transformaciones",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            character.transformationImages.isNotEmpty
                ? Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: character.transformationImages
                        .map((url) => transformationCard(url))
                        .toList(),
                  )
                : const Text(
                    "No tiene transformaciones registradas.",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Widget reutilizable para mostrar transformaciones
  Widget transformationCard(String url) {
    return Column(
      children: [
        Image.network(
          url,
          width: 120,
          height: 120,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) =>
              const Icon(Icons.error, size: 40, color: Colors.red),
        ),
      ],
    );
  }
}
