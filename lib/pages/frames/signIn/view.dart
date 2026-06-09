import 'package:chatty/common/values/colors.dart';
import 'package:chatty/pages/frames/signIn/controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignInPage extends GetView<SignInController> {
  const SignInPage({super.key});

  Widget _buildLogoText() {
    return Container(
      margin: EdgeInsets.only(top: 100.h, bottom : 80.h),
      child: Text(
        "Chatty .",
        style: TextStyle(
          fontFamily: "Montserrat",
          fontSize: 32,
          fontWeight: FontWeight.bold
      )
    )
    );
      }


  Widget _buildSignInPage(String logInType, String logo) {
    return Container(
      width : 295.w,
      height: 45.h,
      margin: EdgeInsets.only(bottom: 15.h),
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        borderRadius: BorderRadius.all(Radius.circular(5.r)),
        boxShadow: [
          BoxShadow(
          color: Colors.grey,
          blurRadius: 2,
          offset: const Offset(1, 1),
          spreadRadius: 1
           
        )
        ]
      ),

    child: Row(
      mainAxisAlignment: logo == "" ?  MainAxisAlignment.center : MainAxisAlignment.start,
      children: [
        logo == "" ? Container() :
        Container(
          padding: EdgeInsets.only(left: 50.w, right: 20.w),
          child: Image.asset(logo, width: 18.w, height: 18.h),
        ),

        Container(
          child: Text(
            "Sign in with $logInType",
            textAlign: TextAlign.center,
            style: TextStyle(
          fontFamily: "Montserrat",
          fontSize: 14.sp,
          fontWeight: FontWeight.normal,
          
          
      ),),)

    ]
    )
    );


  }

  //horizontal line
  Widget _buildHorizontalLine() {
    return Container(
        margin: EdgeInsets.only(top: 15.h, bottom: 20.h),

      child: Row(
        
      children: [
        Expanded(
          child:
          Divider(
            indent: 50,
            color:AppColors.primarySecondaryElementText,
            height: 1.h,
          )
        ),

        Text(
          "   or   ",
          style: TextStyle(
            fontFamily: "Montserrat",
            fontSize: 14,
            fontWeight: FontWeight.normal
          )
        ),

        Expanded(
          child:
          Divider(
            endIndent: 50,
            color:AppColors.primarySecondaryElementText,
            height: 1.h,
          )
        ),
      ]
       
    )
    ); 
  }

 @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      body: Center(
        child: Column(
          children: [            
            _buildLogoText(),
            _buildSignInPage('Google', 'assets/icons/google.png'),           
            _buildSignInPage('Facebook', 'assets/icons/facebook.png'),           
            _buildSignInPage('Apple', 'assets/icons/apple.png'),   
            _buildHorizontalLine(), 
            _buildSignInPage('phone number', ''),   
            SizedBox(height: 35.h,),  
            Column(
              children: [
                Text(
                  "Already have an account?",
                  style: TextStyle(
                    fontFamily: "Montserrat",
                    fontSize: 12.sp,
                    fontWeight: FontWeight.normal
                  )
                ),

                GestureDetector(
                  child: Text(
                  "Sign Up here",
                  style: TextStyle(
                    fontFamily: "Montserrat",
                    color: AppColors.primaryElement,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.normal
                  )
                )
                )
              ],
            )     
          ]
        )
      )
    );
}








    //  return Container(
    //   width: 295.w,
    //   height: 44.h,
    //   margin: EdgeInsets.only(top: 200.h),
    //   child: ElevatedButton(
    //     onPressed: (){},
    //     style: ButtonStyle(
    //       backgroundColor: MaterialStateProperty.all(AppColors.primaryElement)
    //     ),
    //     child: Text(
    //       "Sign in with $logInType",
    //       style: TextStyle(
    //         fontSize: 14.sp,
    //         fontWeight: FontWeight.normal
    //       )
    //     )
    //   )
    //  )
     
  }

  
 