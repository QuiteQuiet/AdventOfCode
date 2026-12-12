import 'dart:collection';
import 'dart:math';
import 'package:AdventOfCode/aoc_help/get.dart' as aoc;
import 'package:AdventOfCode/grid.dart';
import 'package:AdventOfCode/int.dart';
import 'package:AdventOfCode/space.dart';

/// This function finds all paths through an arbitrary network of nodes.
/// This works for both the mundane and recursive weighted network as the mundane
/// grid just has node sides of 1, while the recursive grid has weights >1.
/// Weights in the recursive grid are the sum of all mundane grids it passed through.
Map<Point, Map<Point, int>> bfs(Map<Point, Map<Point, int>> nodes, num side) {

  bool onEdge(Point p) => p.xi == 0 || p.yi == 0 || p.xi == side - 1 || p.yi == side - 1;

  Map<Point, Map<Point, int>> costs = {};
  for (final Point start in nodes.keys.where(onEdge)) {
    Queue<(Point, int)> options = Queue()..add((start, 0));
    Map<Point, int> visited = {};
    while (options.isNotEmpty) {
      final (Point p, int steps) = options.removeFirst();
      if (visited.containsKey(p)) continue;
      visited[p] = steps;

      for (Point connected in nodes[p]!.keys) {
        if (onEdge(connected)) {
          visited[connected] = steps + nodes[p]![connected]!;
        }

        for (Point d in [Point(-1, 0), Point(1, 0), Point(0, -1), Point(0, 1)]) {
            Point next = connected + d;
            if (nodes.containsKey(next)) {
              options.add((next, steps + nodes[p]![connected]! + 1));
            }
        }
      }

    }
    Map<Point, int> output = {};
    for (Point p in visited.keys) {
      if (p == start) continue;
      if (p.xi == 0 || p.yi == 0 || p.xi == side - 1 || p.yi == side - 1)
        output[p] = visited[p]!;
    }
    if (output.isNotEmpty)
      costs[start] = output;
  }
  return costs;
}

void main() async {
  List<String> input = (await aoc.getInput())..add('');

  Map<String, (Grid<String>, Grid<String>)> rooms = {};

  List<String> layout = [];
  Grid<String>? tmp = null;
  String curRoom = '';

  for (int i = 0; i < input.length; i++) {
    if (input[i].startsWith('Room')) {
      curRoom = input[i][6];
      i++;
    } else if (input[i].isEmpty) {
      if (tmp == null) {
        tmp = Grid.string(layout.join('\n'), (e) => e);
      } else {
        rooms[curRoom] = (tmp, Grid.string(layout.join('\n'), (e) => e));
        tmp = null;
        i++;
      }
      layout.clear();
    } else {
      layout.add(input[i]);
    }
  }

  int side = rooms['T']!.$2.width;

  // solve the mundane grid to get initial path lengths
  Map<String, Map<Point, Map<Point, int>>> solutions = {};
  for (String roomName in rooms.keys) {
    Grid<String> room = rooms[roomName]!.$2;

    Map<Point, Map<Point, int>> nodes = {};
    room.every((x, y, e) {
      if (e == '.') {
        room.adjacent(x, y, (ax, ay, ae) {
          if (ae == '.') {
            (nodes[Point(x, y)] ??= {})[Point(ax, ay)] = 1;
            (nodes[Point(ax, ay)] ??= {})[Point(x, y)] = 1;
          }
        });
      }
    });
    solutions[roomName] = bfs(nodes, side);
  }

  // explore the recursive map through the same method
  for (int recursions in 2.to(10)) {
    num newSide = pow(side, recursions - 1);

    Map<String, Map<Point, Map<Point, int>>> newSolutions = {};
    for (String roomName in rooms.keys) {
      Map<Point, Map<Point, int>> reachableTiles = {};

      Grid<String> room = rooms[roomName]!.$1;
      room.every((int x, int y, String r) {
        num xs = newSide * x, ys = newSide * y;
        for (Point edge in solutions[r]!.keys) {
          Map<Point, int> e = solutions[r]![edge]!;
          Point adj = Point(edge.xi + xs, edge.yi + ys);
          reachableTiles[adj] ??= {};
          for (Point o in e.keys) {
            reachableTiles[adj]![Point(o.xi + xs, o.yi + ys)] = e[o]!;
          }
        }
      });
      newSolutions[roomName] = bfs(reachableTiles, pow(side, recursions));
    }
    solutions = newSolutions;
  }

  Point start = solutions['T']!.keys.first,
        end = solutions['T']![start]!.keys.first;
  print('Part 1: ${solutions['T']![start]![end]}');
}
