import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatelessWidget {

  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Profile Card",
        ),

        centerTitle: true,

        backgroundColor:
            const Color(0xff8D6E63),
      ),

      body: SingleChildScrollView(

        child: Padding(

          padding:
              const EdgeInsets.all(20),

          child: Container(

            width: double.infinity,

            padding:
                const EdgeInsets.all(25),

            decoration:
                BoxDecoration(

              gradient:
                  const LinearGradient(

                colors: [

                  Color(0xff8D6E63),
                  Color(0xffF6E7CB),
                ],

                begin:
                    Alignment.topLeft,

                end:
                    Alignment.bottomRight,
              ),

              borderRadius:
                  BorderRadius.circular(
                      35),

              boxShadow: const [

                BoxShadow(

                  color:
                      Colors.black26,

                  blurRadius: 12,

                  offset:
                      Offset(0, 5),
                ),
              ],
            ),

            child: Column(

              children: [

                const CircleAvatar(

                  radius: 75,

                  backgroundImage:
                      AssetImage(
                    "assets/images/profile.jpeg",
                  ),
                ),

                const SizedBox(height: 20),

                Text(

                  "Liviya Afriani Pratama",

                  textAlign:
                      TextAlign.center,

                  style:
                      GoogleFonts.poppins(

                    fontSize: 28,

                    fontWeight:
                        FontWeight.bold,

                    color:
                        Colors.white,
                  ),
                ),

                const SizedBox(height: 8),

                Text(

                  "Sistem Informasi",

                  style:
                      GoogleFonts.poppins(

                    fontSize: 18,

                    color:
                        Colors.white70,
                  ),
                ),

                const SizedBox(height: 20),

                Container(

                  padding:
                      const EdgeInsets.all(
                          15),

                  decoration:
                      BoxDecoration(

                    color:
                        Colors.white24,

                    borderRadius:
                        BorderRadius.circular(
                            20),
                  ),

                  child: Text(

                     "Mahasiswa yang tertarik di bidang Mobile Development",

                    textAlign:
                        TextAlign.center,

                    style:
                        GoogleFonts.poppins(

                      color:
                          Colors.white,

                      fontSize: 16,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                infoCard(
                  Icons.email,
                  "Email",
                  "2400016066@webmail.uad.ac.id",
                ),

                infoCard(
                  Icons.favorite,
                  "Hobi",
                  "Membaca, Traveling, Memasak",
                ),

                infoCard(
                  Icons.location_on,
                  "Alamat",
                  "Batam, Indonesia",
                ),

                infoCard(
                  Icons.school,
                  "Universitas",
                  "Universitas Ahmad Dahlan",
                ),

                const SizedBox(height: 25),

                Row(

                  mainAxisAlignment:
                      MainAxisAlignment
                          .spaceEvenly,

                  children: [

                    iconSkill(
                      Icons.code,
                      "Coding",
                    ),

                    iconSkill(
                      Icons.phone_android,
                      "Flutter",
                    ),

                    iconSkill(
                      Icons.design_services,
                      "UI Design",
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                Text(

                  "Learning One Step at a Time ",

                  textAlign:
                      TextAlign.center,
                  style:
                      GoogleFonts.poppins(

                    color:
                        Colors.white,

                    fontSize: 16,

                    fontWeight:
                        FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget infoCard(
    IconData icon,
    String title,
    String subtitle,
  ) {

    return Container(

      margin:
          const EdgeInsets.only(
              bottom: 15),

      padding:
          const EdgeInsets.all(15),

      decoration:
          BoxDecoration(

        color: Colors.white24,

        borderRadius:
            BorderRadius.circular(
                20),
      ),

      child: Row(

        children: [

          Icon(
            icon,
            color: Colors.white,
          ),

          const SizedBox(width: 15),

          Expanded(

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Text(

                  title,

                  style:
                      GoogleFonts
                          .poppins(

                    color:
                        Colors.white70,
                  ),
                ),

                const SizedBox(height: 3),

                Text(

                  subtitle,

                  style:
                      GoogleFonts
                          .poppins(

                    color:
                        Colors.white,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget iconSkill(
    IconData icon,
    String text,
  ) {

    return Column(

      children: [

        CircleAvatar(

          radius: 28,

          backgroundColor:
              Colors.white24,

          child: Icon(

            icon,

            color: Colors.white,

            size: 30,
          ),
        ),

        const SizedBox(height: 8),

        Text(

          text,

          style:
              GoogleFonts.poppins(

            color: Colors.white,
          ),
        ),
      ],
    );
  }
}