class EmployeeModel {
  final int id;
  final String name;
  final String phoneNo;
  final String email;
  final String designation;
  final String joiningDate;
  final String salary;
  final int age;
  final String city;
  final String state;
  final String country;
  final int status;
  final String createdAt;
  final String updatedAt;
  final bool isActive;

  EmployeeModel({
    required this.id,
    required this.name,
    required this.phoneNo,
    required this.email,
    required this.designation,
    required this.joiningDate,
    required this.salary,
    required this.age,
    required this.city,
    required this.state,
    required this.country,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
  });

  factory EmployeeModel.fromJson(Map<String, dynamic> json) {
    return EmployeeModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      phoneNo: json['phone_no'] ?? '',
      email: json['email'] ?? '',
      designation: json['designation'] ?? '',
      joiningDate: json['joining_date'] ?? '',
      salary: json['salary'] ?? '',
      age: json['age'] ?? 0,
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      country: json['country'] ?? '',
      status: json['status'] ?? 0,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      isActive: json['is_active'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone_no': phoneNo,
      'email': email,
      'designation': designation,
      'joining_date': joiningDate,
      'salary': salary,
      'age': age,
      'city': city,
      'state': state,
      'country': country,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'is_active': isActive,
    };
  }
}