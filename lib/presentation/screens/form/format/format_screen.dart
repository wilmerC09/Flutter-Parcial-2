import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:segundo_parcial/model/form_data.dart';

class FormatScreen extends StatefulWidget {
  const FormatScreen({super.key});

  @override
  State<FormatScreen> createState() => _FormatScreenState();
}

class _FormatScreenState extends State<FormatScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();

  String? _selectedDepartment;
  bool _acceptedTerms = false;
  String _gender = "Femenino";

  bool _leer = false;
  bool _verSeries = false;
  bool _escucharMusica = false;
  bool _jugarVideojuegos = false;
  bool _cocinar = false;
  bool _hacerDeporte = false;

  // 🔥 FUNCIÓN PARA GUARDAR EN FIRESTORE
  Future<void> guardarEnFirestore(FormData data) async {
    try {
      await FirebaseFirestore.instance.collection("formularios").add({
        "nombre": data.nombre,
        "departamento": data.departamento,
        "genero": data.genero,
        "hobbies": data.hobbies,
        "aceptaTerminos": data.aceptaTerminos,
        "timestamp": FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Datos guardados en Firestore")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error al guardar: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 30),
          const Text(
            "Formulario de registro",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
          const SizedBox(height: 10),

          Container(
            margin: const EdgeInsets.only(top: 20, left: 50, right: 50, bottom: 30),
            padding: const EdgeInsets.all(20),
            width: 660,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.blueAccent, width: 2),
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),

            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: "Digite su nombre",
                      icon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      return value == null || value.isEmpty
                          ? 'Nombre requerido'
                          : null;
                    },
                  ),

                  const SizedBox(height: 20),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Seleccione su departamento",
                      icon: Icon(Icons.location_city),
                    ),
                    initialValue: _selectedDepartment,
                    items: const [
                      DropdownMenuItem(value: "Norte de Santander", child: Text("Norte de Santander")),
                      DropdownMenuItem(value: "Cundinamarca", child: Text("Cundinamarca")),
                      DropdownMenuItem(value: "Antioquia", child: Text("Antioquia")),
                      DropdownMenuItem(value: "Valle del Cauca", child: Text("Valle del Cauca")),
                      DropdownMenuItem(value: "Santander", child: Text("Santander")),
                      DropdownMenuItem(value: "Boyacá", child: Text("Boyacá")),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedDepartment = value;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor seleccione un departamento';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Seleccione su género",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),

                  RadioListTile<String>(
                    title: const Text("Femenino"),
                    value: "Femenino",
                    groupValue: _gender,
                    onChanged: (value) {
                      setState(() => _gender = value!);
                    },
                  ),

                  RadioListTile<String>(
                    title: const Text("Masculino"),
                    value: "Masculino",
                    groupValue: _gender,
                    onChanged: (value) {
                      setState(() => _gender = value!);
                    },
                  ),

                  const SizedBox(height: 20),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Seleccione sus hobbies favoritos",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),

                  CheckboxListTile(
                    title: const Text("Leer"),
                    value: _leer,
                    onChanged: (val) => setState(() => _leer = val!),
                  ),
                  CheckboxListTile(
                    title: const Text("Ver series"),
                    value: _verSeries,
                    onChanged: (val) => setState(() => _verSeries = val!),
                  ),
                  CheckboxListTile(
                    title: const Text("Escuchar música"),
                    value: _escucharMusica,
                    onChanged: (val) => setState(() => _escucharMusica = val!),
                  ),
                  CheckboxListTile(
                    title: const Text("Jugar videojuegos"),
                    value: _jugarVideojuegos,
                    onChanged: (val) => setState(() => _jugarVideojuegos = val!),
                  ),
                  CheckboxListTile(
                    title: const Text("Cocinar"),
                    value: _cocinar,
                    onChanged: (val) => setState(() => _cocinar = val!),
                  ),
                  CheckboxListTile(
                    title: const Text("Hacer deporte"),
                    value: _hacerDeporte,
                    onChanged: (val) => setState(() => _hacerDeporte = val!),
                  ),

                  const SizedBox(height: 20),

                  SwitchListTile(
                    value: _acceptedTerms,
                    onChanged: (val) => setState(() => _acceptedTerms = val),
                    title: const Text("Acepto los términos y condiciones"),
                  ),

                  const SizedBox(height: 30),

                  ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {

                        if (!_acceptedTerms) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Debe aceptar los términos y condiciones'),
                            ),
                          );
                          return;
                        }

                        // 🔥 CREAR OBJETO
                        final formData = FormData(
                          nombre: _nameController.text,
                          departamento: _selectedDepartment!,
                          genero: _gender,
                          hobbies: [
                            if (_leer) "Leer",
                            if (_verSeries) "Ver series",
                            if (_escucharMusica) "Escuchar música",
                            if (_jugarVideojuegos) "Jugar videojuegos",
                            if (_cocinar) "Cocinar",
                            if (_hacerDeporte) "Hacer deporte",
                          ],
                          aceptaTerminos: _acceptedTerms,
                        );

                        // 🔥 GUARDAR EN FIRESTORE
                        await guardarEnFirestore(formData);

                        // Mensaje final
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Formulario enviado con éxito')),
                        );
                      }
                    },
                    child: const Text("Enviar"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
