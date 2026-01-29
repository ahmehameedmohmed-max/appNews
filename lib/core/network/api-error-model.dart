class ApiErrorModel{
late  String? status;
late  String? code;
late  String message;

ApiErrorModel({ this.code , required this.message, this.status});


factory ApiErrorModel.fromJson(Map<String,dynamic>json){
  return ApiErrorModel(code: json["code"]??" ",message: json["message"]??" ",status: json["status"]??" ");
}
}