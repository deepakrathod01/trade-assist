enum EventCategory {
  rbiAnnouncement('RBI_ANNOUNCEMENT', 'RBI Announcement'),
  fedAnnouncement('FED_ANNOUNCEMENT', 'Federal Reserve'),
  inflation('INFLATION', 'Inflation'),
  gdp('GDP', 'GDP'),
  employment('EMPLOYMENT', 'Employment'),
  interestRates('INTEREST_RATES', 'Interest Rates'),
  govtPolicy('GOVT_POLICY', 'Government Policy'),
  sanctions('SANCTIONS', 'Sanctions'),
  geopolitical('GEOPOLITICAL', 'Geopolitical / War'),
  energyDisruption('ENERGY_DISRUPTION', 'Energy Disruption'),
  corporate('CORPORATE', 'Corporate Announcement'),
  regulatory('REGULATORY', 'Regulatory Change'),
  majorEconomic('MAJOR_ECONOMIC', 'Major Economic Event');

  const EventCategory(this.code, this.label);
  final String code;
  final String label;

  static EventCategory fromCode(String raw) {
    final upper = raw.trim().toUpperCase();
    for (final c in values) {
      if (c.code == upper || c.label.toUpperCase() == upper) return c;
    }
    return EventCategory.majorEconomic;
  }
}

enum EventSeverity {
  low('LOW'),
  medium('MEDIUM'),
  high('HIGH'),
  critical('CRITICAL');

  const EventSeverity(this.code);
  final String code;

  static EventSeverity fromCode(String raw) {
    final upper = raw.trim().toUpperCase();
    for (final s in values) {
      if (s.code == upper) return s;
    }
    return EventSeverity.medium;
  }
}

class MarketEventModel {
  const MarketEventModel({
    this.id,
    required this.title,
    required this.category,
    required this.source,
    required this.publicationTimestampUtc,
    required this.eventTimestampUtc,
    required this.importedAtUtc,
    required this.affectedInstruments,
    required this.severity,
    required this.description,
    required this.verificationStatus,
    required this.impactHypothesis,
  });

  final int? id;
  final String title;
  final EventCategory category;
  final String source;
  final DateTime publicationTimestampUtc;
  final DateTime eventTimestampUtc;
  final DateTime importedAtUtc;
  final List<String> affectedInstruments;
  final EventSeverity severity;
  final String description;
  final String verificationStatus;
  final String impactHypothesis;

  Duration ageFrom(DateTime referenceUtc) =>
      referenceUtc.difference(eventTimestampUtc);
}
