class StationCatalog {
  static final Map<String, String> _aliases = {
    'tunis': 'Tunis Ville',
    'tunisville': 'Tunis Ville',
    'tunis ville': 'Tunis Ville',
    'erriadh': 'Erriadh',
    'eriadh': 'Erriadh',
    'riadh': 'Erriadh',
    'er-riadh': 'Erriadh',
    'ezzahra': 'Ezzahra',
    'ezzahra': 'Ezzahra',
    'ez-zahra': 'Ezzahra',
    'ez zahra': 'Ezzahra',
    'hammam lif': 'Hammam Lif',
    'hammamlif': 'Hammam Lif',
    'borj cedria': 'Borj Cedria',
    'borj cedia': 'Borj Cedria',
    'cedria': 'Borj Cedria',
    'borj cédria': 'Borj Cedria',
  };

  static String normalizeKey(String input) {
    final lowered = input
        .toLowerCase()
        .replaceAll('é', 'e')
        .replaceAll('è', 'e')
        .replaceAll('ê', 'e')
        .replaceAll('à', 'a')
        .replaceAll('â', 'a')
        .replaceAll('î', 'i')
        .replaceAll('ï', 'i')
        .replaceAll('ô', 'o')
        .replaceAll('ù', 'u')
        .replaceAll('û', 'u');

    return lowered.replaceAll(RegExp(r'[^a-z0-9]'), '');
  }

  static String canonicalize(String raw) {
    final cleaned = raw.trim();
    final direct = _aliases[cleaned.toLowerCase()];
    if (direct != null) {
      return direct;
    }
    final key = normalizeKey(cleaned);
    for (final entry in _aliases.entries) {
      if (normalizeKey(entry.key) == key) {
        return entry.value;
      }
    }
    return cleaned;
  }
}
