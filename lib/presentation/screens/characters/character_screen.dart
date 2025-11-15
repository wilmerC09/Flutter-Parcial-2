import 'package:flutter/material.dart';
import 'package:segundo_parcial/helpers/dragonball_petition.dart';
import 'package:segundo_parcial/model/dragonball_model.dart';
import 'package:segundo_parcial/presentation/widget/layout/drawer_widget.dart';
import 'package:segundo_parcial/presentation/screens/characters/dragonball_detail.dart';

class CharacterScreen extends StatefulWidget {
  static const String name = 'character_screen';
  const CharacterScreen({super.key});

  @override
  State<CharacterScreen> createState() => _CharacterScreenState();
}

class _CharacterScreenState extends State<CharacterScreen> {
  final petition = DragonballPetition();
  final List<DragonballModel> characters = [];
  final _scrollController = ScrollController();

  bool isLoading = false;
  int limit = 8;
  int offset = 0;

  @override
  void initState() {
    super.initState();
    _loadCharacters();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        _loadCharacters();
      }
    });
  }

  Future<void> _loadCharacters() async {
    if (isLoading) return;
    setState(() => isLoading = true);
    await Future.delayed(const Duration(seconds: 1));

    final newCharacters = await petition.getCharacters(
      limit: limit,
      offset: offset,
    );

    setState(() {
      characters.addAll(newCharacters);
      offset += limit;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dragon Ball Characters"),
        backgroundColor: Colors.orange,
      ),
      drawer: DrawerWidget(),
      body: characters.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              controller: _scrollController,
              itemCount: characters.length + (isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index >= characters.length) {
                  return const Center(child: CircularProgressIndicator());
                }
                final c = characters[index];

                return ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DragonBallDetailScreen(character: c),
                      ),
                    );
                  },

                  title: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Imagen del personaje
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          c.image,
                          width: size.width * 0.20,
                          height: size.width * 0.20,
                          fit: BoxFit.contain,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return SizedBox(
                              width: size.width * 0.14,
                              height: size.width * 0.14,
                              child: const Center(
                                  child: CircularProgressIndicator()),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.error, size: 60);
                          },
                        ),
                      ),

                      const SizedBox(width: 10),

                      // Información del personaje
                      SizedBox(
                        width: size.width * 0.65,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              c.name.toUpperCase(),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Raza: ${c.race}",
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              "Género: ${c.gender}",
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              "ID: ${c.id}",
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
