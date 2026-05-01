class Farmer {
  final int id;
  final String identifier;
  final String firstname;
  final String lastname;
  final String phone;
  final int creditLimit;
  final int totalOutstanding;

  Farmer({
    required this.id,
    required this.identifier,
    required this.firstname,
    required this.lastname,
    required this.phone,
    required this.creditLimit,
    this.totalOutstanding = 0,
  });

  factory Farmer.fromJson(Map<String, dynamic> json) {
    /* return Farmer(
      id: json['id'],
      identifier: json['identifier'],
      firstname: json['firstname'],
      lastname: json['lastname'],
      phone: json['phone'],
      creditLimit: json['credit_limit'],
      totalOutstanding: json['total_outstanding'] ?? 0,
    ); */
    return Farmer(
      id: int.tryParse(json['id'].toString()) ?? 0,
      identifier: json['identifier'].toString(),
      firstname: json['firstname'].toString(),
      lastname: json['lastname'].toString(),
      phone: json['phone'].toString(),
      creditLimit: int.tryParse(json['credit_limit'].toString()) ?? 0,
      totalOutstanding: int.tryParse(json['total_outstanding'].toString()) ?? 0,
    );
  }
}
