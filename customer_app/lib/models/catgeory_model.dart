class GetCategory {
  String? success;
  String? error;
  List<Category>? category;

  GetCategory({this.success, this.error, this.category});

  GetCategory.fromJson(Map<String, dynamic> json) {
    success = json['success']?.toString();
    error = json['error']?.toString();
    if (json['category'] != null) {
      category = <Category>[];
      json['category'].forEach((v) {
        category?.add(new Category.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    if (this.category != null) {
      data['category'] = this.category?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Category {
  String? id;
  String? categoryName;
  String? order;

  Category({this.id, this.categoryName, this.order});

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString();
    categoryName = json['category_name']?.toString();
    order = json['order']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['category_name'] = this.categoryName;
    data['order'] = this.order;
    return data;
  }
}
