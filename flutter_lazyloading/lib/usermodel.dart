class Customer {
  final String id;
  final String name;
  final String? email;
  final String? phone;
  final String? pan;
  final String? createdBy;
  final String? photoUrl;

  Customer({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.pan,
    this.createdBy,
    this.photoUrl,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['_id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Unknown',


      email: (json['emails'] != null && json['emails'].isNotEmpty)
          ? json['emails'][0].toString()
          : null,

      phone: (json['phones'] != null && json['phones'].isNotEmpty)
          ? json['phones'][0]['phone'].toString()
          : null,

      pan: json['pan_number']?.toString(),
      createdBy: json['created_by']?.toString(),


      photoUrl: (json['images'] != null && json['images'].isNotEmpty)
          ? json['images'][0].toString()
          : null,
    );
  }
}
