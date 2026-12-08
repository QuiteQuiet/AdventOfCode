import 'package:AdventOfCode/aoc_help/get.dart' as aoc;
import 'package:AdventOfCode/space.dart';

bool mapEquals(Map a, Map b) {
  if (a.keys.length != b.keys.length) return false;
  return a.keys.every((k) => b.containsKey(k) && a[k]! == b[k]!);
}

void main() async {
  List<String> lines = await aoc.getInput();

  List<Map<String, dynamic>> equations = [];
  for (String line in lines) {
    switch (line.split(' ')) {
      case [String c, 'is', 'at', String loc]:
        final [int a, int b] = loc.split(',').map(int.parse).toList();
        equations.add({'': Point(a, b), c: 1});
      case [String c1, 'is', String loc, 'from', String c2]:
        final [int a, int b] = loc.split(',').map(int.parse).toList();
        equations.add({'': Point(a, b), c1: 1, c2: -1});
      case [String c, 'is', 'between', String a, 'and', String b]:
        equations.add({'': Point(0, 0), c: 2, a: -1, b: -1});
    }
  }

  for (final Map<String, dynamic> eq in equations) {
    String p = eq.keys.firstWhere((k) => k.isNotEmpty && eq[k] != 0);
    num constant = eq[p]!;
    eq.keys.forEach((k) => eq[k] /= constant);
    for (final Map<String, dynamic> other in equations) {
      if (!mapEquals(eq, other) && other.containsKey(p)) {
        constant = other[p]!;
        eq.keys.forEach((k) => other[k] = (other[k] ?? 0) - eq[k]! * constant);
      }
    }
  }

  for (final (i, loc) in ['SHOVEL', 'X'].indexed) {
    Point p = equations.where((eq) => eq.containsKey(loc)).first[''];
    print('Part ${i + 1}: ${p.xi},${p.yi}');
  }
}
