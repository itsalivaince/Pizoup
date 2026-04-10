import 'package:flutter/material.dart';

Widget DashboardCard(
  {double height = 100, double width = 100,String? 
  text1, String? text2 ,double? radius,Color? color}) {
  return Container( padding: EdgeInsets.all(8),
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius??0),
        color:color,
       
      ),

      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text1??"",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 10,color: Color(0xFF525252)),),
          Text(text2??"",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 20,color: Color(0xFF525252)),),


        ],
      ),
    );
}

Widget projecttiles(){
  return 
   SizedBox(width: 400,
          child: ListTile(
            onTap: () {
              
            },
          leading: Column(
            children: [
              Text("Projectile",style: 
              TextStyle(fontWeight: FontWeight.w500,fontSize: 16,color: Color(0xFF525252)),),
              Text("Web Application",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xFFB4B4B4)),),
            ],
          ),
          trailing: Column(
            children: [
              Text("Superviser",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xFFB4B4B4)),),
              Text("Projectile",style: 
              TextStyle(fontWeight: FontWeight.w600,fontSize: 12,color: Color(0xFF525252)),),
            ],
          ),
          
          ),
        );
}