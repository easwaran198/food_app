class OrderDetailsModel {
  String? success;
  String? error;
  String? orderId;
  String? orderNo;
  String? orderDate;
  String? orderAmount;
  String? orderStatus;
  String? orderedDuration;
  DeliveryAddress? deliveryAddress;
  DeliveryAddress? pickupAddress;
  String? paymentMode;
  List<Items>? items;

  OrderDetailsModel(
      {this.success,
        this.error,
        this.orderId,
        this.orderNo,
        this.orderDate,
        this.orderAmount,
        this.orderStatus,
        this.orderedDuration,
        this.deliveryAddress,
        this.pickupAddress,
        this.paymentMode,
        this.items});

  OrderDetailsModel.fromJson(Map<String, dynamic> json) {
    success = json['success']?.toString();
    error = json['error']?.toString();
    orderId = json['order_id']?.toString();
    orderNo = json['order_no']?.toString();
    orderDate = json['order_date']?.toString();
    orderAmount = json['order_amount']?.toString();
    orderStatus = json['order_status']?.toString();
    orderedDuration = json['ordered_duration']?.toString();
    deliveryAddress = json['delivery_address'] != null
        ? new DeliveryAddress.fromJson(json['delivery_address'])
        : null;
    pickupAddress = json['pickup_address'] != null
        ? new DeliveryAddress.fromJson(json['pickup_address'])
        : null;
    paymentMode = json['payment_mode']?.toString();
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    data['order_id'] = this.orderId;
    data['order_no'] = this.orderNo;
    data['order_date'] = this.orderDate;
    data['order_amount'] = this.orderAmount;
    data['order_status'] = this.orderStatus;
    data['ordered_duration'] = this.orderedDuration;
    if (this.deliveryAddress != null) {
      data['delivery_address'] = this.deliveryAddress!.toJson();
    }
    if (this.pickupAddress != null) {
      data['pickup_address'] = this.pickupAddress!.toJson();
    }
    data['payment_mode'] = this.paymentMode;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DeliveryAddress {
  String? address;
  String? lat;
  String? long;

  DeliveryAddress({this.address, this.lat, this.long});

  DeliveryAddress.fromJson(Map<String, dynamic> json) {
    address = json['address']?.toString();
    lat = json['lat']?.toString();
    long = json['long']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['address'] = this.address;
    data['lat'] = this.lat;
    data['long'] = this.long;
    return data;
  }
}

class Items {
  String? orderId;
  String? itemId;
  String? itemImage;
  String? itemName;
  String? itemQty;
  String? itemPrice;
  List<Addon>? addon;
  String? totalPrice;

  Items(
      {this.orderId,
        this.itemId,
        this.itemImage,
        this.itemName,
        this.itemQty,
        this.itemPrice,
        this.addon,
        this.totalPrice});

  Items.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id']?.toString();
    itemId = json['item_id']?.toString();
    itemImage = json['item_image']?.toString();
    itemName = json['item_name']?.toString();
    itemQty = json['item_qty']?.toString();
    itemPrice = json['item_price']?.toString();
    if (json['addon'] != null) {
      addon = <Addon>[];
      json['addon'].forEach((v) {
        addon!.add(new Addon.fromJson(v));
      });
    }
    totalPrice = json['total_price']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['order_id'] = this.orderId;
    data['item_id'] = this.itemId;
    data['item_image'] = this.itemImage;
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
    addonid = json['addonid']?.toString();
    addon = json['addon']?.toString();
    addonQty = json['addon_qty']?.toString();
    addonprice = json['addonprice']?.toString();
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
