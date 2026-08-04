import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CardHome extends StatelessWidget {
  const CardHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 195.h,
      child: Stack(
        alignment: AlignmentGeometry.bottomCenter,

        children: [
          Container(
            width: double.infinity,
            height: 167.h,
            padding: EdgeInsets.only(
              left: 16.w,
              right: 16.w,
              top: 16.h
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              image: DecorationImage(image: AssetImage('assets/images/background_card.png'))
            ),
            child:Column(
              
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Book and\nschedule with\nnearest doctor',style: TextStyles.font18WhiteMedium,),
                SeparatorHelper.vertical(12),
                ElevatedButton( 
                  onPressed: (){},
                   child: Text('Find Nearby',style: TextStyles.font12BlueNormal,)),
              ],
            ), 
          ),
         
         
           

          
          Positioned(
            top: 0.h,
            right: 8.w,
            child: Image.asset('assets/images/card_image.png',
            height: 200,
            
            )),

        ],
      ),
    );
  }
}