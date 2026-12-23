class OrderModel {
  String? success;
  String? error;
  List<OrdersDetails>? ordersDetails;

  OrderModel({this.success, this.error, this.ordersDetails});

  OrderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    error = json['error'];
    if (json['orders_details'] != null) {
      ordersDetails = <OrdersDetails>[];
      json['orders_details'].forEach((v) {
        ordersDetails!.add(OrdersDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['error'] = error;
    if (ordersDetails != null) {
      data['orders_details'] = ordersDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class OrdersDetails {
  String? orderid;
  String? orderNo;
  String? customerName;
  String? totalCost;
  String? orderStatus;
  String? createdTime;

  OrdersDetails({
    this.orderid,
    this.orderNo,
    this.customerName,
    this.totalCost,
    this.orderStatus,
    this.createdTime,
  });

  OrdersDetails.fromJson(Map<String, dynamic> json) {
    orderid = json['orderid'];
    orderNo = json['order_no'];
    customerName = json['customer_name'];
    totalCost = json['total_cost'];
    orderStatus = json['order_status'];
    createdTime = json['created_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['orderid'] = orderid;
    data['order_no'] = orderNo;
    data['customer_name'] = customerName;
    data['total_cost'] = totalCost;
    data['order_status'] = orderStatus;
    data['created_time'] = createdTime;
    return data;
  }
}
