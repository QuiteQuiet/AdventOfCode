import 'package:AdventOfCode/aoc_help/get.dart' as aoc;
import 'package:AdventOfCode/grid.dart';
import 'package:AdventOfCode/space.dart';

int costOfBoard(Grid<String> board) {
  int cost = 0;
  Map<String, int> pieces = {'#': 0, '.': 0, '|': 2, '-': 3, 'F': 5, '7': 7, 'L': 11, 'J': 13};
  board.every((int x, int y, String s) => cost += (1 + y + x * 1000) * pieces[s]!);
  return cost;
}

String getPiece(Grid<String> board, Point pos, String s, {bool part2 = false}) {
  String at(int x, int y) => board.outOfBounds(x, y) ? '#' : board.at(x, y);

  List<Point> directions = [Point(-1, 0), Point(1, 0), Point(0, -1), Point(0, 1)];
  Map<Point, Map<Point, String>> mapping = {
    Point(-1,  0): {Point( 1,  0): '-', Point( 0, -1): 'J', Point( 0,  1): '7'},
    Point( 1,  0): {Point(-1,  0): '-', Point( 0, -1): 'L', Point( 0,  1): 'F'},
    Point( 0, -1): {Point(-1,  0): 'J', Point( 1,  0): 'L', Point( 0,  1): '|'},
    Point( 0,  1): {Point(-1,  0): '7', Point( 1,  0): 'F', Point( 0, -1): '|'},
  };
  Map<Point, Set<String>> connections = {Point(-1,  0): {'F', 'L', '-'},
                                         Point( 1,  0): {'J', '7', '-'},
                                         Point( 0, -1): {'F', '7', '|'},
                                         Point( 0,  1): {'L', 'J', '|'}};

  Set<Point> connected = {}, open = {};
  for (Point dir in directions) {
    String item = at(pos.xi + dir.xi, pos.yi + dir.yi);
    if (connections[dir]!.contains(item)) {
      connected.add(dir);
    } else if (item == '.') {
      open.add(dir);
    }
  }

  // see if we can remove open options directly
  if (open.length > 1 && connected.length == 1 && part2) {
    Point exit = walk(board, pos + connected.first, connected.first);
    if (pos.manhattanDist(exit) == 1) {
      open.remove(exit - pos);
    }
  }

  if (connected.length == 2) {
    return mapping[connected.first]![connected.last]!;
  } else if (connected.length + open.length == 2) {
    Set<Point> combined = {...connected, ...open};
    return mapping[combined.first]![combined.last]!;
  }
  return '';
}

Point walk(Grid<String> board, Point pos, Point dir) {
  while (board.atPoint(pos) != '.') {
    dir = switch (board.atPoint(pos)) {
      'L' || '7' => Point(dir.yi, dir.xi),
      'F' || 'J' => Point(-dir.yi, -dir.xi),
      _ => dir,
    };
    pos += dir;
  }
  return pos;
}

Grid<String> fixBoard(Grid<String> board, {bool part2 = false}) {
  bool fixedAny = true;
  while (fixedAny) {
    fixedAny = false;
    board.every((int x, int y, String p) {
      if (p != '.') return;

      String piece = getPiece(board, Point(x, y), p, part2: part2);
      if (piece.isNotEmpty) {
        board.put(x, y, piece);
        fixedAny = true;
      }
    });
  }
  return board;
}

void main() async {
  Grid<String> board = new Grid.string(await aoc.getInputString(), (e) => e);

  print('Part 1: ${costOfBoard(fixBoard(board))}');
  print('Part 2: ${costOfBoard(fixBoard(board, part2: true))}');
}
