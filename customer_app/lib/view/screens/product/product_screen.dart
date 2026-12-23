import 'package:cached_network_image/cached_network_image.dart';
import 'package:chinnaas_customer/models/shop_details_model.dart';
import 'package:chinnaas_customer/navigators/home_navigator.dart';
import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/utlis/images.dart';
import 'package:chinnaas_customer/view/screens/carts/carts_screen.dart';
import 'package:chinnaas_customer/view/screens/home/home_screen.dart';
import 'package:chinnaas_customer/view/screens/product/product_controller.dart';
import 'package:chinnaas_customer/view/screens/product/view_info.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as matSize;
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class ProductScreen extends StatefulWidget {
  late int index;
  ProductScreen({required this.index, Key? key}) : super(key: key);

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen>
    with TickerProviderStateMixin implements HomeNavigator{

  final controller = Get.find<ProductController>();

  var passingParams = Get.arguments;

  List<Widget> tabViews = [];

  final int initialCount = 0;
  late int count;
  @override
  void dispose() {
    controller.tabController!.dispose();
    super.dispose();
  }

  void updateCount(int addValue) {
    if (count + addValue >= 0) {
      setState(() {
        count += addValue;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    controller.navigator = this;
    count = initialCount;
    controller.shopId = passingParams["shopId"];
    controller.isLoading.value = true;
    controller.getShopDetails(context);
    // tabViews = ;
    controller.shopDetailsModel.listen((p0) {
      if(controller.shopDetailsModel.value.success != null) {
        controller.tabController = TabController(
            length: p0.shopItems!.length,
            vsync: this,
            initialIndex: 0);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final TabBar tabBar = TabBar(tabs: [Tab(icon: Icon(Icons.call)),]);
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Scaffold(
            backgroundColor: AppColors.backgroundColorLight,
            floatingActionButton: Obx(() => controller.overallQuantity.value == 0
                ? const SizedBox.shrink()
                : FloatingActionButton.extended(
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: Colors.white,
                    icon: const Icon(Icons.shopping_bag_outlined),
                    label: Text(
                      "View Cart (${controller.overallQuantity.value})",
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    onPressed: () =>
                        controller.getCartDetails(context, "cart"),
                  )),
            body: Obx(
                  () => controller.shopDetailsModel.value.success == null
                  ? Center(child: CircularProgressIndicator())
                  : CustomScrollView(

                    slivers: [
                      SliverAppBar(
                        backgroundColor: Colors.white,
                        pinned: true,
                        expandedHeight: MediaQuery.of(context).size.height / 2 + kToolbarHeight,
                        leading: Container(
                            height: 48,
                            margin: EdgeInsets.only(
                                left: 10, top: 10),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                BorderRadius.circular(
                                    40)),
                            child: IconButton(
                                onPressed: () =>
                                    Navigator.pop(context),
                                icon: Icon(
                                  Icons.arrow_back_outlined,
                                )),
                          ),
                        flexibleSpace: FlexibleSpaceBar(
                          background: Column(
                            mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                            Container(
                              height: 180.0,
                              width: MediaQuery.of(context).size.width,
                              child: Image.network(
                                controller.shopDetailsModel
                                    .value.shoImage ?? "",
                                fit: BoxFit.cover,
                                width: MediaQuery.of(context)
                                    .size
                                    .width,
                                errorBuilder: (_, __, ___) => Image.asset(
                                  Images.placeholder,
                                  fit: BoxFit.cover,
                                  width: MediaQuery.of(context).size.width,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.all(10),
                              color: Colors.white,
                              child: Column(
                                mainAxisAlignment:
                                MainAxisAlignment.start,
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment
                                        .spaceBetween,
                                    children: [
                                      Text(
                                        controller
                                            .shopDetailsModel
                                            .value
                                            .shopName!,
                                        style: TextStyle(
                                            fontSize: 22,
                                            fontWeight:
                                            FontWeight
                                                .w600),
                                      ),
                                      // TextButton(
                                      //     style: TextButton.styleFrom(
                                      //         shape: RoundedRectangleBorder(
                                      //             borderRadius:
                                      //                 BorderRadius.circular(40)),
                                      //         backgroundColor: AppColors.primaryColor
                                      //             .withOpacity(0.1)),
                                      //     onPressed: () => Get.to(() => ViewInfo(),
                                      //         transition: Transition.rightToLeft),
                                      //     child: Text(
                                      //       "view Info",
                                      //     ))
                                    ],
                                  ),
                                  controller.shopDetailsModel.value
                                      .restaurantReview ==
                                      null ||
                                      controller
                                          .shopDetailsModel
                                          .value
                                          .restaurantReview!
                                          .isEmpty
                                      ? Container()
                                      : Container(
                                    padding:
                                    EdgeInsets.only(
                                        left: 8,
                                        right: 8,
                                        bottom: 4,
                                        top: 4),
                                    decoration: BoxDecoration(
                                        color: AppColors
                                            .primaryColor,
                                        borderRadius:
                                        BorderRadius
                                            .circular(
                                            4)),
                                    child: Row(
                                      crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,
                                      mainAxisSize:
                                      MainAxisSize
                                          .min,
                                      children: [
                                        Text(
                                          controller
                                              .shopDetailsModel
                                              .value
                                              .restaurantReview!,
                                          style: TextStyle(
                                              color: Colors
                                                  .white),
                                        ),
                                        Icon(
                                          Icons.star,
                                          size: 16,
                                          color: Colors
                                              .white,
                                        )
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  SizedBox(
                                    child: Row(
                                      crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,
                                      children: [
                                        Icon(
                                          Icons
                                              .bookmark_outline_rounded,
                                          color: AppColors
                                              .primaryColor
                                              .withOpacity(0.6),
                                          size: 16,
                                        ),
                                        SizedBox(
                                          width: 4,
                                        ),
                                        Text(
                                          controller
                                              .shopDetailsModel
                                              .value
                                              .shopTypes!,
                                          style: TextStyle(
                                              fontSize: 12),
                                        )
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,
                                    children: [
                                      Icon(
                                        Icons
                                            .location_on_outlined,
                                        color: AppColors
                                            .primaryColor
                                            .withOpacity(0.6),
                                        size: 16,
                                      ),
                                      SizedBox(
                                        width: 4,
                                      ),
                                      Expanded(
                                          child: Text(
                                            controller
                                                .shopDetailsModel
                                                .value
                                                .shopAddress!,
                                            style: TextStyle(
                                                fontSize: 12),
                                          ))
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,
                                    children: [
                                      Icon(
                                        Icons.timelapse,
                                        color: AppColors
                                            .primaryColor
                                            .withOpacity(0.6),
                                        size: 16,
                                      ),
                                      SizedBox(
                                        width: 4,
                                      ),
                                      Expanded(
                                          child: Text(
                                            "Avg, delivery time 20-25 minutes",
                                            style: TextStyle(
                                                fontSize: 12),
                                          ))
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ]),
                        ),
                        bottom: PreferredSize(
                          preferredSize: matSize.Size(MediaQuery.of(context).size.width, 46.0),
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            color: Colors.white,
                            child: Center(
                              child: TabBar(
                                labelColor: AppColors.primaryColor,
                                indicatorColor: AppColors.primaryColor,
                                unselectedLabelColor: Colors.grey,
                                controller: controller.tabController,
                                isScrollable: true,
                                onTap: (index) => setState(() {
                                  controller.tabController?.index;
                                }),
                                tabs: controller.categoryName.isEmpty
                                    ? <Widget>[]
                                    : controller.categoryName
                                    .map((dynamicContent) {
                                  return new Tab(
                                    text: dynamicContent,
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SliverFillRemaining(
                        hasScrollBody: true,
                        child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Expanded(
                            child: DefaultTabController(
                              length: controller.categoryName.length,
                              child: Scaffold(
                                body: TabBarView(
                                    controller: controller.tabController,
                                    physics: NeverScrollableScrollPhysics(),
                                    children:
                                    List.generate(
                                        controller.shopDetailsModel.value
                                            .shopItems!.length,
                                            (index) => controller
                                            .shopDetailsModel
                                            .value
                                            .shopItems![index]
                                            .products!
                                            .length ==
                                            0
                                            ? Center(child: Text("No Items"))
                                            : Container(
                                              child: ListView.builder(
                                              physics:
                                              ScrollPhysics(),
                                              shrinkWrap: true,
                                              itemCount: controller
                                                  .shopDetailsModel
                                                  .value
                                                  .shopItems![index]
                                                  .products!
                                                  .length,
                                              itemBuilder:
                                                  (BuildContext context,
                                                  int ind) {
                                                Products product =
                                                controller
                                                    .shopDetailsModel
                                                    .value
                                                    .shopItems![index]
                                                    .products![ind];
                                                return Container(
                                                  decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.grey
                                                              .withOpacity(
                                                              0.1),
                                                          spreadRadius: 2,
                                                          blurRadius: 7,
                                                          offset: Offset(0,
                                                              3), // changes position of shadow
                                                        ),
                                                      ],
                                                      borderRadius:
                                                      BorderRadius
                                                          .circular(
                                                          10)),
                                                  margin: EdgeInsets.only(top:8, right: 8, left: 8,
                                                      bottom: ind == (controller.shopDetailsModel.value.shopItems![index].products!.length -1) ? 40 : 8),
                                                  padding:
                                                  EdgeInsets.all(8),
                                                  child: Row(
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .start,
                                                    children: [
                                                      Expanded(
                                                        flex: 3,
                                                        child: Center(
                                                          child:
                                                          CachedNetworkImage(
                                                            imageUrl: product
                                                                .itemImage ?? "",
                                                            height: 100.0,
                                                            width: 100.0,
                                                            fit: BoxFit.cover,
                                                            placeholder: (context,
                                                                url) =>
                                                                Center(
                                                                    child:
                                                                    CircularProgressIndicator()),
                                                            errorWidget: (context, url, error) => Image.asset(
                                                              Images.placeholder,
                                                              height: 100.0,
                                                              width: 100.0,
                                                              fit: BoxFit.cover,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      // Image.network(
                                                      //   // controller.shopDetailsModel.value.shoImage!,
                                                      //   product.itemImage!,
                                                      //   width: 100,
                                                      // ),
                                                      SizedBox(
                                                        width: 10,
                                                      ),
                                                      Expanded(
                                                        flex: 7,
                                                        child: Column(
                                                          crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                          // mainAxisAlignment: MainAxisAlignment.start,
                                                          children: [
                                                            Text(
                                                              product
                                                                  .itemName!,
                                                              // softWrap: true,
                                                              //   maxLines: 3,
                                                              //   overflow: TextOverflow.clip,
                                                              style: TextStyle(
                                                                  fontSize:
                                                                  13,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .w600),
                                                            ),
                                                            product.itemDesc ==
                                                                null ||
                                                                product
                                                                    .itemDesc!
                                                                    .isEmpty
                                                                ? Container()
                                                                : Text(
                                                                product.itemDesc ==
                                                                    null
                                                                    ? ""
                                                                    : product
                                                                    .itemDesc!,
                                                                style:
                                                                TextStyle(
                                                                  fontSize:
                                                                  12,
                                                                )),
                                                            SizedBox(
                                                              height: 8,
                                                            ),
                                                            Row(
                                                              children: [
                                                                Text(
                                                                  "₹${double.parse(product.price!).toStringAsFixed(2)}",
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                      14,
                                                                      color: Colors
                                                                          .green,
                                                                      fontWeight:
                                                                      FontWeight.w600),
                                                                ),
                                                                SizedBox(
                                                                  width: 8,
                                                                ),
                                                                Text(
                                                                    product
                                                                        .offerdesc!,
                                                                    style:
                                                                    TextStyle(
                                                                      fontSize:
                                                                      12,
                                                                    ))
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Spacer(),
                                                      Column(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .end,
                                                        children: [
                                                          Icon(
                                                            Icons.circle,
                                                            size: 20,
                                                            color: product.receipeType ==
                                                                "0"
                                                                ? Colors
                                                                .green
                                                                : Colors
                                                                .red,
                                                          ),
                                                          SizedBox(
                                                            height: 20,
                                                          ),
                                                          product.availablity ==
                                                              null ||
                                                              product.availablity ==
                                                                  "1"
                                                              ? InkWell(
                                                            onTap:
                                                                () {
                                                              showModalBottomSheet(
                                                                  context:
                                                                  context,
                                                                  isScrollControlled:
                                                                  true,
                                                                  builder:
                                                                      (context) {
                                                                    int index = controller.shopDetailsModel.value.shopItems![controller.tabController!.index].products!.indexOf(product);
                                                                    return AddCartBottomSheet(context, controller.tabController!.index, index);
                                                                  });
                                                            },
                                                            child: Container(
                                                                decoration: BoxDecoration(
                                                                  color:
                                                                  Color(0xddFFFFFF),
                                                                  border:
                                                                  Border.all(color: AppColors.primaryColor, width: 1.0),
                                                                  // borderRadius: BorderRadius.circular(4.0)
                                                                ),
                                                                child: Obx(() => Container(
                                                                    padding: EdgeInsetsDirectional.only(start: 15.0, end: 15.0, top: 5.0, bottom: 5.0),
                                                                    child: Text(
                                                                      getAddedString(controller.tabController!.index, product),
                                                                      style: TextStyle(color: AppColors.primaryColor, fontSize: 14.0),
                                                                    )))),
                                                          )
                                                              : Container(
                                                              decoration: BoxDecoration(
                                                                  color: AppColors
                                                                      .primaryColor,
                                                                  border: Border.all(
                                                                      color: AppColors.primaryColor,
                                                                      width: 2.0),
                                                                  borderRadius: BorderRadius.circular(4.0)),
                                                              child: Container(
                                                                  padding: EdgeInsetsDirectional.only(start: 10.0, end: 10.0, top: 5.0, bottom: 5.0),
                                                                  child: Text(
                                                                    "Sold out",
                                                                    style:
                                                                    TextStyle(color: Colors.white, fontSize: 15.0),
                                                                  )))
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                );
                                              }),
                                            ))),
                              ),

                            ))

                              ]),
                            ),]
                          )

                    ),
                      )),
                  );


  }

  Widget getSizesWidget(int productIndex,int foodIndex){
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.max,
        // shrinkWrap: true,
        children: controller.shopDetailsModel.value.shopItems![productIndex].products![foodIndex].size!.map((e) =>  Container(
          child: CheckboxListTile(
            title: Text(e.unit!),
            onChanged: (value) {

            },
            value: false,
          ),
        )).toList(),
      ),
    );
  }

  String getAddedString(int index, Products product)
  {
    int ind = controller.shopDetailsModel.value.shopItems![index].products!.indexOf(product);
    String isCartUpdate = "ADD";
    if(controller.cartItems.value.length > 0){
      var dum = controller.cartItems.value.where((element) => element.productId == controller.shopDetailsModel.value.shopItems![controller.tabController!.index].products![ind].itemId);
      if(dum.length > 0)
        isCartUpdate = "ADDED";
    }
    return isCartUpdate;
  }

  Widget getAddonsWidget(int productIndex,int foodIndex){

    var temp = controller.cartItems.where((p0) =>
    // p0.addOns.where((element) => false)
    p0.productId == controller.shopDetailsModel.value.shopItems?[productIndex].products?[foodIndex].itemId
    );

    if(temp.length > 0){
      controller.addOns.value = temp.first.addOns!;
    } else{
      controller.addOns.value = [];
    }

    return  Obx(() => Column(
      mainAxisSize: MainAxisSize.max,
      // shrinkWrap: true,
      children: controller.shopDetailsModel.value.shopItems![productIndex].products![foodIndex].addon!.map((e) =>  Container(
        child: Container(
          padding: EdgeInsetsDirectional.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                flex: 6,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: EdgeInsetsDirectional.only(start: 10.0),
                    child: Text(e.addon!,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black, fontSize: 15),),
                  ),
                ),
              ),
              Expanded(
                flex: 2 ,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    InkWell(
                      onTap: () {
                        updateAddon(e.addonId!, "minus");
                      },
                      child: Container(
                        height: 25,
                        width: 25,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius:
                          BorderRadius.all(Radius.circular(40.0)),
                        ),
                        child: Center(
                            child: Icon(
                              Icons.remove,
                              color: AppColors.white,
                              size: 14,
                            )),
                      ),
                    ),
                    Flexible(
                        flex: 1,
                        fit: FlexFit.tight,
                        child: Text(checkValue(e.addonId!),
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.black, fontSize: 10),)),
                    InkWell(
                      onTap: (){
                        updateAddon(e.addonId!, "add");
                      },
                      child: Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius:
                          BorderRadius.all(Radius.circular(40.0)),

                        ),
                        child: Center(
                            child: Icon(
                              Icons.add,
                              color: AppColors.white,
                              size: 14,
                            )),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),



        // CheckboxListTile(
        //   title: Text(e.addon!),
        //   onChanged: (value) {
        //     print("value: $value");
        //     if(value! == false) {
        //       var t = controller.addOns.value.where((element) => element == e.addonId);
        //       if (t.length > 0) {
        //         int ind = controller.addOns.value.indexOf(t.first);
        //         controller.addOns.value.removeAt(ind);
        //         controller.addOns.refresh();
        //       }
        //     }else{
        //       controller.addOns.value.add(e.addonId!);
        //       controller.addOns.refresh();
        //     }
        //   },
        //   value: checkValue(e.addonId),
        // ),
      )).toList(),
    ));
  }

  void updateAddon(String? id, String type){
    String quan = "0";
    if(controller.addOns.value.length > 0) {
      var t = controller.addOns.value.where((element) => element.addonId.toString().trim() == id);
      if (t.length > 0) {
        quan = t.first.quantity!;
        int ind = controller.addOns.value.indexOf(t.first);
        if(type == "add"){
          int qu = int.parse(quan);
          qu++;
          quan = (qu).toString();
          t.first.quantity = quan;
          Addons jj = controller.addOns.value[ind];
          jj.quantity = quan;
          controller.addOns.value.removeAt(ind);
          controller.addOns.value.insert(ind, jj);
          // controller.addOns.value[ind].quantity = quan;
        }
        else{
          int qu = int.parse(quan);
          if(qu > 0) {
            qu--;
            quan = (qu).toString();
          }
          else
            quan = "0";
          Addons jj = controller.addOns.value[ind];
          jj.quantity = quan;
          controller.addOns.value.removeAt(ind);
          controller.addOns.value.insert(ind, jj);
        }
      }else{
        if(type == "add"){
          Addons add_on = Addons(
              addonId: id,
              quantity: "1"
          );
          controller.addOns.value.add(add_on);
        }
      }
      controller.addOns.refresh();
    }else{
      if(type == "add"){
        Addons add_on = Addons(
            addonId: id,
            quantity: "1"
        );
        controller.addOns.value.add(add_on);
        controller.addOns.refresh();
      }
    }
    // return quan;
  }

  String checkValue(String? id){
    String quan = "0";
    if(controller.addOns.value.length > 0) {
      var t = controller.addOns.value.where((element) => element.addonId?.trim() == id);
      if (t.length > 0) {
        quan = t.first.quantity!;
      }
    }
    return quan;
  }

  BottomSheet AddCartBottomSheet(context, int productIndex, int foodIndex) => BottomSheet(
      onClosing: () {},
      // constraints: BoxConstraints(
      //   minHeight: MediaQuery.of(context).size.height / 1.5,
      // ),
      builder: (context) {

        var temp = controller.cartItems.where((p0) =>
        p0.productId == controller.shopDetailsModel.value.shopItems?[productIndex].products?[foodIndex].itemId
        );

        if(temp.length > 0){
          controller.quantity.value = temp.first.quantity!;
          controller.deliveryOption.value = temp.first.deliveryOption!;
          // controller.addOns.value = temp.first.addOns!;
        } else{
          controller.quantity.value = "0";
          controller.deliveryOption.value = "1";
          controller.addOns.value.clear();
        }

        return Wrap(
          children: [
            Container(
              // height: MediaQuery.of(context).size.height / 3.5,
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                // shrinkWrap: true,
                children: [
                  controller.shopDetailsModel.value.shopItems![productIndex].products![foodIndex].addon!.length > 0 ?
                  Container(
                    margin: EdgeInsetsDirectional.only(top: 30.0),
                    child: Column(
                      children: [
                        ListTile(
                          title: Text(
                            "Add on",
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                          ),
                          trailing: Text(
                            "Select atleast one",
                          ),
                        ),
                        getAddonsWidget(productIndex, foodIndex),
                        SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  ) : Container(),


                  Container(
                    margin: EdgeInsetsDirectional.only(bottom: 20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Obx(() => SizedBox(
                          // width: MediaQuery.of(context).size.width / 2,
                          height: 50.0,
                          child: Center(
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Color(0xddFFFFFF),
                                  border: Border.all(
                                      color: AppColors.primaryColor,
                                      width: 1.0),
                                  borderRadius:
                                  BorderRadius.circular(4.0)),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment:
                                MainAxisAlignment.spaceAround,
                                children: <Widget>[
                                  GestureDetector(
                                      onTap: () {
                                        if(controller.quantity.value != "0") {
                                          int value = int.parse(
                                              controller.quantity.value);
                                          value--;
                                          controller.quantity.value = value.toString();
                                        }
                                      },
                                      child: Container(
                                          width: 20.0,
                                          child: Center(
                                              child: Text(
                                                '-',
                                                style: TextStyle(
                                                    fontSize: 22.0,
                                                    fontWeight:
                                                    FontWeight.bold,
                                                    color: AppColors
                                                        .primaryColor,
                                                    decoration:
                                                    TextDecoration
                                                        .none),
                                              )))),
                                  Container(
                                    child: Center(
                                        child: Text(
                                          '${controller.quantity.value}',
                                          style: TextStyle(
                                              fontSize: 18.0,
                                              fontWeight: FontWeight.w600,
                                              color:
                                              AppColors.primaryColor,
                                              decoration:
                                              TextDecoration.none),
                                        )),
                                  ),
                                  GestureDetector(
                                      onTap: () {
                                        int value = int.parse(
                                            controller.quantity.value);
                                        value++;
                                        controller.quantity.value = value.toString();
                                      },
                                      child: Container(
                                          width: 20.0,
                                          child: Center(
                                              child: Text(
                                                '+',
                                                style: TextStyle(
                                                    fontSize: 22.0,
                                                    fontWeight:
                                                    FontWeight.bold,
                                                    color: AppColors
                                                        .primaryColor,
                                                    decoration:
                                                    TextDecoration
                                                        .none),
                                              )))),
                                ],
                              ),
                            ),
                          ),
                        )),

                        SizedBox(
                          height: 10,
                        ),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                              onPressed: () {
                                controller.updateCart(context, productIndex, foodIndex);
                                // updateCount(1);
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.shopping_cart_outlined),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Text("Add to cart"),
                                ],
                              )),
                        ),
                      ],
                    ),
                  )



                ],
              ),
            ),
          ],
        );
      });

  @override
  navigateScreen(Screens screen, String param) {
    if(screen == Screens.goBack){
      Get.back();
    }
    else if(screen == Screens.cartDetails){
      Get.to(() =>
          CartScreen(from: "product"),
          transition: Transition.rightToLeft);
    }
  }
}

class Addons{
  String? addonId;
  String? quantity;
  String? addOnName;
  String? addOnPrice;
  Addons({this.addonId = "", this.quantity, this.addOnName = "", this.addOnPrice = ""});
}

class CartItems{
  String? productId;
  String? quantity;
  String? deliveryOption;
  List<Addons>? addOns;

  CartItems({this.productId, this.quantity, this.addOns, this.deliveryOption});

}