import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:findee/constant/firebase_constant.dart';
import 'package:findee/constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class likedPage extends StatefulWidget {
  const likedPage({Key? key}) : super(key: key);

  @override
  State<likedPage> createState() => _likedPageState();
}

class _likedPageState extends State<likedPage> {
  @override
  Widget build(BuildContext context) {
    FirebaseAuth auth = FirebaseAuth.instance;
    return Scaffold(
      appBar: AppBar(title: Text("Likedpage",style: TextStyle(color: Colors.white)),centerTitle: true, backgroundColor: kActiveIconColor,),
      body: Column(
        children: [
          StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('LikedPage').snapshots(),
              builder: (BuildContext context,
                  AsyncSnapshot<QuerySnapshot> snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (snapshot.hasError) {
                  Text("Error Occured");
                }
                return Expanded(
                  child: ListView.builder(
                      padding: EdgeInsets.only(
                          left: 8, top: 8, right: 8, bottom: 16),
                      itemCount: snapshot.data!.docs.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(top: 8.0),
                          child: Card(
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(10)),
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment
                                        .spaceBetween,
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 150,
                                        width: 150,
                                        child: Image.network(
                                            snapshot
                                                .data!
                                                .docs[index]
                                            ['Image']
                                                .toString(),
                                            errorBuilder: (context,
                                                object, error) {
                                              return SvgPicture.asset(
                                                  'assets/images/image-not-found-icon.svg');
                                            }),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 15.0),
                                        child: Flexible(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                snapshot.data!
                                                    .docs[index]['Name']
                                                    .toString(),
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                    fontWeight:
                                                    FontWeight.bold,
                                                    fontSize: 22
                                                ),
                                              ),
                                              const SizedBox(height: 5,),
                                              Divider(color: Colors.black, thickness: 8),
                                              const SizedBox(height: 5,),
                                              Text('Reward = '+snapshot
                                                  .data!.docs[index]['Reward']
                                                  .toString(),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(height: 10,),
                                              Text(snapshot
                                                  .data!.docs[index]['Location']
                                                  .toString(),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8,),
                                      Icon(Icons.favorite),
                                    ],
                                  )
                                ],
                              ),
                            )
                            /*ListTile(
                                            shape:
                                                Border.all(color: Colors.black),
                                            tileColor: Colors.grey[300],
                                            contentPadding: EdgeInsets.all(8),
                                            leading: Image.network(
                                                snapshot
                                                    .data!.docs[index]['image']
                                                    .toString(),
                                                errorBuilder:
                                                    (context, object, error) {
                                              return SvgPicture.asset(
                                                  'assets/images/image-not-found-icon.svg');
                                            }),
                                            title: Text(
                                              snapshot.data!.docs[index]['name']
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            subtitle: Text(snapshot
                                                .data!.docs[index]['desc']
                                                .toString()),
                                            trailing: Column(
                                              children: [
                                                Icon(Icons.favorite_outline),
                                                SizedBox(
                                                  height: 6,
                                                ),
                                                Text(snapshot
                                                    .data!.docs[index]['loc']
                                                    .toString()),
                                              ],
                                            ),
                                          )*/
                            ,
                          ),
                        );
                      }),
                );
              })
        ],
      ),
    );

  }
}
