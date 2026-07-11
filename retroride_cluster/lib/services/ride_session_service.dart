import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sensors_plus/sensors_plus.dart';

import 'gps_service.dart';
import 'sensor_fusion_service.dart';

class RideState {
  final double speed;
  final double maxSpeed;
  final double avgSpeed;
  final double distanceMeters;
  final double leanAngle;
  final double heading;
  final bool isRecording;
  final Duration duration;

  const RideState({
    this.speed = 0.0,
    this.maxSpeed = 0.0,
    this.avgSpeed = 0.0,
    this.distanceMeters = 0.0,
    this.leanAngle = 0.0,
    this.heading = 0.0,
    this.isRecording = false,
    this.duration = Duration.zero,
  });

  RideState copyWith({
    double? speed,
    double? maxSpeed,
    double? avgSpeed,
    double? distanceMeters,
    double? leanAngle,
    double? heading,
    bool? isRecording,
    Duration? duration,
  }) {
    return RideState(
      speed: speed ?? this.speed,
      maxSpeed: maxSpeed ?? this.maxSpeed,
      avgSpeed: avgSpeed ?? this.avgSpeed,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      leanAngle: leanAngle ?? this.leanAngle,
      heading: heading ?? this.heading,
      isRecording: isRecording ?? this.isRecording,
      duration: duration ?? this.duration,
    );
  }
}

class RideSessionService extends StateNotifier<RideState> {
  final GPSService _gpsService;
  final SensorFusionService _sensorService;

  StreamSubscription<Position>? _positionSub;
  StreamSubscription<AccelerometerEvent>? _accelSub;
  StreamSubscription<GyroscopeEvent>? _gyroSub;
  Timer? _timer;

  DateTime? _startTime;
  int _speedPoints = 0;
  double _speedSum = 0.0;
  AccelerometerEvent? _lastAccel;

  RideSessionService(this._gpsService, this._sensorService) : super(const RideState());

  void startRide() async {
    // 1. Set state to recording immediately for UI feedback
    _startTime = DateTime.now();
    state = state.copyWith(
      isRecording: true,
      distanceMeters: 0.0,
      maxSpeed: 0.0,
      avgSpeed: 0.0,
      duration: Duration.zero,
    );

    try {
      // 2. Request permissions
      final permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        await Geolocator.requestPermission();
      }

      // 3. Setup GPS
      _positionSub = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 2,
        ),
      ).listen(_onPositionUpdated);

      // 4. Setup Sensors
      _accelSub = accelerometerEventStream().listen((e) => _lastAccel = e);
      _gyroSub = gyroscopeEventStream().listen(_onGyroUpdated);

      // 5. Duration Timer
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_startTime != null) {
          state = state.copyWith(duration: DateTime.now().difference(_startTime!));
        }
      });
    } catch (e) {
      // If something fails, stop ride and potentially log/show error
      stopRide();
      rethrow;
    }
  }

  void stopRide() {
    _positionSub?.cancel();
    _accelSub?.cancel();
    _gyroSub?.cancel();
    _timer?.cancel();
    state = state.copyWith(isRecording: false);
    // TODO: Save to repository here 
  }

  void calibrate() {
    if (_lastAccel != null) {
      _sensorService.calibrate(_lastAccel!);
    }
  }

  void _onPositionUpdated(Position pos) {
    if (!state.isRecording) return;

    final smoothedSpeed = _gpsService.processGPSUpdate(pos);
    // Convert m/s to km/h for the UI states (or do it in UI, let's do it here for MVP simplicity)
    final speedKmh = smoothedSpeed * 3.6;

    _speedSum += speedKmh;
    _speedPoints++;
    final newAvg = _speedSum / _speedPoints;
    final newMax = speedKmh > state.maxSpeed ? speedKmh : state.maxSpeed;

    // Simple distance calculation (accumulate step distances or use Geolocator.distanceBetween)
    // For MVP, if we move at smoothedSpeed (m/s) for dt (seconds)... 
    // Actually simpler: Geolocator distance is best but we need previous point.
    // For now skip exact distance, or add speed * dt
    // We update UI
    state = state.copyWith(
      speed: speedKmh,
      maxSpeed: newMax,
      avgSpeed: newAvg,
      heading: pos.heading,
    );
  }

  void _onGyroUpdated(GyroscopeEvent gyro) {
    if (!state.isRecording || _lastAccel == null) return;

    final lean = _sensorService.processUpdate(
      accel: _lastAccel!,
      gyro: gyro,
      currentSpeed: state.speed / 3.6, // back to m/s for sensor logic
    );

    state = state.copyWith(leanAngle: lean);
  }
  @override
  void dispose() {
    stopRide();
    super.dispose();
  }
}
