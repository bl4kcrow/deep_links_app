import 'package:dio/dio.dart';

import 'package:deep_links_app/domain/domain.dart';
import 'package:deep_links_app/infrastructure/infrastructure.dart';

class PokemonsDatasourceImpl implements PokemonsDatasource {
  final Dio dio;

  PokemonsDatasourceImpl()
    : dio = Dio(BaseOptions(baseUrl: 'https://pokeapi.co/api/v2/'));

  @override
  Future<(Pokemon?, String)> getPokemon(String id) async {
    try {
      final response = await dio.get('pokemon/$id');

      return (
        PokemonMapper.pokeApiPokemonToEntity(response.data),
        'Pokemon found',
      );
    } catch (error) {
      return (null, 'Error: $error');
    }
  }
}
