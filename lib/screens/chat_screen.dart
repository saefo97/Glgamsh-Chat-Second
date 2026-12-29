import 'package:chat_second/components/loading_screen.dart';
import 'package:chat_second/constans.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../components/app_drawer.dart';

class ChatScreen extends StatefulWidget {
  ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  TextEditingController messageController = TextEditingController();

  String userEmail = "";

  getUserEmail() {
    userEmail = FirebaseAuth.instance.currentUser!.email!;
  }

  @override
  void initState() {
    getUserEmail();
    print(userEmail);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Chat"),
        backgroundColor: kDarkColor1,
        // centerTitle: true,
        // actions: [
        //   Icon(Icons.phone),
        //   Icon(Icons.video_camera_front_rounded),
        //   Icon(Icons.menu)
        // ],
        // leading: Icon(Icons.add),
      ),
      endDrawer: AppDrawer(),
      body: SafeArea(
        bottom: true,
        child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection("messages")
              .orderBy("time", descending: true)
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return LoadingScreen();
            } else if (snapshot.connectionState == ConnectionState.active) {
              if (snapshot.data!.docs.isEmpty || !snapshot.hasData) {
                return Center(
                  child: Text(
                    "No Messages Yet!",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'times',
                      color: kDarkColor1,
                    ),
                  ),
                );
              } else {
                return ListView.builder(
                  reverse: true,
                  itemCount: snapshot.data!.size,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.only(bottom: 8),
                      alignment:
                          userEmail == snapshot.data!.docs[index]["sender"]
                          ? AlignmentGeometry.centerRight
                          : Alignment.centerLeft,

                      child: Container(
                        decoration: BoxDecoration(
                          color:
                              userEmail == snapshot.data!.docs[index]["sender"]
                              ? kLightColor1
                              : kDarkColor2,
                          borderRadius:
                              userEmail == snapshot.data!.docs[index]["sender"]
                              ? BorderRadius.only(
                                  bottomLeft: Radius.circular(32),
                                  bottomRight: Radius.circular(32),
                                  topLeft: Radius.circular(32),
                                )
                              : BorderRadius.only(
                                  bottomLeft: Radius.circular(32),
                                  bottomRight: Radius.circular(32),
                                  topRight: Radius.circular(32),
                                ),
                        ),
                        padding: EdgeInsets.all(8),
                        child: Text(
                          snapshot.data!.docs[index]["message"],
                          style: TextStyle(
                            fontFamily: "times",
                            color:
                                userEmail ==
                                    snapshot.data!.docs[index]["sender"]
                                ? Colors.black
                                : Colors.white,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    );
                  },
                  padding: EdgeInsets.only(left: 8.0, right: 8.0, bottom: 72),
                );
              }
            }
            return Container();
          },
        ),
      ),
      bottomSheet: SafeArea(
        bottom: true,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: messageController,
                  minLines: 1,
                  maxLines: 5,
                  decoration: InputDecoration(
                    hint: Text("Type a message"),
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),
              IconButton(
                color: kDarkColor1,

                onPressed: () {
                  FirebaseFirestore.instance.collection("messages").doc().set({
                    "message": messageController.text.trim(),
                    "sender": userEmail,
                    "time": DateTime.now(),
                  });
                  messageController.clear();
                },
                icon: Icon(Icons.send),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
