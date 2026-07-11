class Ride {
  final String id;
  final DateTime startedAt;
  final DateTime? endedAt;
  final int durationSecs;
  final double distanceM;
  final double avgSpeedMps;
  final double maxSpeedMps;
  final double maxLeanLeft;
  final double maxLeanRight;
  final String gpsConfidence;

  const Ride({
    required this.id,
    required this.startedAt,
    this.endedAt,
    this.durationSecs = 0,
    this.distanceM = 0,
    this.avgSpeedMps = 0,
    this.maxSpeedMps = 0,
    this.maxLeanLeft = 0,
    this.maxLeanRight = 0,
    this.gpsConfidence = 'good',
  });

  Ride copyWith({
    String? id,
    DateTime? startedAt,
    DateTime? endedAt,
    int? durationSecs,
    double? distanceM,
    double? avgSpeedMps,
    double? maxSpeedMps,
    double? maxLeanLeft,
    double? maxLeanRight,
    String? gpsConfidence,
  }) {
    return Ride(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      durationSecs: durationSecs ?? this.durationSecs,
      distanceM: distanceM ?? this.distanceM,
      avgSpeedMps: avgSpeedMps ?? this.avgSpeedMps,
      maxSpeedMps: maxSpeedMps ?? this.maxSpeedMps,
      maxLeanLeft: maxLeanLeft ?? this.maxLeanLeft,
      maxLeanRight: maxLeanRight ?? this.maxLeanRight,
      gpsConfidence: gpsConfidence ?? this.gpsConfidence,
    );
  }
}
