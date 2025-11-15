import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:segundo_parcial/model/form_data.dart';

class FormService {
  final CollectionReference forms =
      FirebaseFirestore.instance.collection("formularios");

  Future<void> saveForm(FormData data) async {
    await forms.add({
      "nombre": data.nombre,
      "departamento": data.departamento,
      "genero": data.genero,
      "hobbies": data.hobbies,
      "aceptaTerminos": data.aceptaTerminos,
      "fecha": Timestamp.now(),
    });
  }
}
