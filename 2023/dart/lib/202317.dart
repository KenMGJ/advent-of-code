import 'package:collection/priority_queue.dart';

import 'challenges.dart';
import 'direction.dart';
import 'tuple.dart';

class Challenge2023Day17 implements Challenge {

  late Day17Costs costs;

  @override
  String partOne(List<String> lines) {
    costs = Day17Costs(lines);

    // too high: 1637
    // too high: 1468
    return dijkstra(costs, 0, 2).toString();
  }

  @override
  String partTwo(List<String> lines) {
    costs = Day17Costs(lines);
    return '2';
  }

  int dijkstra(Day17Costs costs, int minSteps, int maxSteps) {
    int numberOfRows = costs.rowLength;
    int numberOfColumns = costs.columnLength;

    Set<Day17Node> visited = {};
    PriorityQueue<Day17State> queue = PriorityQueue();
    queue.add(Day17State(Day17Node(0, 1, Direction.east, 1), costs.value(0, 1), null));
    queue.add(Day17State(Day17Node(1, 0, Direction.south, 1), costs.value(1, 0), null));

    while (queue.isNotEmpty) {
      Day17State cur = queue.removeFirst();
      if (visited.contains(cur.node)) {
        continue;
      }
      visited.add(cur.node);

      if (cur.node.row == numberOfRows - 1 && cur.node.column == numberOfColumns - 1 /* && cur.node.steps > maxSteps */) {
        return cur.cost;
      }

      cur.addNext(queue, costs, minSteps, maxSteps);
    }

    return -1;
  }
}

class Day17Costs {
  List<String> input;

  Day17Costs(this.input);

  int get rowLength {
    return input.length;
  }

  int get columnLength {
    return input[0].length;
  }

  int value(int row, int column) {
    return int.tryParse(input[row][column])!;
  }
}

class Day17Node {
  int row;
  int column;
  Direction direction;
  int steps;


  Day17Node(this.row, this.column, this.direction, this.steps);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Day17Node &&
          runtimeType == other.runtimeType &&
          row == other.row &&
          column == other.column &&
          direction == other.direction &&
          steps == other.steps;

  @override
  int get hashCode =>
      row.hashCode ^ column.hashCode ^ direction.hashCode ^ steps.hashCode;

  @override
  String toString() {
    return 'Day17Node{row: $row, column: $column, direction: $direction, steps: $steps}';
  }
}

class Day17State implements Comparable<Day17State> {
  Day17Node node;
  int cost;
  Day17State? previousState;


  Day17State(this.node, this.cost, this.previousState);

  @override
  int compareTo(Day17State other) {
    // calculate the cost difference
    int value = cost - other.cost;

    // if cost is the same, check steps
    if (value == 0 && node.direction == other.node.direction) {
      value = node.steps - other.node.steps;
    }

    // if steps are the same check position
    if (value == 0) {
      value = other.node.row + other.node.column - node.row - node.column;
    }

    return value;
  }

  void addNextWhenInBounds(PriorityQueue<Day17State> out, Direction d, Day17Costs costs) {
    int nr = node.row + d.rowOffset;
    int nc = node.column + d.columnOffset;

    if (nr >= 0 && nr < costs.rowLength && nc >= 0 && nc < costs.columnLength) {
      int nSteps = node.direction == d ? node.steps + 1 : 0;
      Day17State nxt = Day17State(Day17Node(nr, nc, d, nSteps), cost + costs.value(nr, nc), this);
      out.add(nxt);
    }
  }

  void addNext(PriorityQueue<Day17State> out, Day17Costs costs, int minSteps, int maxSteps) {
    if (node.steps < maxSteps) {
      addNextWhenInBounds(out, node.direction, costs);
    }
    if (node.steps > minSteps) {
      addNextWhenInBounds(out, node.direction.left(), costs);
      addNextWhenInBounds(out, node.direction.right(), costs);
    }
  }
}