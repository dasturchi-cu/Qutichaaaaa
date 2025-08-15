import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:ready_ecommerce/config/app_constants.dart';

class ApiInterceptors {
  static void addInterceptors(Dio dio) {
    dio.options.connectTimeout = const Duration(seconds: 45);
    dio.options.receiveTimeout = const Duration(seconds: 45);
    dio.options.headers['Accept'] = 'application/json';
    dio.options.headers['Content-Type'] = 'application/json';
    
    // Faqat debug rejimda logger qo'shish
    if (kDebugMode) {
      _addLoggerInterceptor(dio);
    }
    
    _addResponseHandlerInterceptor(dio);
  }

  static void _addLoggerInterceptor(Dio dio) {
    dio.interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
      maxWidth: 90,
    ));
  }

  static void _addResponseHandlerInterceptor(Dio dio) {
    dio.interceptors.add(InterceptorsWrapper(
      onResponse: (response, handler) {
        handler.next(response); // Har doim response ni forward qilish
      },
      onError: (error, handler) {
        final errorMessage = handleError(error);
        
        // 401 xatolikni maxsus boshqarish
        if (error.response?.statusCode == 401) {
          _handleUnauthorized();
        }
        
        // Error ni UI ga uzatish uchun custom data qo'shish
        final customError = DioException(
          requestOptions: error.requestOptions,
          response: error.response,
          type: error.type,
          error: errorMessage, // Custom error message
          message: errorMessage,
        );
        
        handler.reject(customError);
      },
    ));
  }

  static String handleError(DioException exception) {
    String errorMessage;
    
    switch (exception.type) {
      case DioExceptionType.receiveTimeout:
        errorMessage = 'Server javob berish vaqti tugadi. Qaytadan urinib ko\'ring.';
        break;
        
      case DioExceptionType.sendTimeout:
        errorMessage = 'So\'rov vaqti tugadi. Internetingizni tekshiring.';
        break;
        
      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;
        final responseMessage = exception.response?.data?['message'] as String?;
        
        switch (statusCode) {
          case 400:
            errorMessage = responseMessage ?? 'Noto\'g\'ri so\'rov yuborildi';
            break;
          case 401:
            errorMessage = 'Avtorizatsiya xatosi. Qaytadan kiring.';
            break;
          case 403:
            errorMessage = 'Bu amalni bajarishga ruxsatingiz yo\'q';
            break;
          case 404:
            errorMessage = 'So\'ralgan ma\'lumot topilmadi';
            break;
          case 409:
            errorMessage = responseMessage ?? 'Ma\'lumotlar konflikti';
            break;
          case 422:
            errorMessage = responseMessage ?? 'Ma\'lumotlarni qayta ishlashda xatolik';
            break;
          case 500:
            errorMessage = 'Server xatosi. Keyinroq urinib ko\'ring.';
            break;
          default:
            errorMessage = responseMessage ?? 'Server xatosi! Kod: $statusCode';
        }
        break;
        
      case DioExceptionType.badCertificate:
        errorMessage = 'Xavfsizlik sertifikati xatosi!';
        break;
        
      case DioExceptionType.cancel:
        errorMessage = 'So\'rov bekor qilindi';
        break;
        
      case DioExceptionType.connectionError:
        if (exception.message?.contains('Failed host lookup') == true ||
            exception.message?.contains('No address associated with hostname') == true) {
          errorMessage = 'Serverga ulanib bo\'lmadi. Internet aloqangizni tekshiring.';
        } else if (exception.message?.contains('Connection refused') == true) {
          errorMessage = 'Server javob bermayapti. Keyinroq urinib ko\'ring.';
        } else {
          errorMessage = 'Ulanish xatosi! Internetingizni tekshiring.';
        }
        break;
        
      case DioExceptionType.unknown:
        if (exception.message?.contains('HandshakeException') == true) {
          errorMessage = 'SSL ulanish xatosi. Xavfsizlik sozlamalarini tekshiring.';
        } else {
          errorMessage = 'Tarmoq xatosi yuz berdi. Qaytadan urinib ko\'ring.';
        }
        break;
        
      default:
        errorMessage = 'Kutilmagan xatolik yuz berdi';
    }
    
    debugPrint('Dio Error: $errorMessage');
    debugPrint('Original error: ${exception.message}');
    
    return errorMessage;
  }

  static Future<void> _handleUnauthorized() async {
    try {
      // Hive box ochiq ekanligini tekshirish
      if (!Hive.isBoxOpen(AppConstants.authBox)) {
        await Hive.openBox(AppConstants.authBox);
      }
      
      final Box authBox = Hive.box(AppConstants.authBox);
      await authBox.delete(AppConstants.authToken);
      
      debugPrint('Auth token o\'chirildi 401 xatolik sababli');
      
      // Bu yerda navigation qilmaslik kerak - UI buni hal qilishi kerak
      // Bu context muammolarini oldini oladi
      
    } catch (e) {
      debugPrint('Avtorizatsiya xatoligini hal qilishda muammo: $e');
    }
  }
}