class RestaurantModel {
  String? success;
  String? error;
  List<Nearbyshop>? nearbyshop;

  RestaurantModel({this.success, this.error, this.nearbyshop});

  RestaurantModel.fromJson(Map<String, dynamic> json) {
    success = json['success']?.toString();
    error = json['error']?.toString();
    if (json['othershop'] != null) {
      nearbyshop = <Nearbyshop>[];
      json['othershop'].forEach((v) {
        nearbyshop!.add(new Nearbyshop.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    if (this.nearbyshop != null) {
      data['othershop'] = this.nearbyshop!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Nearbyshop {
  String? shopId;
  String? name;
  String? image;
  String? types;
  // String? rating;
  // String? distance;
  // String? duration;
  // String? location;
  // String? pricerange;
  String? restaurantReview;
  String? isReviewd;
  String? driverReview;

  Nearbyshop(
      {this.shopId,
        this.name,
        this.image,
        this.types,
        // this.rating,
        // this.distance,
        // this.duration,
        // this.location,
        this.restaurantReview,
        this.driverReview,
        this.isReviewd
        // this.pricerange
      });

  Nearbyshop.fromJson(Map<String, dynamic> json) {
    shopId = json['shop_id']?.toString();
    name = json['name']?.toString();
    image = json['image']?.toString();
    types = json['types']?.toString();
    // rating = json['rating'];
    // distance = json['distance'];
    // duration = json['duration'];
    // location = json['location'];
    restaurantReview = json['restaurantReview']?.toString();
    isReviewd = json['isReviewd']?.toString();
    driverReview = json['driverReview']?.toString();
    // pricerange = json['pricerange'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shop_id'] = this.shopId;
    data['name'] = this.name;
    data['image'] = this.image;
    data['types'] = this.types;
    // data['rating'] = this.rating;
    // data['distance'] = this.distance;
    // data['duration'] = this.duration;
    // data['location'] = this.location;
    data['restaurantReview'] = this.restaurantReview;
    data['isReviewd'] = this.isReviewd;
    data['driverReview'] = this.driverReview;
    // data['pricerange'] = this.pricerange;
    return data;
  }
}
