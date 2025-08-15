import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ready_ecommerce/components/ecommerce/app_logo.dart';
import 'package:ready_ecommerce/config/app_color.dart';
import 'package:ready_ecommerce/config/app_constants.dart';
import 'package:ready_ecommerce/config/app_text_style.dart';
import 'package:ready_ecommerce/config/theme.dart';
import 'package:ready_ecommerce/controllers/eCommerce/category/category_controller.dart';
import 'package:ready_ecommerce/controllers/eCommerce/flash_sales/flash_sales_controller.dart';
import 'package:ready_ecommerce/controllers/misc/misc_controller.dart';
import 'package:ready_ecommerce/gen/assets.gen.dart';
import 'package:ready_ecommerce/generated/l10n.dart';
import 'package:ready_ecommerce/models/eCommerce/category/category.dart';
import 'package:ready_ecommerce/models/eCommerce/order/order_model.dart';
import 'package:ready_ecommerce/models/eCommerce/product/product.dart'
    as product;
import 'package:ready_ecommerce/routes.dart';
import 'package:ready_ecommerce/services/common/hive_service_provider.dart';
import 'package:ready_ecommerce/utils/context_less_navigation.dart';
import 'package:ready_ecommerce/utils/global_function.dart';
import 'package:ready_ecommerce/views/eCommerce/categories/components/sub_categories_bottom_sheet.dart';
import 'package:ready_ecommerce/views/eCommerce/checkout/components/address_modal_bottom_sheet.dart';
import 'package:ready_ecommerce/views/eCommerce/home/components/category_card.dart';
import 'package:ready_ecommerce/views/eCommerce/home/components/popular_product_card.dart';
import 'package:ready_ecommerce/views/eCommerce/home/components/product_card.dart';
import 'package:ready_ecommerce/views/eCommerce/home/components/shop_card.dart';
import 'package:ready_ecommerce/views/eCommerce/products/layouts/product_details_layout.dart';
import 'package:slide_countdown/slide_countdown.dart';

import '../../../../components/ecommerce/gradient_search_field.dart';
import '../../../../controllers/common/master_controller.dart';
import '../../../../controllers/eCommerce/dashboard/dashboard_controller.dart';
import '../../../../models/eCommerce/shop/shop.dart';
import '../components/banner_widget.dart';

class EcommerceHomeViewLayout extends ConsumerStatefulWidget {
  const EcommerceHomeViewLayout({super.key});

  @override
  ConsumerState<EcommerceHomeViewLayout> createState() =>
      _EcommerceHomeViewLayoutState();
}

