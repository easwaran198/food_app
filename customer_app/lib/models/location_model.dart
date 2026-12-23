class LocationModel {
  String? success;
  String? error;
  List<Locations>? locations;

  LocationModel({this.success, this.error, this.locations});

  LocationModel.fromJson(Map<String, dynamic> json) {
    success = json['success']?.toString();
    error = json['error']?.toString();
    if (json['locations'] != null) {
      locations = <Locations>[];
      json['locations'].forEach((v) {
        locations!.add(new Locations.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    if (this.locations != null) {
      data['locations'] = this.locations!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Locations {
  String? locationId;
  String? locationType;
  String? location;
  String? lat;
  String? lng;

  Locations(
      {this.locationId, this.locationType, this.location, this.lat, this.lng});

  Locations.fromJson(Map<String, dynamic> json) {
    locationId = json['location_id']?.toString();
    locationType = json['location_type']?.toString();
    location = json['location']?.toString();
    lat = json['lat']?.toString();
    lng = json['lng']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['location_id'] = this.locationId;
    data['location_type'] = this.locationType;
    data['location'] = this.location;
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    return data;
  }
}
