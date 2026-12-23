class AvailableOffersModel {
  String? success;
  String? error;
  List<Offers>? offers;

  AvailableOffersModel({this.success, this.error, this.offers});

  AvailableOffersModel.fromJson(Map<String, dynamic> json) {
    success = json['success']?.toString();
    error = json['error']?.toString();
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
  String? offerIn;
  String? minOrder;
  String? maxDiscount;
  String? offerDetails;
  String? status;

  Offers(
      {this.offerId,
        this.offerName,
        this.offerOn,
        this.offerIn,
        this.minOrder,
        this.maxDiscount,
        this.offerDetails,
        this.status});

  Offers.fromJson(Map<String, dynamic> json) {
    offerId = json['offer_id']?.toString();
    offerName = json['offer_name']?.toString();
    offerOn = json['offer_on']?.toString();
    offerIn = json['offer_in']?.toString();
    minOrder = json['min_order']?.toString();
    maxDiscount = json['max_discount']?.toString();
    offerDetails = json['offer_details']?.toString();
    status = json['status']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['offer_id'] = this.offerId;
    data['offer_name'] = this.offerName;
    data['offer_on'] = this.offerOn;
    data['offer_in'] = this.offerIn;
    data['min_order'] = this.minOrder;
    data['max_discount'] = this.maxDiscount;
    data['offer_details'] = this.offerDetails;
    data['status'] = this.status;
    return data;
  }
}
