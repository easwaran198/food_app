class OffersModel {
  String? success;
  String? error;
  List<Offers>? offers;

  OffersModel({this.success, this.error, this.offers});

  OffersModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    error = json['error'];
    if (json['offers'] != null) {
      offers = <Offers>[];
      json['offers'].forEach((v) {
        offers!.add(new Offers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    if (this.offers != null) {
      data['offers'] = this.offers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Offers {
  String? offerId;
  String? offerName;
  String? offerOn;
  String? offerImage;
  String? offerIn;
  String? minOrder;
  String? maxDiscount;
  String? offerDetails;
  String? status;

  Offers(
      {this.offerId,
        this.offerName,
        this.offerOn,
        this.offerImage,
        this.offerIn,
        this.minOrder,
        this.maxDiscount,
        this.offerDetails,
        this.status});

  Offers.fromJson(Map<String, dynamic> json) {
    offerId = json['offer_id'];
    offerName = json['offer_name'];
    offerOn = json['offer_on'];
    offerImage = json['offer_image'];
    offerIn = json['offer_in'];
    minOrder = json['min_order'];
    maxDiscount = json['max_discount'];
    offerDetails = json['offer_details'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['offer_id'] = this.offerId;
    data['offer_name'] = this.offerName;
    data['offer_on'] = this.offerOn;
    data['offer_image'] = this.offerImage;
    data['offer_in'] = this.offerIn;
    data['min_order'] = this.minOrder;
    data['max_discount'] = this.maxDiscount;
    data['offer_details'] = this.offerDetails;
    data['status'] = this.status;
    return data;
  }
}
