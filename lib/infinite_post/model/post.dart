class Post {
  final String title;
  final String? body;
  final int id;

  Post({required this.title, required this.body, required this.id});

  static Post fromJson(Map data) {
    return Post(title: data['title'], id: data['id'], body: data['body']);
  }
}
