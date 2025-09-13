class UserModel {
  bool? success;
  String? token;
  String? message;
  User? user;

  UserModel({this.success, this.token, this.message, this.user});

  UserModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    token = json['token'];
    message = json['message'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['token'] = this.token;
    data['message'] = this.message;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  String? sId;
  String? email;
  String? name;
  bool? isVerified;
  String? verificationToken;
  String? verificationTokenExpiresAt;
  String? lastLogin;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? resetPasswordExpiresAt;
  String? resetPasswordToken;

  User(
      {this.sId,
        this.email,
        this.name,
        this.isVerified,
        this.verificationToken,
        this.verificationTokenExpiresAt,
        this.lastLogin,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.resetPasswordExpiresAt,
        this.resetPasswordToken});

  User.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    email = json['email'];
    name = json['name'];
    isVerified = json['isVerified'];
    verificationToken = json['verificationToken'];
    verificationTokenExpiresAt = json['verificationTokenExpiresAt'];
    lastLogin = json['lastLogin'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    resetPasswordExpiresAt = json['resetPasswordExpiresAt'];
    resetPasswordToken = json['resetPasswordToken'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['email'] = this.email;
    data['name'] = this.name;
    data['isVerified'] = this.isVerified;
    data['verificationToken'] = this.verificationToken;
    data['verificationTokenExpiresAt'] = this.verificationTokenExpiresAt;
    data['lastLogin'] = this.lastLogin;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['resetPasswordExpiresAt'] = this.resetPasswordExpiresAt;
    data['resetPasswordToken'] = this.resetPasswordToken;
    return data;
  }
}
