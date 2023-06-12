import 'dart:io';
import 'package:findee/constants.dart';
import 'package:findee/controllers/profile_controller.dart';
import 'package:findee/widgets/text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditProfilePage extends StatefulWidget {
  final dynamic data;

  const EditProfilePage({Key? key, this.data}) : super(key: key);

  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late File _image;
  final picker = ImagePicker();
  var controller1 = Get.put(ProfileController());
  var controller = Get.find<ProfileController>();
  /*final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();*/

  Future getImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    setState(() {
      if (pickedFile != null) {
        _image = File(pickedFile.path);
      } else {
        print('No image selected.');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    controller.nameController.text = widget.data['name'];
    controller.emailController.text = widget.data['email'];
    controller.phoneController.text = widget.data['phoneNumber'];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kActiveIconColor,
        title: Text('Edit Profile'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: getImage,
                child: CircleAvatar(
                  radius: 80,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: /*_image != null
                      ? FileImage(_image)
                      : NetworkImage(
                      'https://www.gravatar.com/avatar/205e460b479e2e5b48aec07710c08d50'),*/
                      AssetImage('assets/images/user.png'),
                ),
              ),
              SizedBox(height: 16),
              TextFieldWidget('Name', controller.nameController),
              SizedBox(height: 16),
              TextFieldWidget('Email', controller.emailController),
              SizedBox(height: 16),
              TextFieldWidget('Phone Number', controller.phoneController),
              SizedBox(height: 32),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    primary: kActiveIconColor,
                ),
                onPressed: () {
                  // Save changes to Firestore or other storage
                },
                child: Text('Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
