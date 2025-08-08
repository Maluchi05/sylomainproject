class WalletBalanceResponse {
  WalletBalanceResponse({
      this.success, 
      this.data,});

  WalletBalanceResponse.fromJson(dynamic json) {
    success = json['success'];
    data = json['data'] != null ? WalletData.fromJson(json['data']) : null;
  }
  bool? success;
  WalletData? data;
WalletBalanceResponse copyWith({  bool? success,
  WalletData? data,
}) => WalletBalanceResponse(  success: success ?? this.success,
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

class WalletData {
  WalletData({
      this.user, 
      this.wallet,});

  WalletData.fromJson(dynamic json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    wallet = json['wallet'] != null ? Wallet.fromJson(json['wallet']) : null;
  }
  User? user;
  Wallet? wallet;
WalletData copyWith({  User? user,
  Wallet? wallet,
}) => WalletData(  user: user ?? this.user,
  wallet: wallet ?? this.wallet,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (user != null) {
      map['user'] = user?.toJson();
    }
    if (wallet != null) {
      map['wallet'] = wallet?.toJson();
    }
    return map;
  }

}

class Wallet {
  Wallet({
      this.userId, 
      this.balance, 
      this.totalDeposits, 
      this.currency, 
      this.transactions, 
      this.lastSynced, 
      this.virtualAccount,});

  Wallet.fromJson(dynamic json) {
    userId = json['userId'];
    balance = json['balance'];
    totalDeposits = json['totalDeposits'];
    currency = json['currency'];
    if (json['transactions'] != null) {
      transactions = [];
      json['transactions'].forEach((v) {
        transactions?.add(Transactions.fromJson(v));
      });
    }
    lastSynced = json['lastSynced'];
    virtualAccount = json['virtualAccount'] != null ? VirtualAccount.fromJson(json['virtualAccount']) : null;
  }
  String? userId;
  num? balance;
  num? totalDeposits;
  String? currency;
  List<Transactions>? transactions;
  String? lastSynced;
  VirtualAccount? virtualAccount;
Wallet copyWith({  String? userId,
  num? balance,
  num? totalDeposits,
  String? currency,
  List<Transactions>? transactions,
  String? lastSynced,
  VirtualAccount? virtualAccount,
}) => Wallet(  userId: userId ?? this.userId,
  balance: balance ?? this.balance,
  totalDeposits: totalDeposits ?? this.totalDeposits,
  currency: currency ?? this.currency,
  transactions: transactions ?? this.transactions,
  lastSynced: lastSynced ?? this.lastSynced,
  virtualAccount: virtualAccount ?? this.virtualAccount,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['userId'] = userId;
    map['balance'] = balance;
    map['totalDeposits'] = totalDeposits;
    map['currency'] = currency;
    if (transactions != null) {
      map['transactions'] = transactions?.map((v) => v.toJson()).toList();
    }
    map['lastSynced'] = lastSynced;
    if (virtualAccount != null) {
      map['virtualAccount'] = virtualAccount?.toJson();
    }
    return map;
  }

}


class Transactions {
  Transactions({
      this.type, 
      this.amount, 
      this.status, 
      this.reference, 
      this.paystackReference, 
      this.createdAt, 
      this.metadata,});

  Transactions.fromJson(dynamic json) {
    type = json['type'];
    amount = json['amount'];
    status = json['status'];
    reference = json['reference'];
    paystackReference = json['paystackReference'];
    createdAt = json['createdAt'];
    metadata = json['metadata'] != null ? Metadata.fromJson(json['metadata']) : null;
  }
  String? type;
  num? amount;
  String? status;
  String? reference;
  String? paystackReference;
  String? createdAt;
  Metadata? metadata;
Transactions copyWith({  String? type,
  num? amount,
  String? status,
  String? reference,
  String? paystackReference,
  String? createdAt,
  Metadata? metadata,
}) => Transactions(  type: type ?? this.type,
  amount: amount ?? this.amount,
  status: status ?? this.status,
  reference: reference ?? this.reference,
  paystackReference: paystackReference ?? this.paystackReference,
  createdAt: createdAt ?? this.createdAt,
  metadata: metadata ?? this.metadata,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['type'] = type;
    map['amount'] = amount;
    map['status'] = status;
    map['reference'] = reference;
    map['paystackReference'] = paystackReference;
    map['createdAt'] = createdAt;
    if (metadata != null) {
      map['metadata'] = metadata?.toJson();
    }
    return map;
  }

}

class Metadata {
  Metadata({
      this.virtualAccount, 
      this.paymentGateway, 
      this.customerEmail, 
      this.virtualAccountId, 
      this.reconciledManually, 
      this.retryAttempts, 
      this.reconciledAt,});

  Metadata.fromJson(dynamic json) {
    virtualAccount = json['virtualAccount'] != null ? VirtualAccount.fromJson(json['virtualAccount']) : null;
    paymentGateway = json['paymentGateway'];
    customerEmail = json['customerEmail'];
    virtualAccountId = json['virtualAccountId'];
    reconciledManually = json['reconciledManually'];
    retryAttempts = json['retryAttempts'];
    reconciledAt = json['reconciledAt'];
  }
  VirtualAccount? virtualAccount;
  String? paymentGateway;
  String? customerEmail;
  String? virtualAccountId;
  bool? reconciledManually;
  num? retryAttempts;
  dynamic reconciledAt;
Metadata copyWith({  VirtualAccount? virtualAccount,
  String? paymentGateway,
  String? customerEmail,
  String? virtualAccountId,
  bool? reconciledManually,
  num? retryAttempts,
  dynamic reconciledAt,
}) => Metadata(  virtualAccount: virtualAccount ?? this.virtualAccount,
  paymentGateway: paymentGateway ?? this.paymentGateway,
  customerEmail: customerEmail ?? this.customerEmail,
  virtualAccountId: virtualAccountId ?? this.virtualAccountId,
  reconciledManually: reconciledManually ?? this.reconciledManually,
  retryAttempts: retryAttempts ?? this.retryAttempts,
  reconciledAt: reconciledAt ?? this.reconciledAt,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (virtualAccount != null) {
      map['virtualAccount'] = virtualAccount?.toJson();
    }
    map['paymentGateway'] = paymentGateway;
    map['customerEmail'] = customerEmail;
    map['virtualAccountId'] = virtualAccountId;
    map['reconciledManually'] = reconciledManually;
    map['retryAttempts'] = retryAttempts;
    map['reconciledAt'] = reconciledAt;
    return map;
  }

}

class VirtualAccount {
  VirtualAccount({
      this.accountName, 
      this.accountNumber, 
      this.bankName, 
      this.provider, 
      this.providerReference,});

  VirtualAccount.fromJson(dynamic json) {
    accountName = json['account_name'];
    accountNumber = json['account_number'];
    bankName = json['bank_name'];
    provider = json['provider'];
    providerReference = json['provider_reference'];
  }
  String? accountName;
  String? accountNumber;
  String? bankName;
  String? provider;
  String? providerReference;
VirtualAccount copyWith({  String? accountName,
  String? accountNumber,
  String? bankName,
  String? provider,
  String? providerReference,
}) => VirtualAccount(  accountName: accountName ?? this.accountName,
  accountNumber: accountNumber ?? this.accountNumber,
  bankName: bankName ?? this.bankName,
  provider: provider ?? this.provider,
  providerReference: providerReference ?? this.providerReference,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['account_name'] = accountName;
    map['account_number'] = accountNumber;
    map['bank_name'] = bankName;
    map['provider'] = provider;
    map['provider_reference'] = providerReference;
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
      this.paystackCustomerCode,});

  User.fromJson(dynamic json) {
    id = json['_id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    paystackCustomerCode = json['paystackCustomerCode'];
  }
  String? id;
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? paystackCustomerCode;
User copyWith({  String? id,
  String? firstName,
  String? lastName,
  String? email,
  String? phoneNumber,
  String? paystackCustomerCode,
}) => User(  id: id ?? this.id,
  firstName: firstName ?? this.firstName,
  lastName: lastName ?? this.lastName,
  email: email ?? this.email,
  phoneNumber: phoneNumber ?? this.phoneNumber,
  paystackCustomerCode: paystackCustomerCode ?? this.paystackCustomerCode,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['firstName'] = firstName;
    map['lastName'] = lastName;
    map['email'] = email;
    map['phoneNumber'] = phoneNumber;
    map['paystackCustomerCode'] = paystackCustomerCode;
    return map;
  }

}