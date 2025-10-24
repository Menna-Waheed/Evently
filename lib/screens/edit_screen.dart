import 'package:evently/provider/firebase_provider.dart';
import 'package:evently/screens/tap/home/widget/date_or_time.dart';
import 'package:evently/screens/tap/home/widget/event_name_item.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../model/event_model.dart';
import '../provider/user_provider.dart';
import '../utils/app_asset.dart';
import '../utils/app_color.dart';
import '../utils/app_style.dart';
import '../utils/firebase_utils.dart';
import '../utils/toest_utils.dart';
import '../widget/custom_eleveted_bottom.dart';
import '../widget/custome_text_form_field.dart';

class EditScreen extends StatefulWidget {

   EditScreen({super.key});


  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  int isSelectedIndex = 0;
  TextEditingController titleEventController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  var formKey = GlobalKey<FormState>();
  late FirebaseProvider firebaseProvider;
  late UserProvider userProvider;


  @override
  Widget build(BuildContext context) {
     var arg=ModalRoute.of(context)!.settings.arguments as Event;
    firebaseProvider = Provider.of<FirebaseProvider>(context);
    userProvider=Provider.of<UserProvider>(context);
      var updateProvider=Provider.of<FirebaseProvider>(context);
     Event event;
     event =Event(title: arg.title, description: arg.description, eventName: arg.eventName, eventImage: arg.eventImage, eventDateTime: arg.eventDateTime, eventTime: arg.eventTime);
    List<String> eventNameList = [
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

    List<String> eventImageList = [
      AppAsset.sport_image,
      AppAsset.birthday_image,
      AppAsset.bookClub_image,
      AppAsset.holiday_image,
      AppAsset.eating_image,
      AppAsset.exhibition_image,
      AppAsset.meeting_image,
      AppAsset.workShop_image,
      AppAsset.gaming_image,
    ];

   firebaseProvider. SelectEventImage = eventImageList[isSelectedIndex];
   firebaseProvider. SelectEventName = eventNameList[isSelectedIndex];

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.create_event)),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.02,
        ),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRect(
                  child: Image.asset(arg.eventImage, fit: BoxFit.fill),
                  //todo
                  //firebaseProvider.SelectEventImage
                ),
                SizedBox(height: height * 0.002),
                SizedBox(
                  height: height * 0.06,

                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          isSelectedIndex = index;
                          setState(() {});
                        },
                        child: EventNameItem(
                          borderColor: AppColor.primaryColorLight,
                          isUnSelectedStyle: AppStyle.bold16primary,
                          isSelectedStyle: Theme.of(
                            context,
                          ).textTheme.labelMedium!,
                          eventName: eventNameList[index],
                          //todo
                          //eventNameList[index],
                          isSelectedColor: AppColor.primaryColorLight,
                          isSelected: isSelectedIndex == index,
                        ),
                      );
                    },
                    separatorBuilder: (context, index) =>
                        SizedBox(width: width * 0.02),
                    itemCount: eventNameList.length,
                  ),
                ),
                SizedBox(height: height * 0.01),
                Text(
                  AppLocalizations.of(context)!.title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                SizedBox(height: height * 0.01),
                CustomeTextFormField(
                  prefixIcon: Image.asset(
                    AppAsset.icon_title_event,
                    color: Theme.of(context).canvasColor,
                  ),
                  hintText: AppLocalizations.of(context)!.event_title,
                  hintStyle: Theme.of(context).textTheme.labelSmall!,
                  controller:titleEventController ,
                  //todo
                  //titleEventController
                  boarderSideColor: Theme.of(context).cardColor,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'please enter title';
                    }
                    return null;
                  },
                ),
                SizedBox(height: height * 0.02),
                Text(
                  AppLocalizations.of(context)!.description,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                SizedBox(height: height * 0.01),

                CustomeTextFormField(
                  hintText: AppLocalizations.of(context)!.event_description,
                  controller: firebaseProvider.descriptionEventController,
                  boarderSideColor: Theme.of(context).cardColor,
                  hintStyle: Theme.of(context).textTheme.labelSmall!,
                  maxLines: 5,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'please enter description';
                    }
                    return null;
                  },
                ),

                SizedBox(height: height * 0.02),
                DateOrTime(
                  onChooseTimeOrDate: chooseDate,
                  iconImage: AppAsset.icon_event_date,
                  text: AppLocalizations.of(context)!.event_date,
                  textBottom: selectedDate == null
                      ? AppLocalizations.of(context)!.choose_date
                      : firebaseProvider.formatDate!,

                  //   :'${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                ),
                SizedBox(height: height * 0.01),

                DateOrTime(
                  onChooseTimeOrDate: chooseTime,

                  iconImage: AppAsset.icon_event_time,
                  text: AppLocalizations.of(context)!.event_time,

                  textBottom: selectedTime == null
                      ? AppLocalizations.of(context)!.choose_time
                      : firebaseProvider.formatTime!,
                ),
                SizedBox(height: height * 0.01),
                Text(
                  AppLocalizations.of(context)!.location,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                SizedBox(height: height * 0.01),
                CustomElevetedBottom(
                  onPressed: () {
                    //todo Navegitor to map
                  },

                  chiledIconWeddgit: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset(AppAsset.icon_choose_event_location),
                        SizedBox(width: width * 0.02),
                        Text(
                          AppLocalizations.of(context)!.choose_event_location,
                          style: AppStyle.mediam16primary,
                        ),
                        Spacer(),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: AppColor.primaryColorLight,
                          size: 25,
                        ),
                      ],
                    ),
                  ),

                  borderSideColor: AppColor.primaryColorLight,
                  backgroundColor: Colors.transparent,
                  hasIcon: true,
                ),
                SizedBox(height: height * 0.02),
                CustomElevetedBottom(
                  onPressed: addEvent,

                  text: AppLocalizations.of(context)!.add_event,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void chooseDate() async {
    var chooseDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    selectedDate = chooseDate;
    if (selectedDate != null) {
      firebaseProvider.formatDate = DateFormat('dd/MM/yyyy').format(selectedDate!);
    }

    setState(() {});
  }

  void chooseTime() async {
    var chooseTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    selectedTime = chooseTime;
    if (selectedTime != null) {
     firebaseProvider. formatTime = selectedTime!.format(context);
    }

    setState(() {});
  }

  void addEvent() {
    if (formKey.currentState?.validate() == true) {
      //todo
      Event event = Event(
        title: titleEventController.text,
        description: firebaseProvider.descriptionEventController.text,
        eventName: firebaseProvider.SelectEventName,
        eventImage: firebaseProvider.SelectEventImage,
        eventDateTime: selectedDate!,
        eventTime: firebaseProvider.formatTime!,
      );
      FirebaseUtils
          .addEventToFirebase(event, userProvider.currentUser!.id)
          .then(
            (value) {
          ToestUtils.showToestMessage(
            message: AppLocalizations.of(
              context,
            )!.the_event_was_successfully_registered,
            backgrond: AppColor.primaryColorLight,
            textColor: AppColor.whiteColor,
          );

          firebaseProvider.getAllEvent(userProvider.currentUser!.id);

          Navigator.pop(context);
        },
      )


          .timeout(
        Duration(seconds: 1),
        onTimeout: () {
          ToestUtils.showToestMessage(
            message: AppLocalizations.of(
              context,
            )!.the_event_was_successfully_registered,
            backgrond: AppColor.primaryColorLight,
            textColor: AppColor.whiteColor,
          );

          firebaseProvider.getAllEvent(userProvider.currentUser!.id);

          Navigator.pop(context);
        },
      );
    }
  }
}
