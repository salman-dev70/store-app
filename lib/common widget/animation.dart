// // widgets/staggered_animation_widgets.dart
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// class SlideFromLeft extends ConsumerWidget {
//   final Widget child;
//   final int index;
//   final double delay;

//   const SlideFromLeft({
//     super.key,
//     required this.child,
//     required this.index,
//     this.delay = 0.1,
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final animationController = ref.watch(animationControllerProvider);
    
//     final animation = Tween<Offset>(
//       begin: const Offset(-1.0, 0.0),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: animationController,
//       curve: Interval(
//         (index * delay).clamp(0.0, 1.0),
//         ((index + 1) * delay).clamp(0.0, 1.0),
//         curve: Curves.easeOut,
//       ),
//     ));

//     return SlideTransition(
//       position: animation,
//       child: FadeTransition(
//         opacity: animationController.drive(
//           Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
//             parent: animationController,
//             curve: Interval(
//               (index * delay).clamp(0.0, 1.0),
//               ((index + 1) * delay).clamp(0.0, 1.0),
//               curve: Curves.easeOut,
//             ),
//           )),
//         ),
//         child: child,
//       ),
//     );
//   }
// }

// class SlideFromRight extends ConsumerWidget {
//   final Widget child;
//   final int index;
//   final double delay;

//   const SlideFromRight({
//     super.key,
//     required this.child,
//     required this.index,
//     this.delay = 0.1,
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final animationController = ref.watch(animationControllerProvider);
    
//     final animation = Tween<Offset>(
//       begin: const Offset(1.0, 0.0),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: animationController,
//       curve: Interval(
//         (index * delay).clamp(0.0, 1.0),
//         ((index + 1) * delay).clamp(0.0, 1.0),
//         curve: Curves.easeOut,
//       ),
//     ));

//     return SlideTransition(
//       position: animation,
//       child: FadeTransition(
//         opacity: animationController.drive(
//           Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
//             parent: animationController,
//             curve: Interval(
//               (index * delay).clamp(0.0, 1.0),
//               ((index + 1) * delay).clamp(0.0, 1.0),
//               curve: Curves.easeOut,
//             ),
//           )),
//         ),
//         child: child,
//       ),
//     );
//   }
// }

// class SlideFromBottom extends ConsumerWidget {
//   final Widget child;
//   final int index;
//   final double delay;

//   const SlideFromBottom({
//     super.key,
//     required this.child,
//     required this.index,
//     this.delay = 0.1,
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final animationController = ref.watch(animationControllerProvider);
    
//     final animation = Tween<Offset>(
//       begin: const Offset(0.0, 1.0),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: animationController,
//       curve: Interval(
//         (index * delay).clamp(0.0, 1.0),
//         ((index + 1) * delay).clamp(0.0, 1.0),
//         curve: Curves.easeOut,
//       ),
//     ));

//     return SlideTransition(
//       position: animation,
//       child: FadeTransition(
//         opacity: animationController.drive(
//           Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
//             parent: animationController,
//             curve: Interval(
//               (index * delay).clamp(0.0, 1.0),
//               ((index + 1) * delay).clamp(0.0, 1.0),
//               curve: Curves.easeOut,
//             ),
//           )),
//         ),
//         child: child,
//       ),
//     );
//   }
// }