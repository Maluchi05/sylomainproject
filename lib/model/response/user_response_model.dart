class UserResponseModel {
  UserResponseModel({
      this.success, 
      this.data,});

  UserResponseModel.fromJson(dynamic json) {
    success = json['success'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  bool? success;
  Data? data;
UserResponseModel copyWith({  bool? success,
  Data? data,
}) => UserResponseModel(  success: success ?? this.success,
  data: data ?? this.data,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

class Data {
  Data({
      this.user,});

  Data.fromJson(dynamic json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }
  User? user;
Data copyWith({  User? user,
}) => Data(  user: user ?? this.user,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (user != null) {
      map['user'] = user?.toJson();
    }
    return map;
  }

}

class User {
  User({
      this.id, 
      this.firstName, 
      this.lastName, 
      this.email, 
      this.dateOfBirth, 
      this.phoneNumber, 
      this.bank, 
      this.accountNumber, 
      this.avatarSeed, 
      this.createdAt, 
      this.v, 
      this.paystackCustomerCode, 
      this.isAdmin, 
      this.avatarImage,});

  User.fromJson(dynamic json) {
    id = json['_id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
    dateOfBirth = json['dateOfBirth'];
    phoneNumber = json['phoneNumber'];
    bank = json['bank'];
    accountNumber = json['accountNumber'];
    avatarSeed = json['avatarSeed'];
    createdAt = json['createdAt'];
    v = json['__v'];
    paystackCustomerCode = json['paystackCustomerCode'];
    isAdmin = json['isAdmin'];
    avatarImage = json['avatarImage'];
  }
  String? id;
  String? firstName;
  String? lastName;
  String? email;
  String? dateOfBirth;
  String? phoneNumber;
  String? bank;
  String? accountNumber;
  String? avatarSeed;
  String? createdAt;
  num? v;
  String? paystackCustomerCode;
  bool? isAdmin;
  String? avatarImage;
User copyWith({  String? id,
  String? firstName,
  String? lastName,
  String? email,
  String? dateOfBirth,
  String? phoneNumber,
  String? bank,
  String? accountNumber,
  String? avatarSeed,
  String? createdAt,
  num? v,
  String? paystackCustomerCode,
  bool? isAdmin,
  String? avatarImage,
}) => User(  id: id ?? this.id,
  firstName: firstName ?? this.firstName,
  lastName: lastName ?? this.lastName,
  email: email ?? this.email,
  dateOfBirth: dateOfBirth ?? this.dateOfBirth,
  phoneNumber: phoneNumber ?? this.phoneNumber,
  bank: bank ?? this.bank,
  accountNumber: accountNumber ?? this.accountNumber,
  avatarSeed: avatarSeed ?? this.avatarSeed,
  createdAt: createdAt ?? this.createdAt,
  v: v ?? this.v,
  paystackCustomerCode: paystackCustomerCode ?? this.paystackCustomerCode,
  isAdmin: isAdmin ?? this.isAdmin,
  avatarImage: avatarImage ?? this.avatarImage,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['firstName'] = firstName;
    map['lastName'] = lastName;
    map['email'] = email;
    map['dateOfBirth'] = dateOfBirth;
    map['phoneNumber'] = phoneNumber;
    map['bank'] = bank;
    map['accountNumber'] = accountNumber;
    map['avatarSeed'] = avatarSeed;
    map['createdAt'] = createdAt;
    map['__v'] = v;
    map['paystackCustomerCode'] = paystackCustomerCode;
    map['isAdmin'] = isAdmin;
    map['avatarImage'] = avatarImage;
    return map;
  }

}