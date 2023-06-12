import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:findee/CreateAd.dart';
import 'package:findee/constant/firebase_constant.dart';
import 'package:findee/constants.dart';
import 'package:findee/controllers/auth_controller.dart';
import 'package:findee/likedpage.dart';
import 'package:findee/login.dart';
import 'package:findee/screens/edit_profile_screen.dart';
import 'package:findee/services/firestore_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kActiveIconColor,
        automaticallyImplyLeading: false,
        centerTitle: true,
        elevation: 0.5,
        title: const Text(
          "Profile",
          textAlign: TextAlign.center,
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20),
        ),
      ),
      body: StreamBuilder(
        stream: FirestoreServices.getUser(currentUser!.uid),
        builder: (BuildContext context, AsyncSnapshot <QuerySnapshot>  snapshot) {
          if (!snapshot.hasData) {
            return CircularProgressIndicator(
              valueColor : AlwaysStoppedAnimation(Colors.black),
            );
          } else {
            final  data = snapshot.data!.docs[0];

            return SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 40,
                  ),
                  SizedBox(
                    height: 90,
                    width: 90,
                    child: CircleAvatar(
                      backgroundImage: AssetImage('assets/images/user.png'),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text("${data['name']}",
                      textAlign: TextAlign.start,
                      style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20)),
                  const SizedBox(
                    height: 10,
                  ),
                  Text("${data['email']}",
                      textAlign: TextAlign.start,
                      style: TextStyle(color: Colors.black54, fontSize: 12)),
                  const SizedBox(
                    height: 30,
                  ),
                  ListTile(
                    horizontalTitleGap: 4,
                    leading: Icon(Icons.person, size: 20),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    title: Text("My Profile"),
                    trailing: Icon(Icons.edit, size: 16),
                    onTap: () {
                      /*Get.to(() => MyProfileScreen(
                      data: data,
                    ));*/
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => EditProfilePage(data: data,)));
                    },
                  ),
                  ListTile(
                    horizontalTitleGap: 4,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    leading: Icon(Icons.ads_click, size: 20),
                    title: Text("My Ads", style: TextStyle()),
                    onTap: () {},
                  ),
                  ListTile(
                    horizontalTitleGap: 4,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    leading: Icon(Icons.add_sharp, size: 20),
                    title: Text("Create Ads", style: TextStyle()),
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => CreateAd()));
                    },
                  ),
                  ListTile(
                    horizontalTitleGap: 4,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    leading: Icon(Icons.favorite, size: 20),
                    title: Text("Liked", style: TextStyle()),
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => likedPage()));
                    },
                  ),
                  ListTile(
                    horizontalTitleGap: 4,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    leading: Icon(Icons.notifications, size: 20),
                    title: Text("Notifications"),
                    onTap: () {
                      /*Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => NotificationScreen()));*/
                    },
                  ),
                  ListTile(
                    horizontalTitleGap: 4,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    leading: Icon(Icons.mail, size: 20),
                    title: Text("Contact Us"),
                    onTap: () {
                      //
                    },
                  ),
                  ListTile(
                    horizontalTitleGap: 4,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    leading: Icon(Icons.question_mark, size: 20),
                    title: Text("Help Center"),
                    onTap: () {
                      //
                    },
                  ),
                  ListTile(
                    horizontalTitleGap: 4,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    leading: Icon(Icons.logout, size: 20),
                    title: Text("Log Out"),
                    onTap: () async {
                      await Get.put(AuthController()).signoutMethod();
                      Get.offAll(() => MyLogin());
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
