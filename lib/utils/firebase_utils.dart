import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/model/event_model.dart';
import 'package:evently/model/user_model.dart';

class FirebaseUtils {

  static CollectionReference<Event> getEventCollection(String uId){
    return  getUserCollection().doc(uId).collection(Event.collectionName)
        .withConverter<Event>(
      fromFirestore:(snapshot, options) => Event.fromfirestore(snapshot.data()!),
      toFirestore:(event, options) =>event.tofirebase() ,
    );


  }




  static Future<void> addEventToFirebase(Event event,String uId){
      //todo 1- create collection
    CollectionReference<Event> collectionRef= getEventCollection(uId);
    //todo 2-create document
    DocumentReference<Event> documentRef= collectionRef.doc();
    //todo 3-assign auto doc id to event id
          event.id=documentRef.id;
    //todo 4-save data

    return documentRef.set(event);
  }


  static CollectionReference<MyUser> getUserCollection(){
   return FirebaseFirestore.instance.collection(MyUser.CollectionName).
    withConverter<MyUser>(
        fromFirestore: (snapshot, options) => MyUser.fromeFireStore(snapshot.data()!),
        toFirestore: (user, options) =>user.tofireStore() ,
    );



  }

static Future<void> addUserToFirebase(MyUser myuser){
  return  getUserCollection().doc(myuser.id).set(myuser);


}


static Future<MyUser?> readuserFromFirebase(String id)async{
  var quarySnapshot=  await getUserCollection().doc(id).get();
  return quarySnapshot.data();
}

  static Future<Event?> readEventFromFirebase(String uId,String id)async{
    var quarySnapshot=  await getEventCollection(uId).doc(id).get();
    return quarySnapshot.data();
  }


}