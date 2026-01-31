// import 'package:legacy_store/core/services/core_utils/screen_util.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:shimmer/shimmer.dart';

// import '../../../../../core/presentation/widgets/loading/producet_loading.dart';

// class HomeViewLoading extends StatelessWidget {
//   const HomeViewLoading({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Shimmer.fromColors(
//       baseColor: Colors.grey.shade300,
//       highlightColor: Colors.grey.shade100,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 48),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 height: 150,
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(16),
//                   color: Colors.grey.shade300,
//                 ),
//               ),
//               10.toHeight.verticalSpace,
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Container(
//                     height: 20,
//                     width: 60,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(16),
//                       color: Colors.grey.shade300,
//                     ),
//                   ),
//                 ],
//               ),
//               20.toHeight.verticalSpace,
//               Container(
//                 height: 20,
//                 width: 60,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(16),
//                   color: Colors.grey.shade300,
//                 ),
//               ),
//               20.toHeight.verticalSpace,
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: List.generate(
//                   4,
//                   (index) => Container(
//                     height: 40,
//                     width: 40,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(30),
//                       color: Colors.grey.shade300,
//                     ),
//                   ),
//                 ),
//               ),
//               20.toHeight.verticalSpace,
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: List.generate(
//                   4,
//                   (index) => Container(
//                     height: 40,
//                     width: 40,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(30),
//                       color: Colors.grey.shade300,
//                     ),
//                   ),
//                 ),
//               ),
//               20.toHeight.verticalSpace,
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: List.generate(
//                   2,
//                   (index) => Container(
//                     height: 20,
//                     width: 60,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(16),
//                       color: Colors.grey.shade300,
//                     ),
//                   ),
//                 ),
//               ),
//               20.toHeight.verticalSpace,
//               Column(
//                 children: List.generate(
//                   2,
//                   (index) => Padding(
//                     padding: const EdgeInsets.only(bottom: 12),
//                     child: ProducetLoading(),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
