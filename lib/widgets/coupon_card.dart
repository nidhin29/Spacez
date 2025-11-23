import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CouponCard extends StatelessWidget {
  final String couponCode;
  final String discount;

  const CouponCard({
    super.key,
    required this.couponCode,
    required this.discount,
  });

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color.fromRGBO(193, 107, 62, 1);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Container(
        decoration: const BoxDecoration(
          color: Color.fromRGBO(253, 249, 247, 1),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: 90,
              height: 184,
              decoration: BoxDecoration(color: primaryColor),
              child: Row(
                children: [
                  Expanded(
                    child: Center(
                      child: RotatedBox(
                        quarterTurns: -1,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '₹',
                              style: GoogleFonts.libreCaslonText(
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '6,900',
                              style: GoogleFonts.libreCaslonText(
                                fontSize: 35,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      10,
                      (index) => Container(
                        width: 2,
                        height: 7,
                        color: Colors.white,
                        margin: EdgeInsets.only(
                          top: index == 0 ? 7 : 0,
                          bottom: 10,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          couponCode,
                          style: GoogleFonts.lexendDeca(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        TextButton.icon(
                          onPressed: () {},
                          icon: Image.asset(
                            'assets/coupon-bold.png',
                            height: 20,
                            width: 20,
                            color: const Color.fromRGBO(135, 75, 44, 1),
                          ),
                          label: const Text(
                            'Apply',
                            style: TextStyle(
                              fontSize: 18,
                              color: Color.fromRGBO(135, 75, 44, 1),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    Text(
                      discount,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color.fromRGBO(125, 129, 125, 1),
                      ),
                    ),

                    Divider(
                      height: 20,
                      thickness: 2,
                      color: Color.fromRGBO(229, 230, 229, 1),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        'Read more',
                        style: GoogleFonts.lexendDeca(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color.fromRGBO(125, 129, 125, 1),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
