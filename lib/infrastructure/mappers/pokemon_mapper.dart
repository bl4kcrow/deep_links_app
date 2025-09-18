import 'package:deep_links_app/domain/domain.dart';
import 'package:deep_links_app/infrastructure/infrastructure.dart';

class PokemonMapper {
  static Pokemon pokeApiPokemonToEntity(Map<String, dynamic> json) {
    final pokeApiPokemon = PokeApiPokemonResponse.fromJson(json);

    return Pokemon(
      id: pokeApiPokemon.id,
      name: pokeApiPokemon.name,
      spriteFont: pokeApiPokemon.sprites.frontDefault,
    );
  }
}
