import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/desktop/project.dart';
import 'package:timeline_tile/timeline_tile.dart';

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

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    // final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: height * 0.1,
        // backgroundColor: Colors.red,
        title: const Text('Vansh Shah'),
        centerTitle: false,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xffFEFEFA), // #FEFEFA
                Color(0xffAFDBF5), // #AFDBF5
              ],
            ),
          ),
        ),
        actions: [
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
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/gradient.png"),
            fit: BoxFit.cover,
          ),
        ),
        // decoration: const BoxDecoration(
        //   gradient: LinearGradient(
        //     begin: Alignment.topLeft,
        //     end: Alignment.bottomRight,
        //     colors: [
        //       Color(0xffFEFEFA), // #FEFEFA
        //       Color(0xffAFDBF5), // #AFDBF5
        //     ],
        //   ),
        // ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                key: aboutKey,
                height: 500,
                color: Colors.white,
                alignment: Alignment.center,
                // width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hey, ",
                          style: GoogleFonts.montserrat(
                            fontSize: 40,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          "I'm Vansh Shah",
                          style: GoogleFonts.montserrat(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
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
                            backgroundColor: const Color(0xff003153),
                            foregroundColor: Colors.white,
                            minimumSize: const Size(150, 60),
                          ),
                          onPressed: () {},
                          label: const Text(
                            "Resume",
                          ),
                        ),
                      ],
                    ),
                    ClipOval(
                      child: Image.asset(
                        "assets/images/vansh_transparent.png",
                        height: 400,
                        width:
                            280, // Ensure width and height are the same for a perfect circle
                        fit: BoxFit.fill, // Ensures the image fills the circle
                      ),
                    )
                  ],
                ),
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
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: Image.network(
                            "assets/images/graduate.png",
                            height: 250,
                            width: 250,
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              // Master of Computer Application
                              TimelineTile(
                                alignment: TimelineAlign.start,
                                lineXY: 0.1,
                                isFirst: true,
                                indicatorStyle: const IndicatorStyle(
                                  width: 20,
                                  color: Color(0xff003153),
                                ),
                                endChild: const _EducationTile(
                                  college: "CHRIST (Deemed to be University)",
                                  degree: "Master's of Computer Application",
                                  imagePath: 'assets/images/christ.png',
                                  duration: "2023 - 2025",
                                  grade: "Grade: 8.85 CGPA",
                                ),
                              ),
                              // Bachelor of Computer Application
                              TimelineTile(
                                alignment: TimelineAlign.start,
                                lineXY: 0.1,
                                // isLast: true,
                                indicatorStyle: const IndicatorStyle(
                                  width: 20,
                                  color: Color(0xff003153),
                                ),
                                endChild: const _EducationTile(
                                  college: "Presidency College",
                                  degree: "Bachelor's of Computer Application",
                                  imagePath: "assets/images/presidency.png",
                                  duration: "2020 - 2023",
                                  grade: "Grade: 9.23 CGPA",
                                ),
                              ),
                              // Schooling
                              TimelineTile(
                                alignment: TimelineAlign.start,
                                lineXY: 0.1,
                                isLast: true,
                                indicatorStyle: const IndicatorStyle(
                                  width: 20,
                                  color: Color(0xff003153),
                                ),
                                endChild: const _EducationTile(
                                  college: "The H.B. Kapadia New High School",
                                  degree: "Higher Secondary ",
                                  imagePath: "assets/images/hbk.png",
                                  duration: "2020 - 2023",
                                  grade: "Grade: 9.23 CGPA",
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 36,
                    ),
                  ],
                ),
              ),
              Container(
                key: projectKey,
                color: Colors.white,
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
                      ),
                    ),
                    SizedBox(
                      height: 100,
                      width: 100,
                      child: Html(data: """
<iframe width="560" height="315" src="https://www.youtube.com/embed/C3aRyxcpy5A?si=FnFrLrrqYYdko55n" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
"""),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      height: 300,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return Card.filled(
                            shadowColor: Colors.grey.withOpacity(0.3),
                            elevation: 5,
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.asset(
                                    "assets/images/gradient.png",
                                    height: 200,
                                    width: 300,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Project Title",
                                        style: GoogleFonts.montserrat(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        "Project Description",
                                        style: GoogleFonts.montserrat(
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                        itemCount: 3,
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
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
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
              Image.asset(
                imagePath,
                height: 100,
                width: 180,
              ),
              const SizedBox(
                width: 24,
              ),
              Expanded(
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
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
