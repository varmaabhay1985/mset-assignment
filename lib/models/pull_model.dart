class PullModel {
  String? title;
  String? desc;
  String? username;
  String? date;

  PullModel({this.title, this.desc, this.username, this.date});
  PullModel.fromMap(Map<String, dynamic> map) {
    title = map["title"];
    desc = map["body"];
    username = map["login"];
    date = map["created_at"];
  }
}
