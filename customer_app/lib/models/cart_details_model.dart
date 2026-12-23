class CartDetails {
  String? success;
  String? error;
  String? vendorId;
  String? totalDistance;
  String? minOrderAmt;
  int? cod;
  int? onlinePayment;
  dynamic? subTotal;
  dynamic? itemGst;
  dynamic? deliverychargeGst;
  dynamic? taxAmt;
  dynamic? packingCharge;
  dynamic? deliverycharge;
  dynamic? grandTotal;
  dynamic? free_shipping;
  List<Cart>? cart;

  CartDetails(
      {this.success,
        this.error,
        this.vendorId,
        this.totalDistance,
        this.minOrderAmt,
        this.subTotal,
        this.itemGst,
        this.deliverychargeGst,
        this.taxAmt,
        this.cod,
        this.onlinePayment,
        this.packingCharge,
        this.deliverycharge,
        this.grandTotal,
        this.free_shipping,
        this.cart});

  CartDetails.fromJson(Map<String, dynamic> json) {
    success = json['success']?.toString();
    error = json['error']?.toString();
    vendorId = json['vendor_id']?.toString();
    totalDistance = json['total_distance']?.toString();
    minOrderAmt = json['min_order_amt']?.toString();
    subTotal = json['sub_total']?.toString();
    itemGst = json['item_gst']?.toString();
    cod = json['cod'];
    onlinePayment = json['onlinepayment'];
    deliverychargeGst = json['deliverycharge_gst']?.toString();
    taxAmt = json['tax_amt']?.toString();
    packingCharge = json['packing_charge']?.toString();
    deliverycharge = json['deliverycharge']?.toString();
    grandTotal = json['grand_total']?.toString();
    free_shipping = json['free_shipping']?.toString();
    if (json['cart'] != null) {
      cart = <Cart>[];
      json['cart'].forEach((v) {
        cart!.add(new Cart.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    data['vendor_id'] = this.vendorId;
    data['total_distance'] = this.totalDistance;
    data['min_order_amt'] = this.minOrderAmt;
    data['sub_total'] = this.subTotal;
    data['item_gst'] = this.itemGst;
    data['cod'] = this.cod;
    data['onlinepayment'] = this.onlinePayment;
    data['deliverycharge_gst'] = this.deliverychargeGst;
    data['tax_amt'] = this.taxAmt;
    data['free_shipping'] = this.free_shipping;
    data['packing_charge'] = this.packingCharge;
    data['deliverycharge'] = this.deliverycharge;
    data['grand_total'] = this.grandTotal;
    if (this.cart != null) {
      data['cart'] = this.cart!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Cart {
  String? cartid;
  String? productid;
  String? productName;
  String? image;
  List<Addon>? addon;
  String? qty;
  String? productprice;
  String? totalPrice;

  Cart(
      {this.cartid,
        this.productid,
        this.productName,
        this.image,
        this.addon,
        this.qty,
        this.productprice,
        this.totalPrice});

  Cart.fromJson(Map<String, dynamic> json) {
    cartid = json['cartid']?.toString();
    productid = json['productid']?.toString();
    productName = json['product_name']?.toString();
    image = json['image']?.toString();
    if (json['addon'] != null) {
      addon = <Addon>[];
      json['addon'].forEach((v) {
        addon!.add(new Addon.fromJson(v));
      });
    }
    qty = json['qty']?.toString();
    productprice = json['productprice']?.toString();
    totalPrice = json['total_price']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cartid'] = this.cartid;
    data['productid'] = this.productid;
    data['product_name'] = this.productName;
    data['image'] = this.image;
    if (this.addon != null) {
      data['addon'] = this.addon!.map((v) => v.toJson()).toList();
    }
    data['qty'] = this.qty;
    data['productprice'] = this.productprice;
    data['total_price'] = this.totalPrice;
    return data;
  }
}

class Addon {
  String? addonid;
  String? addon;
  String? addonprice;
  String? addonQuantity;

  Addon({this.addonid, this.addon, this.addonprice, this.addonQuantity});

  Addon.fromJson(Map<String, dynamic> json) {
    addonid = json['addonid']?.toString();
    addon = json['addon']?.toString();
    addonprice = json['addonprice']?.toString();
    addonQuantity = json['addon_qty']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['addonid'] = this.addonid;
    data['addon'] = this.addon;
    data['addonprice'] = this.addonprice;
    data['addon_qty'] = this.addonQuantity;
    return data;
  }
}
