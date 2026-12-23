class RestaurantTypeModel {
  String? success;
  String? error;
  List<Types>? types;

  RestaurantTypeModel({this.success, this.error, this.types});

  RestaurantTypeModel.fromJson(Map<String, dynamic> json) {
    success = json['success']?.toString();
    error = json['error']?.toString();
    if (json['types'] != null) {
      types = <Types>[];
      json['types'].forEach((v) {
        types!.add(new Types.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    if (this.types != null) {
      data['types'] = this.types!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Types {
  String? id;
  String? typeName;
  String? img;

  Types({this.id, this.typeName, this.img});

  Types.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString();
    typeName = json['type_name']?.toString();
    img = json['img']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['type_name'] = this.typeName;
    data['img'] = this.img;
    return data;
  }
}
