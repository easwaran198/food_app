import 'package:restuarant/models/food_details_model.dart' as fd;
import 'package:restuarant/models/food_unit_model.dart';
import 'package:restuarant/models/get_category_model.dart';
import 'package:restuarant/models/get_orders_model.dart' as om;
import 'package:restuarant/models/get_payment_model.dart';
import 'package:restuarant/models/notification_model.dart';
import 'package:restuarant/models/offers_model.dart';
import 'package:restuarant/views/category/subcategory.dart';
import 'package:restuarant/views/menu/fooditems.dart';

class RestaurantDemoData {
  static bool isDemoMode = false;

  static List<Category> categories = [
    Category(id: "1", categoryName: "Biryani", order: "1"),
    Category(id: "2", categoryName: "Starters", order: "2"),
    Category(id: "3", categoryName: "Breads", order: "3"),
    Category(id: "4", categoryName: "Beverages", order: "4"),
  ];

  static List<SubCategoryArray> subCategories = [
    SubCategoryArray(
      id: 1,
      catName: "Biryani",
      catOrder: "1",
      subCatId: 101,
      subName: "Non-Veg Biryani",
      subOrder: "1",
    ),
    SubCategoryArray(
      id: 1,
      catName: "Biryani",
      catOrder: "1",
      subCatId: 102,
      subName: "Veg Biryani",
      subOrder: "2",
    ),
    SubCategoryArray(
      id: 2,
      catName: "Starters",
      catOrder: "2",
      subCatId: 201,
      subName: "Tandoori",
      subOrder: "1",
    ),
    SubCategoryArray(
      id: 3,
      catName: "Breads",
      catOrder: "3",
      subCatId: 301,
      subName: "Naan & Roti",
      subOrder: "1",
    ),
  ];

  static List<FoodItemsList> foodItems = [
    FoodItemsList(
      foodId: "1001",
      foodName: "Chicken Dum Biryani",
      foodImage: "",
      foodStatus: "1",
      availablity: "1",
    ),
    FoodItemsList(
      foodId: "1002",
      foodName: "Paneer Tikka",
      foodImage: "",
      foodStatus: "1",
      availablity: "1",
    ),
    FoodItemsList(
      foodId: "1003",
      foodName: "Butter Naan",
      foodImage: "",
      foodStatus: "1",
      availablity: "1",
    ),
    FoodItemsList(
      foodId: "1004",
      foodName: "Mutton Biryani",
      foodImage: "",
      foodStatus: "0",
      availablity: "0",
    ),
  ];

  static final Map<String, fd.FoodDetailsModel> foodDetailsMap = {
    "1001": fd.FoodDetailsModel(
      success: "true",
      category: "1",
      subcategory: "101",
      itemName: "Chicken Dum Biryani",
      receipeType: "1",
      unitType: "1",
      qty: "1",
      price: "220",
      available: "1,3,4",
      order: "1",
      status: "1",
      image: "",
      size: [],
      addon: [
        fd.Addon(addonId: "1", addon: "Extra Raita", price: "20"),
      ],
    ),
    "1002": fd.FoodDetailsModel(
      success: "true",
      category: "2",
      subcategory: "201",
      itemName: "Paneer Tikka",
      receipeType: "0",
      unitType: "2",
      qty: "1",
      price: "180",
      available: "2,4",
      order: "2",
      status: "1",
      image: "",
      size: [],
      addon: [],
    ),
    "1003": fd.FoodDetailsModel(
      success: "true",
      category: "3",
      subcategory: "301",
      itemName: "Butter Naan",
      receipeType: "0",
      unitType: "1",
      qty: "2",
      price: "50",
      available: "3,4",
      order: "3",
      status: "1",
      image: "",
      size: [],
      addon: [],
    ),
    "1004": fd.FoodDetailsModel(
      success: "true",
      category: "1",
      subcategory: "101",
      itemName: "Mutton Biryani",
      receipeType: "1",
      unitType: "1",
      qty: "1",
      price: "280",
      available: "3,4",
      order: "4",
      status: "0",
      image: "",
      size: [],
      addon: [],
    ),
  };

