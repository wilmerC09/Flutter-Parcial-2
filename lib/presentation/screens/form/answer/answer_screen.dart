import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AnswerScreen extends StatelessWidget {
  const AnswerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Respuestas guardadas"),
        backgroundColor: Colors.blueAccent,
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("formularios")
            .orderBy("timestamp", descending: true)
            .snapshots(),
        
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Error al cargar los datos"));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No hay formularios guardados"));
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (context, index) {

              final Map<String, dynamic> data =
                  docs[index].data() as Map<String, dynamic>;

              final nombre = data['nombre'] ?? "Sin nombre";
              final departamento = data['departamento'] ?? "Sin departamento";
              final genero = data['genero'] ?? "Sin género";

              // 🟦 Asegurar que hobbies sea una lista válida
              final List hobbies = (data['hobbies'] is List)
                  ? data['hobbies']
                  : [];

              // 🟦 Validar boolean
              final aceptaTerminos = data['aceptaTerminos'] ?? false;

              // 🟦 Validar timestamp
              String fecha = "Sin fecha";
              if (data['timestamp'] != null) {
                fecha = data['timestamp'].toDate().toString();
              }

              return Card(
                elevation: 4,
                margin: const EdgeInsets.only(bottom: 15),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "Nombre: $nombre",
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),

                      const SizedBox(height: 5),
                      Text("Departamento: $departamento"),
                      Text("Género: $genero"),

                      const SizedBox(height: 10),
                      const Text(
                        "Hobbies:",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      Text(hobbies.isEmpty
                          ? "Ninguno"
                          : hobbies.join(", ")
                      ),

                      const SizedBox(height: 10),
                      Text("Acepta términos: ${aceptaTerminos ? 'Sí' : 'No'}"),

                      const SizedBox(height: 10),
                      Text(
                        "Fecha: $fecha",
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}