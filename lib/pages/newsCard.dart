// ignore_for_file: deprecated_member_use

import 'package:blog/pages/_blogDetailsPage.dart';
import 'package:blog/pages/newsCardList.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class MainCard {
  Widget getMainCard({cardOpaqueText, thumbnail}) {
    return Container(
      width: double.infinity,
      height: 350,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(thumbnail ?? ""),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black.withOpacity(1), Colors.black.withOpacity(.0)],
            begin: Alignment.bottomRight,
          ),
        ),
        child: Align(
          alignment: Alignment.bottomLeft,
          //Card Opaque text
          child: Text(
            cardOpaqueText,
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}

class BlogMainPage extends StatefulWidget {
  const BlogMainPage({super.key});

  @override
  State<BlogMainPage> createState() => _BlogMainPageState();
}

class _BlogMainPageState extends State<BlogMainPage> {
  final Dio dio = Dio();

  // ignore: avoid_init_to_null
  dynamic blogHeader = null;
  // ignore: avoid_init_to_null
  dynamic blogBody = null;

  //oninit
  @override
  void initState() {
    super.initState();
    getBlog();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              for (var i = 0; i < 1; i++)
                blogHeader != null
                    ? InkWell(
                        onTap: () {
                          debugPrint("tapped");
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BlogDetailsPage(),
                            ),
                          );
                        },
                        child: MainCard().getMainCard(
                          thumbnail: blogHeader["image"],
                          cardOpaqueText: blogHeader["title"],
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.all(65.0),

                        child: CircularProgressIndicator(color: Colors.black),
                      ),
              //body of the blog
              blogBody != null
                  ? Column(
                      children: [
                        for (var i = 0; i < blogBody.length; i++)
                          Bloglist().getCard(
                            image: blogBody[i]["image"] ?? "No image available",
                            title: blogBody[i]["title"] ?? "No title available",
                            date: blogBody[i]["date"],
                            author:
                                blogBody[i]["author"] ?? "Author undisclosed",
                            description:
                                blogBody[i]["description"] ??
                                "No description available",
                          ),
                      ],
                    )
                  : Padding(
                      padding: const EdgeInsets.all(60.0),
                      child: CircularProgressIndicator(color: Colors.black),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  //get post

  void getBlog() async {
    try {
      var response = await dio.get(
        'http://127.0.0.1:8000/EPSTORE/API/get_posts',
      );
      var data = response.data;
      if (mounted) {
        setState(() {
          blogHeader = data[0];
          blogBody = data;
        });
        // ignore: avoid_print
        print(response.data);
      }
    } catch (e) {
      // ignore: avoid_print
      print(e);
    }
  }
}
