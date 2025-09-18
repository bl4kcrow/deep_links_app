import 'package:flutter_riverpod/flutter_riverpod.dart';

// final pokemonListProvider = Provider<List<int>>((ref) {
//   return List.generate(30, (index) => index + 1);
// });

final pokemonListProvider = NotifierProvider<PokemonListNotifier, List<int>>(
  PokemonListNotifier.new,
);

class PokemonListNotifier extends Notifier<List<int>> {
  @override
  build() {
    return List.generate(30, (index) => index + 1);
  }
  
  void loadNextPokemons() {
    state = [
      ...state,
      ...List.generate(30, (index) => state.length + index + 1),
    ];
  }
}