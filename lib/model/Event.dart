import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  String? id ;
  String? title ;
  String? description ;
  String? category ;
  Timestamp? date ;
  double? lat ;
  double? lng ;
  bool? isWishlist ;
  String? userId ;
  Event({
    this.id,
    this.title,
    this.description,
    this.category,
    this.date,
    this.lat,
    this.lng,
    this.userId
}) ;
  Event.fromFirestore(Map<String,dynamic>? data){
    title  = data? ["title"];
    id  = data? ["id"];
    description  = data? ["description"];
    category  = data? ["category"];
    date  = data? ["date"];
    lat  = data? ["lat"];
    lng  = data? ["lng"];
    userId  = data? ["userId"];
  }
  Map<String,dynamic> toFirestore(){
    return {
          "title" : title ,
          "id" : id ,
          "description" : description ,
          "category" : category ,
          "date" : date ,
          "lat" : lat ,
          "lng" : lng ,
          "userId" : userId ,
    };
  }
}