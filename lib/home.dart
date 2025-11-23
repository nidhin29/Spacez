import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:interview/widgets/appbar.dart';
import 'package:interview/widgets/coupon_card.dart';
import 'package:interview/widgets/reservation.dart';

class CouponScreen extends StatelessWidget {
  const CouponScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: ReservationBar(),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(top: 110.0, bottom: 120.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(height: 50),
                const CouponCard(
                  couponCode: 'LONGSTAY',
                  discount:
                      '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
                ),

                const CouponCard(
                  couponCode: 'LONGSTAY',
                  discount:
                      '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
                ),

                SizedBox(height: 20),

                Padding(
                  padding: EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 10.0),
                  child: Text(
                    'Payment offers:',
                    style: GoogleFonts.lexendDeca(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color.fromRGBO(75, 78, 75, 1),
                    ),
                  ),
                ),

                const CouponCard(
                  couponCode: 'LONGSTAY',
                  discount:
                      '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),

          Material(
            elevation: 1.5,
            child: Container(
              color: Colors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 10),
                  const CustomHeader(),

                  const Divider(height: 1, thickness: 1, color: Colors.grey),

                  Container(
                    color: const Color.fromRGBO(255, 255, 255, 1),
                    child: Padding(
                      padding: EdgeInsets.only(top: 20, bottom: 10, left: 16),
                      child: Row(
                        children: [
                          Image.asset('assets/back.png', height: 24, width: 24),
                          SizedBox(width: 15),
                          Text(
                            'Coupons',
                            style: GoogleFonts.lexendDeca(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color.fromRGBO(75, 78, 75, 1),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
