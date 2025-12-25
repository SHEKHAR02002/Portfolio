import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProjectDetailsPage extends StatefulWidget {
  const ProjectDetailsPage({super.key});

  @override
  State<ProjectDetailsPage> createState() => _ProjectDetailsPageState();
}

class _ProjectDetailsPageState extends State<ProjectDetailsPage> {
  List projectPoints = [
    'Overview',
    'Research',
    'Analysis',
    'Ideation',
    'Solution'
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/dottedImage.jpg', // Add your image asset here
              fit: BoxFit.cover, // Ensure the image covers the entire screen
            ),
          ),
          // Main Content (Wrapped in SingleChildScrollView)
          SingleChildScrollView(
            child: Container(
              color: Colors.transparent,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30),
                    child: Divider(color: Colors.black),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          child: Text(
                            'Home',
                            style: GoogleFonts.nunitoSans(
                              textStyle: const TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                  letterSpacing: .2,
                                  fontWeight: FontWeight.normal),
                            ),
                          ),
                        ),
                        const SizedBox(width: 30),
                        Text(
                          'Projects',
                          style: GoogleFonts.nunitoSans(
                            textStyle: const TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                letterSpacing: .2,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30),
                    child: Divider(color: Colors.black),
                  ),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset('assets/petaraa_main.png'),
                        const SizedBox(width: 100),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                                width: 200,
                                child: Image.asset('assets/petaraa_text.png')),
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                      decoration: const BoxDecoration(
                                          color: Color(0xffd0bef8)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 10),
                                        child: Text(
                                          'My Role',
                                          style: GoogleFonts.nunitoSans(
                                            textStyle: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                              letterSpacing: .5,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: _buildDescriptionText(
                                          'UX Research,Competitive Analysis,Wireframing,User Interface'),
                                    ),
                                  ],
                                ),
                                const SizedBox(width: 100),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      decoration: const BoxDecoration(
                                          color: Color(0xffd0bef8)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 10),
                                        child: Text(
                                          'Type of project',
                                          style: GoogleFonts.nunitoSans(
                                            textStyle: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                              letterSpacing: .5,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children:
                                          _buildDescriptionText('UX Research'),
                                    ),
                                    const SizedBox(height: 30),
                                    Container(
                                      decoration: const BoxDecoration(
                                          color: Color(0xffd0bef8)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 10),
                                        child: Text(
                                          'Timeline',
                                          style: GoogleFonts.nunitoSans(
                                            textStyle: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                              letterSpacing: .5,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children:
                                          _buildDescriptionText('UX Research'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 100),
                  Center(
                    child: SizedBox(
                      height: 50,
                      child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 50),
                          shrinkWrap: true,
                          itemCount: projectPoints.length,
                          scrollDirection: Axis.horizontal,
                          physics: const NeverScrollableScrollPhysics(),
                          separatorBuilder: (context, index) =>
                              const SizedBox(width: 50),
                          itemBuilder: (context, i) {
                            return Container(
                              decoration:
                                  const BoxDecoration(color: Color(0xfffff0b9)),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 30, vertical: 10),
                                child: Text(
                                  projectPoints[i],
                                  style: GoogleFonts.nunitoSans(
                                    textStyle: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      letterSpacing: .5,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                    ),
                  ),
                  const SizedBox(height: 20)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Function to split and display each word/phrase in a new line
  List<Widget> _buildDescriptionText(String description) {
    if (description.isEmpty) {
      return [const Text('No description available')];
    }

    // Split the description by commas into phrases
    List<String> phrases = description.split(',');

    // Convert each phrase into a Text widget, placing them one below the other
    return phrases
        .map((phrase) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                phrase.trim(), // trim to remove any leading/trailing spaces
                style: const TextStyle(fontSize: 18, color: Colors.black),
              ),
            ))
        .toList();
  }
}
