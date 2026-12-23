import 'package:chinnaas_deliveryboy/model/order_details_model.dart';
import 'package:chinnaas_deliveryboy/model/order_model.dart';

class DeliveryDemoData {
  static bool isDemoMode = false;
  static bool onlineStatus = true;
  static bool notificationStatus = true;

  static final List<OrderDetailsModel> _orders = [
    OrderDetailsModel(
      success: "true",
      customerName: "Arun Kumar",
      customerContactno: "9876501234",
      otp: "4821",
      orderId: "101",
      orderNo: "ORD-1001",
      orderDate: "22 Dec 2026, 03:15 PM",
      orderAmount: "460.00",
      orderStatus: "Assigned to Driver",
      orderedDuration: "10 mins ago",
      paymentMode: "Cash on Delivery",
      deliveryAddress: DeliveryAddress(
        address: "12, Gandhi Nagar, Anna Salai, Chennai - 600002",
        lat: "13.0674",
        long: "80.2376",
      ),
      pickupAddress: DeliveryAddress(
        address: "Spice Garden Restaurant, T. Nagar, Chennai - 600017",
        lat: "13.0418",
        long: "80.2341",
      ),
      items: [
        Items(
          orderId: "101",
          itemId: "1",
          itemName: "Chicken Biryani",
          itemQty: "2",
          itemPrice: "180.00",
          totalPrice: "360.00",
          addon: [
            Addon(addonid: "1", addon: "Raita & Salna", addonQty: "2", addonprice: "0"),
          ],
        ),
        Items(
          orderId: "101",
          itemId: "2",
          itemName: "Tandoori Roti",
          itemQty: "4",
          itemPrice: "25.00",
          totalPrice: "100.00",
          addon: [],
        ),
      ],
    ),
    OrderDetailsModel(
      success: "true",
      customerName: "Priya Dharshini",
      customerContactno: "9840123456",
      otp: "7392",
      orderId: "102",
      orderNo: "ORD-1002",
      orderDate: "22 Dec 2026, 02:50 PM",
      orderAmount: "310.00",
      orderStatus: "Driver Accepted",
      orderedDuration: "25 mins ago",
      paymentMode: "Online Paid (UPI)",
      deliveryAddress: DeliveryAddress(
        address: "45, 2nd Cross Street, Adyar, Chennai - 600020",
        lat: "13.0012",
        long: "80.2565",
      ),
      pickupAddress: DeliveryAddress(
        address: "Madras Kitchen, Mylapore, Chennai - 600004",
        lat: "13.0368",
        long: "80.2676",
      ),
      items: [
        Items(
          orderId: "102",
          itemId: "3",
          itemName: "Paneer Butter Masala",
          itemQty: "1",
          itemPrice: "210.00",
          totalPrice: "210.00",
          addon: [
            Addon(addonid: "2", addon: "Extra Butter", addonQty: "1", addonprice: "20"),
          ],
        ),
        Items(
          orderId: "102",
          itemId: "4",
          itemName: "Butter Naan",
          itemQty: "2",
          itemPrice: "50.00",
          totalPrice: "100.00",
          addon: [],
        ),
      ],
    ),
    OrderDetailsModel(
      success: "true",
      customerName: "Karthik Raja",
      customerContactno: "9789012345",
      otp: "5510",
      orderId: "103",
      orderNo: "ORD-1003",
      orderDate: "22 Dec 2026, 02:20 PM",
      orderAmount: "240.00",
      orderStatus: "Picked Up",
      orderedDuration: "45 mins ago",
      paymentMode: "Cash on Delivery",
      deliveryAddress: DeliveryAddress(
        address: "88, Velachery Main Road, Velachery, Chennai - 600042",
        lat: "12.9815",
        long: "80.2180",
      ),
      pickupAddress: DeliveryAddress(
        address: "Dosa Plaza, Guindy, Chennai - 600032",
        lat: "13.0067",
        long: "80.2206",
      ),
      items: [
        Items(
          orderId: "103",
          itemId: "5",
          itemName: "Ghee Roast Dosa",
          itemQty: "2",
          itemPrice: "120.00",
          totalPrice: "240.00",
          addon: [],
        ),
      ],
    ),
    OrderDetailsModel(
      success: "true",
      customerName: "Meena Sundaram",
      customerContactno: "9444112233",
      otp: "1194",
      orderId: "104",
      orderNo: "ORD-1004",
      orderDate: "22 Dec 2026, 01:10 PM",
      orderAmount: "520.00",
      orderStatus: "Delivered",
      orderedDuration: "2 hours ago",
      paymentMode: "Online Paid (Card)",
      deliveryAddress: DeliveryAddress(
        address: "7, Lake View Road, Nungambakkam, Chennai - 600034",
        lat: "13.0569",
        long: "80.2425",
      ),
      pickupAddress: DeliveryAddress(
        address: "Spice Garden Restaurant, T. Nagar, Chennai - 600017",
        lat: "13.0418",
        long: "80.2341",
      ),
      items: [
        Items(
          orderId: "104",
          itemId: "6",
          itemName: "Mutton Biryani",
          itemQty: "2",
          itemPrice: "260.00",
          totalPrice: "520.00",
          addon: [],
        ),
      ],
    ),
  ];

  static OrderModel getOrdersByType(String orderType) {
    final matching = _orders
        .where((o) => o.orderStatus == orderType)
        .map(
          (o) => OrdersDetails(
            orderid: o.orderId,
            orderNo: o.orderNo,
            customerName: o.customerName,
            totalCost: o.orderAmount,
            orderStatus: o.orderStatus,
            createdTime: o.orderDate,
          ),
        )
        .toList();
    if (matching.isEmpty) {
      return OrderModel(success: "false", error: "true", ordersDetails: []);
    }
    return OrderModel(success: "true", error: null, ordersDetails: matching);
  }

  static OrderDetailsModel getOrderDetails(String orderId) {
    return _orders.firstWhere(
      (o) => o.orderId == orderId,
      orElse: () => _orders.first,
    );
  }

  static bool updateOrderStatus(String orderId, String newStatus) {
    final idx = _orders.indexWhere((o) => o.orderId == orderId);
    if (idx == -1) return false;
    _orders[idx].orderStatus = newStatus;
    return true;
  }
}
