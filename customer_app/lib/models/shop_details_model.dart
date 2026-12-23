class ShopDetailsModel {
  String? success;
  String? error;
  String? shopId;
  String? shopName;
  String? shopAddress;
  String? shopContactno;
  String? shoImage;
  String? shopTypes;
  List<ShopItems>? shopItems;
  String? isReviewd;
  String? restaurantReview;
  String? driverReview;

  ShopDetailsModel(
      {this.success,
        this.error,
        this.shopId,
        this.shopName,
        this.shopAddress,
        this.shopContactno,
        this.shoImage,
        this.shopTypes,
        this.shopItems,
      this.isReviewd,
      this.restaurantReview,
      this.driverReview});

  ShopDetailsModel.fromJson(Map<String, dynamic> json) {
    success = json['success']?.toString();
    error = json['error']?.toString();
    shopId = json['shop_id']?.toString();
    shopName = json['shop_name']?.toString();
    shopAddress = json['shop_address']?.toString();
    shopContactno = json['shop_contactno']?.toString();
    shoImage = json['sho_image']?.toString();
    shopTypes = json['shop_types']?.toString();
    isReviewd = json['isReviewd']?.toString();
    restaurantReview = json['restaurantReview']?.toString();
    driverReview = json['driverReview']?.toString();
    if (json['shop_items'] != null) {
      shopItems = <ShopItems>[];
      json['shop_items'].forEach((v) {
        shopItems!.add(new ShopItems.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    data['shop_id'] = this.shopId;
    data['shop_name'] = this.shopName;
    data['shop_address'] = this.shopAddress;
    data['shop_contactno'] = this.shopContactno;
    data['sho_image'] = this.shoImage;
    data['shop_types'] = this.shopTypes;
    data['isReviewd'] = this.isReviewd;
    data['restaurantReview'] = this.restaurantReview;
    data['driverReview'] = this.driverReview;
    if (this.shopItems != null) {
      data['shop_items'] = this.shopItems!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ShopItems {
  String? categoryId;
  String? categoryName;
  String? order;
  List<Subcategory>? subcategory;
  List<Products>? products;

  ShopItems(
      {this.categoryId,
        this.categoryName,
        this.order,
        this.subcategory,
        this.products});

  ShopItems.fromJson(Map<String, dynamic> json) {
    categoryId = json['category_id']?.toString();
    categoryName = json['category_name']?.toString();
    order = json['order']?.toString();
    if (json['subcategory'] != null) {
      subcategory = <Subcategory>[];
      json['subcategory'].forEach((v) {
        subcategory!.add(new Subcategory.fromJson(v));
      });
    }
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(new Products.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['category_id'] = this.categoryId;
    data['category_name'] = this.categoryName;
    data['order'] = this.order;
    if (this.subcategory != null) {
      data['subcategory'] = this.subcategory!.map((v) => v.toJson()).toList();
    }
    if (this.products != null) {
      data['products'] = this.products!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Subcategory {
  String? subcategoryId;
  String? subcategoryName;
  String? categoryId;
  String? categoryName;
  String? order;

  Subcategory(
      {this.subcategoryId,
        this.subcategoryName,
        this.categoryId,
        this.categoryName,
        this.order});

  Subcategory.fromJson(Map<String, dynamic> json) {
    subcategoryId = json['subcategory_id']?.toString();
    subcategoryName = json['subcategory_name']?.toString();
    categoryId = json['category_id']?.toString();
    categoryName = json['category_name']?.toString();
    order = json['order']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['subcategory_id'] = this.subcategoryId;
    data['subcategory_name'] = this.subcategoryName;
    data['category_id'] = this.categoryId;
    data['category_name'] = this.categoryName;
    data['order'] = this.order;
    return data;
  }
}

class Products {
  String? itemId;
  String? itemName;
  String? categoryId;
  String? categoryName;
  String? subcategoryId;
  String? subcategoryName;
  String? itemImage;
  String? itemDesc;
  String? availablity;
  String? price;
  String? receipeType;
  String? discountType;
  String? offerdesc;
  List<Size>? size;
  List<Addon>? addon;

  Products(
      {this.itemId,
        this.itemName,
        this.categoryId,
        this.categoryName,
        this.subcategoryId,
        this.subcategoryName,
        this.itemImage,
        this.itemDesc,
        this.availablity,
        this.price,
        this.receipeType,
        this.discountType,
        this.offerdesc,
        this.size,
        this.addon});

  Products.fromJson(Map<String, dynamic> json) {
    itemId = json['item_id']?.toString();
    itemName = json['item_name']?.toString();
    categoryId = json['category_id']?.toString();
    categoryName = json['category_name']?.toString();
    subcategoryId = json['subcategory_id']?.toString();
    subcategoryName = json['subcategory_name']?.toString();
    itemImage = json['item_image']?.toString();
    itemDesc = json['item_desc']?.toString();
    availablity = json['availablity']?.toString();
    price = json['price']?.toString();
    receipeType = json['receipe_type']?.toString();
    discountType = json['discount_type']?.toString();
    offerdesc = json['offerdesc']?.toString();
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
    data['item_id'] = this.itemId;
    data['item_name'] = this.itemName;
    data['category_id'] = this.categoryId;
    data['category_name'] = this.categoryName;
    data['subcategory_id'] = this.subcategoryId;
    data['subcategory_name'] = this.subcategoryName;
    data['item_image'] = this.itemImage;
    data['item_desc'] = this.itemDesc;
    data['availablity'] = this.availablity;
    data['price'] = this.price;
    data['receipe_type'] = this.receipeType;
    data['discount_type'] = this.discountType;
    data['offerdesc'] = this.offerdesc;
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
    unitId = json['unit_id']?.toString();
    unit = json['unit']?.toString();
    price = json['price']?.toString();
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
  String? addonQuantity;

  Addon({this.addonId, this.addon, this.price, this.addonQuantity});

  Addon.fromJson(Map<String, dynamic> json) {
    addonId = json['addon_id']?.toString();
    addon = json['addon']?.toString();
    price = json['price']?.toString();
    addonQuantity = json['addon_qty']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['addon_id'] = this.addonId;
    data['addon'] = this.addon;
    data['price'] = this.price;
    data['addon_qty'] = this.addonQuantity;
    return data;
  }
}
