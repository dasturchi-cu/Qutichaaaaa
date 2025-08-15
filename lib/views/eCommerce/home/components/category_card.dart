// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:ready_ecommerce/config/app_color.dart';
import 'package:ready_ecommerce/config/app_text_style.dart';
import 'package:ready_ecommerce/config/theme.dart';
import 'package:ready_ecommerce/models/eCommerce/category/category.dart';

class CategoryCard extends StatefulWidget {
  const CategoryCard({
    super.key,
    required this.category,
    this.onTap,
  });

  final Category category;
  final void Function()? onTap;
  
  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _shadowAnimation;
  late Animation<double> _borderAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _shadowAnimation = Tween<double>(
      begin: 1.0,
      end: 1.3,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _borderAnimation = Tween<double>(
      begin: 1.0,
      end: 1.5,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 300),
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Container(
            width: 70.w,
            margin: EdgeInsets.only(right: 8.w),
            decoration: BoxDecoration(
              color: ModernAppColors.surfaceCard,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: ModernAppColors.borderLight,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: ModernAppColors.neutral300.withOpacity(0.1),
                  offset: const Offset(0, 2),
                  blurRadius: 8,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 50.h,
                  width: 50.w,
                  margin: EdgeInsets.only(bottom: 6.h),
                  decoration: BoxDecoration(
                    color: ModernAppColors.promoBlue,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: CachedNetworkImage(
                      imageUrl: widget.category.thumbnail,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: ModernAppColors.neutral200,
                        child: Icon(
                          Icons.category_outlined,
                          color: ModernAppColors.neutral400,
                          size: 20.sp,
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: ModernAppColors.neutral200,
                        child: Icon(
                          Icons.category_outlined,
                          color: ModernAppColors.neutral400,
                          size: 20.sp,
                        ),
                      ),
                    ),
                  ),
                ),
                Text(
                  widget.category.name,
                  style: AppTextStyle(context).bodySmall.copyWith(
                    fontWeight: FontWeight.w600,
                    color: ModernAppColors.darkBlue,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCategoryImage({required BuildContext context}) {
    return Container(
      width: 50.w, // Reduced from 65.w
      height: 50.h, // Reduced from 65.h
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r), // Reduced from 16.r
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            ModernAppColors.lightBlue.withOpacity(0.1),
            ModernAppColors.softBlue.withOpacity(0.05),
          ],
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r), // Reduced from 16.r
        child: CachedNetworkImage(
          imageUrl: widget.category.thumbnail,
          fit: BoxFit.contain,
          placeholder: (context, url) => Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r), // Reduced from 16.r
              color: ModernAppColors.lightBlue.withOpacity(0.1),
            ),
            child: Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  ModernAppColors.primaryBlue,
                ),
              ),
            ),
          ),
          errorWidget: (context, url, error) => Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r), // Reduced from 16.r
              color: ModernAppColors.lightBlue.withOpacity(0.1),
                ),
            child: Icon(
              Icons.category_outlined,
              color: ModernAppColors.primaryBlue,
              size: 20.sp, // Reduced from 24.sp
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryName({required BuildContext context}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w), // Reduced from 6.w
      child: Text(
        widget.category.name,
        style: AppTextStyle(context).labelSmall.copyWith( // Changed to labelSmall
          fontWeight: FontWeight.w600,
          color: ModernAppColors.darkBlue,
          height: 1.2,
        ),
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
