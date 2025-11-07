import 'package:flutter/material.dart';

class Social {
  String title;
  String? subText;
  String? time;
  Widget? icon;

  Social({required this.title, this.subText, this.time, this.icon});
}

class Task7 extends StatelessWidget {
  Task7({super.key});
  final List<Social> socials = [
    Social(title: "Youtube", subText: "5 minutes"),
    Social(title: "Tiktok", icon: Text("Icon")),
    Social(title: "Telegram", time: '45 min ago'),
    //Social(title: 'Whatsapp'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 240, 237, 237),
      body: Center(
        child: Container(
          // height: 350,
          width: 400,
          padding: EdgeInsets.all(20),
          margin: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Recent Activity",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "All Activity",
                    style: TextStyle(
                      fontSize: 15,
                      color: Color.fromARGB(255, 17, 51, 176),
                    ),
                  ),
                ],
              ),
              //SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 18,
                children: socials.map((e) => box(e)).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container box(Social data) {
    return Container(
      //height: 60,
      decoration: BoxDecoration(
        color: const Color.fromRGBO(255, 238, 230, 1.0),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            spacing: 10,
            children: [
              data.icon ?? FlutterLogo(size: 28),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    data.title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    data.subText ?? "3 minutes",
                    style: TextStyle(
                      fontSize: 13,
                      color: Color.fromARGB(255, 15, 96, 202),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              Text(
                data.time ?? "5 min ago",
                style: TextStyle(
                  fontSize: 13,
                  color: const Color.fromARGB(135, 12, 77, 173),
                ),
              ),

              Text(">", style: TextStyle(fontSize: 18)),
            ],
          ),
        ],
      ),
    );
  }
}
