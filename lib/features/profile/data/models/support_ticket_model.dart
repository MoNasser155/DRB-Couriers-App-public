class SupportTicketModel {
  final String? ticketId;
  final String? userId;
  final String? ticketSubject;
  final String? message;
  final bool? isResolved;
  final String? createdAt;
  final String? resolvedAt;

  SupportTicketModel({
    this.ticketId,
    this.userId,
    this.ticketSubject,
    this.message,
    this.isResolved,
    this.createdAt,
    this.resolvedAt,
  });

  Map<String, dynamic> toFireStore() {
    final data = <String, dynamic>{
      'ticketId': ticketId,
      'userId': userId,
      'ticketSubject': ticketSubject,
      'message': message,
      'isResolved': isResolved ?? false,
      'createdAt': createdAt ?? DateTime.now().toUtc().toString(),
      'resolvedAt': resolvedAt,
    };
    return data;
  }

  factory SupportTicketModel.fromFireStore(Map<String, dynamic> data) {
    return SupportTicketModel(
      ticketId: data['ticketId'],
      userId: data['userId'],
      ticketSubject: data['ticketSubject'],
      message: data['message'],
      isResolved: data['isResolved'],
      createdAt: data['createdAt'],
      resolvedAt: data['resolvedAt'],
    );
  }

  SupportTicketModel copyWith({
    String? ticketId,
    String? userId,
    String? ticketSubject,
    String? message,
    bool? isResolved,
    String? createdAt,
    String? resolvedAt,
  }) {
    return SupportTicketModel(
      ticketId: ticketId ?? this.ticketId,
      userId: userId ?? this.userId,
      ticketSubject: ticketSubject ?? this.ticketSubject,
      message: message ?? this.message,
      isResolved: isResolved ?? this.isResolved,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
    );
  }
}
