class OrdersModel {
  String? success;
  String? error;
  List<Orders>? orders;

  OrdersModel({this.success, this.error, this.orders});

  OrdersModel.fromJson(Map<String, dynamic> json) {
    success = json['success']?.toString();
    error = json['error']?.toString();
    if (json['orders'] != null) {
      orders = <Orders>[];
      json['orders'].forEach((v) {
        orders!.add(new Orders.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    if (this.orders != null) {
      data['orders'] = this.orders!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Orders {
  String? orderId;
  String? shopId;
  String? shopName;
  String? orderNo;
  String? orderStatus;
  String? totalPrice;
  String? isReviewd;
  String? reviewcomment;
  String? restaurantReview;
  String? driverReview;
  String? driver_name;

  Orders(
      {this.orderId,
        this.shopId,
        this.shopName,
        this.orderNo,
        this.orderStatus,
        this.totalPrice,
      this.isReviewd,
      this.reviewcomment,
      this.restaurantReview,
      this.driverReview,
      this.driver_name});

  Orders.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id']?.toString();
    shopId = json["shop_id"];
    shopName = json['shop_name']?.toString();
    orderNo = json['order_no']?.toString();
    orderStatus = json['order_status']?.toString();
    totalPrice = json['total_price']?.toString();
    isReviewd = json['isReviewd']?.toString();
    reviewcomment = json['reviewcomment']?.toString();
    restaurantReview = json['restaurantReview']?.toString();
    driverReview = json['driverReview']?.toString();
    driver_name = json['driver_name']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['order_id'] = this.orderId;
    data['shop_id'] = this.shopId;
    data['shop_name'] = this.shopName;
    data['order_no'] = this.orderNo;
    data['order_status'] = this.orderStatus;
    data['total_price'] = this.totalPrice;
    data['isReviewd'] = this.isReviewd;
    data['reviewcomment'] = this.reviewcomment;
    data['restaurantReview'] = this.restaurantReview;
    data['driverReview'] = this.driverReview;
    data['driver_name'] = this.driver_name;
    return data;
  }
}
