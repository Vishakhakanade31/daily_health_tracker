class ActivityModel {
  final int id;
  final String title;

  ActivityModel({required this.id, required this.title});

  factory ActivityModel.fromJson(Map<String, dynamic> json) {
    return ActivityModel(id: json['id'], title: json['title']);
  }
}
