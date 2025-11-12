import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/model/Event.dart';
import 'package:evently/model/User.dart';
import 'package:flutter/cupertino.dart';

class FireStoreHandler{
  static CollectionReference<User> getUserCollection(){
    var collectionReference =FirebaseFirestore.instance.collection("User").withConverter(
      fromFirestore: (snapshot, options) {
        Map<String,dynamic>? data = snapshot.data();
        return User.fromFireStore(data);
      },
      toFirestore:(user, options) {
        return user.toFireStore();
      },
    );
    return collectionReference ;
  }
  static CollectionReference<Event> getEventCollection(){
   var collection = FirebaseFirestore.instance.collection("event").withConverter(
        fromFirestore: (snapshot, options) {
          var data = snapshot.data() ;
          return Event.fromFirestore(data);
        },
        toFirestore: (event, options) {
          return event.toFirestore();
        },
    );
   return collection ;
  }
  static CollectionReference<Event> getWishListCollection(String uid){
    var collection = getUserCollection().doc(uid).collection("wishList")
        .withConverter(
      fromFirestore: (snapshot, options) {
        var data = snapshot.data() ;
        return Event.fromFirestore(data);
      },
      toFirestore: (event, options) {
        return event.toFirestore();
      },
    );
    return collection ;
  }
  static Future<void> addToFavorite(String uid,Event event){
    var collection = getWishListCollection(uid);
    var doc = collection.doc(event.id);
    return doc.set(event);
  }
    static Future<void>removeFromFavorite(String uid,String eventId){
    var collection = getWishListCollection(uid);
    return collection.doc(eventId).delete();
  }
  static Future<List<Event>> getMyWishList(String uid)async{
    var collection = getWishListCollection(uid) ;
    var querySnapshot = await collection.get();
    var docList = querySnapshot.docs ;
    var eventList =docList.map((doc) => doc.data(),).toList();
    return eventList ;
  }
  static Future<void> AddUser(User user){
    var collection = getUserCollection() ;
    var document = collection.doc(user.id);
    return document.set(user);
  }
  static Future<User?> getUser(String uId)async{
   var collection = getUserCollection() ;
   var document = collection.doc(uId);
   var snapshot =await document.get() ;
   return snapshot.data() ;
  }
  static Future<void> createEvent(Event event){
    var collection = getEventCollection() ;
    var doc = collection.doc();
    event.id = doc.id ;
   return doc.set(event) ;
  }
  static Future<List<Event>> getAllEvents()async{
 var collection = getEventCollection() ;
 var querySnapshot = await collection.get();
 var docList = querySnapshot.docs ;
 var eventList =docList.map((doc) => doc.data(),).toList();
 return eventList ;
  }

  static Future<List<Event>> getEventsByCategory(String category)async{
    var collection = getEventCollection().where("category",isEqualTo: category) ;
    var querySnapshot = await collection.get();
    var docList = querySnapshot.docs ;
    var eventList =docList.map((doc) => doc.data(),).toList();
    return eventList ;
  }
  static Stream<List<Event>> getAllEventsStream()async*{
  var collection = getEventCollection();
  var snapshot = collection.snapshots();
  Stream<List<Event>> eventsStream = snapshot.map((snapshot) => snapshot.docs.map((doc) => doc.data()
    ,).toList(),);
  yield* eventsStream ;
  }
  static Stream<List<Event>> getEventsByCategoryStream(String category)async*{
    var collection = getEventCollection().where("category",
        isEqualTo: category );
    var snapshot = collection.snapshots();
    Stream<List<Event>> eventsStream = snapshot.map((snapshot) => snapshot.docs.map((doc) => doc.data()
      ,).toList(),);
    yield* eventsStream ;
  }
  static Future<void> updateUserFavorites(String uid,List<String>newFavorites){
    var collection = getUserCollection();
    var document = collection.doc(uid);
    return document.update({
      "favorites" : newFavorites
    });
  }
}