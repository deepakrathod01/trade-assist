import '../../models/events/event_models.dart';

class EventRiskAssessment {
  const EventRiskAssessment({
    required this.relevantEvents,
    required this.hasHighOrCriticalEvent,
    required this.summaryNote,
  });

  final List<MarketEventModel> relevantEvents;
  final bool hasHighOrCriticalEvent;
  final String summaryNote;
}

/// Evaluates imported/manual event records for a given instrument and timestamp.
/// Never claims to monitor live breaking news offline.
class EventIntelligenceEngine {
  const EventIntelligenceEngine._();

  static EventRiskAssessment assess({
    required List<MarketEventModel> allEvents,
    required String symbol,
    required DateTime referenceUtc,
    Duration lookaroundWindow = const Duration(days: 3),
  }) {
    final upper = symbol.trim().toUpperCase();
    final relevant = allEvents.where((e) {
      final matchesSymbol = e.affectedInstruments.isEmpty ||
          e.affectedInstruments.contains(upper) ||
          e.affectedInstruments.contains('ALL');
      if (!matchesSymbol) return false;
      final diff = e.eventTimestampUtc.difference(referenceUtc).abs();
      return diff <= lookaroundWindow;
    }).toList();

    final hasCritical = relevant.any(
      (e) =>
          e.severity == EventSeverity.high ||
          e.severity == EventSeverity.critical,
    );

    final note = relevant.isEmpty
        ? 'No imported events within ±${lookaroundWindow.inDays}d for $upper.'
        : '${relevant.length} imported event(s) within ±${lookaroundWindow.inDays}d for $upper.';

    return EventRiskAssessment(
      relevantEvents: relevant,
      hasHighOrCriticalEvent: hasCritical,
      summaryNote: note,
    );
  }
}
