import 'package:intl/intl.dart';

class MyUser{

  static const String CollectionName='User';

  String id;
  String name;
  String email;

  MyUser({
    required this.id,
    required this.name,
    required this.email
});



  // todo tofireStore

    Map<String,dynamic>tofireStore(){

   return {
     'id':id,
     'name':name,
     'email':email

   } ;


  }

  //todo fromfireStore

MyUser.fromeFireStore(Map<String,dynamic>data):this(
  id: data['id'],
  name: data['name'],
  email:data['email'] ,
);

}