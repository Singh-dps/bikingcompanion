class TelemetryPoint {
  final DateTime ts;
  final double lat;
  final double lng;
  final double speedMps;
  final double headingDeg;
  final double leanAngleDeg;
  final double gpsAccuracyM;

  const TelemetryPoint({
    required this.ts,
    required this.lat,
    required this.lng,
    required this.speedMps,
    required this.headingDeg,
    this.leanAngleDeg = 0.0,
    required this.gpsAccuracyM,
  });
}
