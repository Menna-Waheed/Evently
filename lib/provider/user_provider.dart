import 'package:evently/model/user_model.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier{

  //data

  MyUser ? currentUser;

  //method

  void updateUser(MyUser newUser){

  currentUser=newUser;
  notifyListeners();

}


}