class TrainStop {
  const TrainStop({
    required this.station,
    required this.time,
    required this.order,
  });

  final String station;
  final String time;
  final int order;
}

class TrainOption {
  const TrainOption({
    required this.line,
    required this.direction,
    required this.trainNumber,
    required this.departureStation,
    required this.arrivalStation,
    required this.departureTime,
    required this.arrivalTime,
    required this.durationMinutes,
    required this.stops,
    required this.priceTnd,
  });

  final String line;
  final String direction;
  final String trainNumber;
  final String departureStation;
  final String arrivalStation;
  final String departureTime;
  final String arrivalTime;
  final int durationMinutes;
  final List<TrainStop> stops;
  final double? priceTnd;
}

class ScheduleRow {
  const ScheduleRow({
    required this.line,
    required this.direction,
    required this.trainNumber,
    required this.station,
    required this.time,
    required this.stationOrder,
  });

  final String line;
  final String direction;
  final String trainNumber;
  final String station;
  final String time;
  final int stationOrder;
}
