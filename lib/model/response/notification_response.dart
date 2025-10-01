class NotificationResponse {
  NotificationResponse({
      this.status, 
      this.statusCode, 
      this.message, 
      this.data, 
      this.meta, 
      this.timestamp,});

  NotificationResponse.fromJson(dynamic json) {
    status = json['status'];
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(NotificationData.fromJson(v));
      });
    }
    meta = json['meta'] != null ? NotificationMeta.fromJson(json['meta']) : null;
    timestamp = json['timestamp'];
  }
  String? status;
  num? statusCode;
  String? message;
  List<NotificationData>? data;
  NotificationMeta? meta;
  String? timestamp;
NotificationResponse copyWith({  String? status,
  num? statusCode,
  String? message,
  List<NotificationData>? data,
  NotificationMeta? meta,
  String? timestamp,
}) => NotificationResponse(  status: status ?? this.status,
  statusCode: statusCode ?? this.statusCode,
  message: message ?? this.message,
  data: data ?? this.data,
  meta: meta ?? this.meta,
  timestamp: timestamp ?? this.timestamp,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['statusCode'] = statusCode;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    if (meta != null) {
      map['meta'] = meta?.toJson();
    }
    map['timestamp'] = timestamp;
    return map;
  }

}

class NotificationMeta {
  NotificationMeta({
      this.nextCursor, 
      this.hasMore, 
      this.limit,});

  NotificationMeta.fromJson(dynamic json) {
    nextCursor = json['nextCursor'];
    hasMore = json['hasMore'];
    limit = json['limit'];
  }
  dynamic nextCursor;
  bool? hasMore;
  num? limit;
NotificationMeta copyWith({  dynamic nextCursor,
  bool? hasMore,
  num? limit,
}) => NotificationMeta(  nextCursor: nextCursor ?? this.nextCursor,
  hasMore: hasMore ?? this.hasMore,
  limit: limit ?? this.limit,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['nextCursor'] = nextCursor;
    map['hasMore'] = hasMore;
    map['limit'] = limit;
    return map;
  }

}

class NotificationData {
  NotificationData({
      this.id, 
      this.announcementId, 
      this.userId, 
      this.type, 
      this.title, 
      this.message, 
      this.metadata, 
      this.actions, 
      this.read, 
      this.readAt, 
      this.createdAt,});

  NotificationData.fromJson(dynamic json) {
    id = json['id'];
    announcementId = json['announcementId'];
    userId = json['userId'];
    type = json['type'];
    title = json['title'];
    message = json['message'];
    metadata = json['metadata'] != null ? Metadata.fromJson(json['metadata']) : null;
    if (json['actions'] != null) {
      actions = [];
      json['actions'].forEach((v) {
        actions?.add(Actions.fromJson(v));
      });
    }
    read = json['read'];
    readAt = json['readAt'];
    createdAt = json['createdAt'];
  }
  String? id;
  dynamic announcementId;
  String? userId;
  String? type;
  String? title;
  String? message;
  Metadata? metadata;
  List<Actions>? actions;
  bool? read;
  dynamic readAt;
  String? createdAt;
NotificationData copyWith({  String? id,
  dynamic announcementId,
  String? userId,
  String? type,
  String? title,
  String? message,
  Metadata? metadata,
  List<Actions>? actions,
  bool? read,
  dynamic readAt,
  String? createdAt,
}) => NotificationData(  id: id ?? this.id,
  announcementId: announcementId ?? this.announcementId,
  userId: userId ?? this.userId,
  type: type ?? this.type,
  title: title ?? this.title,
  message: message ?? this.message,
  metadata: metadata ?? this.metadata,
  actions: actions ?? this.actions,
  read: read ?? this.read,
  readAt: readAt ?? this.readAt,
  createdAt: createdAt ?? this.createdAt,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['announcementId'] = announcementId;
    map['userId'] = userId;
    map['type'] = type;
    map['title'] = title;
    map['message'] = message;
    if (metadata != null) {
      map['metadata'] = metadata?.toJson();
    }
    if (actions != null) {
      map['actions'] = actions?.map((v) => v.toJson()).toList();
    }
    map['read'] = read;
    map['readAt'] = readAt;
    map['createdAt'] = createdAt;
    return map;
  }

}

class Actions {
  Actions({
      this.label, 
      this.route, 
      this.method,});

  Actions.fromJson(dynamic json) {
    label = json['label'];
    route = json['route'];
    method = json['method'];
  }
  String? label;
  String? route;
  String? method;
Actions copyWith({  String? label,
  String? route,
  String? method,
}) => Actions(  label: label ?? this.label,
  route: route ?? this.route,
  method: method ?? this.method,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['label'] = label;
    map['route'] = route;
    map['method'] = method;
    return map;
  }

}

class Metadata {
  Metadata({
      this.location, 
      this.ipAddress, 
      this.detectedAt,});

  Metadata.fromJson(dynamic json) {
    location = json['location'];
    ipAddress = json['ipAddress'];
    detectedAt = json['detectedAt'];
  }
  String? location;
  String? ipAddress;
  String? detectedAt;
Metadata copyWith({  String? location,
  String? ipAddress,
  String? detectedAt,
}) => Metadata(  location: location ?? this.location,
  ipAddress: ipAddress ?? this.ipAddress,
  detectedAt: detectedAt ?? this.detectedAt,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['location'] = location;
    map['ipAddress'] = ipAddress;
    map['detectedAt'] = detectedAt;
    return map;
  }

}