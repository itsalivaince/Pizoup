import 'package:flutter/material.dart';

Widget menutile(
  VoidCallback onTap,
  IconData leadingIcon,
  String title,
){
  return
  SizedBox( height: 48, width: 450,
    child: ListTile(
      
        onTap: onTap,
        leading: Icon(leadingIcon, color: Colors.grey.shade600, size: 24),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey.shade400),
        
      ),
  );
}
