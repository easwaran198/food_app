class GetSubCategory {
  String? success;
  String? error;
  List<SubCategoryList>? subCategoryList;

  GetSubCategory({this.success, this.error, this.subCategoryList});

  GetSubCategory.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    error = json['error'];
    if (json['list'] != null) {
      subCategoryList = <SubCategoryList>[];
      json['list'].forEach((v) {
        subCategoryList!.add(new SubCategoryList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    if (this.subCategoryList != null) {
      data['list'] = this.subCategoryList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SubCategoryList {
  String? id;
  String? categoryId;
  String? categoryName;
  String? order;
  List<Subcategory>? subcategory;

  SubCategoryList(
      {this.id,
        this.categoryId,
        this.categoryName,
        this.order,
        this.subcategory});

  SubCategoryList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    categoryId = json['category_id'];
    categoryName = json['category_name'];
    order = json['order'];
    if (json['subcategory'] != null) {
      subcategory = [];
      json['subcategory'].forEach((v) {
        subcategory!.add(Subcategory.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['category_id'] = this.categoryId;
    data['category_name'] = this.categoryName;
    data['order'] = this.order;
    if (this.subcategory != null) {
      data['subcategory'] = this.subcategory!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Subcategory {
  String? subcategoryId;
  String? categoryId;
  String? categoryName;
  String? subcategoryName;
  String? order;

  Subcategory(
      {this.subcategoryId,
        this.categoryId,
        this.categoryName,
        this.subcategoryName,
        this.order});

  Subcategory.fromJson(Map<String, dynamic> json) {
    subcategoryId = json['subcategory_id'];
    categoryId = json['category_id'];
    categoryName = json['category_name'];
    subcategoryName = json['subcategory_name'];
    order = json['order'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['subcategory_id'] = this.subcategoryId;
    data['category_id'] = this.categoryId;
    data['category_name'] = this.categoryName;
    data['subcategory_name'] = this.subcategoryName;
    data['order'] = this.order;
    return data;
  }
}
