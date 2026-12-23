class FoodDetailsModel {
  String? success;
  String? error;
  String? itemId;
  String? category;
  String? subcategory;
  String? itemName;
  String? receipeType;
  String? unitType;
  String? qty;
  String? packageCharge;
  String? available;
  String? price;
  String? image;
  String? order;
  String? status;
  List<Size>? size;
  List<Addon>? addon;

  FoodDetailsModel(
      {this.success,
        this.error,
        this.itemId,
        this.category,
        this.subcategory,
        this.itemName,
        this.receipeType,
        this.unitType,
        this.qty,
        this.packageCharge,
        this.available,
        this.price,
        this.image,
        this.order,
        this.status,
        this.size,
        this.addon});

  FoodDetailsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    error = json['error'];
    itemId = json['item_id'];
    category = json['category'];
    subcategory = json['subcategory'];
    itemName = json['item_name'];
    receipeType = json['receipe_type'];
    unitType = json['unit_type'];
    qty = json['qty'];
    packageCharge = json['package_charge'];
    available = json['available'];
    price = json['price'];
    image = json['image'];
    order = json['order'];
    status = json['status'];
    if (json['size'] != null) {
      size = <Size>[];
      json['size'].forEach((v) {
        size!.add(new Size.fromJson(v));
      });
    }
    if (json['addon'] != null) {
      addon = <Addon>[];
      json['addon'].forEach((v) {
        addon!.add(new Addon.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    data['item_id'] = this.itemId;
    data['category'] = this.category;
    data['subcategory'] = this.subcategory;
    data['item_name'] = this.itemName;
    data['receipe_type'] = this.receipeType;
    data['unit_type'] = this.unitType;
    data['qty'] = this.qty;
    data['package_charge'] = this.packageCharge;
    data['available'] = this.available;
    data['price'] = this.price;
    data['image'] = this.image;
    data['order'] = this.order;
    data['status'] = this.status;
    if (this.size != null) {
      data['size'] = this.size!.map((v) => v.toJson()).toList();
    }
    if (this.addon != null) {
      data['addon'] = this.addon!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Size {
  String? unitId;
  String? unit;
  String? price;

  Size({this.unitId, this.unit, this.price});

  Size.fromJson(Map<String, dynamic> json) {
    unitId = json['unit_id'];
    unit = json['unit'];
    price = json['price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['unit_id'] = this.unitId;
    data['unit'] = this.unit;
    data['price'] = this.price;
    return data;
  }
}

class Addon {
  String? addonId;
  String? addon;
  String? price;

  Addon({this.addonId, this.addon, this.price});

  Addon.fromJson(Map<String, dynamic> json) {
    addonId = json['addon_id'];
    addon = json['addon'];
    price = json['price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['addon_id'] = this.addonId;
    data['addon'] = this.addon;
    data['price'] = this.price;
    return data;
  }
}
