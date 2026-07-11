import '../../domain/entities/ride.dart';
import '../../domain/repositories/ride_repository.dart';

class RideRepositoryImpl implements RideRepository {
  final List<Ride> _inMemoryStore = [];

  @override
  Future<List<Ride>> getAllRides() async {
    return _inMemoryStore.toList();
  }

  @override
  Future<Ride?> getRide(String id) async {
    try {
      return _inMemoryStore.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveRide(Ride ride) async {
    final index = _inMemoryStore.indexWhere((r) => r.id == ride.id);
    if (index >= 0) {
      _inMemoryStore[index] = ride;
    } else {
      _inMemoryStore.add(ride);
    }
  }

  @override
  Future<void> deleteRide(String id) async {
    _inMemoryStore.removeWhere((r) => r.id == id);
  }
}
