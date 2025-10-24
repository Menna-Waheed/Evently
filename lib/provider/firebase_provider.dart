import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/utils/app_color.dart';
import 'package:evently/utils/firebase_utils.dart';
import 'package:evently/utils/toest_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../model/event_model.dart';

class FirebaseProvider extends ChangeNotifier {
  //todo data
  List<Event> eventList = [];
  List<Event> filterEventList = [];
  List<Event> faverioteEventList = [];
  List<String> eventNameList = [];
  int selectedIndex = 0;
  TextEditingController titleEventController = TextEditingController();

  TextEditingController descriptionEventController = TextEditingController();
  String? formatDate = '';
  String? formatTime = '';
  String SelectEventImage = '';
  String SelectEventName = '';
  List<String> getEventNameList(BuildContext context,) {
    return eventNameList = [
      AppLocalizations.of(context)!.all_icon,
      AppLocalizations.of(context)!.sport_icon,
      AppLocalizations.of(context)!.birthday_icon,
      AppLocalizations.of(context)!.book_club_icon,
      AppLocalizations.of(context)!.holiday_icon,
      AppLocalizations.of(context)!.eating_icon,
      AppLocalizations.of(context)!.exhibition_icon,
      AppLocalizations.of(context)!.meeting_icon,
      AppLocalizations.of(context)!.work_shop_icon,
      AppLocalizations.of(context)!.game_icon,
    ];
  }

  void ChangeSelectedIndex(int newselectedIndex,String uId) {
    selectedIndex = newselectedIndex;
    selectedIndex == 0 ? getAllEvent(uId) : getFilterEvent(uId);
  }

  // todo method
  void getAllEvent(String uId) async {
    var collectionData = await FirebaseUtils.getEventCollection(uId).get();
    eventList = collectionData.docs.map((doc) {
      return doc.data();
    }).toList();
    filterEventList = eventList;

    ///all event
    //todo sort allevent
    filterEventList.sort((event1, event2) {
      return event1.eventDateTime.compareTo(event2.eventDateTime);
    });
    notifyListeners();
  }

  void getAllEventFromFireStore(String uId)async {
   QuerySnapshot<Event>querySnapshot=await FirebaseUtils.getEventCollection(uId).orderBy('eventDataTime').get();
    eventList=querySnapshot.docs.map((doc) {
      return doc.data();
    },).toList();
    filterEventList;
  }

  void getFilterEvent(String uId) async {
    var filterEvent = await FirebaseUtils.getEventCollection(uId).get();
    eventList = filterEvent.docs.map((doc) {
      return doc.data();
    }).toList();
    filterEventList = eventList.where((event) {
      return event.eventName == eventNameList[selectedIndex];
    }).toList();
    //todo sort filter event
    filterEventList.sort((event1, event2) {
      return event1.eventDateTime.compareTo(event2.eventDateTime);
    });
    notifyListeners();
  }

  void updateFaveroiteTab(Event event,String uId) {
    var collection = FirebaseUtils.getEventCollection(uId);
    collection
        .doc(event.id)
        .update({'eventFavorite': !event.eventFavorite})
        .then((value) {
      ToestUtils.showToestMessage(
        message: 'updated successfully',
        backgrond: AppColor.primaryColorLight,
        textColor: AppColor.whiteColor,
      );
      selectedIndex == 0 ? getAllEvent(uId) : getFilterEvent(uId);
      getfavioritEevnt(uId);
    },
    );
    notifyListeners();
    }

  //   timeout(
  //     Duration(microseconds: 500),
  //     onTimeout: () {
  //       ToestUtils.showToestMessage(
  //         message: 'updated successfully',
  //         backgrond: AppColor.primaryColorLight,
  //         textColor: AppColor.whiteColor,
  //       );
  //       selectedIndex == 0 ? getAllEvent() : getFilterEvent();
  //       getfavioritEevnt(uid);
  //     },
  //   );
  //   notifyListeners();
  // }

  void getfavioritEevnt(String uId) async {
    QuerySnapshot<Event> querySnapshot = await FirebaseUtils.getEventCollection(uId).get();
    eventList = querySnapshot.docs.map((doc) {
      return doc.data();
    }).toList();
    faverioteEventList = eventList.where((event) {
      return event.eventFavorite == true;
    }).toList();
    faverioteEventList.sort((event1, event2) {
      return event1.eventDateTime.compareTo(event2.eventDateTime);
    });

    //getfavioritEevnt();
    notifyListeners();
  }

    void updateEventData(Event event,String uId) {
    var collection = FirebaseUtils.getEventCollection(uId);
    collection
        .doc(event.id)
        .update({
      'title': event.title,
      'description':event.description,
      'eventDataTime':event.eventDateTime,
      'eventName':event.eventName,
      'eventImage':event.eventImage,
      'eventTime':event.eventTime
    }).then((value) {
      print('update Succsss');
    },);
        // .timeout(
        //   Duration(seconds: 1),
        //   onTimeout: () {
        //     // todo navegite
        //     Navigator.pop(context);
        //     // todo message
        //     ToestUtils.showToestMessage(
        //       message: 'Event updated successfully',
        //       backgrond: AppColor.primaryColorLight,
        //       textColor: AppColor.whiteColor,
        //     );
        //   },
        // );

    notifyListeners();
  }
}
