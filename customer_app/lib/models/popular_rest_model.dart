class PopularRestaurantModel {
  String? success;
  String? error;
  List<Popularshop>? popularshop;

  PopularRestaurantModel({this.success, this.error, this.popularshop});

  PopularRestaurantModel.fromJson(Map<String, dynamic> json) {
    success = json['success']?.toString();
    error = json['error']?.toString();
    if (json['popularshop'] != null) {
      popularshop = <Popularshop>[];
      json['popularshop'].forEach((v) {
        popularshop!.add(new Popularshop.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    if (this.popularshop != null) {
      data['popularshop'] = this.popularshop!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Popularshop {
  String? shopId;
  String? name;
  String? image;
  String? types;
  String? rating;
  String? restaurantReview;

  Popularshop({this.shopId, this.name, this.image, this.types, this.rating, this.restaurantReview});

  Popularshop.fromJson(Map<String, dynamic> json) {
    shopId = json['shop_id']?.toString();
    name = json['name']?.toString();
    image = json['image']?.toString();
    types = json['types']?.toString();
    rating = json['rating']?.toString();
    restaurantReview = json['restaurantReview']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shop_id'] = this.shopId;
    data['name'] = this.name;
    data['image'] = this.image;
    data['types'] = this.types;
    data['rating'] = this.rating;
    data['restaurantReview'] = this.restaurantReview;
    return data;
  }
}
