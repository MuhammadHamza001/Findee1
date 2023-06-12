import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'widgets/CategoriesWidget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    final firestore = FirebaseFirestore.instance.collection('ads').snapshots();
    /*24 is for notification bar on Android*/
    final double itemHeight = (size.height - kToolbarHeight - 21) / 2;
    final double itemWidth =
        size.width / 2; // it will give height & width of device
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Stack(
        children: <Widget>[
          Container(
            height: size.height * .45,
            decoration: const BoxDecoration(
              color: Color(0xFFF5CEB8),
              image: DecorationImage(
                alignment: Alignment.centerLeft,
                image: AssetImage("assets/images/undraw_pilates_gpdb.png"),
              ),
            ),
          ),
          SafeArea(
              child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Align(
                          alignment: Alignment.topRight,
                          child: Container(
                            alignment: Alignment.center,
                            height: 52,
                            width: 52,
                            decoration: const BoxDecoration(
                              color: Color(0xFFF2BEA1),
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset("assets/icons/menu.svg"),
                          ),
                        ),
                        Text(
                          "Looking for your \nlost valuables? \nYou are at perfect place",
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                  fontWeight: FontWeight.w900,
                                  color: Colors.blueGrey),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 30),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 30, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(29.5),
                          ),
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "Search",
                              icon: SvgPicture.asset("assets/icons/search.svg"),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        Container(
                          alignment: Alignment.centerLeft,
                          margin: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 5),
                          child: const Text(
                            "Categories",
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Colors.blueGrey,
                            ),
                          ),
                        ),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              CategoriesWidget(
                                  title1: " Humans",
                                  svgSrc1: "assets/images/1.png",
                                  press1: () {
                                    Navigator.pushNamed(context, 'lost_humans');
                                  }),
                              CategoriesWidget(
                                  title1: " Animals",
                                  svgSrc1: "assets/images/1.png",
                                  press1: () {
                                    //Navigator.pushNamed(context, 'lost_humans');
                                  }),
                              CategoriesWidget(
                                  title1: " Documents",
                                  svgSrc1: "assets/images/2.png",
                                  press1: () {
                                    Navigator.pushNamed(
                                        context, 'lost_documents');
                                  }),
                              CategoriesWidget(
                                  title1: " Electronics",
                                  svgSrc1: "assets/images/3.png",
                                  press1: () {
                                    Navigator.pushNamed(
                                        context, 'lost_electronics');
                                  }),
                              CategoriesWidget(
                                  title1: " Vehicles",
                                  svgSrc1: "assets/images/1.png",
                                  press1: () {
                                    //Navigator.pushNamed(context, 'lost_humans');
                                  }),
                              CategoriesWidget(
                                  title1: " Others",
                                  svgSrc1: "assets/images/4.png",
                                  press1: () {
                                    Navigator.pushNamed(
                                        context, 'other_valuables');
                                  }),
                            ],
                          ),
                        ),
                        Container(
                          alignment: Alignment.centerLeft,
                          margin: const EdgeInsets.symmetric(
                              vertical: 20, horizontal: 10),
                          child: const Text(
                            "Top Ads",
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Colors.blueGrey,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 8,
                        ),
                        StreamBuilder<QuerySnapshot>(
                            stream: firestore,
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
                                                                  ['image']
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
                                                                  .docs[index]['name']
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
                                                                .data!.docs[index]['reward']
                                                                .toString(),
                                                              overflow: TextOverflow.ellipsis,
                                                            ),
                                                            const SizedBox(height: 10,),
                                                            Text(snapshot
                                                                .data!.docs[index]['loc']
                                                                .toString(),
                                                              overflow: TextOverflow.ellipsis,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 8,),
                                                    Icon(Icons.favorite_outline),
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
                      ])))
        ],
      ),
    );
  }
}
