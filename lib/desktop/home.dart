import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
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
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        // decoration: const BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage("assets/images/gradient.png"),
        //     fit: BoxFit.cover,
        //   ),
        // ),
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                key: aboutKey,
                height: 500,
                color: Colors.white,
                alignment: Alignment.center,
                width: double.infinity,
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
              Container(
                key: educationKey,
                // color: Colors.white,
                // decoration: const BoxDecoration(
                //   gradient: LinearGradient(
                //     end: Alignment.topLeft,
                //     begin: Alignment.bottomRight,
                //     colors: [
                //       Color(0xffFEFEFA), // #FEFEFA
                //       Color(0xffAFDBF5), // #AFDBF5
                //     ],
                //   ),
                // ),
                height: 500,
                alignment: Alignment.center,
                width: double.infinity,
                child: const Text("Education"),
              ),
              Container(
                key: projectKey,
                // color: Colors.red,
                height: 500,
                width: double.infinity,
                alignment: Alignment.center,
                child: const Text("Projects"),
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
