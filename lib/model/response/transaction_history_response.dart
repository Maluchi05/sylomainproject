class TransactionHistoryResponse {
  TransactionHistoryResponse({
      this.success,
      this.data,
      this.pagination,});

  TransactionHistoryResponse.fromJson(dynamic json) {
    success = json['success'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Transaction.fromJson(v));
      });
    }
    pagination = json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null;
  }
  bool? success;
  List<Transaction>? data;
  Pagination? pagination;
TransactionHistoryResponse copyWith({  bool? success,
  List<Transaction>? data,
  Pagination? pagination,
}) => TransactionHistoryResponse(  success: success ?? this.success,
  data: data ?? this.data,
  pagination: pagination ?? this.pagination,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      map['pagination'] = pagination?.toJson();
    }
    return map;
  }

}

class Pagination {
  Pagination({
      this.page, 
      this.limit, 
      this.total, 
      this.totalPages,});

  Pagination.fromJson(dynamic json) {
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    totalPages = json['totalPages'];
  }
  num? page;
  num? limit;
  num? total;
  num? totalPages;
Pagination copyWith({  num? page,
  num? limit,
  num? total,
  num? totalPages,
}) => Pagination(  page: page ?? this.page,
  limit: limit ?? this.limit,
  total: total ?? this.total,
  totalPages: totalPages ?? this.totalPages,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page'] = page;
    map['limit'] = limit;
    map['total'] = total;
    map['totalPages'] = totalPages;
    return map;
  }

}

class Transaction {
  Transaction({
    this.id,
    this.userId,
    this.paymentName,
    this.paymentBank,
    this.paymentAccountNumber,
    this.email,
    this.paymentAmount,
    this.productDetails,
    this.selectedUserType,
    this.proofOfWaybill,
    this.participants,
    this.status,
    this.paymentStatus,
    this.buyerConfirmed,
    this.sellerConfirmed,
    this.payoutReleased,
    this.funded,
    this.paymentBankCode,
    this.buyerWalletId,
    this.sellerWalletId,
    this.locked,
    this.lockedAmount,
    this.messages,
    this.createdAt,
    this.v,
    this.userRole,});

