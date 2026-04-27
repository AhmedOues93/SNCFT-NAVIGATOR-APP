import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'config/passenger_config.dart';
import 'data/passenger_repository.dart';
import 'models/journey_models.dart';
import 'services/journey_planner.dart';

void main() {
  runApp(const SncftNavigatorApp());
}

class SncftNavigatorApp extends StatelessWidget {
  const SncftNavigatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SNCFT Navigator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF006A6A),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PassengerRepository _repository = PassengerRepository();
  List<ScheduleRow> _schedules = [];
  late JourneyPlanner _planner;
  bool _loading = true;
  String? _error;
  String? _technicalHint;

  String _from = 'Tunis Ville';
  String _to = 'Borj Cedria';
  List<TrainOption> _results = [];

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    setState(() {
      _loading = true;
      _error = null;
      _technicalHint = null;
    });
    try {
      final schedules = await _repository.loadPublishedSchedules();
      final fares = await _repository.loadFaresByLineAndSection();
      _planner = JourneyPlanner(faresByLineSection: fares);
      _schedules = schedules;
      log('Passenger config: ${PassengerConfig.safeSummary()}');
    } catch (e, st) {
      log('Impossible de charger les données publiées: $e', stackTrace: st);
      _error = 'Impossible de charger les données publiées';
      _technicalHint = e.toString();
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  void _search() {
    setState(() {
      _results = _planner.planJourneys(
        rows: _schedules,
        departure: _from,
        arrival: _to,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_error != null) {
      return Scaffold(
        appBar: AppBar(title: const Text('SNCFT Navigator')),
        body: Center(
          child: Card(
            margin: const EdgeInsets.all(20),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_error!, style: Theme.of(context).textTheme.titleMedium),
                  if (kDebugMode && _technicalHint != null) ...[
                    const SizedBox(height: 8),
                    Text('Détail technique: $_technicalHint'),
                  ],
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: _bootstrap,
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('SNCFT Navigator')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    _stationField('Départ', _from, (v) => setState(() => _from = v)),
                    const SizedBox(height: 8),
                    _stationField('Arrivée', _to, (v) => setState(() => _to = v)),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _search,
                        child: const Text('Rechercher'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _results.isEmpty
                  ? const Center(
                      child: Text(
                        'Aucun train trouvé pour cette recherche',
                      ),
                    )
                  : ListView.builder(
                      itemCount: _results.length,
                      itemBuilder: (context, index) {
                        final item = _results[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${item.departureStation} → ${item.arrivalStation}'),
                                Text('Départ: ${item.departureTime}  Arrivée: ${item.arrivalTime}'),
                                Text('Durée: ${item.durationMinutes} min'),
                                Text('Ligne ${item.line}  Direction: ${item.direction}'),
                                Text(item.priceTnd == null
                                    ? 'Prix non disponible'
                                    : 'Prix: ${(item.priceTnd! * 1000).round()} millimes'),
                                const SizedBox(height: 8),
                                FilledButton(
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => TrainDetailsPage(option: item),
                                      ),
                                    );
                                  },
                                  child: const Text('Voir le train'),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stationField(String label, String current, ValueChanged<String> onChanged) {
    final options = [
      'Tunis Ville',
      'Tunis',
      'Erriadh',
      'Ez-zahra',
      'Hammam Lif',
      'Borj Cedria',
      'Cedria',
      'Goubaa',
      'Bougatfa',
    ];
    return DropdownButtonFormField<String>(
      value: current,
      decoration: InputDecoration(labelText: label),
      items: options
          .map((s) => DropdownMenuItem(value: s, child: Text(s)))
          .toList(),
      onChanged: (v) => onChanged(v ?? current),
    );
  }
}

class TrainDetailsPage extends StatelessWidget {
  const TrainDetailsPage({super.key, required this.option});

  final TrainOption option;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Détail du train')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${option.departureStation} → ${option.arrivalStation}'),
            Text('Ligne ${option.line} • Train ${option.trainNumber}'),
            Text(option.priceTnd == null
                ? 'Prix non disponible'
                : 'Prix: ${(option.priceTnd! * 1000).round()} millimes'),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: option.stops.length,
                itemBuilder: (context, index) {
                  final stop = option.stops[index];
                  final isStart = index == 0;
                  final isEnd = index == option.stops.length - 1;
                  return ListTile(
                    leading: Text(stop.time),
                    title: Text(stop.station),
                    tileColor: isStart || isEnd
                        ? Theme.of(context).colorScheme.primaryContainer
                        : null,
                  );
                },
              ),
            ),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Retour'),
            ),
          ],
        ),
      ),
    );
  }
}
