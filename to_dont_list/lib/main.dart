// Started with https://docs.flutter.dev/development/ui/widgets-intro
import 'package:flutter/material.dart';
import 'package:to_dont_list/objects/pokemon.dart';
import 'package:to_dont_list/objects/starters.dart';
import 'package:to_dont_list/widgets/generation_tile.dart';

class ToDoList extends StatefulWidget {
  const ToDoList({super.key});

  @override
  State createState() => _ToDoListState();
}

// Pokemon Zones
class FireZone
 extends StatelessWidget{
  const FireZone
  ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 252, 113, 103),
      appBar: AppBar(title: const Text('Fire Zone')),
      body: const Center(
        child: Text('Tap To Catch Fire Pokemon!')
      ),
    );

  }
}

class GrassZone
 extends StatelessWidget{
  const GrassZone
  ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 132, 246, 135),
      appBar: AppBar(title: const Text('Grass Zone')),
      body: const Center(
        child: Text('Tap To Catch Grass Pokemon!')
      ),
    );

  }
}

class WaterZone
 extends StatelessWidget{
  const WaterZone
  ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 119, 182, 234),
      appBar: AppBar(title: const Text('Water Zone')),
      body: const Center(
        child: Text('Tap To Catch Water Pokemon!')
      ),
    );

  }
}
// Pokemon Zones

class _ToDoListState extends State<ToDoList> {
  final List<Pokemon> items = [];
  final _itemSet = <Pokemon>{};

  @override
  void initState(){
    super.initState();
    _loadStarterPokemon();
  }

  void catchPokemon(String name){
    setState(() {
      //(i) = pokemon in list, i.name = pokemon name, name = catchPokemon(name)
      final item = items.firstWhere((i) => i.name == name);
      item.count++;
      _itemSet.add(item);
    });
  }

  void _loadStarterPokemon(){
    items.addAll(loadStarterPokemon());
  }

  // Groups the Pokemon by generation, keeping them in list order.
  Map<int, List<Pokemon>> get _pokemonByGeneration {
    final groups = <int, List<Pokemon>>{};
    for (final pokemon in items) {
      groups.putIfAbsent(pokemon.generation, () => []).add(pokemon);
    }
    return groups;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Pokedex'),
        ),
        // One drop-down per generation instead of one long list.
        // Generation 1 starts open; bottom padding keeps the last
        // section above the zone buttons.
        body: ListView(
          padding: const EdgeInsets.only(top: 8.0, bottom: 88.0),
          children: _pokemonByGeneration.entries.map((entry) {
            return GenerationTile(
              generation: entry.key,
              pokemon: entry.value,
              //Completed going to be repurposed as Caught or !Caught
              caughtSet: _itemSet,
              region: generationRegions[entry.key],
              games: generationGames[entry.key],
              initiallyExpanded: entry.key == 1,
            );
          }).toList(),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Stack(
          children: [
            //Fire Type Zone
            Align(
              alignment: Alignment.bottomLeft,
                child: FloatingActionButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const FireZone
                    ()),
                    );
                  },
                  tooltip: 'Open Screen',
                  backgroundColor: Colors.red,
                  foregroundColor: const Color.fromARGB(255, 95, 20, 15),
                  child: const Icon(Icons.arrow_upward),
                ),
              ),
            //Grass Type Zone
            Align(
              alignment: Alignment.bottomCenter,
                child: FloatingActionButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const GrassZone
                    ()),
                    );
                  },
                  backgroundColor: Colors.green,
                  foregroundColor: const Color.fromARGB(255, 19, 65, 20),
                  child: const Icon(Icons.arrow_upward),
                ),
              ),
            //Water Type Zone
            Align(
              alignment: Alignment.bottomRight,
              child: FloatingActionButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const WaterZone
                    ()),
                    );
                },
                backgroundColor: Colors.blue,
                foregroundColor: const Color.fromARGB(255, 10, 53, 88),
                child: const Icon(Icons.arrow_upward),
              ),
            ),
          ],
        ),
    );
  }
}

void main() {
  runApp(const MaterialApp(
    title: 'To Do List',
    home: ToDoList(),
  ));
}