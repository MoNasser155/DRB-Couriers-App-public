// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class CustomAppBarWithDivider extends StatelessWidget
//     implements PreferredSizeWidget {
//   final String title;

//   const CustomAppBarWithDivider({super.key, required this.title});

//   @override
//   Size get preferredSize {
//     return Size.fromHeight(kToolbarHeight + 1.h);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       title: Text(title, style: TextStyle(fontSize: 14.sp)),
//       centerTitle: false,
//       backgroundColor: const Color(0xFF092325),
//       foregroundColor: Colors.white,
//       bottom: PreferredSize(
//         preferredSize: const Size.fromHeight(1),
//         child: Divider(height: 1, color: Colors.white.withOpacity(0.1)),
//       ),
//     );
//   }
// }
