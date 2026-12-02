// Data class to keep the string and have an abbreviation function

class Pokemon {
  final String name;
  final String type;
  // Which generation the Pokemon is from, used to group the list.
  // Defaults to 1 so existing code and tests that don't pass it still work.
  final int generation;
  int count;

  Pokemon({
    required this.name,
    required this.type,
    this.generation = 1,
    this.count = 0,
  });

  String abbrev() {
    return name.substring(0, 1);
  }
}