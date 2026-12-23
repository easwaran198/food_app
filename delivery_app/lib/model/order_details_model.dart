class OrderDetailsModel {
  String? success;
  String? error;
  String? customerName;
  String? customerContactno;
  String? otp;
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

  OrderDetailsModel({
    this.success,
    this.error,
    this.customerName,
    this.customerContactno,
    this.otp,
    this.orderId,
    this.orderNo,
    this.orderDate,
    this.orderAmount,
    this.orderStatus,
    this.orderedDuration,
    this.deliveryAddress,
    this.pickupAddress,
    this.paymentMode,
    this.items,
  });

  OrderDetailsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    error = json['error'];
    customerName = json['customer_name'];
    customerContactno = json['customer_contactno'];
    otp = json['otp'];
    orderId = json['order_id'];
    orderNo = json['order_no'];
    orderDate = json['order_date'];
    orderAmount = json['order_amount'];
    orderStatus = json['order_status'];
    orderedDuration = json['ordered_duration'];
    deliveryAddress = json['delivery_address'] != null
        ? DeliveryAddress.fromJson(json['delivery_address'])
        : null;
    pickupAddress = json['pickup_address'] != null
        ? DeliveryAddress.fromJson(json['pickup_address'])
        : null;
    paymentMode = json['payment_mode'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['error'] = error;
    data['customer_name'] = customerName;
    data['customer_contactno'] = customerContactno;
    data['otp'] = otp;
    data['order_id'] = orderId;
    data['order_no'] = orderNo;
    data['order_date'] = orderDate;
    data['order_amount'] = orderAmount;
    data['order_status'] = orderStatus;
    data['ordered_duration'] = orderedDuration;
    if (deliveryAddress != null) {
      data['delivery_address'] = deliveryAddress!.toJson();
    }
    if (pickupAddress != null) {
      data['pickup_address'] = pickupAddress!.toJson();
    }
    data['payment_mode'] = paymentMode;
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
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
    address = json['address'];
    lat = json['lat'];
    long = json['long'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['address'] = address;
    data['lat'] = lat;
    data['long'] = long;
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

  Items({
    this.orderId,
    this.itemId,
    this.itemImage,
    this.itemName,
    this.itemQty,
    this.itemPrice,
    this.addon,
    this.totalPrice,
  });

  Items.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    itemId = json['item_id'];
    itemImage = json['item_image'];
    itemName = json['item_name'];
    itemQty = json['item_qty'];
    itemPrice = json['item_price'];
    if (json['addon'] != null) {
      addon = <Addon>[];
      json['addon'].forEach((v) {
        addon!.add(Addon.fromJson(v));
      });
    }
    totalPrice = json['total_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['order_id'] = orderId;
    data['item_id'] = itemId;
    data['item_image'] = itemImage;
    data['item_name'] = itemName;
    data['item_qty'] = itemQty;
    data['item_price'] = itemPrice;
    if (addon != null) {
      data['addon'] = addon!.map((v) => v.toJson()).toList();
    }
    data['total_price'] = totalPrice;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['addonid'] = addonid;
    data['addon'] = addon;
    data['addon_qty'] = addonQty;
    data['addonprice'] = addonprice;
    return data;
  }
}