  static FoodUnitModel unitModel = FoodUnitModel(
    success: "true",
    units: [
      Units(id: "1", unit: "Qty"),
      Units(id: "2", unit: "Plate"),
      Units(id: "3", unit: "Kg"),
    ],
  );

  static List<Offers> offers = [
    Offers(
      offerId: "1",
      offerName: "WELCOME20",
      offerOn: "0",
      offerIn: "1",
      offerDetails: "20% OFF on orders above ₹199",
      minOrder: "199",
      maxDiscount: "100",
      status: "1",
      offerImage: "",
    ),
    Offers(
      offerId: "2",
      offerName: "BIRYANI50",
      offerOn: "1001",
      offerIn: "0",
      offerDetails: "Flat ₹50 OFF on Chicken Dum Biryani",
      minOrder: "200",
      maxDiscount: "50",
      status: "1",
      offerImage: "",
    ),
  ];

  static final List<om.Orders> orders = [
    om.Orders(
      orderId: "501",
      orderNo: "ORD-5001",
      totalPrice: "460.00",
      otp: "4821",
      orderStatus: "Order Placed",
      orderTime: "22 Dec 2026, 03:10 PM",
      items: [
        om.Items(
          orderId: "501",
          itemName: "Chicken Dum Biryani",
          itemQty: "2",
          itemPrice: "220.00",
          totalPrice: "440.00",
          addon: [om.Addon(addonid: "1", addon: "Extra Raita", addonQty: "1", addonprice: "20")],
        ),
      ],
    ),
    om.Orders(
      orderId: "502",
      orderNo: "ORD-5002",
      totalPrice: "280.00",
      otp: "7392",
      orderStatus: "Accepted",
      orderTime: "22 Dec 2026, 02:55 PM",
      items: [
        om.Items(
          orderId: "502",
          itemName: "Paneer Tikka",
          itemQty: "1",
          itemPrice: "180.00",
          totalPrice: "180.00",
          addon: [],
        ),
        om.Items(
          orderId: "502",
          itemName: "Butter Naan",
          itemQty: "2",
          itemPrice: "50.00",
          totalPrice: "100.00",
          addon: [],
        ),
      ],
    ),
    om.Orders(
      orderId: "503",
      orderNo: "ORD-5003",
      totalPrice: "220.00",
      otp: "5510",
      orderStatus: "Ready For Delivery",
      orderTime: "22 Dec 2026, 02:30 PM",
      items: [
        om.Items(
          orderId: "503",
          itemName: "Chicken Dum Biryani",
          itemQty: "1",
          itemPrice: "220.00",
          totalPrice: "220.00",
          addon: [],
        ),
      ],
    ),
    om.Orders(
      orderId: "504",
      orderNo: "ORD-5004",
      totalPrice: "560.00",
      otp: "1194",
      orderStatus: "Completed",
      orderTime: "22 Dec 2026, 01:15 PM",
      items: [
        om.Items(
          orderId: "504",
          itemName: "Mutton Biryani",
          itemQty: "2",
          itemPrice: "280.00",
          totalPrice: "560.00",
          addon: [],
        ),
      ],
    ),
  ];

  static final List<Payments> payments = [
    Payments(
      orderDate: "22 Dec 2026",
      orderNo: "ORD-5004",
      amount: "560.00",
      orderStatus: "Settled",
    ),
    Payments(
      orderDate: "21 Dec 2026",
      orderNo: "ORD-4998",
      amount: "840.00",
      orderStatus: "Settled",
    ),
    Payments(
      orderDate: "20 Dec 2026",
      orderNo: "ORD-4991",
      amount: "320.00",
      orderStatus: "Pending",
    ),
  ];

  static final List<Notifications> notifications = [
    Notifications(
      orderno: "ORD-5001",
      message: "New order received from Arun Kumar",
      orderAmount: "460.00",
    ),
    Notifications(
      orderno: "ORD-5002",
      message: "Driver assigned for ORD-5002",
      orderAmount: "280.00",
    ),
  ];
}
