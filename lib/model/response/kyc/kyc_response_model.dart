class KycResponseModel {
  KycResponseModel({
      this.message, 
      this.data, 
      this.code, 
      this.status,});

  KycResponseModel.fromJson(dynamic json) {
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    code = json['code'];
    status = json['status'];
  }
  String? message;
  Data? data;
  String? code;
  String? status;
KycResponseModel copyWith({  String? message,
  Data? data,
  String? code,
  String? status,
}) => KycResponseModel(  message: message ?? this.message,
  data: data ?? this.data,
  code: code ?? this.code,
  status: status ?? this.status,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    map['code'] = code;
    map['status'] = status;
    return map;
  }

}

class Data {
  Data({
      this.userId, 
      this.firstName, 
      this.lastName, 
      this.middleName, 
      this.gender, 
      this.email, 
      this.username, 
      this.dateOfBirth, 
      this.profilePhoto, 
      this.phone, 
      this.governmentIdType, 
      this.governmentIdNumber, 
      this.proofOfAddress, 
      this.stateOfOrigin, 
      this.lgaOfOrigin, 
      this.stateOfResidence, 
      this.lgaOfResidence, 
      this.bvnData, 
      this.verificationStatus,});

  Data.fromJson(dynamic json) {
    userId = json['userId'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    middleName = json['middleName'];
    gender = json['gender'];
    email = json['email'];
    username = json['username'];
    dateOfBirth = json['dateOfBirth'];
    profilePhoto = json['profilePhoto'];
    phone = json['phone'];
    governmentIdType = json['governmentIdType'];
    governmentIdNumber = json['governmentIdNumber'];
    proofOfAddress = json['proofOfAddress'];
    stateOfOrigin = json['stateOfOrigin'];
    lgaOfOrigin = json['lgaOfOrigin'];
    stateOfResidence = json['stateOfResidence'];
    lgaOfResidence = json['lgaOfResidence'];
    bvnData = json['bvnData'] != null ? BvnData.fromJson(json['bvnData']) : null;
    verificationStatus = json['verificationStatus'];
  }
  String? userId;
  String? firstName;
  String? lastName;
  String? middleName;
  String? gender;
  String? email;
  String? username;
  String? dateOfBirth;
  String? profilePhoto;
  String? phone;
  dynamic governmentIdType;
  dynamic governmentIdNumber;
  String? proofOfAddress;
  String? stateOfOrigin;
  String? lgaOfOrigin;
  String? stateOfResidence;
  String? lgaOfResidence;
  BvnData? bvnData;
  String? verificationStatus;
Data copyWith({  String? userId,
  String? firstName,
  String? lastName,
  String? middleName,
  String? gender,
  String? email,
  String? username,
  String? dateOfBirth,
  String? profilePhoto,
  String? phone,
  dynamic governmentIdType,
  dynamic governmentIdNumber,
  String? proofOfAddress,
  String? stateOfOrigin,
  String? lgaOfOrigin,
  String? stateOfResidence,
  String? lgaOfResidence,
  BvnData? bvnData,
  String? verificationStatus,
}) => Data(  userId: userId ?? this.userId,
  firstName: firstName ?? this.firstName,
  lastName: lastName ?? this.lastName,
  middleName: middleName ?? this.middleName,
  gender: gender ?? this.gender,
  email: email ?? this.email,
  username: username ?? this.username,
  dateOfBirth: dateOfBirth ?? this.dateOfBirth,
  profilePhoto: profilePhoto ?? this.profilePhoto,
  phone: phone ?? this.phone,
  governmentIdType: governmentIdType ?? this.governmentIdType,
  governmentIdNumber: governmentIdNumber ?? this.governmentIdNumber,
  proofOfAddress: proofOfAddress ?? this.proofOfAddress,
  stateOfOrigin: stateOfOrigin ?? this.stateOfOrigin,
  lgaOfOrigin: lgaOfOrigin ?? this.lgaOfOrigin,
  stateOfResidence: stateOfResidence ?? this.stateOfResidence,
  lgaOfResidence: lgaOfResidence ?? this.lgaOfResidence,
  bvnData: bvnData ?? this.bvnData,
  verificationStatus: verificationStatus ?? this.verificationStatus,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['userId'] = userId;
    map['firstName'] = firstName;
    map['lastName'] = lastName;
    map['middleName'] = middleName;
    map['gender'] = gender;
    map['email'] = email;
    map['username'] = username;
    map['dateOfBirth'] = dateOfBirth;
    map['profilePhoto'] = profilePhoto;
    map['phone'] = phone;
    map['governmentIdType'] = governmentIdType;
    map['governmentIdNumber'] = governmentIdNumber;
    map['proofOfAddress'] = proofOfAddress;
    map['stateOfOrigin'] = stateOfOrigin;
    map['lgaOfOrigin'] = lgaOfOrigin;
    map['stateOfResidence'] = stateOfResidence;
    map['lgaOfResidence'] = lgaOfResidence;
    if (bvnData != null) {
      map['bvnData'] = bvnData?.toJson();
    }
    map['verificationStatus'] = verificationStatus;
    return map;
  }

}

class BvnData {
  BvnData({
    this.email,
    this.photo,
    this.gender,
    this.lastname,
    this.firstname,
    this.middlename,
    this.lgaOfOrigin,
    this.phoneNumber,
    this.dateOfBirth,
    this.stateOfOrigin,
    this.lgaOfResidence,
    this.residentialAddress,
    this.stateOfResidence,
  });

