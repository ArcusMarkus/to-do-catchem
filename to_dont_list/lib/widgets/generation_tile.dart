import 'package:flutter/material.dart';
import 'package:to_dont_list/objects/pokemon.dart';
import 'package:to_dont_list/widgets/to_do_items.dart';

// A drop-down section for one generation. Collapsed, it shows the generation
// number, region, games, and how many of its starters are caught; tapping it
// opens that generation's Pokemon (reusing the existing ToDoListItem rows).
class GenerationTile extends StatelessWidget {
  const GenerationTile({
    super.key,
    required this.generation,
    required this.pokemon,
    required this.caughtSet,
    this.region,
    this.games,
    this.initiallyExpanded = false,
  });

  final int generation;
  final List<Pokemon> pokemon;
  final Set<Pokemon> caughtSet;
  // Optional so the tile still works if a generation has no info yet.
  final String? region;
  final String? games;
  final bool initiallyExpanded;

  String get title {
    return region == null
        ? 'Generation $generation'
        : 'Generation $generation · $region';
  }

  @override
  Widget build(BuildContext context) {
    final caughtCount = pokemon.where(caughtSet.contains).length;
    final caughtText = '$caughtCount / ${pokemon.length} caught';

    return ExpansionTile(
      // PageStorageKey remembers whether the tile is open while scrolling.
      key: PageStorageKey<int>(generation),
      initiallyExpanded: initiallyExpanded,
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(games == null ? caughtText : '$games • $caughtText'),
      children: pokemon.map((item) {
        return ToDoListItem(
          item: item,
          caught: caughtSet.contains(item),
        );
      }).toList(),
    );
  }
}