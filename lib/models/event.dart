class Event {
  final String id;
  final String title;
  final String description;
  final String location;
  final String date;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.date,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'].toString(),
      title: json['title'],
      description: json['description'],
      location: json['location'],
      date: json['event_date'],
    );
  }
}
//covert json to dart