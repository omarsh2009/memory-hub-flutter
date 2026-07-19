class MemoryAttachment {
  final String id;
  final String fileName;
  final String filePath;
  final String fileType;
  final int sizeInBytes;

  const MemoryAttachment({
    required this.id,
    required this.fileName,
    required this.filePath,
    required this.fileType,
    required this.sizeInBytes,
  });

  MemoryAttachment copyWith({
    String? id,
    String? fileName,
    String? filePath,
    String? fileType,
    int? sizeInBytes,
  }) {
    return MemoryAttachment(
      id: id ?? this.id,
      fileName: fileName ?? this.fileName,
      filePath: filePath ?? this.filePath,
      fileType: fileType ?? this.fileType,
      sizeInBytes: sizeInBytes ?? this.sizeInBytes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fileName': fileName,
      'filePath': filePath,
      'fileType': fileType,
      'sizeInBytes': sizeInBytes,
    };
  }

  factory MemoryAttachment.fromJson(Map<String, dynamic> json) {
    return MemoryAttachment(
      id: json['id'] as String,
      fileName: json['fileName'] as String,
      filePath: json['filePath'] as String,
      fileType: json['fileType'] as String,
      sizeInBytes: json['sizeInBytes'] as int,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is MemoryAttachment &&
      other.id == id &&
      other.fileName == fileName &&
      other.filePath == filePath &&
      other.fileType == fileType &&
      other.sizeInBytes == sizeInBytes;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      fileName.hashCode ^
      filePath.hashCode ^
      fileType.hashCode ^
      sizeInBytes.hashCode;
  }
}
