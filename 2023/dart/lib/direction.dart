enum Direction {
  north(symbol: '^', rowOffset: -1, columnOffset: 0),
  east(symbol: '>', rowOffset: 0, columnOffset: 1),
  south(symbol: 'v', rowOffset: 1, columnOffset: 0),
  west(symbol: '<', rowOffset: 0, columnOffset: -1);

  const Direction({
    required this.symbol,
    required this.rowOffset,
    required this.columnOffset,
  });

  final String symbol;
  final int rowOffset;
  final int columnOffset;

  Direction reverse() {
    switch (this) {
      case Direction.north:
        return Direction.south;
      case Direction.east:
        return Direction.west;
      case Direction.south:
        return Direction.north;
      case Direction.west:
        return Direction.east;
    }
  }

  Direction right() {
    switch (this) {
      case Direction.north:
        return Direction.east;
      case Direction.east:
        return Direction.south;
      case Direction.south:
        return Direction.west;
      case Direction.west:
        return Direction.north;
    }
  }

  Direction left() {
    switch (this) {
      case Direction.north:
        return Direction.west;
      case Direction.west:
        return Direction.south;
      case Direction.south:
        return Direction.east;
      case Direction.east:
        return Direction.north;
    }
  }
}