// ignore_for_file: deprecated_member_use

import 'package:blog/pages/_SingleBlogPage.dart';
import 'package:blog/pages/newsCardList.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:blog/pages/newsCard.dart';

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

  @override
  void initState() {
    super.initState();
    getBlog();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Featured Header Blog
              for (var i = 0; i < 1; i++)
                blogHeader != null
                    ? InkWell(
                        onTap: () {
                          debugPrint("tapped");
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  BlogDetailsPage(blogdetail: blogHeader),
                            ),
                          );
                        },
                        child: MainCard().getMainCard(
                          thumbnail: blogHeader["image"],
                          cardOpaqueText: blogHeader["title"],
                        ),
                      )
                    : const Padding(
                        padding: EdgeInsets.symmetric(vertical: 80.0),
                        child: Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFF2563EB),
                          ),
                        ),
                      ),

              // 2. Section Header: "Latest Stories"
              if (blogBody != null)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 4,
                            height: 18,
                            decoration: BoxDecoration(
                              color: const Color(0xFF2563EB),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            "Latest Stories",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                              letterSpacing: -0.3,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "${blogBody.length} posts",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),

              // 3. Body of the blog
              blogBody != null
                  ? Column(
                      children: [
                        for (var i = 0; i < blogBody.length; i++)
                          //go to blogdetails page when tapped
                          Bloglist().getCard(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    BlogDetailsPage(blogdetail: blogBody[i]),
                              ),
                            ),
                            image: blogBody[i]["image"] ?? "No image available",
                            title: blogBody[i]["title"] ?? "No title available",
                            date: blogBody[i]["date"],
                            author:
                                blogBody[i]["author"] ?? "Author undisclosed",
                            comments: blogBody[i]["comments"]?.length ?? 0,
                            description:
                                blogBody[i]["content"] ??
                                "No description available",
                          ),
                        // Spacing at the bottom so the floating bottom nav doesn't cover content
                        const SizedBox(height: 90),
                      ],
                    )
                  : const Padding(
                      padding: EdgeInsets.symmetric(vertical: 60.0),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF2563EB),
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  void getBlog() async {
    try {
      var response = await dio.get(
        'http://127.0.0.1:8000/EPSTORE/API/get_posts',
      );
      var data = response.data;
      //making the fisrt post not shiw on the cardlist
      var firstindex = data[0];
      var body = data.sublist(1);
      if (mounted) {
        setState(() {
          blogHeader = firstindex;
          blogBody = body;
        });
        debugPrint(response.data.toString());
      }
    } catch (e) {
      debugPrint("Error fetching blog: $e");
    }
  }
}
