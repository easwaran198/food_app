import 'package:carousel_slider/carousel_slider.dart';
import 'package:chinnaas_customer/bindings/home_binding.dart';
import 'package:chinnaas_customer/bindings/main_binding.dart';
import 'package:chinnaas_customer/constants.dart';
import 'package:chinnaas_customer/navigators/home_navigator.dart';
import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/utlis/images.dart';
import 'package:chinnaas_customer/view/screens/auth/auth_page/authentication.dart';
import 'package:chinnaas_customer/view/screens/home/home_controller.dart';
import 'package:chinnaas_customer/view/screens/home/view_all.dart';
import 'package:chinnaas_customer/view/screens/location/address/address.dart';
import 'package:chinnaas_customer/view/screens/location/get_location/get_locatoion.dart';
import 'package:chinnaas_customer/view/screens/other/about_screen.dart';
import 'package:chinnaas_customer/view/screens/other/contact_us.dart';
import 'package:chinnaas_customer/view/screens/other/faq_screen.dart';
import 'package:chinnaas_customer/view/screens/other/privacy_policy.dart';
import 'package:chinnaas_customer/view/screens/other/rate_us.dart';
import 'package:chinnaas_customer/view/screens/product/product_screen.dart';
import 'package:chinnaas_customer/view/screens/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryImage {
  String title;
  String image;
  String catId;
  CategoryImage({required this.title, required this.image, required this.catId});
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> implements HomeNavigator {
  final controller = Get.find<HomeController>();
  String selectedShopId = "";

  @override
  void initState() {
    controller.navigator = this;
    deliveryAddress.value = controller.appPreference.deliveryAddress ?? "";
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.isLoading.value = true;
      controller.checkNetwork(context, controller.getRestuarantTypes);
    });
    super.initState();
  }

  Widget _buildDrawer() {
    final userName = controller.appPreference.userName ?? "Guest User";
    final phone = controller.appPreference.phoneNumber ?? "";
    final initial =
        userName.trim().isNotEmpty ? userName.trim()[0].toUpperCase() : "F";
    return Drawer(
      elevation: 0,
      backgroundColor: Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 52, 20, 22),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.primaryColor, AppColors.primaryDark],
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: Colors.white,
                  child: Text(
                    initial,
                    style: const TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (phone.isNotEmpty) ...[
                        const SizedBox(height: 3),
                        Text(
                          phone,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _drawerItem(Icons.home_outlined, 'Home', () => Get.back()),
          _drawerItem(
            Icons.person_outline_rounded,
            'My Profile',
            () => Get.to(() => ProfileScreen("home"),
                transition: Transition.rightToLeft),
          ),
          _drawerItem(
            Icons.location_on_outlined,
            'My Addresses',
            () => Get.to(() => AddressScreen(),
                transition: Transition.rightToLeft),
          ),
          const Divider(height: 20),
          _drawerItem(
            Icons.info_outline_rounded,
            'About Us',
            () => Get.to(() => const AboutScreen(),
                transition: Transition.rightToLeft),
          ),
          _drawerItem(
            Icons.help_outline_rounded,
            'FAQ',
            () =>
                Get.to(() => FaqScreen(), transition: Transition.rightToLeft),
          ),
          _drawerItem(
            Icons.star_outline_rounded,
            'Rate Us',
            () => Get.to(() => const RateUsScreen(),
                transition: Transition.rightToLeft),
          ),
          _drawerItem(
            Icons.privacy_tip_outlined,
            'Privacy Policy',
            () => Get.to(() => PrivacyPolicy(),
                transition: Transition.rightToLeft),
          ),
          _drawerItem(
            Icons.support_agent_outlined,
            'Contact Us',
            () =>
                Get.to(() => ContactUs(), transition: Transition.rightToLeft),
          ),
          const Divider(height: 20),
          ListTile(
            leading: const Icon(Icons.logout_rounded,
                color: AppColors.errorColor),
            title: const Text(
              'Logout',
              style: TextStyle(
                color: AppColors.errorColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            onTap: () {
              controller.appPreference.removePreference();
              Get.offAll(() => const AuthenticationScreen(),
                  transition: Transition.rightToLeft);
            },
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textPrimary, size: 22),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
      ),
      trailing: const Icon(Icons.chevron_right_rounded,
          color: AppColors.textSecondary, size: 20),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      endDrawer: _buildDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 44,
        leading: InkWell(
          onTap: () => Get.to(() => const GetLocation(),
              arguments: {"from": "home"},
              transition: Transition.rightToLeft,
              binding: HomeBinding()),
          child: const Icon(
            Icons.location_on_rounded,
            color: AppColors.primaryColor,
          ),
        ),
        titleSpacing: 0,
        title: GestureDetector(
          onTap: () => Get.to(() => const GetLocation(),
              arguments: {"from": "home"},
              transition: Transition.rightToLeft,
              binding: HomeBinding()),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Deliver to",
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Icon(Icons.keyboard_arrow_down_rounded,
                      size: 16, color: AppColors.primaryColor),
                ],
              ),
              Obx(
                () => Text(
                  deliveryAddress.value.isNotEmpty
                      ? deliveryAddress.value
                      : "Select delivery location",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: TextField(
                        cursorColor: AppColors.primaryColor,
                        autofocus: false,
                        controller: controller.searchController,
                        onSubmitted: (value) {
                          controller.selectedCatId = "";
                          controller.searchKey =
                              controller.searchController.text;
                          controller.getSearchResult(context);
                          Get.to(
                            () => ViewAllScreen(
                              title: controller.searchController.text,
                              from: "category",
                            ),
                            transition: Transition.rightToLeft,
                          );
                        },
                        decoration: InputDecoration(
                          hintText: "Search restaurants, cuisines, or dishes",
                          prefixIcon: const Icon(
                            Icons.search_rounded,
                            color: AppColors.primaryColor,
                          ),
                          suffixIcon: InkWell(
                            onTap: () => controller.searchController.clear(),
                            child: const Icon(
                              Icons.close_rounded,
                              color: AppColors.textSecondary,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (controller.category.isNotEmpty) ...[
                      const Text(
                        "Explore Categories",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      GridView.count(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        crossAxisCount: 4,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 10,
                        childAspectRatio: 0.85,
                        children: List.generate(
                          controller.category.length,
                          (index) => GestureDetector(
                            onTap: () {
                              controller.selectedCatId =
                                  controller.category[index].catId;
                              controller.searchKey = "";
                              controller.getSearchResult(context);
                              Get.to(
                                () => ViewAllScreen(
                                  title: controller.category[index].title,
                                  from: "category",
                                ),
                                transition: Transition.rightToLeft,
                              );
                            },
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 58,
                                  height: 58,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                        color: AppColors.borderColor),
                                  ),
                                  child: Image.network(
                                    controller.category[index].image,
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) => const Icon(
                                      Icons.fastfood_rounded,
                                      color: AppColors.primaryColor,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  controller.category[index].title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                    Obx(
                      () => controller.promoModel.value.success == null ||
                              (controller.promoModel.value.offers ?? [])
                                  .isEmpty
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.only(bottom: 22),
                              child: CarouselSlider(
                                options: CarouselOptions(
                                  autoPlay: true,
                                  enlargeCenterPage: true,
                                  viewportFraction: 0.92,
                                  height: 170,
                                ),
                                items: List.generate(
                                  controller.promoModel.value.offers!.length,
                                  (index) {
                                    final offer = controller
                                        .promoModel.value.offers![index];
                                    if (offer.offerName == null) {
                                      return const SizedBox.shrink();
                                    }
                                    return ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: AppColors.accentColor,
                                          borderRadius:
                                              BorderRadius.circular(16),
                                        ),
                                        child: offer.offerImage == null ||
                                                offer.offerImage!.isEmpty
                                            ? Image.asset(
                                                Images.promoCode,
                                                fit: BoxFit.cover,
                                              )
                                            : Image.network(
                                                offer.offerImage!,
                                                fit: BoxFit.cover,
                                                errorBuilder: (_, __, ___) =>
                                                    Image.asset(
                                                  Images.promoCode,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Popular Restaurants",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        TextButton(
                          onPressed: () => Get.to(
                            () => ViewAllScreen(
                              title: "Popular Restaurants",
                              from: "popular",
                            ),
                            transition: Transition.rightToLeft,
                          ),
                          child: const Text(
                            "See All",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _popularList(context),
                    const SizedBox(height: 22),
                    Obx(
                      () => controller.restaurantModel.value.success == null ||
                              (controller.restaurantModel.value.nearbyshop ??
                                      [])
                                  .isEmpty
                          ? const SizedBox.shrink()
                          : const Padding(
                              padding: EdgeInsets.only(bottom: 12),
                              child: Text(
                                "Nearby Restaurants",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                    ),
                    _nearbyList(context),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _restaurantCard({
    required String name,
    required String types,
    required String imageUrl,
    required String? review,
    required double? width,
    required VoidCallback onTap,
  }) {
    final rating = (review != null && review.isNotEmpty) ? review : null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(15)),
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    height: 165,
                    width: double.infinity,
                    errorBuilder: (_, __, ___) => Image.asset(
                      Images.placeholder,
                      fit: BoxFit.cover,
                      height: 165,
                      width: double.infinity,
                    ),
                  ),
                ),
                if (rating != null)
                  Positioned(
                    right: 12,
                    bottom: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.successColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            rating,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 3),
                          const Icon(Icons.star_rounded,
                              size: 14, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    types,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _popularList(BuildContext context) {
    return SizedBox(
      height: 245,
      child: Obx(
        () => controller.popularRestModel.value.success == null
            ? const SizedBox.shrink()
            : ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount:
                    controller.popularRestModel.value.popularshop!.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final shop =
                      controller.popularRestModel.value.popularshop![index];
                  return _restaurantCard(
                    name: shop.name ?? "",
                    types: shop.types ?? "",
                    imageUrl: shop.image ?? "",
                    review: shop.restaurantReview,
                    width: MediaQuery.of(context).size.width * 0.78,
                    onTap: () {
                      selectedShopId = shop.shopId!;
                      navigateScreen(Screens.shopDetails, index.toString());
                    },
                  );
                },
              ),
      ),
    );
  }

  Widget _nearbyList(BuildContext context) {
    return Obx(
      () => controller.restaurantModel.value.success == null
          ? const SizedBox.shrink()
          : ListView.separated(
              scrollDirection: Axis.vertical,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: controller.restaurantModel.value.nearbyshop!.length,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final shop =
                    controller.restaurantModel.value.nearbyshop![index];
                return _restaurantCard(
                  name: shop.name ?? "",
                  types: shop.types ?? "",
                  imageUrl: shop.image ?? "",
                  review: shop.restaurantReview,
                  width: double.infinity,
                  onTap: () {
                    selectedShopId = shop.shopId!;
                    navigateScreen(Screens.shopDetails, index.toString());
                  },
                );
              },
            ),
    );
  }

  @override
  navigateScreen(Screens screen, String param) {
    if (screen == Screens.shopDetails) {
      Get.to(
        () => ProductScreen(index: int.parse(param)),
        transition: Transition.rightToLeft,
        binding: HomeBinding(),
        arguments: {"shopId": selectedShopId},
      );
    } else if (screen == Screens.signOut) {
      Get.offAll(
        () => const AuthenticationScreen(),
        transition: Transition.rightToLeft,
        binding: MainBinding(),
      );
    }
  }
}

List banners = [
  Images.banner3,
  Images.banner4,
  Images.banner,
  Images.banner1,
  Images.banner2,
];
List images = [Images.banner, Images.banner, Images.banner];
