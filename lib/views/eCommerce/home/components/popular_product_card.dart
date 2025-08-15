import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:ready_ecommerce/components/ecommerce/add_to_cart_bottom_sheet.dart';
import 'package:ready_ecommerce/components/ecommerce/increment_button.dart';
import 'package:ready_ecommerce/config/app_color.dart';
import 'package:ready_ecommerce/config/app_text_style.dart';
import 'package:ready_ecommerce/config/theme.dart';
import 'package:ready_ecommerce/controllers/misc/misc_controller.dart';
import 'package:ready_ecommerce/models/eCommerce/product/product.dart';
import 'package:ready_ecommerce/utils/global_function.dart';

class PopularProductCard extends ConsumerStatefulWidget {
  final Product product;
  final void Function()? onTap;
  
  const PopularProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  ConsumerState<PopularProductCard> createState() => _PopularProductCardState();
}

class _PopularProductCardState extends ConsumerState<PopularProductCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _shadowAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.98,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _shadowAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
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
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Padding(
            padding: EdgeInsets.only(right: 8.w), // Reduced from 12.w
      child: Material(
              borderRadius: BorderRadius.circular(16.0.r),
        child: InkWell(
                borderRadius: BorderRadius.circular(16.0.r),
                onTap: widget.onTap,
                onTapDown: (_) => _animationController.forward(),
                onTapUp: (_) => _animationController.reverse(),
                onTapCancel: () => _animationController.reverse(),
          child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 2.w), // Reduced from 4.w
                  padding: EdgeInsets.all(8.w), // Reduced from 12.w
                  width: 180.w, // Reduced from 200.w to prevent overflow
            decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.0.r),
                    color: ModernAppColors.surfaceCard,
                    boxShadow: [
                      BoxShadow(
                        color: ModernAppColors.primaryBlue.withOpacity(0.08 * _shadowAnimation.value),
                        offset: Offset(0, 8 * _shadowAnimation.value),
                        blurRadius: 24 * _shadowAnimation.value,
                        spreadRadius: 0,
                      ),
                      BoxShadow(
                        color: ModernAppColors.primaryBlue.withOpacity(0.04 * _shadowAnimation.value),
                        offset: Offset(0, 4 * _shadowAnimation.value),
                        blurRadius: 12 * _shadowAnimation.value,
                        spreadRadius: 0,
                      ),
                    ],
                    border: Border.all(
                      color: ModernAppColors.primaryBlue.withOpacity(0.1),
                      width: 1,
                    ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                      _buildProductImage(context: context),
                      Gap(6.h),
                      Expanded(
                        child: _buildProductInformation(context: context),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProductImage({required BuildContext context}) {
    return Stack(
                    children: [
        Container(
          height: 90.h, // Reduced from 100.h to prevent overflow
                        width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                ModernAppColors.lightBlue.withOpacity(0.05),
                ModernAppColors.lightBlue.withOpacity(0.02),
              ],
            ),
          ),
                        child: ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
                          child: CachedNetworkImage(
              imageUrl: widget.product.thumbnail,
                            fit: BoxFit.contain,
              placeholder: (context, url) => Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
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
                  borderRadius: BorderRadius.circular(12.r),
                  color: ModernAppColors.lightBlue.withOpacity(0.1),
                            ),
                child: Icon(
                  Icons.image_not_supported_outlined,
                  color: ModernAppColors.neutral500,
                  size: 20.sp, // Reduced from 24.sp
                ),
                                      ),
                            ),
                          ),
                        ),
        if (widget.product.discountPercentage != 0)
          _buildDiscountBadge(context: context),
        if (widget.product.quantity == 0) ...[
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: Colors.black.withOpacity(0.7),
                            ),
                            child: Center(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h), // Reduced padding
                  decoration: BoxDecoration(
                    color: ModernAppColors.errorRed,
                    borderRadius: BorderRadius.circular(12.r), // Reduced from 16.r
                  ),
                              child: Text(
                                'Out of Stock',
                    style: AppTextStyle(context).labelSmall.copyWith(
                      color: ModernAppColors.surfaceLight,
                      fontWeight: FontWeight.w600,
                    ),
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
    );
  }

  Widget _buildDiscountBadge({required BuildContext context}) {
    return Positioned(
      top: 4.h,
      left: 4.w,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          gradient: ModernAppColors.strongGradient,
          boxShadow: [
            BoxShadow(
              color: ModernAppColors.strongBlue.withOpacity(0.3),
              offset: const Offset(0, 2),
              blurRadius: 6,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Text(
          '-${widget.product.discountPercentage}%',
          style: AppTextStyle(context).labelSmall.copyWith(
            color: ModernAppColors.surfaceLight,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _buildProductInformation({required BuildContext context}) {
    return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
          widget.product.name,
          style: AppTextStyle(context).bodySmall.copyWith(
            fontWeight: FontWeight.w600,
            height: 1.2,
            color: ModernAppColors.darkBlue,
          ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
        Gap(2.h),
        _buildReviewAndSoldCount(context: context),
        Gap(widget.product.discountPrice > 0 ? 2.h : 4.h),
        _buildPriceAndAddToCart(context: context),
      ],
    );
  }

  Widget _buildReviewAndSoldCount({required BuildContext context}) {
    return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
        Expanded(
          child: Row(
                            children: [
              Container(
                padding: EdgeInsets.all(2.w),
                decoration: BoxDecoration(
                  color: ModernAppColors.warningOrange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Icon(
                                Icons.star_rounded,
                  size: 10.sp,
                  color: ModernAppColors.warningOrange,
                              ),
              ),
              Gap(1.w),
              Flexible(
                child: Text(
                  widget.product.rating.toString(),
                  style: AppTextStyle(context).labelSmall.copyWith(
                                        fontWeight: FontWeight.w700,
                    color: ModernAppColors.darkBlue,
                  ),
                ),
                              ),
              Gap(1.w),
              Flexible(
                child: Text(
                  '(${widget.product.totalReviews})',
                  style: AppTextStyle(context).labelSmall.copyWith(
                    fontWeight: FontWeight.w500,
                    color: ModernAppColors.neutral500,
                  ),
                ),
                              )
                            ],
                          ),
        ),
        Container(
          width: 2.w,
          height: 2.w,
          decoration: BoxDecoration(
            color: ModernAppColors.neutral500.withOpacity(0.3),
            shape: BoxShape.circle,
          ),
        ),
        Flexible(
          child: Text(
            '${widget.product.totalSold} Sold',
            style: AppTextStyle(context).labelSmall.copyWith(
              fontWeight: FontWeight.w500,
              color: ModernAppColors.neutral500,
            ),
          ),
        ),
                        ],
    );
  }

  Widget _buildPriceAndAddToCart({required BuildContext context}) {
    return Consumer(builder: (context, ref, _) {
      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
                            children: [
                if (widget.product.discountPrice > 0) ...[
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                    decoration: BoxDecoration(
                      color: ModernAppColors.strongBlue,
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                                  GlobalFunction.price(
                                    ref: ref,
                        price: widget.product.discountPrice.toString(),
                                  ),
                      style: AppTextStyle(context).bodySmall.copyWith(
                        fontWeight: FontWeight.w700,
                        color: ModernAppColors.surfaceLight,
                      ),
                                          ),
                                ),
                  Gap(1.h),
                                Text(
                                  GlobalFunction.price(
                                    ref: ref,
                      price: widget.product.price.toString(),
                                  ),
                    style: AppTextStyle(context).bodySmall.copyWith(
                      color: ModernAppColors.neutral500,
                      decoration: TextDecoration.lineThrough,
                      decorationColor: ModernAppColors.neutral500,
                                          ),
                                ),
                ] else ...[
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                    decoration: BoxDecoration(
                      color: ModernAppColors.primaryBlue,
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                                child: Text(
                                  GlobalFunction.price(
                                    ref: ref,
                        price: widget.product.price.toString(),
                                  ),
                      style: AppTextStyle(context).bodySmall.copyWith(
                        fontWeight: FontWeight.w700,
                        color: ModernAppColors.surfaceLight,
                      ),
                    ),
                  ),
                ]
              ],
            ),
          ),
          Gap(4.w),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              gradient: ModernAppColors.strongGradient,
              boxShadow: [
                BoxShadow(
                  color: ModernAppColors.strongBlue.withOpacity(0.15),
                  offset: const Offset(0, 2),
                  blurRadius: 8,
                  spreadRadius: 0,
                              ),
                            ],
                          ),
            child: IncrementButton(
                            onTap: () {
                ref.refresh(selectedProductSizeIndex.notifier).state;
                ref.refresh(selectedProductColorIndex.notifier).state;
                              showModalBottomSheet(
                                isScrollControlled: true,
                                isDismissible: false,
                                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24.r),
                                ),
                                context: context,
                                builder: (_) => AddToCartBottomSheet(
                    product: widget.product,
                                ),
                              );
                            },
                  ),
                ),
              ],
      );
    });
  }
}
