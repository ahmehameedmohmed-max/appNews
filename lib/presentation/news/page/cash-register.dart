// import 'dart:core';

// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:rell_news/bloc/cubit/load_data_cubit.dart';

// class CashRegister extends StatelessWidget {
//   const CashRegister({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return 
    
//     BlocProvider(
//       create: (context) => LoadDataCubit()..getData(),
//       child:
//     Scaffold(
//         resizeToAvoidBottomInset: false,
//         appBar: AppBar(
//           scrolledUnderElevation: 0,
//           automaticallyImplyLeading: false,
//           title: const Text('News app '),
//         ),
//         body: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 15),
//           child: SingleChildScrollView(
//             scrollDirection: Axis.vertical,
//             child: Column(children: [
//               // tap bar
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   // mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     bottonTapBar(
//                       text: "الكل",
//                       onTap: () {},
//                     ),
//                     const SizedBox(
//                       width: 10,
//                     ),
//                     const SizedBox(
//                       width: 10,
//                     ),
//                     bottonTapBar(
//                       text: "الرياضه",
//                       onTap: () {},
//                     ),
//                     const SizedBox(
//                       width: 10,
//                     ),
//                     bottonTapBar(
//                       text: "اسلامي",
//                       onTap: () {},
//                     ),
//                     const SizedBox(
//                       width: 10,
//                     ),
//                     bottonTapBar(
//                       text: "ترند",
//                       onTap: () {},
//                     ),
//                     const SizedBox(
//                       width: 10,
//                     ),
//                     bottonTapBar(
//                       text: "عالمي",
//                       onTap: () {},
//                     ),
//                     const SizedBox(
//                       width: 10,
//                     ),
//                     bottonTapBar(
//                       text: "محاضرات",
//                       onTap: () {},
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(
//                 height: 20,
//               ),
//               // scrole hotezintal

//               SingleChildScrollView(
//                 scrollDirection: Axis.vertical,
//                 child: Column(
//                   children: [
//                     BlocBuilder<LoadDataCubit, LoadDataState>(
//                       builder: (context, state) {

// if(state is LoadDataExecuit){
//   return ListView.builder(
                  

//                            itemCount:  3 ,
//                             scrollDirection: Axis.horizontal,
//                             itemBuilder: (context, index) {
//                               return CardNews(
//                                   text:
//                                        "...",
//                                   URI: 
//                                       "...");
//                             });
// }
// if(state is LoadDataFailure){
//   return Text("error ${state.errorMessage}");
// }
// if(state is LoadDataSuccess){
//    return ListView.builder(
                  

//                            itemCount:  state.articles.length ,
//                             scrollDirection: Axis.horizontal,
//                             itemBuilder: (context, index) {
//                               return CardNews(
//                                   width: 150,
//                                   text:
//                                       state.articles[index].title.getShortText(50),
//                                   URI: state.articles[index].urlToImage 
//                                       );
//                             });
// }

// return Text("...");


                     
//                       },
//                     ),
//                     // SingleChildScrollView(
//                     //   scrollDirection: Axis.horizontal,
//                     //   child: Row(
//                     //     // crossAxisAlignment: CrossAxisAlignment.start,
//                     //     // mainAxisAlignment: MainAxisAlignment.start,
//                     //     children: [
//                     //       CardNews(
//                     //           width: 150,
//                     //           text:
//                     //               "this new yourk is free heart between people and ",
//                     //           URI: "asset/image/userProfile.jpg"),
//                     //       SizedBox(
//                     //         width: 5,
//                     //       ),
//                     //       CardNews(
//                     //           width: 150,
//                     //           text:
//                     //               "this new yourk is free heart between people and ",
//                     //           URI: "asset/image/userProfile.jpg"),
//                     //       SizedBox(
//                     //         width: 5,
//                     //       ),
//                     //       CardNews(
//                     //           width: 150,
//                     //           text:
//                     //               "this new yourk is free heart between people and ",
//                     //           URI: "asset/image/userProfile.jpg"),
//                     //     ],
//                     //   ),
//                     // ),
//                     const SizedBox(
//                       height: 20,
//                     ),
//                   ],
//                 ),
//               ),
//    BlocBuilder<LoadDataCubit, LoadDataState>(
//                       builder: (context, state) {

// if(state is LoadDataExecuit){
//   return ListView.builder(
                  

//                            itemCount:  3 ,
//                             scrollDirection: Axis.vertical,
//                              physics: NeverScrollableScrollPhysics(),
//                             itemBuilder: (context, index) {
//                               return CardNews(
//                                   text:
//                                        "...",
//                                   URI: 
//                                       "...");
//                             });
// }
// if(state is LoadDataFailure){
//   return Text("error ${state.errorMessage}");
// }
// if(state is LoadDataSuccess){
//    return ListView.builder(
                  

//                            itemCount:  state.articles.length ,
//                             scrollDirection: Axis.vertical,
//                              physics: NeverScrollableScrollPhysics(),
//                             itemBuilder: (context, index) {
//                               return CardNews(
//                                   width: 150,
//                                   text:
//                                       state.articles[index].title.getShortText(250),
//                                   URI: state.articles[index].urlToImage 
//                                       );
//                             });
// }

// return Text("...");


                     
//                       },
//                     ),
             
//             ]),
//           ),
//         )));
//   }
// }

// class CardNews extends StatelessWidget {
//   final String text;
//   final String URI;
//   final double? width;
 
//    CardNews({
//     super.key,
//     required this.text,
//     required this.URI,
//     this.width,
 
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(5),
//       decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(color: Colors.grey.shade300)),
//       width: width ?? double.infinity,
//       child: Column(
//         children: [
//           Container(
//             // width: 150.sp,
//             child:
           
//              Image.network(
//               URI,
//               fit: BoxFit.cover,
//             ),
//           ),
//           Text(
          
//             "$text",
//             textDirection: TextDirection.ltr,
//             style: TextStyle(fontSize: 13),
//           ),
//           SizedBox(
//             height: 5,
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               IconButton(
//                 onPressed: () {},
//                 icon: Icon(Icons.heart_broken_sharp),
//               ),
//               IconButton(
//                 onPressed: () {},
//                 icon: Icon(Icons.share_sharp),
//               )
//             ],
//           )
//         ],
//       ),
//     );
//   }
// }

// class bottonTapBar extends StatelessWidget {
//   final String text;
//   final void Function()? onTap;
//   bottonTapBar({super.key, required this.text, this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//         decoration: BoxDecoration(
//             color: Colors.blue, borderRadius: BorderRadius.circular(5)),
//         child: Text(
//           "$text",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//       ),
//     );
//   }


  
// }
// extension LongText on String {

//   String getShortText(int maxLength) {
//     if (this.length <= maxLength) {
//       return this;
//     } else {
//       return this.substring(0, maxLength) + '...';
//     }
//   }
//   }


import 'dart:core';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rell_news/presentation/news/cubit/load_data_cubit.dart';

class CashRegister extends StatelessWidget {
  const CashRegister({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoadDataCubit()..getData(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          automaticallyImplyLeading: false,
          title: const Text('News App'),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                // Tap bar
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      buttonTapBar(
                        text: "الكل",
                        onTap: () {},
                      ),
                      const SizedBox(width: 10),
                      buttonTapBar(
                        text: "الرياضه",
                        onTap: () {},
                      ),
                      const SizedBox(width: 10),
                      buttonTapBar(
                        text: "اسلامي",
                        onTap: () {},
                      ),
                      const SizedBox(width: 10),
                      buttonTapBar(
                        text: "ترند",
                        onTap: () {},
                      ),
                      const SizedBox(width: 10),
                      buttonTapBar(
                        text: "عالمي",
                        onTap: () {},
                      ),
                      const SizedBox(width: 10),
                      buttonTapBar(
                        text: "محاضرات",
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Horizontal news list
                BlocBuilder<LoadDataCubit, LoadDataState>(
                  builder: (context, state) {
                    if (state is LoadDataExecuit) {
                      return SizedBox(
                        height: 200, // ارتفاع محدد
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 3,
                          itemBuilder: (context, index) {
                            return const CardNews(
                              text: "...",
                              URI: "...",
                              width: 150,
                            );
                          },
                        ),
                      );
                    }

                    if (state is LoadDataFailure) {
                      return Text("Error: ${state.errorMessage}");
                    }

                    if (state is LoadDataSuccess) {
                      return SizedBox(
                        height: 300, 
                        child: ListView.builder(
                           shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemCount: state.articles.length,
                          itemBuilder: (context, index) {
                            return CardNews(
                              width: 200,
                              text: state.articles[index]
                                  .title
                                  .getShortText(100),
                              URI: state.articles[index].urlToImage,
                            );
                          },
                        ),
                      );
                    }

                    return const Text("Loading...");
                  },
                ),

                const SizedBox(height: 20),

                // Vertical news list
                BlocBuilder<LoadDataCubit, LoadDataState>(
                  builder: (context, state) {
                    if (state is LoadDataExecuit) {
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 3,
                        itemBuilder: (context, index) {
                          return const CardNews(
                            text: "...",
                            URI: "...",
                          );
                        },
                      );
                    }

                    if (state is LoadDataFailure) {
                      return Text("Error: ${state.errorMessage}");
                    }

                    if (state is LoadDataSuccess) {
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: state.articles.length,
                        itemBuilder: (context, index) {
                          return CardNews(
                            text: state.articles[index]
                                .title
                                .getShortText(250),
                            URI: state.articles[index].urlToImage,
                          );
                        },
                      );
                    }

                    return const Text("Loading...");
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Card News Widget
class CardNews extends StatelessWidget {
  final String text;
  final String? URI;
  final double? width;

  const CardNews({
    super.key,
    required this.text,
     this.URI,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      margin: const EdgeInsets.only(right: 10, bottom: 10),
      width: width ?? double.infinity,
      height: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 100, // ارتفاع محدد للصورة
            width: width ?? double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.grey.shade200,
            ),
            child: (() {

              final uri = URI != null ? Uri.tryParse(URI!) : null;
             // final uri = Uri.tryParse(URI);
              if (uri != null && uri.isAbsolute &&
                  (uri.scheme == 'http' || uri.scheme == 'https')) {
                return Image.network(
                  URI!,
                  fit: BoxFit.cover,

                );
              }
              return const Center(child: Icon(Icons.image, size: 40));
            })(),
          ),
          const SizedBox(height: 5),
          Text(
            text,
            textDirection: TextDirection.ltr,
            style: const TextStyle(fontSize: 13),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.heart_broken_sharp),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.share_sharp),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Button Tap Bar
class buttonTapBar extends StatelessWidget {
  final String text;
  final void Function()? onTap;

  const buttonTapBar({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          text,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// Extension to shorten text
extension LongText on String {
  String getShortText(int maxLength) {
    if (length <= maxLength) {
      return this;
    } else {
      return substring(0, maxLength) + '...';
    }
  }
}
