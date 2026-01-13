import 'package:all_widgets/widgets/layout/expanded_demo.dart';
import 'package:all_widgets/widgets/layout/flexible_demo.dart';
import 'package:all_widgets/widgets/layout/fractionally_sized_box_demo.dart';
import 'package:all_widgets/widgets/layout/layout_builder_demo.dart';
import 'package:all_widgets/widgets/layout/orientation_demo.dart';
import 'package:all_widgets/widgets/layout/overflow_demo.dart';
import 'package:all_widgets/widgets/layout/positioned_demo.dart';
import 'package:all_widgets/widgets/layout/safe_area_demo.dart';
import 'package:all_widgets/widgets/layout/stack_demo.dart';
import 'package:all_widgets/widgets/layout/wrap_demo.dart';
import 'package:flutter/material.dart';

import '../widgets/layout/preferred_size_demo.dart';
import '../widgets/layout/aspect_ratio_demo.dart';

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Layout Widgets')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          PreferredSizeDemo(),
          SizedBox(height: 20),

          AspectRatioDemo(),
          SizedBox(height: 20),
          SizedBox(height: 120, child: ExpandedDemo()),

          SizedBox(height: 120, child: FlexibleDemo()),

          FractionallySizedBoxDemo(),
          SizedBox(height: 20),

          StackDemo(),
          SizedBox(height: 20),

          PositionedDemo(),
          SizedBox(height: 20),

          WrapDemo(),
          SizedBox(height: 20),

          SafeAreaDemo(),
          SizedBox(height: 20),

          LayoutBuilderDemo(),
          SizedBox(height: 20),

          OrientationDemo(),
          SizedBox(height: 20),

          OverflowDemo(),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
