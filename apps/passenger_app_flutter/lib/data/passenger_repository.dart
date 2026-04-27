import 'dart:developer';

import 'package:flutter/services.dart';

import '../models/journey_models.dart';

class PassengerRepository {
  Future<List<ScheduleRow>> loadPublishedSchedules() async {
    final rows = <ScheduleRow>[];
    const files = [
      'assets/data/schedules_line_A_banlieue_sud_candidate_needs_validation.csv',
      'assets/data/schedules_line_D_goubaa.csv',
      'assets/data/schedules_line_E_bougatfa.csv',
    ];

    for (final file in files) {
      final csv = await rootBundle.loadString(file);
      rows.addAll(_parseSchedules(csv));
    }

    if (rows.isEmpty) {
      throw StateError('Aucune donnée horaire publiée trouvée');
    }
    log('Loaded ${rows.length} local schedule rows');
    return rows;
  }

  Future<Map<String, double>> loadFaresByLineAndSection() async {
    final mapping = <String, double>{};
    const files = [
      'assets/data/fares_line_A_banlieue_sud.csv',
      'assets/data/fares_line_D_goubaa.csv',
      'assets/data/fares_line_E_bougatfa.csv',
    ];

    for (final file in files) {
      final csv = await rootBundle.loadString(file);
      for (final row in _parseCsv(csv).skip(1)) {
        if (row.length < 5) {
          continue;
        }
        if (row[2].toLowerCase() != 'plein tarif') {
          continue;
        }
        final line = row[0].trim();
        final section = int.tryParse(row[3].trim());
        final price = double.tryParse(row[4].trim());
        if (section != null && price != null) {
          mapping['$line:$section'] = price;
        }
      }
    }
    return mapping;
  }

  List<ScheduleRow> _parseSchedules(String csv) {
    return _parseCsv(csv).skip(1).where((row) => row.length >= 10).map((row) {
      return ScheduleRow(
        line: row[0].trim(),
        direction: row[2].trim(),
        trainNumber: row[3].trim(),
        stationOrder: int.parse(row[4].trim()),
        station: row[5].trim(),
        time: row[6].trim(),
      );
    }).toList();
  }

  List<List<String>> _parseCsv(String csv) {
    return csv
        .split('\n')
        .where((line) => line.trim().isNotEmpty)
        .map(
          (line) => line
              .replaceAll('\r', '')
              .split(',')
              .map((field) => field.trim())
              .toList(),
        )
        .toList();
  }
}
