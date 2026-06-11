// import 'package:flutter/material.dart';
// //This gives you access to all the pre-built UI components (widgets) like Scaffold, AppBar, Text, and Colors.

// void main() {
//   runApp(Myapp());
// }

// //stateless widget: meaning this part of the UI is static and won't change its state/data while the app is running.
// class Myapp extends StatelessWidget {
//   const Myapp({super.key});

//   @override //@override: Tells Dart that you are replacing the default build method of StatelessWidget with your own custom implementation.
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: CounterApp(),
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData.dark(),
//     ); //materialapp:it is predefined widget,and that acts as a starting point and core wrapper of entire application
//   }
// }

// // class Homepage extends StatelessWidget {
// //   const Homepage({super.key});
// //   //scaffold: blank canvas or page that provides a standard visual structure for a mobile screen (like a top bar, drawer, and bottom navigation).
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         backgroundColor: Colors.blue,
// //         title: Text("whatsapp", style: TextStyle(color: Colors.red)),
// //         centerTitle: true,
// //       ),
// //       body: Center(
// //         child: Column(
// //           mainAxisAlignment: .center,
// //           crossAxisAlignment: .center,
// //           children: [
// //             Container(
// //               padding: EdgeInsets.all(20),
// //               margin: EdgeInsets.all(20),
// //               height: 78,
// //               width: 90,
// //               color: Colors.pink,
// //               child: Text(
// //                 "flutter",
// //                 style: TextStyle(color: Colors.yellow),
// //                 textAlign: .center,
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// //statefil widgets

// // class CounterApp extends StatefulWidget {
// //   const CounterApp({super.key});

// //   @override
// //   State<CounterApp> createState() => _CounterAppState();
// // }

// // class _CounterAppState extends State<CounterApp> {
// //   int num = 0;

// //   void increment() {
// //     setState(() {
// //       num++;
// //     });
// //   }

// //   void decrement() {
// //     setState(() {
// //       num--;
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("Counter app")),
// //       body: Center(
// //         child: Row(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             GestureDetector(
// //               onTap: decrement,
// //               child: Container(
// //                 height: 40,
// //                 width: 40,
// //                 color: Colors.amberAccent,
// //                 child: Icon(Icons.remove),
// //               ),
// //             ),
// //             SizedBox(width: 50),
// //             Text(num.toString(), style: TextStyle(fontSize: 24)),
// //             SizedBox(width: 50),
// //             GestureDetector(
// //               onTap: increment,
// //               child: Container(
// //                 height: 40,
// //                 width: 40,
// //                 color: Colors.amberAccent,
// //                 child: Icon(Icons.add),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// class CounterApp extends StatefulWidget {
//   const CounterApp({super.key});
//   @override
//   State<CounterApp> createState() => _CounterAppState(); //Arrow syntax (=>),instead {retun,,} we choose this.
// }

// class _CounterAppState extends State<CounterApp> {
//   int num = 10;

//   void increment() {
//     setState(() {
//       num++; //num++ is a shorthand for num = num + 1, which increments the value of num by 1 each time the increment function is called.
//     });
//   }

//   void decrement() {
//     setState(() {
//       num--; //num-- is a shorthand for num = num - 1, which decrements the value of num by 1 each time the decrement function is called.
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Counter app")),
//       body: Center(
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             GestureDetector(
//               onTap: decrement,
//               child: Container(
//                 height: 40,
//                 width: 40,
//                 color: Colors.amberAccent,
//                 child: Icon(Icons.remove),
//               ),
//             ), //gestureDetector meansrecognises and reponses for the user touch in application.
//             SizedBox(width: 50),
//             Text(num.toString(), style: TextStyle(fontSize: 24)),
//             SizedBox(width: 50),
//             GestureDetector(
//               onTap: increment,
//               child: Container(
//                 height: 40,
//                 width: 40,
//                 color: Colors.amberAccent,
//                 child: Icon(Icons.add),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:app2/Calculator.dart';
import 'package:flutter/material.dart';
import 'Home1.dart';


void main() {
  runApp(const MyApp());
}

// Provide a local Home1 widget so the route name matches an existing class.
// This avoids errors if home1.dart does not define Home1.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:  CalculatorScreen(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
    );
  }
}



// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Navigation',
//       initialRoute: '/',
//       routes: {
//         '/': (context) => const Home1(),
//         '/details': (context) => const DetailScreen(),
//       },
//     );
//   }
// }

// class DetailScreen extends StatelessWidget {
//   const DetailScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Detail Screen')),
//       body: const Center(
//         child: Text('Detail Screen'),
//       ),
//     );
//   }
// }
