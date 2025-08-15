import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:ready_ecommerce/config/app_color.dart';
import 'package:ready_ecommerce/config/theme.dart';
import 'package:ready_ecommerce/controllers/misc/misc_controller.dart';
import 'package:ready_ecommerce/models/eCommerce/dashboard/dashboard.dart';

class BannerWidget extends ConsumerStatefulWidget {
  final Dashboard dashboardData;
  const BannerWidget({super.key, required this.dashboardData});

  @override
  ConsumerState<BannerWidget> createState() => _BannerWidgetState();
}

class _BannerWidgetState extends ConsumerState<BannerWidget> {
  @override
  Widget build(BuildContext context) {
    return widget.dashboardData.banners.isEmpty
        ? _buildDefaultBanner()
        : Stack(
            children: [
              CarouselSlider.builder(
                itemCount: widget.dashboardData.banners.length,
                itemBuilder: (context, index, realIndex) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        boxShadow: [
                          BoxShadow(
                            color: ModernAppColors.primaryBlue.withOpacity(0.1),
                            offset: const Offset(0, 8),
                            blurRadius: 24,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(16.r),
                      child: CachedNetworkImage(
                        width: double.infinity,
                          height: 180.h,
                          fit: BoxFit.cover,
                        imageUrl: widget.dashboardData.banners[index].thumbnail,
                          placeholder: (context, url) => Container(
                            decoration: BoxDecoration(
                              gradient: ModernAppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.image,
                                color: Colors.white,
                                size: 32.sp,
                              ),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            decoration: BoxDecoration(
                              gradient: ModernAppColors.primaryGradient,  
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.error,
                                color: Colors.white,
                                size: 32.sp,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
                options: CarouselOptions(
                  height: 180.h,
                  autoPlay: true,
                  autoPlayInterval: const Duration(seconds: 4),
                  viewportFraction: 1,
                  onPageChanged: (index, reason) {
                    ref.read(currentPageController.notifier).state = index;
                  },
                ),
              ),
              // Page indicators
              Positioned(
                bottom: 20.h,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    widget.dashboardData.banners.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: EdgeInsets.symmetric(horizontal: 4.w),
                      decoration: BoxDecoration(
                        color: ref.watch(currentPageController) == index
                            ? ModernAppColors.primaryBlue
                            : Colors.white.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(20.r),
                        boxShadow: ref.watch(currentPageController) == index
                            ? [
                                BoxShadow(
                                  color: ModernAppColors.primaryBlue.withOpacity(0.3),
                                  offset: const Offset(0, 4),
                                  blurRadius: 12,
                                  spreadRadius: 0,
                                ),
                              ]
                            : null,
                      ),
                      height: 8.h,
                      width: ref.watch(currentPageController) == index ? 24.w : 8.w,
                    ),
                  ),
                ),
              ),
            ],
          );
  }

  Widget _buildDefaultBanner() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      height: 180.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        gradient: ModernAppColors.primaryGradient,
        boxShadow: [
          BoxShadow(
            color: ModernAppColors.primaryBlue.withOpacity(0.2),
            offset: const Offset(0, 8),
            blurRadius: 24,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20.w,
            top: -20.h,
            child: Container(
              width: 120.w,
              height: 120.h,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: 20.w,
            top: 20.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    'Yangi',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Gap(12.h),
                Text(
                  'Uzum Market kabi\nZamonaviy Dizayn',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                Gap(8.h),
                Text(
                  'Havorang ranglar bilan\nyangilangan',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
          );
  }
}
