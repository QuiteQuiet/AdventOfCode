import 'package:AdventOfCode/aoc_help/get.dart' as aoc;
import 'package:AdventOfCode/grid.dart';

void main() async {
  Grid<String> trees = new Grid.string(await aoc.getInputString(), (e) => e);

  int squares = 0, rotated = 0;
  trees.every((int x, int y, String t) {
    if (t == '.') return;

    for (int side = 1; x + side < trees.width && y + side < trees.height; side++) {
      if (trees.at(x + side, y) == '#' &&
          trees.at(x, y + side) == '#' &&
          trees.at(x + side, y + side) == '#' ) {
        squares++;
      }

      for (int rotation = 1; x - rotation >= 0 && y + side + rotation < trees.height; rotation++) {
        if (trees.at(x + side, y + rotation) == '#' &&
            trees.at(x - rotation, y + side) == '#' &&
            trees.at(x + side - rotation, y + side + rotation) == '#' ) {
          rotated++;
        }
      }
    }
  });
  print('Part 1: $squares');
  print('Part 2: ${squares + rotated}');
}
