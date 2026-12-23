class FoodItemsModel {
  String? success;
  String? error;
  List<Products>? products;

  FoodItemsModel({this.success, this.error, this.products});

  FoodItemsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    error = json['error'];
    if (json['products'] != null) {
      products =  <Products>[];
      json['products'].forEach((v) {
        products!.add(new Products.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    if (this.products != null) {
      data['products'] = this.products!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Products {
  String? productId;
  String? productName;
  String? image;
  String? status;
  String? availablity;

  Products({this.productId, this.productName, this.image, this.status, this.availablity});

  Products.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'];
    productName = json['product_name'];
    image = json['image'];
    status = json['status'];
    availablity = json['availablity'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['product_id'] = this.productId;
    data['product_name'] = this.productName;
    data['image'] = this.image;
    data['status'] = this.status;
    data['availablity'] = this.availablity;
    return data;
  }
}
