import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:to_dont_list/main.dart';
import 'package:to_dont_list/objects/pokemon.dart';
import 'package:to_dont_list/objects/starters.dart';
import 'package:to_dont_list/widgets/generation_tile.dart';

void main() {
  test('Pokemon default to generation 1', () {
    final item = Pokemon(name: "Bulbasaur", type: "grass");
    expect(item.generation, 1);
  });

  test('Starter list has a grass, fire and water starter for all 10 generations',
      () {
    final starters = loadStarterPokemon();
    expect(starters.length, 30);

    for (var gen = 1; gen <= 10; gen++) {
      final types = starters
          .where((p) => p.generation == gen)
          .map((p) => p.type)
          .toSet();
      expect(types, {"grass", "fire", "water"}, reason: "Generation $gen");
    }
  });

  test('Every generation has a region and games listed', () {
    for (var gen = 1; gen <= 10; gen++) {
      expect(generationRegions[gen], isNotNull, reason: "Generation $gen");
      expect(generationGames[gen], isNotNull, reason: "Generation $gen");
    }
  });

  testWidgets('GenerationTile shows the number, region, games and caught count',
      (tester) async {
    final piplup = Pokemon(name: "Piplup", type: "water", generation: 4);
    final pokemon = [
      Pokemon(name: "Turtwig", type: "grass", generation: 4),
      Pokemon(name: "Chimchar", type: "fire", generation: 4),
      piplup,
    ];

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: GenerationTile(
          generation: 4,
          pokemon: pokemon,
          caughtSet: {piplup},
          region: 'Sinnoh',
          games: 'Diamond, Pearl & Platinum',
        ),
      ),
    ));

    expect(find.text('Generation 4 · Sinnoh'), findsOneWidget);
    expect(find.text('Diamond, Pearl & Platinum • 1 / 3 caught'),
        findsOneWidget);
  });

  testWidgets('GenerationTile still works without region or games',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: GenerationTile(
          generation: 11,
          pokemon: [Pokemon(name: "Test", type: "grass", generation: 11)],
          caughtSet: const {},
        ),
      ),
    ));

    expect(find.text('Generation 11'), findsOneWidget);
    expect(find.text('0 / 1 caught'), findsOneWidget);
  });

  testWidgets('Generation 1 starts open and other generations start closed',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ToDoList()));

    expect(find.text('Generation 1 · Kanto'), findsOneWidget);
    expect(find.text('Bulbasaur'), findsOneWidget);
    expect(find.text('Generation 2 · Johto'), findsOneWidget);
    expect(find.text('Chikorita'), findsNothing);
  });

  testWidgets('Tapping a generation opens and closes its drop-down',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ToDoList()));

    await tester.tap(find.text('Generation 2 · Johto'));
    await tester.pumpAndSettle();
    expect(find.text('Chikorita'), findsOneWidget);
    expect(find.text('Cyndaquil'), findsOneWidget);
    expect(find.text('Totodile'), findsOneWidget);

    await tester.tap(find.text('Generation 1 · Kanto'));
    await tester.pumpAndSettle();
    expect(find.text('Bulbasaur'), findsNothing);
  });
}