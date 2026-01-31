import 'package:legacy_store/core/extension/context.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/data/enums/enums.dart';
import 'info_step_widget.dart';

class InfoRequestStepper extends StatefulWidget {
  const InfoRequestStepper({
    super.key,
    required this.currentStep,
    this.index,
    this.total,
  });

  final InfoRequestStep currentStep;
  final int? index;
  final int? total;

  @override
  State<InfoRequestStepper> createState() => _InfoRequestStepperState();
}

class _InfoRequestStepperState extends State<InfoRequestStepper> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: InfoRequestStep.values
          .map(
            (step) => Expanded(
              child: Container(
                margin: InfoRequestStep.values.last.index == step.index
                    ? null
                    : const EdgeInsetsDirectional.only(end: 10),
                child: InfoStepWidget(
                  title: _stepTitle(step),
                  status: _stepStatus(step),
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  String _stepTitle(InfoRequestStep step) {
    switch (step) {
      case InfoRequestStep.userInfo:
        return context.locale.userInfo;
      case InfoRequestStep.addressInfo:
        return context.locale.addressInfo;
      case InfoRequestStep.paymentInfo:
        return context.locale.paymentInfo;
    }
  }

  StepStatus _stepStatus(InfoRequestStep step) {
    int currentIndex = widget.currentStep.index;
    int stepIndex = step.index;
    if (currentIndex == stepIndex) {
      return StepStatus.selected;
    } else if (currentIndex > stepIndex) {
      return StepStatus.completed;
    }
    return StepStatus.ideal;
  }
}
