// ignore_for_file: avoid_init_to_null, deprecated_member_use

import 'dart:ui';
import 'package:blog/pages/commentsPage.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class BlogDetailsPage extends StatefulWidget {
  final dynamic blogdetail;
  const BlogDetailsPage({super.key, this.blogdetail});

  @override
  State<BlogDetailsPage> createState() =>
      // ignore: no_logic_in_create_state
      _BlogDetailsPageState(blogdetail: blogdetail);
}

class _BlogDetailsPageState extends State<BlogDetailsPage> {
  final dynamic blogdetail;
  dynamic blogcontent = null;
  dynamic blogcomment = null;
  final Dio dio = Dio();
  //const
  _BlogDetailsPageState({required this.blogdetail});
  bool isBookmarked = false;

  @override
  void initState() {
    super.initState();
    getBlogcontent();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      // The bulky standard AppBar has been removed in favor of an immersive
      // hero header with floating frosted-glass navigation buttons.
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. HERO HEADER WITH GLASS CARD & FLOATING GLASS CONTROLS
            _buildHeroHeader(context),

            // 2. ENGAGEMENT & STATS BAR (Share, Comments, Reading Time)
            _buildEngagementBar(),

            // 3. ARTICLE CONTENT
            _buildArticleContent(),

            const SizedBox(height: 12),

            // 4. COMMENTS SECTION
            _buildCommentsSection(),

            const SizedBox(height: 35),
          ],
        ),
      ),
    );
  }

  // --- 1. HERO HEADER ---
  Widget _buildHeroHeader(BuildContext context) {
    return SizedBox(
      height: 420,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.network(blogdetail["image"] ?? "", fit: BoxFit.cover),

          // Gradient overlay for depth & contrast
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.55),
                  Colors.transparent,
                  Colors.black.withOpacity(0.75),
                ],
                stops: const [0.0, 0.4, 1.0],
              ),
            ),
          ),

          // Top Floating Navigation Bar (Glassy Back Button + Action Buttons)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Align(
                alignment: Alignment.topCenter,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Glassy Back Button
                    _buildGlassCircleButton(
                      icon: Icons.arrow_back_ios_new_rounded,
                      onTap: () => Navigator.pop(context),
                    ),
                    // Right Glass Action Buttons
                    Row(
                      children: [
                        _buildGlassCircleButton(
                          icon: isBookmarked
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_outline_rounded,
                          color: isBookmarked ? Colors.amber : Colors.white,
                          onTap: () {
                            setState(() {
                              isBookmarked = !isBookmarked;
                            });
                          },
                        ),
                        const SizedBox(width: 10),
                        _buildGlassCircleButton(
                          icon: Icons.share_rounded,
                          onTap: () {
                            debugPrint("Shared tapped");
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom Glassy Information Card
          Positioned(
            left: 16,
            right: 16,
            bottom: 20,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Category Tag
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2563EB).withOpacity(0.85),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          blogdetail["category"] ?? "CATEGORY",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Headline Title
                      Text(
                        blogdetail["title"] ?? "Blog Headline Title",
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          height: 1.3,
                          letterSpacing: -0.3,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 12),

                      // Author & Date Row
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 12,
                            backgroundImage: NetworkImage(
                              blogdetail["image"] ?? "loading",
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            blogdetail["author"] ?? "Author Name",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Icon(
                            Icons.calendar_today_rounded,
                            color: Colors.white.withOpacity(0.85),
                            size: 13,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            blogdetail["date"] ?? "Date",
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper: Glassmorphic Circular Icon Button
  Widget _buildGlassCircleButton({
    required IconData icon,
    required VoidCallback onTap,
    Color color = Colors.white,
  }) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: InkWell(
          onTap: onTap,
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.35),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Center(child: Icon(icon, color: color, size: 19)),
          ),
        ),
      ),
    );
  }

  // --- 2. ENGAGEMENT BAR ---
  Widget _buildEngagementBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildEngagementItem(
            icon: Icons.share_outlined,
            label: "Share",
            onTap: () => debugPrint("Share pressed"),
          ),
          Container(height: 24, width: 1, color: Colors.grey.shade300),
          _buildEngagementItem(
            icon: Icons.chat_bubble_outline_rounded,
            label: "${blogcomment?.length ?? 0} Comments",
            onTap: () => debugPrint("Comments pressed"),
          ),
          Container(height: 24, width: 1, color: Colors.grey.shade300),
          Row(
            children: [
              Icon(Icons.timer_outlined, size: 18, color: Colors.grey.shade600),
              const SizedBox(width: 6),
              Text(
                "4 min read",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEngagementItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF2563EB)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
        ],
      ),
    );
  }

  // --- 3. ARTICLE CONTENT ---
  Widget _buildArticleContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            child:
                blogcontent != null && blogcontent.toString().trim().isNotEmpty
                ? Text(
                    blogcontent.toString(),
                    style: TextStyle(
                      color: Colors.grey.shade900,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      height: 1.55,
                    ),
                  )
                : Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(color: Colors.black),
                    ),
                  ),
          ),
          const SizedBox(height: 16),
          Text(
            blogdetail["description"] ?? "No description available",
            style: TextStyle(
              color: Colors.grey.shade800,
              fontSize: 15,
              height: 1.7,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> getBlogcontent() async {
    try {
      final response = await dio.get(
        'http://127.0.0.1:8000/EPSTORE/API/get_posts/${blogdetail["post_id"]}',
      );
      final data = response.data;
      final post = data.firstWhere(
        (item) => item["title"] == blogdetail["title"],
      );
      if (mounted) {
        setState(() {
          blogcontent = post["content"];
          blogcomment = post["comments"];
          debugPrint("Fetched blog comment: $blogcomment");
        });
      }
    } catch (e) {
      debugPrint("Error fetching blog content: $e");
    }
  }

  // --- 4. COMMENTS SECTION ---
  Widget _buildCommentsSection() {
    return blogcomment != null
        ? Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Commentspage(commentArray: blogcomment),
                          ),
                        );
                      },
                      child: const Text(
                        "Recent Comments",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Commentspage(commentArray: blogcomment),
                          ),
                        );
                      },
                      child: const Row(
                        children: [
                          Icon(
                            Icons.add_box_rounded,
                            size: 16,
                            color: Color(0xFF111111),
                          ),
                          SizedBox(width: 5),
                          Text(
                            "Add Comment",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF111111),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                blogcomment != null &&
                        blogcomment.isNotEmpty &&
                        blogcomment.length > 0
                    ? Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE0E0E0),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 15,
                                  backgroundColor: Colors.black,
                                  child: Icon(
                                    Icons.person,
                                    size: 20,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        (blogcomment[0]["name"] ?? "Anonymous")
                                            .toString(),
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF0F172A),
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        (blogcomment[0]["date"] ?? "")
                                            .toString(),
                                        style: TextStyle(
                                          color: Colors.grey.shade700,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              blogcomment[0]["message"].toString(),
                              style: TextStyle(
                                color: Colors.grey.shade800,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      )
                    : Column(
                        children: [
                          Divider(color: Colors.black),
                          Padding(padding: EdgeInsets.all(10)),
                          Center(
                            child: Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE0E0E0),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: const Text(
                                    "No comments yet",
                                    style: TextStyle(
                                      color: Color(0xFF111111),
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text("Be the first to comment"),
                              ],
                            ),
                          ),
                          Divider(color: Colors.black),
                        ],
                      ),
                const SizedBox(height: 5),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_drop_down,
                        color: Color(0xFF111111),
                        size: 20,
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  Commentspage(commentArray: blogcomment),
                            ),
                          );
                        },
                        child: Text(
                          "Load more",
                          style: TextStyle(
                            color: Color(0xFF111111),
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        : CircularProgressIndicator(color: Colors.black);
  }
}
