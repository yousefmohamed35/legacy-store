import 'package:legacy_store/feature/reciept/data/models/reciept_label_model.dart';
import 'package:legacy_store/feature/reciept/presentation/view/widgets/reciept_label_info.dart';
import 'package:flutter/material.dart';

class UserInfoCol extends StatelessWidget {
  const UserInfoCol({super.key, required this.labels});
  final List<RecieptLabelModel> labels;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: List.generate(labels.length, (index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: RecieptLabelInfo(label: labels[index]),
          );
        }),
      ),
    );
  }
}
