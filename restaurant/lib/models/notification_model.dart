class NotificationModel {
  String? success;
  String? error;
  List<Notifications>? notifications;

  NotificationModel({this.success, this.error, this.notifications});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    error = json['error'];
    if (json['notifications'] != null) {
      notifications = <Notifications>[];
      json['notifications'].forEach((v) {
        notifications!.add(new Notifications.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['error'] = this.error;
    if (this.notifications != null) {
      data['notifications'] =
          this.notifications!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Notifications {
  String? notificationId;
  String? message;
  String? orderno;
  String? orderAmount;

  Notifications(
      {this.notificationId, this.message, this.orderno, this.orderAmount});

  Notifications.fromJson(Map<String, dynamic> json) {
    notificationId = json['notification_id'];
    message = json['message'];
    orderno = json['orderno'];
    orderAmount = json['order_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['notification_id'] = this.notificationId;
    data['message'] = this.message;
    data['orderno'] = this.orderno;
    data['order_amount'] = this.orderAmount;
    return data;
  }
}
