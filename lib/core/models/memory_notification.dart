class MemoryNotification {
  final String id;
  final DateTime triggerTime;
  final String message;
  final bool isCompleted;

  const MemoryNotification({
    required this.id,
    required this.triggerTime,
    required this.message,
    this.isCompleted = false,
  });

  MemoryNotification copyWith({
    String? id,
    DateTime? triggerTime,
    String? message,
    bool? isCompleted,
  }) {
    return MemoryNotification(
      id: id ?? this.id,
      triggerTime: triggerTime ?? this.triggerTime,
      message: message ?? this.message,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'triggerTime': triggerTime.toIso8601String(),
      'message': message,
      'isCompleted': isCompleted ? 1 : 0, // SQLite boolean format
    };
  }

  factory MemoryNotification.fromJson(Map<String, dynamic> json) {
    return MemoryNotification(
      id: json['id'] as String,
      triggerTime: DateTime.parse(json['triggerTime'] as String),
      message: json['message'] as String,
      isCompleted: (json['isCompleted'] as int) == 1,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is MemoryNotification &&
      other.id == id &&
      other.triggerTime == triggerTime &&
      other.message == message &&
      other.isCompleted == isCompleted;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      triggerTime.hashCode ^
      message.hashCode ^
      isCompleted.hashCode;
  }
}
