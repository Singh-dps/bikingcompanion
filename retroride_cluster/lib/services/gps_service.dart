import 'dart:collection';
import 'package:geolocator/geolocator.dart';

class GPSService {
  static const double _accuracyThreshold = 20.0;
  static const double _maxAcceleration = 15.0; // m/s^2 
  static const double _stationaryThreshold = 0.5; // m/s
  static const int _movingAverageWindow = 5;

  final Queue<double> _speedBuffer = Queue<double>();
  double _lastGoodSpeed = 0.0;
  DateTime _lastGoodTime = DateTime.now();

  double processGPSUpdate(Position pos) {
    // 1. Reject poor accuracy
    if (pos.accuracy > _accuracyThreshold) {
      return _lastGoodSpeed;
    }

    // 2. We skip kalman_dr for MVP, just use raw speed for basic filtering
    double currentSpeed = pos.speed;

    // 3. Outlier rejection: impossible speed jump
    final speedDelta = (currentSpeed - _lastGoodSpeed).abs();
    final timeDelta = DateTime.now().difference(_lastGoodTime).inMilliseconds / 1000;
    if (timeDelta > 0 && speedDelta / timeDelta > _maxAcceleration) {
      return _lastGoodSpeed; // Reject spike
    }

    // 4. Stationary detection
    if (currentSpeed < _stationaryThreshold) {
      currentSpeed = 0.0;
    }

    // 5. Moving average smoothing
    _speedBuffer.addLast(currentSpeed);
    if (_speedBuffer.length > _movingAverageWindow) {
      _speedBuffer.removeFirst();
    }
    final smoothed = _speedBuffer.reduce((a, b) => a + b) / _speedBuffer.length;

    _lastGoodSpeed = smoothed;
    _lastGoodTime = DateTime.now();
    return smoothed;
  }
}
