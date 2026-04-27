import '../models/journey_models.dart';
import 'station_catalog.dart';

class JourneyPlanner {
  JourneyPlanner({required this.faresByLineSection});

  final Map<String, double> faresByLineSection;

  List<TrainOption> planJourneys({
    required List<ScheduleRow> rows,
    required String departure,
    required String arrival,
  }) {
    final canonicalDeparture = StationCatalog.canonicalize(departure);
    final canonicalArrival = StationCatalog.canonicalize(arrival);

    final grouped = <String, List<ScheduleRow>>{};
    for (final row in rows) {
      final key = '${row.line}:${row.trainNumber}:${row.direction}';
      grouped.putIfAbsent(key, () => []).add(row);
    }

    final options = <TrainOption>[];
    for (final trainRows in grouped.values) {
      trainRows.sort((a, b) => a.stationOrder.compareTo(b.stationOrder));
      final fromIndex = trainRows.indexWhere(
        (row) => StationCatalog.canonicalize(row.station) == canonicalDeparture,
      );
      final toIndex = trainRows.indexWhere(
        (row) => StationCatalog.canonicalize(row.station) == canonicalArrival,
      );

      if (fromIndex == -1 || toIndex == -1 || toIndex <= fromIndex) {
        continue;
      }

      final from = trainRows[fromIndex];
      final to = trainRows[toIndex];
      final tripStops = trainRows.sublist(fromIndex, toIndex + 1);
      final sections = to.stationOrder - from.stationOrder;
      final price = faresByLineSection['${from.line}:$sections'];
      options.add(
        TrainOption(
          line: from.line,
          direction: trainRows.first.direction,
          trainNumber: from.trainNumber,
          departureStation: canonicalDeparture,
          arrivalStation: canonicalArrival,
          departureTime: from.time,
          arrivalTime: to.time,
          durationMinutes: _durationMinutes(from.time, to.time),
          stops: tripStops
              .map(
                (s) => TrainStop(
                  station: StationCatalog.canonicalize(s.station),
                  time: s.time,
                  order: s.stationOrder,
                ),
              )
              .toList(),
          priceTnd: price,
        ),
      );
    }

    options.sort((a, b) => a.departureTime.compareTo(b.departureTime));
    return options;
  }

  int _durationMinutes(String departure, String arrival) {
    final d = departure.split(':');
    final a = arrival.split(':');
    final dMin = int.parse(d[0]) * 60 + int.parse(d[1]);
    final aMin = int.parse(a[0]) * 60 + int.parse(a[1]);
    return aMin - dMin;
  }
}
