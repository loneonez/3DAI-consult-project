import 'package:application/chat/Telephone/widget/above_widget_telephone.dart';
import 'package:application/chat/Telephone/widget/center_widget_telephoen.dart';
import 'package:application/chat/Telephone/widget/under_widget_telephone.dart';
import 'package:flutter/material.dart';
import 'package:application/chat/Telephone/widget/above_widget_telephone.dart';

class TelephoneScreen extends StatelessWidget {
  const TelephoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: 20, bottom: 20),
          child: Column(
            children: [
              const AboveScreenTelephone(),
              Spacer(flex: 1),
              const CenterWidgetTelephoen(),
              Spacer(flex: 1),
              const UnderWidgetTelephone(),
            ],
          ),
        ),
      ),
    );
  }
}
