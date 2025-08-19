class UserModel {
  bool? success;
  String? message;
  String? token;
  UserData? user;
  Map<String, dynamic>? errors;

  UserModel({this.success, this.message, this.token, this.user,this.errors});

  UserModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    token = json['token'];
    user = json['user'] != null ? new UserData.fromJson(json['user']) : null;
    errors = json['errors'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = success;
    data['message'] = message;
    data['token'] = token;
    data['errors'] = errors;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class UserData {
  int? id;
  String? name;
  String? email;
  Null? emailVerifiedAt;
  String? createdAt;
  String? updatedAt;
  String? mobileNumber;
  Null? googleId;
  String? role;
  Null? emailVerifyToken;
  Null? forgotPassToken;
  Null? image;
  Null? facebookId;
  Null? appleId;
  String? lat;
  String? long;
  String? location;
  Null? category;
  Null? likedEvents;
  int? pushNotification;
  int? emailNotification;

  UserData(
      {this.id,
        this.name,
        this.email,
        this.emailVerifiedAt,
        this.createdAt,
        this.updatedAt,
        this.mobileNumber,
        this.googleId,
        this.role,
        this.emailVerifyToken,
        this.forgotPassToken,
        this.image,
        this.facebookId,
        this.appleId,
        this.lat,
        this.long,
        this.location,
        this.category,
        this.likedEvents,
        this.pushNotification,
        this.emailNotification});

  UserData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    mobileNumber = json['mobile_number'];
    googleId = json['google_id'];
    role = json['role'];
    emailVerifyToken = json['email_verify_token'];
    forgotPassToken = json['forgot_pass_token'];
    image = json['image'];
    facebookId = json['facebook_id'];
    appleId = json['apple_id'];
    lat = json['lat'];
    long = json['long'];
    location = json['location'];
    category = json['category'];
    likedEvents = json['liked_events'];
    pushNotification = json['push_notification'];
    emailNotification = json['email_notification'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['email_verified_at'] = emailVerifiedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['mobile_number'] = mobileNumber;
    data['google_id'] = googleId;
    data['role'] = role;
    data['email_verify_token'] = emailVerifyToken;
    data['forgot_pass_token'] = forgotPassToken;
    data['image'] = image;
    data['facebook_id'] = facebookId;
    data['apple_id'] = appleId;
    data['lat'] = lat;
    data['long'] = long;
    data['location'] = location;
    data['category'] = category;
    data['liked_events'] = likedEvents;
    data['push_notification'] = pushNotification;
    data['email_notification'] = emailNotification;
    return data;
  }
}
