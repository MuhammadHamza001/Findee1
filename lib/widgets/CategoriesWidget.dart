import 'package:flutter/material.dart';

class CategoriesWidget extends StatelessWidget {
  final String svgSrc1;
  final String title1;
  final VoidCallback press1;
  const CategoriesWidget({Key? key,
    required this.svgSrc1,
    required this.title1,
    required this.press1
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(children: [
          Container(

            margin: const EdgeInsets.symmetric(horizontal: 10),
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),

          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap:  press1,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              Image.asset(
                svgSrc1,
                width: 45,
                height: 45,
              ),
              Text(title1,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Color(0xFF4C53A5),
              ),
              )


          ],
          ),
           )
          )
        ),
      ],),
    );
  }
}