  BvnData.fromJson(dynamic json) {
    email = json['email'];
    photo = json['photo'];
    gender = json['gender'];
    lastname = json['lastname'];
    firstname = json['firstname'];
    middlename = json['middlename'];
    lgaOfOrigin = json['lgaOfOrigin'];
    phoneNumber = json['phone_number'];
    dateOfBirth = json['date_of_birth'];
    stateOfOrigin = json['state_of_origin']; // Keep one only
    lgaOfResidence = json['lga_of_residence'];
    residentialAddress = json['residentialAddress'];
    stateOfResidence = json['state_of_residence'];
  }

  String? email;
  String? photo;
  String? gender;
  String? lastname;
  String? firstname;
  String? middlename;
  String? lgaOfOrigin;
  String? phoneNumber;
  String? dateOfBirth;
  String? stateOfOrigin;
  String? lgaOfResidence;
  String? residentialAddress;
  String? stateOfResidence;

  BvnData copyWith({
    String? email,
    String? photo,
    String? gender,
    String? lastname,
    String? firstname,
    String? middlename,
    String? lgaOfOrigin,
    String? phoneNumber,
    String? dateOfBirth,
    String? stateOfOrigin,
    String? lgaOfResidence,
    String? residentialAddress,
    String? stateOfResidence,
  }) =>
      BvnData(
        email: email ?? this.email,
        photo: photo ?? this.photo,
        gender: gender ?? this.gender,
        lastname: lastname ?? this.lastname,
        firstname: firstname ?? this.firstname,
        middlename: middlename ?? this.middlename,
        lgaOfOrigin: lgaOfOrigin ?? this.lgaOfOrigin,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        dateOfBirth: dateOfBirth ?? this.dateOfBirth,
        stateOfOrigin: stateOfOrigin ?? this.stateOfOrigin,
        lgaOfResidence: lgaOfResidence ?? this.lgaOfResidence,
        residentialAddress: residentialAddress ?? this.residentialAddress,
        stateOfResidence: stateOfResidence ?? this.stateOfResidence,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['email'] = email;
    map['photo'] = photo;
    map['gender'] = gender;
    map['lastname'] = lastname;
    map['firstname'] = firstname;
    map['middlename'] = middlename;
    map['lgaOfOrigin'] = lgaOfOrigin;
    map['phone_number'] = phoneNumber;
    map['date_of_birth'] = dateOfBirth;
    map['state_of_origin'] = stateOfOrigin;
    map['lga_of_residence'] = lgaOfResidence;
    map['residentialAddress'] = residentialAddress;
    map['state_of_residence'] = stateOfResidence;
    return map;
  }
}
