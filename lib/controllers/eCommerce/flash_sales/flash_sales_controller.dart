import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ready_ecommerce/models/eCommerce/flash_sales_list_model/running_flash_sale.dart';
import 'package:ready_ecommerce/models/eCommerce/product/product.dart';
import 'package:ready_ecommerce/services/eCommerce/flash_sales/flash_sales_service.dart';

final flashSalesListControllerProvider =
    StateNotifierProvider<FlashSalesListController, bool>((ref) {
  return FlashSalesListController(ref);
});

class FlashSalesListController extends StateNotifier<bool> {
  final Ref ref;
  FlashSalesListController(this.ref) : super(false) {
    getFlashSalesList();
  }
  RunningFlashSale? runningFlashSale;
  Future<void> getFlashSalesList() async {
    try {
      state = true;
      final response =
          await ref.read(flashSalesServiceProvider).getFlashSalesList();
      
      debugPrint("FlashSales response: ${response.data}");
      
      final data = response.data['data'];
      if (data != null && data["running_flash_sale"] != null) {
        runningFlashSale = RunningFlashSale.fromMap(data["running_flash_sale"]);
        debugPrint("FlashSales loaded successfully");
      } else {
        debugPrint("FlashSales: No running flash sale found");
        runningFlashSale = null;
      }

      state = false;
    } catch (e, stk) {
      // Handle different types of errors gracefully
      if (e is DioException) {
        if (e.type == DioExceptionType.receiveTimeout) {
          debugPrint('FlashSales: Request timeout, server is slow');
        } else if (e.type == DioExceptionType.connectionError) {
          debugPrint('FlashSales: Connection error - server unreachable');
        } else if (e.response?.statusCode == 401) {
          debugPrint('FlashSales: Unauthorized access, redirecting to login');
        } else {
          debugPrint('FlashSales: Dio error: ${e.message}');
        }
      } else {
        debugPrint('FlashSales: General error: $e');
      }
      
      // Set runningFlashSale to null on error
      runningFlashSale = null;
      state = false;
    }
  }
}

final flashSaleDetailsControllerProvider =
    StateNotifierProvider<FlashSalesDetailsController, bool>((ref) {
  return FlashSalesDetailsController(ref);
});

class FlashSalesDetailsController extends StateNotifier<bool> {
  final Ref ref;
  FlashSalesDetailsController(this.ref) : super(false);
  List<Product> _products = [];
  List<Product> get products => _products;

  Future<void> getFlashSalesDetails({required int id}) async {
    try {
      state = true;
      final response =
          await ref.read(flashSalesServiceProvider).getFlashSalesDetail(id: id);
      final List<dynamic> data = response.data['data']["products"];
      _products = data.map((product) => Product.fromMap(product)).toList();
      state = false;
    } catch (e, stk) {
      // Handle different types of errors gracefully
      if (e is DioException) {
        if (e.type == DioExceptionType.receiveTimeout) {
          debugPrint('FlashSalesDetails: Request timeout, server is slow');
        } else if (e.response?.statusCode == 401) {
          debugPrint('FlashSalesDetails: Unauthorized access, redirecting to login');
        } else {
          debugPrint('FlashSalesDetails: Dio error: ${e.message}');
        }
      } else {
        debugPrint('FlashSalesDetails: General error: $e');
      }
      
      // Set products to empty list on error
      _products = [];
      state = false;
    }
  }
}
