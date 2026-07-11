import 'dart:math';
import 'package:sensors_plus/sensors_plus.dart';

class SensorFusionService {
  static const double _alpha = 0.96;
  static const double _minSpeedForLean = 0.5; // m/s (Lowered to allow testing/low speed lean)
  static const double _maxLeanAngle = 65.0; // degrees

  double _refRoll = 0.0;
  double _fusedRoll = 0.0;
  DateTime _lastUpdate = DateTime.now();

  double processUpdate({
    required AccelerometerEvent accel,
    required GyroscopeEvent gyro,
    required double currentSpeed,
  }) {
    final now = DateTime.now();
    final dt = now.difference(_lastUpdate).inMicroseconds / 1e6;
    _lastUpdate = now;

    if (dt <= 0 || dt > 1.0) return _fusedRoll;

    // 1. Accelerometer-based roll (Assuming Portrait mount)
    // In Portrait, Lean is rotation around Z-axis. 
    // Gravity moves between X and Y axes.
    final accelRoll = atan2(accel.x, -accel.y) * (180 / pi) - _refRoll;

    // 2. Gyroscope integration (Z-axis is longitudinal in Portrait)
    final gyroRollDelta = -gyro.z * (180 / pi) * dt;

    // 3. Complementary filter
    _fusedRoll = _alpha * (_fusedRoll + gyroRollDelta) + (1 - _alpha) * accelRoll;

    // 4. Clamp to credible range
    _fusedRoll = _fusedRoll.clamp(-_maxLeanAngle, _maxLeanAngle);

    // 5. Noise gate: fade out at low speed (Disabled for stationary testing)
    // if (currentSpeed < _minSpeedForLean) {
    //   // Fade out
    //   final factor = max(0.0, currentSpeed / _minSpeedForLean);
    //   _fusedRoll = _fusedRoll * factor;
    // }

    return _fusedRoll;
  }

  void calibrate(AccelerometerEvent accel) {
    _refRoll = atan2(accel.x, -accel.y) * (180 / pi);
    _fusedRoll = 0.0;
  }
}
