import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'tag_container.dart';

class MovieTagsRow extends StatelessWidget {
  const MovieTagsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TagContainer("Dark Fantasy"),
        Gap(8.w),
        TagContainer("Action"),
        Gap(8.w),
        TagContainer("Adventure"),
      ],
    );
  }
}
