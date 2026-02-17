import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OtpController extends GetxController {
  final otpController = TextEditingController();
  final remaining = 30.obs;
}
