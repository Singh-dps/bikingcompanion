import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

import '../../features/cluster/screens/cluster_screen.dart';
import '../../features/ride_history/screens/ride_list_screen.dart';
import '../../features/ride_history/screens/ride_detail_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'cluster',
        builder: (context, state) => const ClusterScreen(),
      ),
      GoRoute(
        path: '/history',
        name: 'history',
        builder: (context, state) => const RideListScreen(),
      ),
      GoRoute(
        path: '/ride_detail/:id',
        name: 'ride_detail',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return RideDetailScreen(rideId: id);
        },
      ),
    ],
  );
}

