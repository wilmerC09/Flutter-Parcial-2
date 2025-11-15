import 'package:dio/dio.dart';
import 'package:segundo_parcial/model/dragonball_model.dart';

class DragonballPetition {
  static const String baseUrl = "https://dragonball-api.com/api";
  final Dio _dio = Dio();

  // Obtener personaje por ID
  Future<DragonballModel?> getCharacterInfo(int id) async {
    try {
      final response = await _dio.get("$baseUrl/characters/$id");
      return DragonballModel.fromJsonMap(response.data);
    } catch (e) {
      print("❌ Error fetching character info: $e");
      return null;
    }
  }

  // Obtener personajes paginados
  Future<List<DragonballModel>> getCharacters({
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final page = (offset ~/ limit) + 1;
      final response = await _dio.get(
        "$baseUrl/characters?page=$page&limit=$limit",
      );

      final items = response.data['items'] as List;

      List<DragonballModel> characters = [];

      for (var item in items) {
        characters.add(DragonballModel.fromJsonMap(item));
      }

      return characters;
    } catch (e) {
      print("❌ Error fetching characters: $e");
      return [];
    }
  }
}
