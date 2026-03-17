class Journal {
  final String? id;
  final String title;
  final String content;
  final String date;

  Journal({
    this.id,
    required this.title,
    required this.content,
    required this.date,
  });

  factory Journal.fromJson(Map<String, dynamic> json) {
    return Journal(
      id: json['id'],
      title: json['title'],
      content: json['content'],
      date: json['date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'title': title, 'content': content, 'date': date};
  }
}
