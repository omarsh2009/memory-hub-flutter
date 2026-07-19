import 'package:flutter/foundation.dart';
import 'dart:convert';

import 'memory_attachment.dart';
import 'memory_category.dart';
import 'memory_notification.dart';

class MemoryItem {
  final String id;
  final String title;
  final String? description;
  final MemoryCategory category;
  
  // Organization & State
  final bool isFavorite;
  final bool isArchived;
  final List<String> tags;
  final DateTime createdAt;
  final DateTime updatedAt;

  // Time & Scheduling
  final DateTime? dueDate;
  final DateTime? startDate;
  final DateTime? endDate;

  // Security & Future Features
  final bool isSecure;
  final List<MemoryAttachment>? attachments;
  final List<MemoryNotification>? notifications;

  // Type-Specific Payload
  final Map<String, dynamic> customData;

  const MemoryItem({
    required this.id,
    required this.title,
    this.description,
    required this.category,
    this.isFavorite = false,
    this.isArchived = false,
    this.tags = const [],
    required this.createdAt,
    required this.updatedAt,
    this.dueDate,
    this.startDate,
    this.endDate,
    this.isSecure = false,
    this.attachments,
    this.notifications,
    this.customData = const {},
  });

  MemoryItem copyWith({
    String? id,
    String? title,
    String? description,
    MemoryCategory? category,
    bool? isFavorite,
    bool? isArchived,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? dueDate,
    DateTime? startDate,
    DateTime? endDate,
    bool? isSecure,
    List<MemoryAttachment>? attachments,
    List<MemoryNotification>? notifications,
    Map<String, dynamic>? customData,
  }) {
    return MemoryItem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
      isArchived: isArchived ?? this.isArchived,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      dueDate: dueDate ?? this.dueDate,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isSecure: isSecure ?? this.isSecure,
      attachments: attachments ?? this.attachments,
      notifications: notifications ?? this.notifications,
      customData: customData ?? this.customData,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category.name,
      'isFavorite': isFavorite ? 1 : 0, // Typical SQLite boolean handling
      'isArchived': isArchived ? 1 : 0,
      'tags': jsonEncode(tags), // Store list as JSON string
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'isSecure': isSecure ? 1 : 0,
      'attachments': attachments != null 
          ? jsonEncode(attachments!.map((e) => e.toJson()).toList()) 
          : null,
      'notifications': notifications != null 
          ? jsonEncode(notifications!.map((e) => e.toJson()).toList()) 
          : null,
      'customData': jsonEncode(customData), // Store dynamic payload as JSON string
    };
  }

  factory MemoryItem.fromJson(Map<String, dynamic> json) {
    // Helper to safely parse dates
    DateTime? parseDate(dynamic value) {
      if (value == null) return null;
      return DateTime.parse(value.toString());
    }

    // Helper to safely parse boolean from SQLite integers
    bool parseBool(dynamic value) {
      if (value is int) return value == 1;
      if (value is bool) return value;
      return false;
    }

    List<MemoryAttachment>? parsedAttachments;
    if (json['attachments'] != null) {
      final List<dynamic> decoded = jsonDecode(json['attachments'] as String);
      parsedAttachments = decoded.map((e) => MemoryAttachment.fromJson(e)).toList();
    }

    List<MemoryNotification>? parsedNotifications;
    if (json['notifications'] != null) {
      final List<dynamic> decoded = jsonDecode(json['notifications'] as String);
      parsedNotifications = decoded.map((e) => MemoryNotification.fromJson(e)).toList();
    }

    return MemoryItem(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      category: MemoryCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => MemoryCategory.other,
      ),
      isFavorite: parseBool(json['isFavorite']),
      isArchived: parseBool(json['isArchived']),
      tags: List<String>.from(jsonDecode(json['tags'] as String)),
      createdAt: parseDate(json['createdAt']) ?? DateTime.now(),
      updatedAt: parseDate(json['updatedAt']) ?? DateTime.now(),
      dueDate: parseDate(json['dueDate']),
      startDate: parseDate(json['startDate']),
      endDate: parseDate(json['endDate']),
      isSecure: parseBool(json['isSecure']),
      attachments: parsedAttachments,
      notifications: parsedNotifications,
      customData: Map<String, dynamic>.from(jsonDecode(json['customData'] as String)),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is MemoryItem &&
      other.id == id &&
      other.title == title &&
      other.description == description &&
      other.category == category &&
      other.isFavorite == isFavorite &&
      other.isArchived == isArchived &&
      listEquals(other.tags, tags) &&
      other.createdAt == createdAt &&
      other.updatedAt == updatedAt &&
      other.dueDate == dueDate &&
      other.startDate == startDate &&
      other.endDate == endDate &&
      other.isSecure == isSecure &&
      listEquals(other.attachments, attachments) &&
      listEquals(other.notifications, notifications) &&
      mapEquals(other.customData, customData);
  }

  @override
  int get hashCode {
    return id.hashCode ^
      title.hashCode ^
      description.hashCode ^
      category.hashCode ^
      isFavorite.hashCode ^
      isArchived.hashCode ^
      tags.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode ^
      dueDate.hashCode ^
      startDate.hashCode ^
      endDate.hashCode ^
      isSecure.hashCode ^
      attachments.hashCode ^
      notifications.hashCode ^
      customData.hashCode;
  }
}
