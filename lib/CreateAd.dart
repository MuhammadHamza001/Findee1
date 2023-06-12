import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:findee/constants.dart';
import 'package:findee/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateAd extends StatefulWidget {
  const CreateAd({Key? key}) : super(key: key);

  @override
  State<CreateAd> createState() => _CreateAdState();
}

class _CreateAdState extends State<CreateAd> {
  var controller = Get.put(AuthController());

  String dropdownvalue = 'Humans';
  var items =  ['Humans','Animals','Documents','Electronics','Vehicles','Others'];


  TextEditingController _nameController = TextEditingController();
  TextEditingController _descriptionController = TextEditingController();
  TextEditingController _locationController = TextEditingController();
  TextEditingController _rewardController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: kActiveIconColor,
        title: const Text(
          "Create Ads",
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20,),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Image',
                style: TextStyle(fontSize: 16.0),

              ),
              const SizedBox(height: 8.0),

              GestureDetector(
                onTap: () {},
                child: Container(
                  width: double.infinity,
                  height: 200.0,
                  color: Colors.grey[300],
                  child: const Center(
                    child: Icon(Icons.image, size: 80.0),
                  ),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              const Text(
                'Name',
                style: TextStyle(fontSize: 16.0),
              ),
              const SizedBox(height: 8.0),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  hintText: 'Enter your name',
                ),
              ),
              const SizedBox(height: 30.0),
              const Text(
                'Category',
                style: TextStyle(fontSize: 16.0),
              ),

              const SizedBox(height: 8.0),


              DropdownButton(
                value: dropdownvalue,
                icon: Icon(Icons.keyboard_arrow_down),
                items:items.map((String items) {
                  return DropdownMenuItem(
                      value: items,
                      child: Text(items)
                  );
                }
                ).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    dropdownvalue = newValue!;
                  });
                },
              ),

              const Text(
                'Rewards',
                style: TextStyle(fontSize: 16.0),
              ),
              const SizedBox(height: 8.0),
              TextFormField(
                controller: _rewardController,
                decoration: const InputDecoration(
                  hintText: 'Enter the reward',
                ),
              ),
              const SizedBox(height: 30.0),


              const SizedBox(height: 30.0),
              const Text(
                'Description',
                style: TextStyle(fontSize: 16.0),
              ),
              const SizedBox(height: 8.0),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  hintText: 'Enter a description',
                ),
              ),
              const SizedBox(height: 30.0),
              const Text(
                'Location',
                style: TextStyle(fontSize: 16.0),
              ),
              const SizedBox(height: 8.0),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  hintText: 'Enter a location',
                ),
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  // TODO: Implement form submission logic
                  controller.addDataToFirestore(
                    name: _nameController.text,
                    desc: _descriptionController.text,
                    loc: _locationController.text,
                    reward: _rewardController.text,
                    category: dropdownvalue,
                  );
                  Navigator.pop(context);
                },
                child: const Text('Create'),
              ),
            ],
          ),
        ),)
      ,
    );
  }
}