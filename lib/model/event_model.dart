



class Event{//data class
  //todo collectionName
  static const String collectionName='Event';

//todo attribute

String id;
String title;
String eventImage;
String description;
DateTime eventDateTime;
String eventName;
String eventTime;
bool eventFavorite;

//todo constrictor


Event({
    this.id='',
     required this.title,
  required this.description,
  required this.eventName,
  required this.eventImage,
  required this.eventDateTime,
  required this.eventTime,
  this.eventFavorite=false,
});

//todo object => json
Map<String,dynamic>tofirebase(){
  return{
    'id':id,
    'title':title,
    'eventTime':eventTime,
    'eventImage':eventImage,
    'eventName':eventName,
    'eventDataTime':eventDateTime.millisecondsSinceEpoch,
    'eventFavorite':eventFavorite,
    'description':description,



  };


}

//todo json =>object

//todo named Constrictor

 Event.fromfirestore(Map<String,dynamic>data):this(
   description:data['description'] ,
   eventDateTime:DateTime.fromMillisecondsSinceEpoch(data['eventDataTime']) ,
   eventImage: data['eventImage'],
   id: data['id'],
   eventName: data['eventName'],
   eventTime: data['eventTime'],
   eventFavorite: data['eventFavorite'],
   title: data['title'],



 );













}



