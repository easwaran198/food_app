class GetOrdersModel {
  String? success;
  String? error;
  List<Orders>? orders;

  GetOrdersModel({this.success, this.error, this.orders});

  GetOrdersModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    error = json['error'];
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
  String? shopName;
  String? otp;
  String? orderNo;
  String? orderStatus;
  String? totalPrice;
  String? orderTime;
  List<Items>? items;

  Orders(
      {this.orderId,
        this.shopName,
        this.otp,
        this.orderNo,
        this.orderStatus,
        this.totalPrice,
        this.orderTime,
        this.items});

  Orders.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    shopName = json['shop_name'];
    otp = json['otp'];
    orderNo = json['order_no'];
    orderStatus = json['order_status'];
    totalPrice = json['total_price'];
    orderTime = json['order_time'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['order_id'] = this.orderId;
    data['shop_name'] = this.shopName;
    data['otp'] = this.otp;
    data['order_no'] = this.orderNo;
    data['order_status'] = this.orderStatus;
    data['total_price'] = this.totalPrice;
    data['order_time'] = this.orderTime;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  String? orderId;
  String? itemName;
  String? itemQty;
  String? itemPrice;
  List<Addon>? addon;
  String? totalPrice;

  Items(
      {this.orderId,
        this.itemName,
        this.itemQty,
        this.itemPrice,
        this.addon,
        this.totalPrice});

  Items.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    itemName = json['item_name'];
    itemQty = json['item_qty'];
    itemPrice = json['item_price'];
    if (json['addon'] != null) {
      addon = <Addon>[];
      json['addon'].forEach((v) {
        addon!.add(new Addon.fromJson(v));
      });
    }
    totalPrice = json['total_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['order_id'] = this.orderId;
    data['item_name'] = this.itemName;
    data['item_qty'] = this.itemQty;
    data['item_price'] = this.itemPrice;
    if (this.addon != null) {
      data['addon'] = this.addon!.map((v) => v.toJson()).toList();
    }
    data['total_price'] = this.totalPrice;
    return data;
  }
}

class Addon {
  String? addonid;
  String? addon;
  String? addonQty;
  String? addonprice;

  Addon({this.addonid, this.addon, this.addonQty, this.addonprice});

  Addon.fromJson(Map<String, dynamic> json) {
    addonid = json['addonid'];
    addon = json['addon'];
    addonQty = json['addon_qty'];
    addonprice = json['addonprice'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['addonid'] = this.addonid;
    data['addon'] = this.addon;
    data['addon_qty'] = this.addonQty;
    data['addonprice'] = this.addonprice;
    return data;
  }
}

