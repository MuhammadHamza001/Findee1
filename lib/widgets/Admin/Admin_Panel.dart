import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../constants.dart';

class Admin_Panel extends StatefulWidget {
  const Admin_Panel({Key? key}) : super(key: key);

  @override
  State<Admin_Panel> createState() => _Admin_PanelState();
}

class _Admin_PanelState extends State<Admin_Panel> {
  final firestore= FirebaseFirestore.instance.collection('users').snapshots();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Panel",
          style: TextStyle(color: Colors.white)),centerTitle: true, backgroundColor: kActiveIconColor,),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.only(top:10.0,left: 10.0),
            child: Align(
                alignment: Alignment.bottomLeft,
                child: Text("User List",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 24),)),
          ),
          StreamBuilder<QuerySnapshot>(
              stream: firestore,
              builder: (BuildContext context , AsyncSnapshot<QuerySnapshot> snapshot)
              {
                if(snapshot.connectionState == ConnectionState.waiting)
                {
                  return const Center(child: CircularProgressIndicator(),);
                }
                else if(snapshot.hasError)
                {
                  const Text("Error Occured");
                }
                return Expanded(
                  child: ListView.builder(
                      itemCount: snapshot.data!.docs.length,
                      itemBuilder: (context , index)
                      {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ListTile(
                            shape: Border.all(color: Colors.black),
                            tileColor: Colors.grey[300],
                            contentPadding: const EdgeInsets.all(8),
                            leading: const Icon(Icons.person,size: 30,),
                            title: Text(snapshot.data!.docs[index]['name'].toString(),style: const TextStyle(fontWeight: FontWeight.bold),),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(snapshot.data!.docs[index]['email'].toString()),
                                Text(snapshot.data!.docs[index]['phoneNumber'].toString()),
                              ],
                            ),
                            trailing: Column(
                              children: const [
                                Icon(Icons.add_comment_sharp),
                                SizedBox(height: 8,),
                                Icon(Icons.delete,color: Colors.red,)
                              ],
                            )
                          ),
                        );
                      }
                  ),
                );
              }
          ),
        ],
      ),


    );
  }
}
