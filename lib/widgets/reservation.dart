import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReservationBar extends StatelessWidget {
  const ReservationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: const BoxDecoration(
            color: Color.fromRGBO(49, 104, 54, 1), // Green color
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/offer_filled.png', height: 20, width: 20),
              SizedBox(width: 5),
              Text(
                'Book now & Unlock exclusive rewards!',
                style: GoogleFonts.lexendDeca(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          decoration: BoxDecoration(color: Colors.white),
          child: SafeArea(
            top: false,
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '₹19,500',
                              style: GoogleFonts.figtree(
                                fontWeight: FontWeight.w500,
                                decoration: TextDecoration.lineThrough,
                                decorationColor: Color.fromRGBO(184, 43, 20, 1),
                                decorationStyle: TextDecorationStyle.solid,
                                fontSize: 13,
                                color: Color.fromRGBO(184, 43, 20, 1),
                              ),
                            ),
                            TextSpan(
                              text: ' ₹16,000 ',
                              style: GoogleFonts.figtree(
                                fontSize: 18,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: 'for 2 nights',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color.fromRGBO(125, 129, 125, 1),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Text(
                            '24 Apr - 26 Apr | 8 guests',
                            style: TextStyle(
                              fontSize: 12,
                              decoration: TextDecoration.underline,
                              color: Color.fromRGBO(75, 78, 75, 1),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Image.asset(
                            'assets/edit.png',
                            height: 16,
                            width: 16,
                            color: Color.fromRGBO(75, 78, 75, 1),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(193, 107, 62, 1),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(),
                  ),
                  child: Text(
                    'Reserve',
                    style: GoogleFonts.lexendDeca(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 10),
      ],
    );
  }
}
