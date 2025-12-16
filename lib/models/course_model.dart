class Course {
  final String id;
  final String title;
  final String description;
  final String contentType; // video|pdf|ppt|mcq
  final String contentUrl; // public link or storage url


  Course({required this.id, required this.title, required this.description, required this.contentType, required this.contentUrl});


  factory Course.fromMap(String id, Map<String, dynamic> map) {
    return Course(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      contentType: map['contentType'] ?? 'video',
      contentUrl: map['contentUrl'] ?? '',
    );
  }


  Map<String, dynamic> toMap() => {
    'title': title,
    'description': description,
    'contentType': contentType,
    'contentUrl': contentUrl,
  };
}