class WalletBalanceResponse {
  WalletBalanceResponse({
      this.success, 
      this.data,});

  WalletBalanceResponse.fromJson(dynamic json) {
    success = json['success'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  bool? success;
  Data? data;
WalletBalanceResponse copyWith({  bool? success,
  Data? data,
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

class Data {
  Data({
      this.wallet,});

  Data.fromJson(dynamic json) {
    wallet = json['wallet'] != null ? Wallet.fromJson(json['wallet']) : null;
  }
  Wallet? wallet;
Data copyWith({  Wallet? wallet,
}) => Data(  wallet: wallet ?? this.wallet,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (wallet != null) {
      map['wallet'] = wallet?.toJson();
    }
    return map;
  }

}

class Wallet {
  Wallet({
      this.balance, 
      this.totalDeposits, 
      this.transactions,});

  Wallet.fromJson(dynamic json) {
    balance = json['balance'];
    totalDeposits = json['totalDeposits'];
    if (json['transactions'] != null) {
      transactions = [];
      json['transactions'].forEach((v) {
        transactions?.add(Transactions.fromJson(v));
      });
    }
  }
  num? balance;
  num? totalDeposits;
  List<Transactions>? transactions;
Wallet copyWith({  num? balance,
  num? totalDeposits,
  List<Transactions>? transactions,
}) => Wallet(  balance: balance ?? this.balance,
  totalDeposits: totalDeposits ?? this.totalDeposits,
  transactions: transactions ?? this.transactions,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['balance'] = balance;
    map['totalDeposits'] = totalDeposits;
    if (transactions != null) {
      map['transactions'] = transactions?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Transactions {
  Transactions({
      this.id, 
      this.type, 
      this.amount, 
      this.status, 
      this.reference, 
      this.paystackReference, 
      this.createdAt, 
      this.metadata,});

  Transactions.fromJson(dynamic json) {
    id = json['_id'];
    type = json['type'];
    amount = json['amount'];
    status = json['status'];
    reference = json['reference'];
    paystackReference = json['paystackReference'];
    createdAt = json['createdAt'];
    metadata = json['metadata'] != null ? Metadata.fromJson(json['metadata']) : null;
  }
  String? id;
  String? type;
  num? amount;
  String? status;
  String? reference;
  String? paystackReference;
  String? createdAt;
  Metadata? metadata;
Transactions copyWith({  String? id,
  String? type,
  num? amount,
  String? status,
  String? reference,
  String? paystackReference,
  String? createdAt,
  Metadata? metadata,
}) => Transactions(  id: id ?? this.id,
  type: type ?? this.type,
  amount: amount ?? this.amount,
  status: status ?? this.status,
  reference: reference ?? this.reference,
  paystackReference: paystackReference ?? this.paystackReference,
  createdAt: createdAt ?? this.createdAt,
  metadata: metadata ?? this.metadata,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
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
      this.retryAttempts,});

  Metadata.fromJson(dynamic json) {
    virtualAccount = json['virtualAccount'] != null ? VirtualAccount.fromJson(json['virtualAccount']) : null;
    paymentGateway = json['paymentGateway'];
    customerEmail = json['customerEmail'];
    virtualAccountId = json['virtualAccountId'];
    reconciledManually = json['reconciledManually'];
    retryAttempts = json['retryAttempts'];
  }
  VirtualAccount? virtualAccount;
  String? paymentGateway;
  String? customerEmail;
  String? virtualAccountId;
  bool? reconciledManually;
  num? retryAttempts;
Metadata copyWith({  VirtualAccount? virtualAccount,
  String? paymentGateway,
  String? customerEmail,
  String? virtualAccountId,
  bool? reconciledManually,
  num? retryAttempts,
}) => Metadata(  virtualAccount: virtualAccount ?? this.virtualAccount,
  paymentGateway: paymentGateway ?? this.paymentGateway,
  customerEmail: customerEmail ?? this.customerEmail,
  virtualAccountId: virtualAccountId ?? this.virtualAccountId,
  reconciledManually: reconciledManually ?? this.reconciledManually,
  retryAttempts: retryAttempts ?? this.retryAttempts,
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