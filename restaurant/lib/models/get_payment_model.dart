class GetPaymentList {
  String? success;
  String? error;
  List<Payments>? payments;

  GetPaymentList({this.success, this.error, this.payments});

  GetPaymentList.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    error = json['error'];
    if (json['payments'] != null) {
      payments = <Payments>[];
      json['payments'].forEach((v) {
        payments!.add(new Payments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    if (this.payments != null) {
      data['payments'] = this.payments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Payments {
  String? orderId;
  String? orderDate;
  String? orderNo;
  String? amount;
  String? orderStatus;

  Payments(
      {this.orderId,
        this.orderDate,
        this.orderNo,
        this.amount,
        this.orderStatus});

  Payments.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    orderDate = json['order_date'];
    orderNo = json['order_no'];
    amount = json['amount'];
    orderStatus = json['order_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['order_id'] = this.orderId;
    data['order_date'] = this.orderDate;
    data['order_no'] = this.orderNo;
    data['amount'] = this.amount;
    data['order_status'] = this.orderStatus;
    return data;
  }
}