  Transaction.fromJson(dynamic json) {
    id = json['_id'];
    userId = json['userId'] != null ? UserId.fromJson(json['userId']) : null;
    paymentName = json['paymentName'];
    paymentBank = json['paymentBank'];
    paymentAccountNumber = json['paymentAccountNumber'];
    email = json['email'];
    paymentAmount = json['paymentAmount'];
    productDetails = json['productDetails'] != null ? ProductDetails.fromJson(json['productDetails']) : null;
    selectedUserType = json['selectedUserType'];
    proofOfWaybill = json['proofOfWaybill'];
    if (json['participants'] != null) {
      participants = [];
      json['participants'].forEach((v) {
        participants?.add(Participants.fromJson(v));
      });
    }
    status = json['status'];
    paymentStatus = json['paymentStatus'];
    buyerConfirmed = json['buyerConfirmed'];
    sellerConfirmed = json['sellerConfirmed'];
    payoutReleased = json['payoutReleased'];
    funded = json['funded'];
    paymentBankCode = json['paymentBankCode'];
    buyerWalletId = json['buyerWalletId'];
    sellerWalletId = json['sellerWalletId'];
    locked = json['locked'];
    lockedAmount = json['lockedAmount'];
    if (json['messages'] != null) {
      messages = [];
      // json['messages'].forEach((v) {
      //   messages?.add(Dynamic.fromJson(v));
      // });
    }
    createdAt = json['createdAt'];
    v = json['__v'];
    userRole = json['userRole'];
  }
  String? id;
  UserId? userId;
  String? paymentName;
  String? paymentBank;
  String? paymentAccountNumber;
  String? email;
  num? paymentAmount;
  ProductDetails? productDetails;
  String? selectedUserType;
  String? proofOfWaybill;
  List<Participants>? participants;
  String? status;
  String? paymentStatus;
  bool? buyerConfirmed;
  bool? sellerConfirmed;
  bool? payoutReleased;
  bool? funded;
  String? paymentBankCode;
  String? buyerWalletId;
  String? sellerWalletId;
  bool? locked;
  num? lockedAmount;
  List<dynamic>? messages;
  String? createdAt;
  num? v;
  String? userRole;
  Transaction copyWith({  String? id,
    UserId? userId,
    String? paymentName,
    String? paymentBank,
    String? paymentAccountNumber,
    String? email,
    num? paymentAmount,
    ProductDetails? productDetails,
    String? selectedUserType,
    String? proofOfWaybill,
    List<Participants>? participants,
    String? status,
    String? paymentStatus,
    bool? buyerConfirmed,
    bool? sellerConfirmed,
    bool? payoutReleased,
    bool? funded,
    String? paymentBankCode,
    String? buyerWalletId,
    String? sellerWalletId,
    bool? locked,
    num? lockedAmount,
    List<dynamic>? messages,
    String? createdAt,
    num? v,
    String? userRole,
  }) => Transaction(  id: id ?? this.id,
    userId: userId ?? this.userId,
    paymentName: paymentName ?? this.paymentName,
    paymentBank: paymentBank ?? this.paymentBank,
    paymentAccountNumber: paymentAccountNumber ?? this.paymentAccountNumber,
    email: email ?? this.email,
    paymentAmount: paymentAmount ?? this.paymentAmount,
    productDetails: productDetails ?? this.productDetails,
    selectedUserType: selectedUserType ?? this.selectedUserType,
    proofOfWaybill: proofOfWaybill ?? this.proofOfWaybill,
    participants: participants ?? this.participants,
    status: status ?? this.status,
    paymentStatus: paymentStatus ?? this.paymentStatus,
    buyerConfirmed: buyerConfirmed ?? this.buyerConfirmed,
    sellerConfirmed: sellerConfirmed ?? this.sellerConfirmed,
    payoutReleased: payoutReleased ?? this.payoutReleased,
    funded: funded ?? this.funded,
    paymentBankCode: paymentBankCode ?? this.paymentBankCode,
    buyerWalletId: buyerWalletId ?? this.buyerWalletId,
    sellerWalletId: sellerWalletId ?? this.sellerWalletId,
    locked: locked ?? this.locked,
    lockedAmount: lockedAmount ?? this.lockedAmount,
    messages: messages ?? this.messages,
    createdAt: createdAt ?? this.createdAt,
    v: v ?? this.v,
    userRole: userRole ?? this.userRole,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    if (userId != null) {
      map['userId'] = userId?.toJson();
    }
    map['paymentName'] = paymentName;
    map['paymentBank'] = paymentBank;
    map['paymentAccountNumber'] = paymentAccountNumber;
    map['email'] = email;
    map['paymentAmount'] = paymentAmount;
    if (productDetails != null) {
      map['productDetails'] = productDetails?.toJson();
    }
    map['selectedUserType'] = selectedUserType;
    map['proofOfWaybill'] = proofOfWaybill;
    if (participants != null) {
      map['participants'] = participants?.map((v) => v.toJson()).toList();
    }
    map['status'] = status;
    map['paymentStatus'] = paymentStatus;
    map['buyerConfirmed'] = buyerConfirmed;
    map['sellerConfirmed'] = sellerConfirmed;
    map['payoutReleased'] = payoutReleased;
    map['funded'] = funded;
    map['paymentBankCode'] = paymentBankCode;
    map['buyerWalletId'] = buyerWalletId;
    map['sellerWalletId'] = sellerWalletId;
    map['locked'] = locked;
    map['lockedAmount'] = lockedAmount;
    if (messages != null) {
      map['messages'] = messages?.map((v) => v.toJson()).toList();
    }
    map['createdAt'] = createdAt;
    map['__v'] = v;
    map['userRole'] = userRole;
    return map;
  }

}

class Participants {
  Participants({
    this.id,
    this.firstName,
    this.lastName,
    this.email,});

  Participants.fromJson(dynamic json) {
    id = json['_id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
  }
  String? id;
  String? firstName;
  String? lastName;
  String? email;
  Participants copyWith({  String? id,
    String? firstName,
    String? lastName,
    String? email,
  }) => Participants(  id: id ?? this.id,
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    email: email ?? this.email,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['firstName'] = firstName;
    map['lastName'] = lastName;
    map['email'] = email;
    return map;
  }

}

class ProductDetails {
  ProductDetails({
    this.description,
    this.amount,});

  ProductDetails.fromJson(dynamic json) {
    description = json['description'];
    amount = json['amount'];
  }
  String? description;
  num? amount;
  ProductDetails copyWith({  String? description,
    num? amount,
  }) => ProductDetails(  description: description ?? this.description,
    amount: amount ?? this.amount,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['description'] = description;
    map['amount'] = amount;
    return map;
  }

}

class UserId {
  UserId({
    this.id,
    this.firstName,
    this.lastName,
    this.email,});

  UserId.fromJson(dynamic json) {
    id = json['_id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
  }
  String? id;
  String? firstName;
  String? lastName;
  String? email;
  UserId copyWith({  String? id,
    String? firstName,
    String? lastName,
    String? email,
  }) => UserId(  id: id ?? this.id,
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    email: email ?? this.email,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['firstName'] = firstName;
    map['lastName'] = lastName;
    map['email'] = email;
    return map;
  }

}