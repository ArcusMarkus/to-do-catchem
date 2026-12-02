import 'package:to_dont_list/objects/pokemon.dart';

// All starter Pokemon from Generations 1-10 (grass, fire, water for each).
// Kept in its own file so main.dart doesn't hold a big block of data, and
// returns new objects each call so every list starts with count = 0.
List<Pokemon> loadStarterPokemon() {
  return [
    // Gen 1
    Pokemon(name: "Bulbasaur", type: "grass", generation: 1),
    Pokemon(name: "Charmander", type: "fire", generation: 1),
    Pokemon(name: "Squirtle", type: "water", generation: 1),
    // Gen 2
    Pokemon(name: "Chikorita", type: "grass", generation: 2),
    Pokemon(name: "Cyndaquil", type: "fire", generation: 2),
    Pokemon(name: "Totodile", type: "water", generation: 2),
    // Gen 3
    Pokemon(name: "Treecko", type: "grass", generation: 3),
    Pokemon(name: "Torchic", type: "fire", generation: 3),
    Pokemon(name: "Mudkip", type: "water", generation: 3),
    // Gen 4
    Pokemon(name: "Turtwig", type: "grass", generation: 4),
    Pokemon(name: "Chimchar", type: "fire", generation: 4),
    Pokemon(name: "Piplup", type: "water", generation: 4),
    // Gen 5
    Pokemon(name: "Snivy", type: "grass", generation: 5),
    Pokemon(name: "Tepig", type: "fire", generation: 5),
    Pokemon(name: "Oshawott", type: "water", generation: 5),
    // Gen 6
    Pokemon(name: "Chespin", type: "grass", generation: 6),
    Pokemon(name: "Fennekin", type: "fire", generation: 6),
    Pokemon(name: "Froakie", type: "water", generation: 6),
    // Gen 7
    Pokemon(name: "Rowlet", type: "grass", generation: 7),
    Pokemon(name: "Litten", type: "fire", generation: 7),
    Pokemon(name: "Popplio", type: "water", generation: 7),
    // Gen 8
    Pokemon(name: "Grookey", type: "grass", generation: 8),
    Pokemon(name: "Scorbunny", type: "fire", generation: 8),
    Pokemon(name: "Sobble", type: "water", generation: 8),
    // Gen 9
    Pokemon(name: "Sprigatito", type: "grass", generation: 9),
    Pokemon(name: "Fuecoco", type: "fire", generation: 9),
    Pokemon(name: "Quaxly", type: "water", generation: 9),
    // Gen 10
    Pokemon(name: "Browt", type: "grass", generation: 10),
    Pokemon(name: "Pombon", type: "fire", generation: 10),
    Pokemon(name: "Gecqua", type: "water", generation: 10),
  ];
}

// Region and main-series games for each generation, shown in the drop-downs.
const Map<int, String> generationRegions = {
  1: 'Kanto',
  2: 'Johto',
  3: 'Hoenn',
  4: 'Sinnoh',
  5: 'Unova',
  6: 'Kalos',
  7: 'Alola',
  8: 'Galar',
  9: 'Paldea',
  10: 'New Region (TBA)',
};

const Map<int, String> generationGames = {
  1: 'Red, Blue & Yellow',
  2: 'Gold, Silver & Crystal',
  3: 'Ruby, Sapphire & Emerald',
  4: 'Diamond, Pearl & Platinum',
  5: 'Black & White',
  6: 'X & Y',
  7: 'Sun & Moon',
  8: 'Sword & Shield',
  9: 'Scarlet & Violet',
  10: 'Winds & Waves',
};