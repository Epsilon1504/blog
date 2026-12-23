// ignore_for_file: unnecessary_new, no_logic_in_create_state

import 'package:comment_box/comment/comment.dart';
import 'package:flutter/material.dart';

class Commentspage extends StatefulWidget {
  const Commentspage({super.key, this.commentArray});
  // ignore: prefer_typing_uninitialized_variables
  final commentArray;

  @override
  // ignore: unnecessary_this
  State<Commentspage> createState() =>
      // ignore: unnecessary_this
      _CommentspageState(commentArray: this.commentArray);
}

class _CommentspageState extends State<Commentspage> {
  _CommentspageState({this.commentArray});
  dynamic commentArray;
  dynamic formKey = GlobalKey<FormState>();
  dynamic commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("comments")),
      body: CommentBox(
        userImage: CommentBox.commentImageParser(
          imageURLorPath: "lib/elon.jpg",
        ),
        labelText: 'Write a comment...',
        errorText: 'Comment cannot be blank',
        withBorder: false,
        sendButtonMethod: () {
          // if (formKey.currentState!.validate()) {
          //   print(commentController.text);
          //   setState(() {
          //     var value = {
          //       'name': 'New User',
          //       'pic':
          //           'https://lh3.googleusercontent.com/a-/AOh14GjRHcaendrf6gU5fPIVd8GIl1OgblrMMvGUoCBj4g=s400',
          //       'message': commentController.text,
          //       'date': '2021-01-01 12:00:00',
          //     };
          //     filedata.insert(0, value);
          //   });
          //   commentController.clear();
          //   FocusScope.of(context).unfocus();
          // } else {
          //   print("Not validated");
          // }
        },
        formKey: formKey,
        commentController: commentController,
        backgroundColor: Colors.purple,
        textColor: Colors.white,
        sendWidget: Icon(Icons.send_sharp, size: 30, color: Colors.white),
        child: commentChild(commentArray),
      ),
    );
  }
}

Widget commentChild(blogcomment) {
  if (blogcomment == null || blogcomment.isEmpty) {
    return const Center(child: Text("No comments yet"));
  }
  return ListView(
    children: [
      for (var i = 0; i < blogcomment.length; i++)
        Padding(
          padding: const EdgeInsets.fromLTRB(2.0, 8.0, 2.0, 0.0),
          child: ListTile(
            leading: GestureDetector(
              onTap: () async {
                // Display the image in large form.
                debugPrint("Comment Clicked");
              },
              child: Container(
                height: 50.0,
                width: 50.0,
                decoration: new BoxDecoration(
                  color: Colors.blue,
                  borderRadius: new BorderRadius.all(Radius.circular(50)),
                ),
                child: CircleAvatar(radius: 50, child: Icon(Icons.person)),
              ),
            ),
            title: Text(
              (blogcomment[i]['name'] ?? 'Anonymous').toString(),
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text((blogcomment[i]['message'] ?? '').toString()),
            trailing: Text(
              (blogcomment[i]['date'] ?? '').toString(),
              style: TextStyle(fontSize: 10),
            ),
          ),
        ),
    ],
  );
}
