import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/cat_fact.dart';

class CatService {

  Future<CatFact> buscarCuriosidade() async {

    final url = Uri.parse(
      'https://meowfacts.herokuapp.com/?lang=por-br'
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      return CatFact.fromJson(data);

    } else {

      throw Exception(
        'Erro ao buscar curiosidade'
      );

    }
  }
}