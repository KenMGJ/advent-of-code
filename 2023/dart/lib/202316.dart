import 'challenges.dart';
import 'direction.dart';
import 'tuple.dart';

class Day16Key {
  int row;
  int column;
  Direction direction;

  Day16Key(this.row, this.column, this.direction);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Day16Key &&
          runtimeType == other.runtimeType &&
          row == other.row &&
          column == other.column &&
          direction == other.direction;

  @override
  int get hashCode => row.hashCode ^ column.hashCode ^ direction.hashCode;
}

class Challenge2023Day16 implements Challenge {

  List<List<int>> state = [];
  List<List<String>> cave = [];

  Set<Day16Key> seen = {};

  @override
  String partOne(List<String> lines) {
    parseInput(lines);

    move(Day16Key(0, 0, Direction.east));

    return countEnergizedTiles().toString();
  }

  int countEnergizedTiles() {
    int sum = 0;
    for (final row in state) {
      for (final column in row) {
        sum += column > 0 ? 1 : 0;
      }
    }
    return sum;
  }

  @override
  String partTwo(List<String> lines) {
    parseInput(lines);

    int max = 0;

    // count downs
    for (int i = 0; i < cave[0].length; i++) {
      move(Day16Key(0, i, Direction.south));
      final count = countEnergizedTiles();
      if (count > max) {
        max = count;
      }
      reset();
    }

    // count ups
    final lastRow = cave.length - 1;
    for (int i = 0; i < cave[lastRow].length; i++) {
      move(Day16Key(lastRow, i, Direction.north));
      final count = countEnergizedTiles();
      if (count > max) {
        max = count;
      }
      reset();
    }

    // count rights
    for (int i = 0; i < cave.length; i++) {
      move(Day16Key(i, 0, Direction.east));
      final count = countEnergizedTiles();
      if (count > max) {
        max = count;
      }
      reset();
    }

    // count lefts
    final lastColumn = cave[0].length - 1;
    for (int i = 0; i < cave.length; i++) {
      move(Day16Key(i, lastColumn, Direction.west));
      final count = countEnergizedTiles();
      if (count > max) {
        max = count;
      }
      reset();
    }

    return max.toString();
  }

  void reset() {
    seen = {};
    for (int i = 0; i < state.length; i++) {
      for (int j = 0; j < state[i].length; j++) {
        state[i][j] = 0;
      }
    }
  }

  void move(final Day16Key key) {
    if (seen.contains(key)) {
      return;
    }

    seen.add(key);
    final row = key.row;
    final column = key.column;
    final direction = key.direction;

    if (row >= 0 && row < cave.length && column >= 0 && column < cave[0].length) {

      // mark energized
      state[row][column] += 1;

      String val = cave[row][column];
      if (val == '.') {
        final pair = next(row, column, direction);
        move(Day16Key(pair.a, pair.b, direction));
      } else if (val == '/') {

        var d = direction;
        switch (direction) {
          case Direction.north:
            d = Direction.east;
            break;
          case Direction.east:
            d = Direction.north;
            break;
          case Direction.south:
            d = Direction.west;
            break;
          case Direction.west:
            d = Direction.south;
        }


        final pair = next(row, column, d);
        move(Day16Key(pair.a, pair.b, d));
      } else if (val == '\\') {

        var d = direction;
        switch (direction) {
          case Direction.north:
            d = Direction.west;
            break;
          case Direction.east:
            d = Direction.south;
            break;
          case Direction.south:
            d = Direction.east;
            break;
          case Direction.west:
            d = Direction.north;
        }

        final pair = next(row, column, d);
        move(Day16Key(pair.a, pair.b, d));
      } else if (val == '|') {
        if (direction == Direction.north || direction == Direction.south) {
          final pair = next(row, column, direction);
          move(Day16Key(pair.a, pair.b, direction));
        } else {
          final pairUp = next(row, column, Direction.north);
          move(Day16Key(pairUp.a, pairUp.b, Direction.north));
          final pairDown = next(row, column, Direction.south);
          move(Day16Key(pairDown.a, pairDown.b, Direction.south));
        }
      } else if (val == '-') {
        if (direction == Direction.west || direction == Direction.east) {
          final pair = next(row, column, direction);
          move(Day16Key(pair.a, pair.b, direction));
        } else {
          final pairLeft = next(row, column, Direction.west);
          move(Day16Key(pairLeft.a, pairLeft.b, Direction.west));
          final pairRight = next(row, column, Direction.east);
          move(Day16Key(pairRight.a, pairRight.b, Direction.east));
        }
      }
    }
  }

  Pair<int, int> next(int row, int column, Direction direction) {
    int r = row;
    int c = column;

    switch (direction) {
      case Direction.north:
        r--;
        break;
      case Direction.east:
        c++;
        break;
      case Direction.south:
        r++;
        break;
      case Direction.west:
        c--;
    }

    return Pair(r, c);
  }

  void parseInput(List<String> lines) {
    state = [];
    cave = [];

    for (final line in lines) {
      List<int> stateRow = [];
      List<String> caveRow = [];
      for (final char in line.split('')) {
        stateRow.add(0);
        caveRow.add(char);
      }
      state.add(stateRow);
      cave.add(caveRow);
    }
  }

}