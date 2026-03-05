class Folder {
  final int? id;
  final String folderName;
  final String timestamp;

  Folder({
    this.id,
    required this.folderName,
    required this.timestamp,
  });

  factory Folder.fromMap(Map<String, dynamic> json) => Folder(
        id: json['id'],
        folderName: json['folder_name'],
        timestamp: json['timestamp'],
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'folder_name': folderName,
        'timestamp': timestamp,
      };
}
