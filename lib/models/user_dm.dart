class UserDM {
  static UserDM? currentUser;
  static const String collectionName = "users";

  String id;
  String name;
  String phoneNumber;
  String email;
  String? image;
  List<String> favoriteEventIds;
  List<Map<String, dynamic>> history;

  UserDM({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.email,
    this.image,
    this.favoriteEventIds = const [],
    this.history = const [],
  });

  factory UserDM.fromJson(Map<String, dynamic> json) {
    return UserDM(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      phoneNumber: json["phoneNumber"] ?? "",
      email: json["email"] ?? "",
      image: json["image"],
      favoriteEventIds: (json["favoriteEventIds"] as List? ?? []).map((e) => e.toString()).toList(),
      history: (json["history"] as List? ?? []).map((e) => Map<String, dynamic>.from(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "phoneNumber": phoneNumber,
      "email": email,
      "image": image,
      "favoriteEventIds": favoriteEventIds,
      "history": history,
    };
  }
}