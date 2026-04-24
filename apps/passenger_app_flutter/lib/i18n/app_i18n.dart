import 'package:flutter/material.dart';

enum AppLocale { fr, ar }

extension AppLocaleCode on AppLocale {
  String get code => switch (this) {
    AppLocale.fr => 'fr',
    AppLocale.ar => 'ar',
  };
}

class AppI18n {
  const AppI18n(this.locale);

  final AppLocale locale;

  static const defaultLocale = AppLocale.fr;
  static const supportedLocales = [AppLocale.fr, AppLocale.ar];

  static const Map<String, String> _fr = {
    'app.title': 'Prototype voyageur SNCFT',
    'prototype.title': 'Prototype voyageur',
    'prototype.subtitle':
        'Aperçu statique de l’interface SNCFT avec composants de design.',
    'tab.home': 'Accueil',
    'tab.results': 'Résultats',
    'tab.trip': 'Trajet',
    'tab.missingData': 'Données manquantes',
    'tab.loading': 'Chargement',
    'hero.badge': 'Planificateur SNCFT',
    'hero.title':
        'Planifiez votre prochain train de banlieue en toute confiance.',
    'hero.body':
        'De la localisation en direct à la recherche de gare, avec une interface SNCFT plus claire.',
    'hero.bodyCompact':
        'Position en direct, recherche de gare et expérience SNCFT plus claire.',
    'field.from': 'Départ',
    'field.to': 'Destination',
    'value.currentLocation': 'Position actuelle · Centre de Tunis',
    'time.leaveNow': 'Partir maintenant',
    'time.departAt': 'Départ à 07:45',
    'button.searchJourneys': 'Rechercher un trajet',
    'section.recentJourneys': 'Trajets récents',
    'action.viewAll': 'Tout voir',
    'section.nearbyStations': 'Gares proches',
    'action.useMap': 'Utiliser la carte',
    'results.summary': 'Centre de Tunis → Goubaa',
    'results.subtitle': 'Partir maintenant · 3 options directes trouvées',
    'filter.earliest': 'Plus tôt',
    'filter.fastest': 'Le plus rapide',
    'filter.lowestFare': 'Tarif le plus bas',
    'journey.bestOption': 'Meilleure option',
    'journey.leaveHome': 'Quitter le domicile',
    'journey.walkMin': 'Marche {count} min',
    'journey.waitMin': 'Attente {count} min',
    'journey.directTrain': 'Train de banlieue direct',
    'journey.arriveTotal': 'Arrivée {time} · Durée totale {count} min',
    'button.viewDetails': 'Voir les détails',
    'trip.header': 'Centre de Tunis → Goubaa',
    'trip.subtitle': 'Arrivée avant 08:30 · trajet direct',
    'chip.total': 'durée',
    'chip.fare': 'tarif',
    'chip.line': 'ligne',
    'timeline.walk': 'Marche',
    'timeline.walkTime': 'Départ à 07:42',
    'timeline.walkDescription':
        'Marche de 10 min depuis votre position actuelle jusqu’à la gare de Tunis.',
    'timeline.wait': 'Attente',
    'timeline.waitTime': 'Attente sur le quai 3 min',
    'timeline.waitDescription':
        'Rejoignez directement le quai banlieue et montez dès l’ouverture des portes.',
    'timeline.train': 'Train D',
    'timeline.trainTime': '07:55 Tunis → 08:25 Goubaa',
    'timeline.trainDescription':
        'Service direct avec tous les arrêts intermédiaires de banlieue.',
    'timeline.arrival': 'Arrivée',
    'timeline.arrivalTime': '08:30 destination finale',
    'timeline.arrivalDescription':
        'Courte marche de 5 min depuis la gare de Goubaa jusqu’à votre destination.',
    'fare.details': 'Détails du tarif',
    'fare.standardSingle': 'Billet simple',
    'banner.staticPreviewTitle': 'Aperçu statique des horaires',
    'banner.staticPreviewBody':
        'Ce prototype montre la structure finale du détail du trajet avant le raccordement à la logique horaire réelle.',
    'missing.title': 'Horaires non disponibles pour cette ligne actuellement',
    'missing.message':
        'La ligne A dispose encore d’horaires publiés incomplets ; le planificateur doit donc afficher un état lisible au lieu d’échouer.',
    'missing.hero':
        'Gardez l’utilisateur en mouvement, même lorsque les données sont incomplètes.',
    'missing.suggestedActions': 'Actions suggérées',
    'missing.action1': 'Choisir une autre ligne avec des horaires publiés',
    'missing.action2': 'Rechercher depuis une gare proche',
    'missing.action3': 'Réessayer après la prochaine importation validée',
    'button.searchAnotherRoute': 'Rechercher un autre trajet',
    'button.nearbyStations': 'Gares proches',
    'loading.searching': 'Recherche des trajets...',
  };

  static final Map<String, String> _ar = {
    ..._fr,
    'tab.home': 'الرئيسية',
    'tab.results': 'النتائج',
    'tab.trip': 'الرحلة',
    'field.from': 'الانطلاق',
    'field.to': 'الوجهة',
    'button.searchJourneys': 'بحث',
    'button.viewDetails': 'تفاصيل الرحلة',
    'timeline.walk': 'مشي',
    'timeline.wait': 'انتظار',
    'timeline.train': 'قطار',
    'timeline.arrival': 'الوصول',
    'fare.details': 'تفاصيل التعريفة',
  };

  TextDirection get textDirection =>
      locale == AppLocale.ar ? TextDirection.rtl : TextDirection.ltr;

  Locale get materialLocale => Locale(locale.code);

  String tr(String key, [Map<String, String> params = const {}]) {
    final value = (_messagesFor(locale)[key] ?? _fr[key]) ?? key;
    return params.entries.fold<String>(
      value,
      (result, entry) => result.replaceAll('{${entry.key}}', entry.value),
    );
  }

  static Map<String, String> _messagesFor(AppLocale locale) => switch (locale) {
    AppLocale.fr => _fr,
    AppLocale.ar => _ar,
  };
}

class AppI18nScope extends InheritedWidget {
  const AppI18nScope({super.key, required this.i18n, required super.child});

  final AppI18n i18n;

  @override
  bool updateShouldNotify(AppI18nScope oldWidget) =>
      i18n.locale != oldWidget.i18n.locale;

  static AppI18n of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppI18nScope>();
    assert(scope != null, 'AppI18nScope is missing above this context.');
    return scope!.i18n;
  }
}

extension AppI18nContext on BuildContext {
  AppI18n get i18n => AppI18nScope.of(this);
}
