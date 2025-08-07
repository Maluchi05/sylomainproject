class LoginResponseModel {
  LoginResponseModel({
      this.success, 
      this.message, 
      this.accessToken, 
      this.refreshToken, 
      this.user, 
      this.walletId,});

  LoginResponseModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    accessToken = json['accessToken'];
    refreshToken = json['refreshToken'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    walletId = json['walletId'];
  }
  bool? success;
  String? message;
  String? accessToken;
  String? refreshToken;
  User? user;
  String? walletId;
LoginResponseModel copyWith({  bool? success,
  String? message,
  String? accessToken,
  String? refreshToken,
  User? user,
  String? walletId,
}) => LoginResponseModel(  success: success ?? this.success,
  message: message ?? this.message,
  accessToken: accessToken ?? this.accessToken,
  refreshToken: refreshToken ?? this.refreshToken,
  user: user ?? this.user,
  walletId: walletId ?? this.walletId,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    map['accessToken'] = accessToken;
    map['refreshToken'] = refreshToken;
    if (user != null) {
      map['user'] = user?.toJson();
    }
    map['walletId'] = walletId;
    return map;
  }

}

class User {
  User({
      this.id, 
      this.firstName, 
      this.lastName, 
      this.email, 
      this.phoneNumber, 
      this.dateOfBirth,});

  User.fromJson(dynamic json) {
    id = json['id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    dateOfBirth = json['dateOfBirth'];
  }
  String? id;
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? dateOfBirth;
User copyWith({  String? id,
  String? firstName,
  String? lastName,
  String? email,
  String? phoneNumber,
  String? dateOfBirth,
}) => User(  id: id ?? this.id,
  firstName: firstName ?? this.firstName,
  lastName: lastName ?? this.lastName,
  email: email ?? this.email,
  phoneNumber: phoneNumber ?? this.phoneNumber,
  dateOfBirth: dateOfBirth ?? this.dateOfBirth,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['firstName'] = firstName;
    map['lastName'] = lastName;
    map['email'] = email;
    map['phoneNumber'] = phoneNumber;
    map['dateOfBirth'] = dateOfBirth;
    return map;
  }

}