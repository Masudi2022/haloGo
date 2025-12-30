// import 'package:flutter/material.dart';
// import '../contants/app_colors.dart';

// class CustomButton extends StatelessWidget {
//   final String text;
//   final VoidCallback onPressed;
//   final Color backgroundColor;
//   final Color textColor;
//   final double borderRadius;
//   final double height;
//   final double width;
//   final bool isLoading;

//   const CustomButton({
//     super.key,
//     required this.text,
//     required this.onPressed,
//     this.backgroundColor = AppColors.primary,
//     this.textColor = AppColors.white,
//     this.borderRadius = 8,
//     this.height = 50,
//     this.width = double.infinity,
//     this.isLoading = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: height,
//       width: width,
//       child: ElevatedButton(
//         onPressed: isLoading ? null : onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: backgroundColor,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(borderRadius),
//           ),
//         ),
//         child: isLoading
//             ? const CircularProgressIndicator(
//                 color: Colors.white,
//               )
//             : Text(
//                 text,
//                 style: TextStyle(
//                   color: textColor,
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//       ),
//     );
//   }
// }
