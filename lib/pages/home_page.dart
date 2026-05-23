import 'package:flutter/material.dart';

import '../services/cat_service.dart';

class HomePage extends StatefulWidget {

  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {

  final CatService service = CatService();

  String curiosidade =
      'Clique no botão para buscar';

  bool carregando = false;

  Future<void> buscar() async {

    setState(() {
      carregando = true;
    });

    try {

      final resultado =
          await service.buscarCuriosidade();

      setState(() {
        curiosidade = resultado.fact;
      });

    } catch (e) {

      setState(() {
        curiosidade = 'Erro ao buscar';
      });

    }

    setState(() {
      carregando = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Curiosidades de Gatos',
        ),
      ),

      body: Center(
        child: Padding(
          padding:
              const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              const Icon(
                Icons.pets,
                size: 100,
              ),

              const SizedBox(height: 20),

              carregando
                  ? const CircularProgressIndicator()
                  : Text(
                      curiosidade,
                      textAlign:
                          TextAlign.center,
                      style:
                          const TextStyle(
                        fontSize: 22,
                      ),
                    ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: buscar,
                child: const Text(
                  'Buscar',
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}