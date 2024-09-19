import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';

class DesktopHomeScreen extends StatefulWidget {
  const DesktopHomeScreen({super.key});

  @override
  State<DesktopHomeScreen> createState() => _DesktopHomeScreenState();
}

final aboutKey = GlobalKey();
final educationKey = GlobalKey();
final projectKey = GlobalKey();
final awardKey = GlobalKey();
final certificateKey = GlobalKey();

class _DesktopHomeScreenState extends State<DesktopHomeScreen> {
  void scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  }

  List<Project> projects = [
    Project(
      title: "title",
      description: "description",
      screenshots: ["assets/images/gradient.png"],
    )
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
                Color(0xff7f0012), // #FEFEFA
                Color(0xff1b0a07), // #AFDBF5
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
                  child: const Text("About"),
                ),
                GestureDetector(
                  onTap: () {
                    scrollToSection(educationKey);
                  },
                  child: const Text("Education"),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    scrollToSection(projectKey);
                  },
                  child: const Text("Projects"),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    scrollToSection(awardKey);
                  },
                  child: const Text("Awards & Honors"),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    scrollToSection(certificateKey);
                  },
                  child: const Text("Certificates"),
                ),
                const SizedBox(width: 10),
              ],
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
                              'Flutter Developer',
                            ),
                            TypewriterAnimatedText(
                              'Backend Developer',
                            ),
                            TypewriterAnimatedText(
                              'App Developer',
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
                        foregroundColor: Color(0xff003153),
                        minimumSize: const Size(150, 60),
                      ),
                      onPressed: () {},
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
                      imagePath: 'assets/images/christ.png',
                      duration: "2023 - 2025",
                      grade: "Grade: 8.85 CGPA",
                    ),
                    const _EducationTile(
                      college: "Presidency College",
                      degree: "Bachelor's of Computer Application",
                      imagePath: "assets/images/presidency.png",
                      duration: "2020 - 2023",
                      grade: "Grade: 9.23 CGPA",
                    ),
                    const _EducationTile(
                      college: "The H.B. Kapadia New High School",
                      degree: "Higher Secondary ",
                      imagePath: "assets/images/hbk.png",
                      duration: "2020 - 2023",
                      grade: "Grade: 9.23 CGPA",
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
                      height: 500,
                      child: ListView.builder(
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context, index) {
                          final project = projects[index];
                          // return ListTile(
                          //   title: Text(project.title),
                          //   subtitle: Text(project.description),
                          //   onTap: () {
                          //     showDialog(
                          //         context: context,
                          //         builder: (BuildContext context) {
                          //           return AlertDialog();
                          //         });
                          //   },
                          // );
                          return ListTile(
                            title: Text(project.title),
                            subtitle: Text(project.description),
                            onTap: () {
                              // Show the modal dialog with screenshots
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: Text(project.title),
                                    content: Container(
                                      width: double.maxFinite,
                                      child: GridView.builder(
                                        shrinkWrap: true,
                                        gridDelegate:
                                            SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount:
                                              2, // Adjust to fit the layout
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
                                                builder:
                                                    (BuildContext context) {
                                                  return Dialog(
                                                    backgroundColor:
                                                        Colors.transparent,
                                                    child: GestureDetector(
                                                      onTap: () =>
                                                          Navigator.pop(
                                                              context),
                                                      child: Image.asset(
                                                        project
                                                            .screenshots[index],
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                            child: Image.asset(
                                              project.screenshots[index],
                                              fit: BoxFit.cover,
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
                                        child: Text('Close'),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                          );
                        },
                        itemCount: projects.length,
                      ),
                    )
                  ],
                ),
              ),
              Container(
                key: awardKey,
                // color: Colors.green,
                height: 500,
                width: double.infinity,
                alignment: Alignment.center,
                child: const Text("Awards & Honors"),
              ),
              Container(
                key: certificateKey,
                // color: Colors.orange,
                height: 500,
                width: double.infinity,
                alignment: Alignment.center,
                child: const Text("Certificates"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EducationTile extends StatelessWidget {
  final String college;
  final String degree;
  final String imagePath;
  final String duration;
  final String grade;

  const _EducationTile({
    required this.college,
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
    );
  }
}

class Project {
  final String title;
  final String description;
  final List<String> screenshots;

  Project({
    required this.title,
    required this.description,
    required this.screenshots,
  });
}
