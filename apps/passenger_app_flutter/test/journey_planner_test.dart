import 'package:flutter_test/flutter_test.dart';
import 'package:passenger_app_flutter/data/passenger_repository.dart';
import 'package:passenger_app_flutter/services/journey_planner.dart';
import 'package:passenger_app_flutter/services/station_catalog.dart';

void main() {
  final repository = PassengerRepository();

  test('station aliases normalize correctly', () {
    expect(StationCatalog.canonicalize('Tunis'), 'Tunis Ville');
    expect(StationCatalog.canonicalize('Eriadh'), 'Erriadh');
    expect(StationCatalog.canonicalize('EZ-ZAHRA'), 'Ezzahra');
    expect(StationCatalog.canonicalize('Borj Cédria'), 'Borj Cedria');
    expect(StationCatalog.canonicalize('Cedria'), 'Borj Cedria');
  });

  testWidgets('ligne A routes return trains, D and E regressions stay OK', (
    tester,
  ) async {
    final schedules = await repository.loadPublishedSchedules();
    final fares = await repository.loadFaresByLineAndSection();
    final planner = JourneyPlanner(faresByLineSection: fares);

    expect(
      planner.planJourneys(
        rows: schedules,
        departure: 'Tunis Ville',
        arrival: 'Erriadh',
      ),
      isNotEmpty,
    );
    expect(
      planner.planJourneys(
        rows: schedules,
        departure: 'Tunis Ville',
        arrival: 'Ez-zahra',
      ),
      isNotEmpty,
    );
    expect(
      planner.planJourneys(
        rows: schedules,
        departure: 'Tunis Ville',
        arrival: 'Borj Cedria',
      ),
      isNotEmpty,
    );
    expect(
      planner.planJourneys(rows: schedules, departure: 'Tunis', arrival: 'Goubaa'),
      isNotEmpty,
    );
    expect(
      planner.planJourneys(rows: schedules, departure: 'Tunis', arrival: 'Bougatfa'),
      isNotEmpty,
    );
  });
}