class _EcommerceHomeViewLayoutState
    extends ConsumerState<EcommerceHomeViewLayout> {
  final TextEditingController productSearchController = TextEditingController();
  PageController pageController = PageController();
  final ScrollController scrollController = ScrollController();

  final List<SubCategory> subCategories = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.refresh(currentPageController.notifier).state;
      ref.read(flashSalesListControllerProvider.notifier).getFlashSalesList();
      // Load dashboard data
      ref.read(dashboardControllerProvider.notifier).getDashboardData();
    });
    pageController.addListener(_pageListener);
  }

  @override
  void dispose() {
    if (mounted) scrollController.dispose();
    pageController.dispose();
    super.dispose();
  }

  void _pageListener() {
    int? newPage = pageController.page?.round();
    if (newPage != ref.read(currentPageController)) {
      setState(() {
        ref.read(currentPageController.notifier).state = newPage!;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return LoadingWrapperWidget(
      isLoading: ref.watch(subCategoryControllerProvider),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(0),
          child: AppBar(
            surfaceTintColor: GlobalFunction.getContainerColor(),
            elevation: 0,
            automaticallyImplyLeading: false,
          ),
        ),
        body: NestedScrollView(
          controller: scrollController,
          headerSliverBuilder: (context, value) {
            return [
              SliverList(
                delegate: SliverChildListDelegate(
                  [
                    _buildAppBarWidget(context),
                  ],
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                floating: true,
                delegate: _SliverAppBarDelegate(
                  child: GestureDetector(
                    onTap: () => context.nav.pushNamed(
                      Routes.getProductsViewRouteName(
                          AppConstants.appServiceName),
                      arguments: [
                        null,
                        'All Product',
                        null,
                        null,
                        null,
                        subCategories,
                      ],
                    ),
                    child: Container(
                      decoration: _buildContainerDecoration(context),
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: AbsorbPointer(
                        absorbing: true,
                        child: GradientSearchField(
                          hintText: S.of(context).searchProduct,
                          keyboardType: TextInputType.text,
                          controller: productSearchController,
                          prefixIcon: Container(
                            margin: EdgeInsets.all(10.sp),
                            child: SvgPicture.asset(Assets.svg.searchHome),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ];
          },
          body: ref.watch(dashboardControllerProvider).when(
                data: (dashboardData) => RefreshIndicator(
                  onRefresh: () async {
                    ref.refresh(dashboardControllerProvider).value;
                    ref
                        .refresh(flashSalesListControllerProvider.notifier)
                        .stream;
                  },
                  child: AnimationLimiter(
                    child: SingleChildScrollView(
                      child: Column(
                        children: AnimationConfiguration.toStaggeredList(
                          duration: const Duration(milliseconds: 375),
                          childAnimationBuilder: (widget) => SlideAnimation(
                            verticalOffset: 50.h,
                            child: FadeInAnimation(child: widget),
                          ),
                          children: [
                            Gap(20.h),
                            BannerWidget(dashboardData: dashboardData),
                            Gap(20.h),
                            _buildCategoriesWidget(
                                context, dashboardData.categories),
                            Gap(10.h),
                            DealOfTheDayWidget(),
                            _buildScrollingContainers(context),
                            _buildPopularProductWidget(
                                context, dashboardData.popularProducts),
                            if (ref
                                .read(masterControllerProvider.notifier)
                                .materModel
                                .data
                                .isMultiVendor) ...[
                              _buildShopsWidget(context, dashboardData.shops),
                              Divider(
                                  color: ModernAppColors.primaryBlue,
                                  thickness: 2),
                            ],
                            Gap(10.h),
                            _buildBeautyProductWidget(
                                products: dashboardData.justForYou.products),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                error: (error, stackTrace) => Center(child: Text(error.toString())),
                loading: () => const Center(child: CircularProgressIndicator()),
              ),
        ),
      ),
    );
  }

  Widget _buildBeautyProductWidget({required List<product.Product> products}) {
    return Stack(
      children: [
        GridView.builder(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h)
              .copyWith(top: 30.h, bottom: 70.h),
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: _calculateCrossAxisCount(context),
            crossAxisSpacing: 8.w, // Reduced from 12.w
            mainAxisSpacing: 8.h, // Reduced from 12.h
            childAspectRatio: 0.85, // Adjusted from 0.9 to prevent overflow
          ),
          itemCount: products.length,
          itemBuilder: (context, index) => ProductCard(
            product: products[index],
            onTap: () => context.nav.pushNamed(
              Routes.getProductDetailsRouteName(AppConstants.appServiceName),
              arguments: products[index].id,
            ),
          ),
        ),
        Positioned(
            left: 20.w,
            child: Text(S.of(context).justForYou,
                style: AppTextStyle(context).subTitle)),
        Positioned(
          bottom: 20.h,
          left: 20.w,
          right: 20.w,
          child: _buildViewMoreButton(context, 'Just For You', 'just_for_you'),
        ),
      ],
    );
  }

  Widget _buildCategoriesWidget(
      BuildContext context, List<Category> categories) {
    return Column(
      children: [
        _buildSectionHeader(context, S.of(context).categories,
            Routes.getCategoriesViewRouteName(AppConstants.appServiceName)),
        Gap(8.h), // Reduced from 10.h
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Gap(8.w), // Reduced from 10.w
              ...categories.map(
                (category) => CategoryCard(
                  category: category,
                  onTap: () {
                    if (category.subCategories.isNotEmpty) {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) => SubCategoriesBottomSheet(
                          category: category,
                        ),
                      );
                    } else {
                      GlobalFunction.navigatorKey.currentContext!.nav.pushNamed(
                        Routes.getProductsViewRouteName(
                          AppConstants.appServiceName,
                        ),
                        arguments: [
                          category.id,
                          category.name,
                          null,
                          null,
                          null,
                          category.subCategories,
                        ],
                      );
                    }
                  },
                ),
              ),
              Gap(8.w), // Reduced from 10.w
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildShopsWidget(BuildContext context, List<Shop> shops) {
    return Column(
      children: [
        _buildSectionHeader(context, S.of(context).shops,
            Routes.getShopsViewRouteName(AppConstants.appServiceName)),
        SizedBox(
          height: MediaQuery.of(context).size.height / 8.5, // Reduced from /8.h
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            scrollDirection: Axis.horizontal,
            itemCount: shops.length,
            itemBuilder: (context, index) => Padding(
              padding: EdgeInsets.only(right: 8.w), // Reduced from 10.w
              child: ShopCardCircle(
                callback: () => context.nav.pushNamed(
                  Routes.getShopViewRouteName(AppConstants.appServiceName),
                  arguments: shops[index].id,
                ),
                shop: shops[index],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPopularProductWidget(
      BuildContext context, List<product.Product> products) {
    return Container(
      decoration: BoxDecoration(
        color: ModernAppColors.primaryBlue.withOpacity(0.05), // Made more subtle
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          _buildSectionHeader(context, S.of(context).popularProducts,
              Routes.getProductsViewRouteName(AppConstants.appServiceName),
              arguments: [
                null,
                'Popular',
                'popular',
                null,
                null,
                subCategories
              ]),
          SizedBox(
            height: MediaQuery.of(context).size.height / 3.5, // Reduced from /3.2
            child: ListView.builder(
              padding: EdgeInsets.only(left: 8.w), // Reduced from 12.w
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              itemBuilder: (context, index) => PopularProductCard(
                product: products[index],
                onTap: () => context.nav.pushNamed(
                  Routes.getProductDetailsRouteName(
                      AppConstants.appServiceName),
                  arguments: products[index].id,
                ),
              ),
            ),
          ),
          Gap(16.h), // Reduced from 20.h
        ],
      ),
    );
  }

  Widget _buildAppBarWidget(BuildContext context) {
    return ValueListenableBuilder<Box>(
      valueListenable: Hive.box(AppConstants.userBox).listenable(),
      builder: (context, userBox, _) {
        return Container(
          decoration: BoxDecoration(
            color: ModernAppColors.surfaceLight,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                ModernAppColors.surfaceLight,
                ModernAppColors.surfaceLight.withOpacity(0.95),
              ],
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
          padding: EdgeInsets.symmetric(horizontal: 16.w).copyWith(bottom: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ref.read(hiveServiceProvider).userIsLoggedIn()
                  ? GestureDetector(
                      onTap: () => showModalBottomSheet(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(24.r),
                            topRight: Radius.circular(24.r),
                          ),
                        ),
                        barrierColor: ModernAppColors.neutral300.withOpacity(0.8),
                        context: context,
                        builder: (_) => const AddressModalBottomSheet(),
                      ),
                      child: _buildHeaderRow(context),
                    )
                  : const AppLogo(isAnimation: true, centerAlign: false),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, String route,
      {List<dynamic>? arguments}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: ModernAppColors.promoBlue.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: ModernAppColors.borderLight,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title, 
            style: AppTextStyle(context).titleMedium.copyWith(
              fontWeight: FontWeight.w700,
              color: ModernAppColors.darkBlue,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              gradient: ModernAppColors.strongGradient,
            ),
            child: TextButton(
            onPressed: () => context.nav.pushNamed(route, arguments: arguments),
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                  Text(
                    S.of(context).viewMore,
                    style: AppTextStyle(context).labelMedium.copyWith(
                          color: colors(context).light,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Gap(4.w),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 12.sp,
                    color: colors(context).light,
                ),
              ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildViewMoreButton(
      BuildContext context, String title, String argument) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      child: OutlinedButton(
      onPressed: () => context.nav.pushNamed(
        Routes.getProductsViewRouteName(AppConstants.appServiceName),
        arguments: [null, title, argument, null, null, subCategories],
      ),
      style: OutlinedButton.styleFrom(
        backgroundColor: GlobalFunction.getBackgroundColor(context: context) !=
                colors(context).dark
              ? ModernAppColors.surfaceCard
            : ModernAppColors.primaryBlue,
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          side: BorderSide(
            color: ModernAppColors.primaryBlue,
            width: 2,
          ),
          minimumSize: Size(MediaQuery.of(context).size.width, 56.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
            Text(
              S.of(context).viewMore,
              style: AppTextStyle(context).labelLarge.copyWith(
                    color: ModernAppColors.primaryBlue,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            Gap(8.w),
            Icon(
              Icons.arrow_forward_ios,
              size: 16.sp,
                  color: ModernAppColors.primaryBlue,
          ),
        ],
          ),
      ),
    );
  }

  Decoration _buildContainerDecoration(BuildContext context) {
    return BoxDecoration(
      color: Theme.of(context).scaffoldBackgroundColor,
      borderRadius: BorderRadius.circular(20.r),
      boxShadow: [
        BoxShadow(
          color: colors(context).accentColor!.withOpacity(0.1),
          blurRadius: 20,
          spreadRadius: 5,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: colors(context).accentColor!.withOpacity(0.05),
          blurRadius: 10,
          spreadRadius: 2,
          offset: const Offset(0, 2),
        ),
      ],
      border: Border.all(
        color: colors(context).accentColor!.withOpacity(0.1),
        width: 1,
      ),
    );
  }

  Widget _buildHeaderRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildLeftRow(context),
        Icon(Icons.expand_more, color: colors(context).hintTextColor),
      ],
    );
  }

  Widget _buildLeftRow(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          const AppLogo(withAppName: false, isAnimation: true),
          Gap(10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(S.of(context).deliverTo,
                    style: AppTextStyle(context)
                        .bodyTextSmall
                        .copyWith(fontWeight: FontWeight.w700)),
                ValueListenableBuilder(
                  valueListenable: Hive.box(AppConstants.userBox).listenable(),
                  builder: (context, box, _) {
                    final addressData =
                        box.get(AppConstants.defaultAddress, defaultValue: "");
                    print(
                        "Retrieved addressData: $addressData, Type: ${addressData.runtimeType}");

                    return Text(
                      addressData.isNotEmpty
                          ? _defaultAddress(context, addressData)
                          : "",
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle(context)
                          .bodyText
                          .copyWith(fontSize: 11, fontWeight: FontWeight.w600),
                    );
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _defaultAddress(BuildContext context, dynamic data) {
    if (data == null) return '';

    try {
      Address address = Address.fromJson(data);

      return GlobalFunction.formatDeliveryAddress(
          context: context, address: address);
    } catch (e) {
      print("Error parsing address data: $e");
      return '';
    }
  }
}

int _calculateCrossAxisCount(BuildContext context) {
  double screenWidth = MediaQuery.of(context).size.width;
  return screenWidth > 600 ? 3 : 2;
}

class DealOfTheDayWidget extends ConsumerWidget {
  final bool showViewMore;
  const DealOfTheDayWidget({
    super.key,
    this.showViewMore = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    DateTime? endDate;
    final runningSaleData =
        ref.watch(flashSalesListControllerProvider.notifier).runningFlashSale;
    if (runningSaleData != null) {
      endDate = DateTime.parse(runningSaleData.endDate ?? "");
    }

    // Show offline message if no data and network error
    final isOffline = runningSaleData == null;

    // Show flash sale only if data exists, otherwise show other content
    return runningSaleData != null
        ? Container(
            margin: EdgeInsets.all(showViewMore ? 16.w : 0.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  ModernAppColors.primaryBlue,
                  ModernAppColors.secondaryBlue,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: ModernAppColors.primaryBlue.withOpacity(0.3),
                  offset: const Offset(0, 8),
                  blurRadius: 24,
                  spreadRadius: 0,
                ),
                BoxShadow(
                  color: ModernAppColors.primaryBlue.withOpacity(0.2),
                  offset: const Offset(0, 4),
                  blurRadius: 12,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            '🔥 FLASH SALE',
                            style: AppTextStyle(context).labelMedium.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                ),
                          ),
                        ),
                        Gap(12.h),
                      Text(
                        runningSaleData.name ?? "",
                          style: AppTextStyle(context).titleMedium.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                height: 1.2,
                              ),
                      ),
                        Gap(8.h),
                      Row(
                        children: [
                            Icon(
                              Icons.access_time,
                              color: Colors.white.withOpacity(0.9),
                              size: 16.sp,
                            ),
                            Gap(6.w),
                          Text(
                            S.of(context).endingIn,
                              style: AppTextStyle(context).bodyMedium.copyWith(
                                  fontSize: 14.sp,
                                  color: Colors.white.withOpacity(0.9)),
                          ),
                            Gap(8.w),
                          if (endDate != null)
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(8.r),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.2),
                                    width: 1,
                                  ),
                                ),
                                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                child: SlideCountdownSeparated(
                              separatorStyle: AppTextStyle(context)
                                      .bodySmall.copyWith(color: Colors.white.withOpacity(0.7)),
                                  style: AppTextStyle(context).labelMedium.copyWith(
                                      color: ModernAppColors.warningOrange,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14.sp),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4.r),
                                      color: Colors.white),
                              duration: endDate.isAfter(DateTime.now())
                                  ? endDate.difference(DateTime.now())
                                  : Duration.zero,
                                ),
                            ),
                        ],
                      )
                    ],
                    ),
                  ),
                  if (showViewMore)
                    _buildViewMoreButton(
                      context,
                      ref,
                      runningSaleData.id,
                      runningSaleData.name ?? "",
                    ),
                ],
              ),
            ),
          )
        : _buildEmptyFlashSaleWidget(context, ref);
  }

  Widget _buildLoadingWidget(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(
                                ModernAppColors.primaryBlue,
            ),
          ),
          Gap(16.h),
          Text(
            'Loading...',
            style: AppTextStyle(context).bodyMedium.copyWith(
              color: ModernAppColors.neutral600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorWidget(BuildContext context, WidgetRef ref) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.wifi_off_outlined,
            size: 48.sp,
            color: ModernAppColors.neutral400,
          ),
          Gap(16.h),
          Text(
            'Connection Error',
            style: AppTextStyle(context).titleMedium.copyWith(
              fontWeight: FontWeight.w600,
              color: ModernAppColors.neutral800,
            ),
          ),
          Gap(8.h),
          Text(
            'Please check your internet connection',
            style: AppTextStyle(context).bodyMedium.copyWith(
              color: ModernAppColors.neutral600,
            ),
            textAlign: TextAlign.center,
          ),
          Gap(24.h),
          ElevatedButton(
            onPressed: () {
              ref.read(dashboardControllerProvider.notifier).getDashboardData();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: ModernAppColors.primaryBlue,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyFlashSaleWidget(BuildContext context, WidgetRef ref) {
    return Container(
      margin: EdgeInsets.all(showViewMore ? 16.w : 0.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            ModernAppColors.surfaceCard,
            ModernAppColors.surfaceLight,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: ModernAppColors.borderLight.withOpacity(0.1),
            offset: const Offset(0, 4),
            blurRadius: 12,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: ModernAppColors.primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                Icons.wifi_off_outlined,
                color: ModernAppColors.primaryBlue,
                size: 24.sp,
              ),
            ),
            Gap(16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Server Unavailable',
                    style: AppTextStyle(context).titleMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      color: ModernAppColors.neutral800,
                    ),
                  ),
                  Gap(4.h),
                  Text(
                    'Please check your internet connection and try again.',
                    style: AppTextStyle(context).bodyMedium.copyWith(
                      color: ModernAppColors.neutral600,
                    ),
                  ),
                ],
              ),
            ),
            if (showViewMore)
              IconButton(
                onPressed: () {
                  // Retry loading flash sales
                  ref.read(flashSalesListControllerProvider.notifier).getFlashSalesList();
                },
                icon: Icon(
                  Icons.refresh,
                  color: ModernAppColors.primaryBlue,
                  size: 20.sp,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildViewMoreButton(
      BuildContext context, WidgetRef ref, id, String title) {
    return OutlinedButton(
      onPressed: () {
        ref
            .read(flashSaleDetailsControllerProvider.notifier)
            .getFlashSalesDetails(id: id);
        context.nav.pushNamed(Routes.flashSaleDetails, arguments: title);
      },
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        side: const BorderSide(color: EcommerceAppColor.white, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            S.of(context).viewMore,
            style: AppTextStyle(context)
                .bodyTextSmall
                .copyWith(color: colors(context).light),
          ),
          Gap(3.w),
          SvgPicture.asset(
            Assets.svg.arrowRight,
            colorFilter:
                ColorFilter.mode(colors(context).light!, BlendMode.srcIn),
          )
        ],
      ),
    );
  }
}

Widget _buildScrollingContainers(BuildContext context) {
  return Container(
    margin: EdgeInsets.symmetric(vertical: 8.h),
    child: SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    physics: const NeverScrollableScrollPhysics(),
    child: Row(
      children: List.generate(
        60,
        (index) => Container(
            margin: EdgeInsets.symmetric(horizontal: 2.w),
            height: 3.h,
            width: 6.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2.r),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  ModernAppColors.primaryBlue.withOpacity(0.15),
                  ModernAppColors.primaryBlue.withOpacity(0.05),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate({
    required this.child,
  });

  final Widget child;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox.expand(child: child);
  }

  @override
  double get maxExtent => 60.h;

  @override
  double get minExtent => 60.h;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
