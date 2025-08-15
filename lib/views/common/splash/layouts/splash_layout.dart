import 'package:cached_network_image/cached_network_image.dart';
import 'package:connectivity_wrapper/connectivity_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ready_ecommerce/config/app_constants.dart';
import 'package:ready_ecommerce/controllers/common/master_controller.dart';
import 'package:ready_ecommerce/gen/assets.gen.dart';
import 'package:ready_ecommerce/routes.dart';
import 'package:ready_ecommerce/services/common/hive_service_provider.dart';
import 'package:ready_ecommerce/utils/api_client.dart';
import 'package:ready_ecommerce/utils/context_less_navigation.dart';
import 'package:ready_ecommerce/views/common/onboarding/onboarding_view.dart';
import 'dart:async';

class SplashLayout extends ConsumerStatefulWidget {
  const SplashLayout({super.key});

  @override
  ConsumerState<SplashLayout> createState() => _SplashLayoutState();
}

class _SplashLayoutState extends ConsumerState<SplashLayout> {
  StreamSubscription<ConnectivityStatus>? _connectivitySubscription;
  bool _isDisposed = false;

  @override
  void initState() {
    super.initState();
    _initializeConnectivityListener();
  }

  void _initializeConnectivityListener() {
    _connectivitySubscription = ConnectivityWrapper.instance.onStatusChange.listen(
      (event) {
        if (event == ConnectivityStatus.CONNECTED && !_isDisposed) {
          _handleConnectivityConnected();
        }
      },
    );
  }

  Future<void> _handleConnectivityConnected() async {
    if (_isDisposed) return;

    try {
      // Get master data
      final response = await ref
            .read(masterControllerProvider.notifier)
          .getMasterData();

      if (_isDisposed) return;

      // Check if response is null (network error)
      if (response == null) {
        debugPrint('Master data is null - continuing with default values');
        // Continue with default values
      } else if (response.data.themeColors.primaryColor != null) {
        // Save to Hive for persistence
        await ref.read(hiveServiceProvider).setPrimaryColor(
            color: response.data.themeColors.primaryColor);
      }

      if (_isDisposed) return;

      if (response != null && response.data.appLogo != null) {
        await ref
                          .read(hiveServiceProvider)
            .setAppLogo(logo: response.data.appLogo);
      }

      if (_isDisposed) return;

      if (response != null && response.data.appName != null) {
        await ref
                          .read(hiveServiceProvider)
            .setAppName(name: response.data.appName);
      }

      if (_isDisposed) return;

      if (response != null && response.data.splashLogo != null) {
        await ref
                          .read(hiveServiceProvider)
            .setSplashLogo(splashLogo: response.data.splashLogo);
      }

      if (_isDisposed) return;

      // Load token and user data
      final data = await ref.read(hiveServiceProvider).loadTokenAndUser();

      if (_isDisposed) return;

      // Wait for 3 seconds
      await Future.delayed(const Duration(seconds: 3));

      if (_isDisposed) return;

      // Navigate based on user data
      if (data != null && data.isNotEmpty && data[0] == true && (data[1] == null || data[2] == null)) {
        if (!_isDisposed) {
              context.nav.pushNamedAndRemoveUntil(
                Routes.getCoreRouteName(AppConstants.appServiceName),
                (route) => false,
              );
        }
      } else if (data != null && data.isNotEmpty && (data[1] != null) && (data[2] != null)) {
        if (!_isDisposed) {
          ref.read(apiClientProvider).updateToken(token: data[1]);
              context.nav.pushNamedAndRemoveUntil(
                Routes.getCoreRouteName(AppConstants.appServiceName),
                (route) => false,
              );
        }
            } else {
        if (!_isDisposed) {
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: ((context, animation, secondaryAnimation) =>
                  const OnboardingView()),
              transitionDuration: const Duration(milliseconds: 600),
              barrierColor: Colors.black.withOpacity(0.5),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                var offsetAnimation = animation.drive(Tween(
                    begin: const Offset(0.0, 1.0), end: Offset.zero));
                return SlideTransition(
                  position: offsetAnimation,
                  child: child,
                );
              },
            ),
          );
        }
      }
    } catch (e) {
      if (!_isDisposed) {
        debugPrint('Error in splash initialization: $e');
        // Handle error gracefully
        await Future.delayed(const Duration(seconds: 2));
        if (!_isDisposed) {
              Navigator.pushReplacement(
                context,
                PageRouteBuilder(
                  pageBuilder: ((context, animation, secondaryAnimation) =>
                      const OnboardingView()),
                  transitionDuration: const Duration(milliseconds: 600),
                  barrierColor: Colors.black.withOpacity(0.5),
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) {
                var offsetAnimation = animation.drive(Tween(
                    begin: const Offset(0.0, 1.0), end: Offset.zero));
                    return SlideTransition(
                      position: offsetAnimation,
                      child: child,
                    );
                  },
                ),
              );
            }
      }
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _connectivitySubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                flex: 1,
                child: Stack(
                  alignment: Alignment.centerRight,
                  children: [
                    Container(
                      height: 100.r,
                      width: 100.r,
                    color: Colors.white,
                    )
                        .animate(delay: 3.seconds)
                        .moveX(duration: 500.ms, begin: 0.0, end: -200.0)
                  ],
                ),
              ),
              Gap(12.w),
              Stack(
                alignment: Alignment.centerLeft,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ValueListenableBuilder(
                          valueListenable: Hive.box(AppConstants.appSettingsBox)
                              .listenable(),
                          builder: (context, settingsBox, _) {
                            final String? splashLogo = settingsBox.get(
                              AppConstants.splashLogo,
                            );
                            if (splashLogo != null) {
                              return CachedNetworkImage(
                                imageUrl: splashLogo,
                                height: 100.h,
                                width: 200.w,
                              );
                            }
                            return Assets.png.splashLogo
                                .image(height: 100.h, width: 200.w);
                          })
                    ],
                  ),
                  Container(
                  color: Colors.white,
                    height: 100.r,
                    width: 280.r,
                  )
                      .animate(delay: 2.seconds)
                      .moveX(duration: 500.ms, begin: 0.0, end: 280.0)
                      .callback(callback: (value) {})
                ],
              ),
            ],
        ),
      ),
    );
  }
}


