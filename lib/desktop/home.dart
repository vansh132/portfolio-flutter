import 'dart:html' as html;
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:line_icons/line_icons.dart';

class DesktopHomeScreen extends StatefulWidget {
  const DesktopHomeScreen({super.key});

  @override
  State<DesktopHomeScreen> createState() => _DesktopHomeScreenState();
}

final aboutKey = GlobalKey();
final educationKey = GlobalKey();
final projectKey = GlobalKey();
final awardKey = GlobalKey();
final skillsKey = GlobalKey();

class _DesktopHomeScreenState extends State<DesktopHomeScreen> {
  void scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  }

  List<Achievement> achievements = [
    Achievement(
      title: "Appreciation from Vice Chancellor for developing CU Report Rover",
      date: "October 2024",
      screenshot: "assets/achievements/Appreciation-from-vc.jpeg",
    ),
    Achievement(
      title:
          "Copyright for EventQuest Application by Copyright Office, Goverment of India",
      date: "August 2024",
      screenshot: "assets/achievements/copyright.jpeg",
    ),
    Achievement(
      title:
          "Silver Medalist at IEEE UVCE Hackathon (CodyFury 7.0) - App Track Development",
      date: "August 2024",
      screenshot: "assets/achievements/codefury.jpg",
    ),
    Achievement(
      title:
          "Awarded at IEEE VTS Bangalore Hackathon - ATRIA Institute of Technology",
      date: "March 2024",
      screenshot: "assets/achievements/IEEE VTS.jpeg",
    ),
    Achievement(
      title:
          "Best Inestimable Student of the Year - Presidency College (Batch 2020 - 2023)",
      date: "August 2023",
      screenshot: "assets/achievements/best.jpg",
    ),
  ];

  List<Project> projects = [
    Project(
      title: "CU Report Rover",
      web: true,
      isLive: true,
      url: "https://vansh132.github.io/report-demo-web/",
      description:
          "Automated Event Report Generator Tool for CHRIST (Deemed to be University)",
      sourceCodeUrl: "https://github.com/vansh132/report",
      screenshots: [
        "assets/cu-report-rover/image1.png",
      ],
    ),
    Project(
      title: "EventQuest",
      description:
          "Activity Forum for Computer Science Department of CHRIST (Deemed to be University)",
      sourceCodeUrl: "https://github.com/vansh132/EventQuest",
      screenshots: [
        "assets/eventquest-final/eventquest-1.png",
        "assets/eventquest-final/eventquest-0.png",
        "assets/eventquest-final/eventquest-2.png",
        "assets/eventquest-final/eventquest-3.png",
        "assets/eventquest-final/eventquest-4.png",
        "assets/eventquest-final/eventquest-5.png",
        "assets/eventquest-final/eventquest-6.png",
        "assets/eventquest-final/eventquest-7.png",
        "assets/cu-validator-final/0.png",
        "assets/cu-validator-final/1.png",
        "assets/cu-validator-final/2.png",
        "assets/cu-validator-final/3.png",
        "assets/cu-validator-final/4.png",
        "assets/cu-validator-final/5.png",
        "assets/cu-validator-final/6.png",
        "assets/cu-validator-final/7.png",
      ],
    ),
    Project(
      title: "ResQAid",
      description: "Detects the disaster and sends alerts and SOS messages",
      sourceCodeUrl: "https://github.com/vansh132/ResQAid",
      screenshots: [
        "assets/reqaid-final/0.png",
        "assets/reqaid-final/1.png",
        "assets/reqaid-final/2.png",
        "assets/reqaid-final/3.png",
        "assets/reqaid-final/4.png",
        "assets/reqaid-final/5.png",
        "assets/reqaid-final/6.png",
        "assets/reqaid-final/7.png",
        "assets/reqaid-final/8.png",
        "assets/reqaid-final/9.png",
        "assets/reqaid-final/10.png",
        "assets/reqaid-final/11.png",
      ],
    ),
    Project(
      title: "Technozia",
      web: true,
      description: "College Fest Registration Portal for Presidency College",
      sourceCodeUrl: "https://github.com/vansh132/technozia",
      screenshots: [
        "assets/technozia - final/0.png",
        "assets/technozia - final/1.png",
        "assets/technozia - final/admin-1.jpg",
        "assets/technozia - final/admin-2.jpg",
        "assets/technozia - final/admin-3.jpg",
        "assets/technozia - final/admin-4.jpg",
        "assets/technozia - final/coreteam-1.jpg",
        "assets/technozia - final/coreteam-2.jpg",
        "assets/technozia - final/members-1.jpg",
        "assets/technozia - final/members-2.jpg",
        "assets/technozia - final/members-3.jpg",
        "assets/technozia - final/participant-1.jpg",
        "assets/technozia - final/participant-2.jpg",
        "assets/technozia - final/participant-3.jpg",
        "assets/technozia - final/participant-4.jpg",
        "assets/technozia - final/participant-5.jpg",
      ],
    ),
    // Project(
    //   title: "Abisiniya Tours & Travels",
    //   description:
    //       "Affordable Air Tickets, Holiday Home and Car Rental Services",
    //   sourceCodeUrl: "freelance",
    //   screenshots: [
    //     "assets/abisiniya-final/0.png",
    //     "assets/abisiniya-final/1.png",
    //     "assets/abisiniya-final/2.png",
    //     "assets/abisiniya-final/2-1.png",
    //     "assets/abisiniya-final/2-2.png",
    //     "assets/abisiniya-final/3.png",
    //     "assets/abisiniya-final/3-1.png",
    //     "assets/abisiniya-final/4.png",
    //     "assets/abisiniya-final/5.png",
    //     "assets/abisiniya-final/6.png",
    //     "assets/abisiniya-final/7.png",
    //     "assets/abisiniya-final/8.png",
    //     "assets/abisiniya-final/9.png",
    //     "assets/abisiniya-final/10.png",
    //     "assets/abisiniya-final/11.png",
    //   ],
    // ),
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: height * 0.1,
        // backgroundColor: Colors.red,
        title: const Text('Vansh Shah'),
        titleTextStyle: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: width <= 425 ? true : false,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xff1b0a07), // #AFDBF5
                Color(0xff7f0012), // #FEFEFA
              ],
            ),
          ),
        ),
        actions: width <= 425
            ? []
            : [
                GestureDetector(
                  onTap: () {
                    scrollToSection(aboutKey);
                  },
                  child: Text(
                    "About",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                GestureDetector(
                  onTap: () {
                    scrollToSection(educationKey);
                  },
                  child: Text(
                    "Education",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                GestureDetector(
                  onTap: () {
                    scrollToSection(projectKey);
                  },
                  child: Text(
                    "Projects",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                GestureDetector(
                  onTap: () {
                    scrollToSection(awardKey);
                  },
                  child: Text(
                    "Awards & Honors",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                // GestureDetector(
                //   onTap: () {
                //     scrollToSection(skillsKey);
                //   },
                //   child: Text(
                //     "Skiils",
                //     style: GoogleFonts.poppins(
                //       color: Colors.white,
                //       fontWeight: FontWeight.bold,
                //       letterSpacing: 0.5,
                //     ),
                //   ),
                // ),
                // const SizedBox(width: 24),
              ],
      ),
      bottomNavigationBar: Container(
        color: Colors.black,
        height: MediaQuery.of(context).size.height * 0.08,
        width: MediaQuery.of(context).size.width,
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton.icon(
                    icon: const Icon(
                      LineIcons.linkedinIn,
                      color: Colors.blue,
                    ),
                    onPressed: () {
                      html.window.open(
                        "https://www.linkedin.com/in/vanshah/",
                        'new tab',
                      );
                    },
                    label: Text(
                      "LinkedIn",
                      style: GoogleFonts.roboto(
                        color: Colors.blue,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    icon: const Icon(
                      LineIcons.github,
                      color: Colors.blueGrey,
                    ),
                    onPressed: () {
                      html.window.open(
                        "https://www.github.com/vansh132/",
                        'new tab',
                      );
                    },
                    label: Text(
                      "Github",
                      style: GoogleFonts.openSans(
                        color: Colors.blueGrey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Expanded(
              child: Center(
                  child: Text(
                "Developed by Vansh Shah",
                style: TextStyle(
                  color: Colors.white,
                ),
              )),
            ),
            const Expanded(
              child: Center(
                  child: Text(
                "Email: vanshah.132@gmail.com",
                style: TextStyle(
                  color: Colors.blueGrey,
                ),
              )),
            ),
          ],
        ),
      ),
      body: Container(
        height: height,
        // width: double.infinity,
        // decoration: const BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage("assets/images/gradient.png"),
        //     fit: BoxFit.cover,
        //   ),
        // ),
        color: Colors.black,
        // decoration: const BoxDecoration(
        //   gradient: LinearGradient(
        //     begin: Alignment.topLeft,
        //     end: Alignment.bottomRight,
        //     colors: [
        //       Color(0xff7f0012), // #FEFEFA
        //       Color(0xff1b0a07), // #AFDBF5
        //     ],
        //   ),
        // ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                key: aboutKey,
                height: 500,
                // color: Colors.white,
                alignment: Alignment.center,
                // width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hey, ",
                      style: GoogleFonts.montserrat(
                        fontSize: 40,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "I'm Vansh Shah",
                      style: GoogleFonts.montserrat(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    SizedBox(
                      // width: 250.0,
                      child: DefaultTextStyle(
                        style: const TextStyle(
                          fontSize: 30.0,
                          fontFamily: 'Agne',
                          color: Colors.white,
                        ),
                        child: AnimatedTextKit(
                          repeatForever: true,
                          animatedTexts: [
                            TypewriterAnimatedText(
                              'Full Stack Developer',
                            ),
                            TypewriterAnimatedText(
                              'Backend Developer',
                            ),
                            TypewriterAnimatedText(
                              'Flutter Developer',
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.download),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xff003153),
                        minimumSize: const Size(150, 60),
                      ),
                      onPressed: () {
                        html.window.open(
                            "https://vansh-resume.tiiny.site/", 'new tab');
                      },
                      label: Text(
                        "Resume",
                        style: GoogleFonts.roboto(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Change of Section
              Divider(
                color: Colors.grey.withOpacity(0.2),
              ),
              // Education
              Container(
                key: educationKey,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 36,
                    ),
                    Text(
                      "Education",
                      style: GoogleFonts.montserrat(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const _EducationTile(
                      college: "CHRIST (Deemed to be University)",
                      degree: "Master's of Computer Application",
                      url: "https://christuniversity.in/",
                      imagePath: 'assets/images/christ.png',
                      duration: "2023 - 2025",
                      grade: "Grade: 9.38 CGPA",
                    ),
                    const _EducationTile(
                      college: "Presidency College",
                      degree: "Bachelor's of Computer Application",
                      url: "https://presidencycollege.ac.in/",
                      imagePath: "assets/images/presidency.png",
                      duration: "2020 - 2023",
                      grade: "Grade: 9.31 CGPA",
                    ),
                    const _EducationTile(
                      college: "The H.B. Kapadia New High School",
                      degree: "Higher Secondary ",
                      imagePath: "assets/images/hbk.png",
                      url: "https://hbkapadia.com/",
                      duration: "2018 - 2020",
                      grade: "Grade: 9.10 CGPA",
                    ),
                    const SizedBox(
                      height: 36,
                    ),
                  ],
                ),
              ),
              // Change of Section
              Divider(
                color: Colors.grey.withOpacity(0.2),
              ),
              // Projects
              Container(
                key: projectKey,
                // height: 500,
                width: double.infinity,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 36,
                    ),
                    Text(
                      "Recent Projects",
                      style: GoogleFonts.montserrat(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      height: 630,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final project = projects[index];

                          return projectCard(context, project);
                        },
                        itemCount: projects.length,
                      ),
                    ),
                    const SizedBox(
                      height: 36,
                    ),
                  ],
                ),
              ),
              // Change of Section
              Divider(
                color: Colors.grey.withOpacity(0.2),
              ),
              Container(
                key: awardKey,
                // color: Colors.green,
                // height: 500,
                width: double.infinity,
                alignment: Alignment.center,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 36,
                    ),
                    Text(
                      "Awards & Honours",
                      style: GoogleFonts.montserrat(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      height: 504,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final achievement = achievements[index];

                          return achievementCard(achievement);
                        },
                        itemCount: achievements.length,
                      ),
                    ),
                    const SizedBox(
                      height: 36,
                    ),
                  ],
                ),
              ),
              // Change of Section
              Divider(
                color: Colors.grey.withOpacity(0.2),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget achievementCard(Achievement achievement) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              color: Colors.white.withOpacity(0.2),
              image: DecorationImage(
                image: AssetImage(achievement.screenshot),
                fit: BoxFit.fill,
              ),
            ),
            height: 280,
            width: 380,
          ),
          Container(
            width: 450,
            height: 200,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              // borderRadius: const BorderRadius.only(
              //   bottomLeft: Radius.circular(12),
              //   bottomRight: Radius.circular(12),
              // ),
              color: Colors.white.withOpacity(0.2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    achievement.title,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.montserrat(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  achievement.date,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.3),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget projectCard(BuildContext context, Project project) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              color: Colors.white.withOpacity(0.2),
              image: DecorationImage(
                image: AssetImage(project.screenshots[0]),
                fit: BoxFit.contain,
              ),
            ),
            height: 400,
            width: 450,
          ),
          Container(
            width: 450,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              // borderRadius: const BorderRadius.only(
              //   bottomLeft: Radius.circular(12),
              //   bottomRight: Radius.circular(12),
              // ),
              color: Colors.white.withOpacity(0.2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  project.title,
                  style: GoogleFonts.montserrat(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  project.description,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 450,
            color: Colors.white.withOpacity(0.2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                project.android
                    ? const Row(
                        children: [
                          Icon(
                            Icons.android,
                            color: Colors.green,
                          ),
                          SizedBox(
                            width: 6,
                          ),
                          Text(
                            "Android",
                            style: TextStyle(
                              color: Colors.green,
                            ),
                          ),
                        ],
                      )
                    : const SizedBox.shrink(),
                const SizedBox(width: 10),
                project.android
                    ? const Row(
                        children: [
                          Icon(
                            LineIcons.swift,
                            color: Colors.orange,
                          ),
                          SizedBox(
                            width: 6,
                          ),
                          Text(
                            "iOS",
                            style: TextStyle(
                              color: Colors.orange,
                            ),
                          ),
                        ],
                      )
                    : const SizedBox.shrink(),
                const SizedBox(width: 10),
                project.web
                    ? const Row(
                        children: [
                          Icon(
                            LineIcons.globe,
                            color: Colors.yellow,
                          ),
                          SizedBox(
                            width: 6,
                          ),
                          Text(
                            "Web",
                            style: TextStyle(
                              color: Colors.yellow,
                            ),
                          ),
                        ],
                      )
                    : const SizedBox.shrink(),
              ],
            ),
          ),
          Container(
            width: 450,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
              color: Colors.white.withOpacity(0.2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton.icon(
                  onPressed: () {
                    html.window.open(project.sourceCodeUrl, 'new tab');
                  },
                  label: const Text("Source Code"),
                  icon: const Icon(Icons.code),
                  style: TextButton.styleFrom(
                    // primary: Colors.white,
                    backgroundColor: Colors.black.withOpacity(0.5),
                    foregroundColor: Colors.grey,
                  ),
                ),
                TextButton.icon(
                  style: TextButton.styleFrom(
                    // primary: Colors.white,
                    backgroundColor: Colors.black.withOpacity(0.5),
                    foregroundColor: Colors.grey,
                  ),
                  onPressed: () {
                    if (project.isLive == true) {
                      html.window.open(project.url, 'new tab');
                    } else {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            backgroundColor: Colors.white.withOpacity(0.9),
                            title: Center(child: Text(project.title)),
                            content: Container(
                              width: double.maxFinite,
                              child: GridView.builder(
                                shrinkWrap: true,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3, // Adjust to fit the layout
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                ),
                                itemCount: project.screenshots.length,
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                    onTap: () {
                                      // Optionally, show the full screen image
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return Dialog(
                                            backgroundColor: Colors.transparent,
                                            child: GestureDetector(
                                              onTap: () =>
                                                  Navigator.pop(context),
                                              child: Image.asset(
                                                project.screenshots[index],
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    child: Image.asset(
                                      project.screenshots[index],
                                      fit: BoxFit.contain,
                                    ),
                                  );
                                },
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: const Text('Close'),
                              ),
                            ],
                          );
                        },
                      );
                    }
                  },
                  label: Text(project.isLive ? "Live Demo" : "Preview"),
                  icon: Icon(project.isLive ? Icons.link : Icons.image_rounded),
                  // color: Colors.white,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _EducationTile extends StatelessWidget {
  final String college;
  final String url;
  final String degree;
  final String imagePath;
  final String duration;
  final String grade;

  const _EducationTile({
    required this.college,
    required this.url,
    required this.degree,
    required this.imagePath,
    required this.duration,
    required this.grade,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GestureDetector(
        onTap: () {
          // Open the college website
          html.window.open(url, 'christ university');
        },
        child: Container(
          width: width <= 425 ? width : width * 0.45,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.asset(
                      imagePath,
                      height: 100,
                      width: 180,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 24,
                ),
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        degree,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff003153),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        college,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        duration,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Text(
                        grade,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Project {
  final String title;
  final String description;
  bool android;
  bool ios;
  bool web;
  String sourceCodeUrl;
  final List<String> screenshots;
  bool isLive;
  String url;

  Project({
    required this.title,
    required this.description,
    required this.screenshots,
    this.sourceCodeUrl = "https://github.com/vansh132",
    this.android = true,
    this.ios = true,
    this.web = false,
    this.isLive = false,
    this.url = "",
  });
}

class Achievement {
  final String title;
  final String date;
  final String screenshot;

  Achievement({
    required this.title,
    required this.date,
    required this.screenshot,
  });
}
