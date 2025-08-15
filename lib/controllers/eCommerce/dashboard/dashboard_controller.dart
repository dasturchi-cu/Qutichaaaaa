import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ready_ecommerce/models/eCommerce/dashboard/dashboard.dart';
import 'package:ready_ecommerce/services/eCommerce/dashboard_service/dashboard_service.dart';
import 'package:ready_ecommerce/utils/request_handler.dart';

final dashboardControllerProvider =
    StateNotifierProvider<DashboardController, AsyncValue<Dashboard>>((ref) {
  final controller = DashboardController(ref);
  // Don't call getDashboardData immediately to avoid errors on app start
  // It will be called when needed by the UI
  return controller;
});

class DashboardController extends StateNotifier<AsyncValue<Dashboard>> {
  final Ref ref;
  DashboardController(this.ref) : super(const AsyncLoading());

  Future<void> getDashboardData() async {
    try {
      final response =
          await ref.read(dashboardServiceProvider).getDashboardData();
      final data = response.data['data'];
      state = AsyncData(Dashboard.fromMap(data));
    } catch (error, stackTrace) {
      // Handle different types of errors gracefully
      if (error is DioException) {
        if (error.type == DioExceptionType.connectionError) {
          debugPrint('Dashboard: Connection error - server unreachable');
          // Set loading state for connection error - UI will handle it
          state = const AsyncLoading();
        } else if (error.response?.statusCode == 401) {
          debugPrint('Dashboard: Unauthorized access, redirecting to login');
          // Don't set error state for 401, let interceptor handle it
          state = const AsyncLoading();
        } else {
          debugPrint('Dashboard: Dio error: ${error.message}');
          state = AsyncError( error, stackTrace);
        }
      } else {
        debugPrint('Dashboard: General error: $error');
        state = AsyncError(error, stackTrace);
      }
      // Don't rethrow the error
    }
  }
}
