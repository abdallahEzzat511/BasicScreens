import 'package:flutter/material.dart';

class AnimatedProfileCard extends StatefulWidget {
  const AnimatedProfileCard({super.key});

  @override
  State<AnimatedProfileCard> createState() => _AnimatedProfileCardState();
}

class _AnimatedProfileCardState extends State<AnimatedProfileCard> {
  bool isExpanded = false;
  bool showAvatar = true;
  bool isResized = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Animated Profile Card",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      backgroundColor: Colors.grey.shade200,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: AnimatedContainer(
              duration: Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              width: isResized ? 320 : 260,
              height: isResized ? 250 : 200,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: LinearGradient(
                  colors: isResized
                      ? [Colors.teal.shade700, Colors.lime]
                      : [Colors.grey.shade800, Colors.lightBlue],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 15,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    transitionBuilder: (child, animation) =>
                        ScaleTransition(scale: animation, child: child),
                    child: showAvatar
                        ? CircleAvatar(
                            key: ValueKey("avatar"),
                            radius: 40,
                            backgroundImage: AssetImage(
                              "assets/images/ProfilePhoto2.jpeg",
                            ),
                          )
                        : Container(
                            key: ValueKey("star"),
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.black87,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 40,
                            ),
                          ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Abdallah Ezzat",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  AnimatedSwitcher(
                    duration: Duration(milliseconds: 400),
                    transitionBuilder: (child, animation) =>
                        FadeTransition(opacity: animation, child: child),
                    child: isExpanded
                        ? Column(
                            key: ValueKey("details"),
                            children: [
                              SizedBox(height: 10),
                              Text(
                                "Flutter Developer",
                                style: TextStyle(color: Colors.white70),
                              ),
                              SizedBox(height: 15),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Icon(Icons.favorite, color: Colors.pink),
                                  Icon(Icons.share, color: Colors.white),
                                  Icon(Icons.message, color: Colors.white),
                                ],
                              ),
                            ],
                          )
                        : const SizedBox(key: ValueKey("empty")),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 40),

          Wrap(
            spacing: 15,
            runSpacing: 15,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    isResized = !isResized;
                  });
                },
                icon: Icon(Icons.crop_square),
                label: Text("Resize & Color"),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    showAvatar = !showAvatar;
                  });
                },
                icon: Icon(Icons.person),
                label: Text("Toggle Avatar"),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                icon: Icon(Icons.info),
                label: Text("Show/Hide Details"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
