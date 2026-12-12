import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/themes/app_colors.dart';
import '../../../app/themes/app_spacing.dart';
import '../../../app/themes/app_typography.dart';
import '../../../core/services/theory_validation.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/number_input.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/models/theory.dart';
import 'theory_form_providers.dart';

class TheoryFormScreen extends ConsumerStatefulWidget {
  const TheoryFormScreen({super.key});

  @override
  ConsumerState<TheoryFormScreen> createState() => _TheoryFormScreenState();
}

class _TheoryFormScreenState extends ConsumerState<TheoryFormScreen> {
  late final TextEditingController _title;
  late final TextEditingController _description;
  late final TextEditingController _year;
  late final TextEditingController _probability;
  late final TextEditingController _tags;
  late final TextEditingController _confirmationCriteria;
  late final TextEditingController _predictedValue;
  late final TextEditingController _measurementUnit;
  late final TextEditingController _relativeThreshold;
  late final TextEditingController _absoluteTolerance;
  late final TextEditingController _rangeMin;
  late final TextEditingController _rangeMax;
  final List<TextEditingController> _criteria = <TextEditingController>[];

  @override
  void initState() {
    super.initState();
    final TheoryFormState state = ref.read(theoryFormProvider);
    _title = TextEditingController(text: state.title);
    _description = TextEditingController(text: state.description);
    _year = TextEditingController(text: state.expectedYear.toString());
    _probability = TextEditingController(text: state.probability.toString());
    _tags = TextEditingController(text: state.tagsText);
    _confirmationCriteria = TextEditingController(
      text: state.confirmationCriteria,
    );
    _predictedValue = TextEditingController(text: state.predictedValueText);
    _measurementUnit = TextEditingController(text: state.measurementUnit);
    _relativeThreshold = TextEditingController(
      text: state.relativeThresholdText,
    );
    _absoluteTolerance = TextEditingController(
      text: state.absoluteToleranceText,
    );
    _rangeMin = TextEditingController(text: state.rangeMinText);
    _rangeMax = TextEditingController(text: state.rangeMaxText);
    for (final String criterion in state.criteria) {
      _criteria.add(TextEditingController(text: criterion));
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _year.dispose();
    _probability.dispose();
    _tags.dispose();
    _confirmationCriteria.dispose();
    _predictedValue.dispose();
    _measurementUnit.dispose();
    _relativeThreshold.dispose();
    _absoluteTolerance.dispose();
    _rangeMin.dispose();
    _rangeMax.dispose();
    for (final TextEditingController controller in _criteria) {
      controller.dispose();
    }
    super.dispose();
  }

  TheoryFormController get _controller => ref.read(theoryFormProvider.notifier);

  String _monthName(AppLocalizations l10n, int month) => switch (month) {
    1 => l10n.monthName1,
    2 => l10n.monthName2,
    3 => l10n.monthName3,
    4 => l10n.monthName4,
    5 => l10n.monthName5,
    6 => l10n.monthName6,
    7 => l10n.monthName7,
    8 => l10n.monthName8,
    9 => l10n.monthName9,
    10 => l10n.monthName10,
    11 => l10n.monthName11,
    _ => l10n.monthName12,
  };

  String _errorText(
    AppLocalizations l10n,
    TheoryValidationError error,
  ) => switch (error) {
    TheoryValidationError.titleLength => l10n.errorTitleLength,
    TheoryValidationError.probabilityRange => l10n.errorProbabilityRange,
    TheoryValidationError.yearRange => l10n.errorYearRange,
    TheoryValidationError.monthRange => l10n.errorMonthRange,
    TheoryValidationError.numericParametersRequired =>
      l10n.errorNumericRequired,
    TheoryValidationError.relativeThresholdRequired =>
      l10n.errorRelativeThresholdRequired,
    TheoryValidationError.relativeThresholdRange =>
      l10n.errorRelativeThresholdRange,
    TheoryValidationError.zeroPredictionRelative => l10n.errorZeroPrediction,
    TheoryValidationError.absoluteToleranceRequired =>
      l10n.errorAbsoluteToleranceRequired,
    TheoryValidationError.absoluteToleranceNegative =>
      l10n.errorAbsoluteToleranceNegative,
    TheoryValidationError.rangeBoundsRequired => l10n.errorRangeBoundsRequired,
    TheoryValidationError.rangeBoundsOrder => l10n.errorRangeBoundsOrder,
    TheoryValidationError.criterionLength => l10n.errorCriterionLength,
    TheoryValidationError.tagLength => l10n.errorTagLength,
  };

  String _comparisonText(AppLocalizations l10n, NumericComparison comparison) =>
      switch (comparison) {
        NumericComparison.exact => l10n.comparisonExact,
        NumericComparison.relative => l10n.comparisonRelative,
        NumericComparison.absolute => l10n.comparisonAbsolute,
        NumericComparison.range => l10n.comparisonRange,
        NumericComparison.greaterOrEqual => l10n.comparisonGreaterOrEqual,
        NumericComparison.lessOrEqual => l10n.comparisonLessOrEqual,
      };

  void _setProbability(int value) {
    _probability.text = value.toString();
    _controller.setProbability(value);
  }

  void _addCriterion() {
    _criteria.add(TextEditingController());
    _controller.addCriterion();
    setState(() {});
  }

  void _removeCriterion(int index) {
    if (_criteria.length <= 1) {
      return;
    }
    _criteria.removeAt(index).dispose();
    _controller.removeCriterion(index);
    setState(() {});
  }

  Future<void> _pickIdeaDate() async {
    final TheoryFormState state = ref.read(theoryFormProvider);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: state.ideaDate,
      firstDate: DateTime(1900),
      lastDate: DateTime(2200, 12, 31),
    );
    if (picked != null) {
      _controller.setIdeaDate(picked);
    }
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    final Theory? theory = await _controller.save();
    if (!mounted) {
      return;
    }
    if (theory != null) {
      context.pop();
      return;
    }
    final TheoryValidationError? error = ref.read(theoryFormProvider).error;
    if (error == null) {
      return;
    }
    final AppLocalizations l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(_errorText(l10n, error))));
  }

  Future<bool> _confirmDiscard() async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final bool? result = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: Text(l10n.formDiscardTitle),
        content: Text(l10n.formDiscardMessage),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.formDiscardStay),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.formDiscardConfirm),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  Future<void> _handlePop() async {
    final bool hasInput = ref.read(theoryFormProvider).hasInput;
    if (hasInput && !await _confirmDiscard()) {
      return;
    }
    if (mounted) {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = AppColors.of(context);
    final AppLocalizations l10n = AppLocalizations.of(context);
    final TheoryFormState state = ref.watch(theoryFormProvider);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (didPop) {
          return;
        }
        _handlePop();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.createTheoryTitle),
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: _handlePop,
            tooltip: l10n.formDiscardConfirm,
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.xxl,
          ),
          children: <Widget>[
            _sectionTitle(l10n.formTypeLabel, palette),
            const SizedBox(height: AppSpacing.sm),
            _typeSelector(l10n),
            const SizedBox(height: AppSpacing.lg),
            _textField(
              controller: _title,
              label: l10n.formTitleLabel,
              hint: l10n.formTitleHint,
              errorText: state.error == TheoryValidationError.titleLength
                  ? l10n.errorTitleLength
                  : null,
              onChanged: _controller.setTitle,
            ),
            const SizedBox(height: AppSpacing.md),
            _textField(
              controller: _description,
              label: l10n.formDescriptionLabel,
              maxLines: 4,
              onChanged: _controller.setDescription,
            ),
            const SizedBox(height: AppSpacing.md),
            _ideaDateField(l10n),
            const SizedBox(height: AppSpacing.lg),
            _probabilityField(l10n, state),
            const SizedBox(height: AppSpacing.lg),
            _deadlineSection(l10n, state, palette),
            const SizedBox(height: AppSpacing.lg),
            _textField(
              controller: _tags,
              label: l10n.formTagsLabel,
              hint: l10n.formTagsHint,
              onChanged: _controller.setTagsText,
            ),
            const SizedBox(height: AppSpacing.lg),
            _criteriaSection(l10n, state, palette),
            if (state.isNumeric) ...<Widget>[
              const SizedBox(height: AppSpacing.lg),
              _numericSection(l10n, state, palette),
            ],
            if (state.error != null) ...<Widget>[
              const SizedBox(height: AppSpacing.lg),
              _errorBanner(l10n, state.error!, palette),
            ],
            const SizedBox(height: AppSpacing.xl),
            FilledButton(
              onPressed: state.isSaving ? null : _save,
              child: state.isSaving
                  ? const SizedBox(
                      width: AppSpacing.xl,
                      height: AppSpacing.xl,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.formSave),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text, AppPalette palette) {
    return Text(
      text,
      style: AppTypography.blockTitle.copyWith(color: palette.textSecondary),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String label,
    String? hint,
    String? errorText,
    TextInputType? keyboardType,
    int maxLines = 1,
    ValueChanged<String>? onChanged,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      textInputAction: TextInputAction.next,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        errorText: errorText,
        border: const OutlineInputBorder(borderRadius: AppRadius.fieldBorder),
      ),
    );
  }

  Widget _typeSelector(AppLocalizations l10n) {
    final TheoryFormState state = ref.watch(theoryFormProvider);
    return SegmentedButton<TheoryType>(
      segments: <ButtonSegment<TheoryType>>[
        ButtonSegment<TheoryType>(
          value: TheoryType.event,
          label: Text(l10n.theoryTypeEvent),
        ),
        ButtonSegment<TheoryType>(
          value: TheoryType.numeric,
          label: Text(l10n.theoryTypeNumeric),
        ),
        ButtonSegment<TheoryType>(
          value: TheoryType.qualitative,
          label: Text(l10n.theoryTypeQualitative),
        ),
      ],
      selected: <TheoryType>{state.type},
      showSelectedIcon: false,
      style: SegmentedButton.styleFrom(
        textStyle: AppTypography.bodySmall,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      ),
      onSelectionChanged: (Set<TheoryType> selection) =>
          _controller.setType(selection.first),
    );
  }

  Widget _ideaDateField(AppLocalizations l10n) {
    final TheoryFormState state = ref.watch(theoryFormProvider);
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        alignment: Alignment.centerLeft,
        minimumSize: const Size(0, AppSizes.minTapTarget),
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.fieldBorder,
        ),
      ),
      icon: const Icon(Icons.event_outlined),
      label: Text(
        '${l10n.formIdeaDateLabel}: ${formatDisplayDate(state.ideaDate)}',
      ),
      onPressed: _pickIdeaDate,
    );
  }

  Widget _probabilityField(AppLocalizations l10n, TheoryFormState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(l10n.formProbabilityLabel),
        const SizedBox(height: AppSpacing.xs),
        Row(
          children: <Widget>[
            Expanded(
              child: Slider(
                min: 0,
                max: 100,
                divisions: 100,
                value: state.probability.toDouble(),
                label: state.probability.toString(),
                onChanged: (double value) => _setProbability(value.round()),
              ),
            ),
            SizedBox(
              width: 84,
              child: TextField(
                controller: _probability,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.end,
                decoration: InputDecoration(
                  suffixText: l10n.formProbabilitySuffix,
                  border: const OutlineInputBorder(
                    borderRadius: AppRadius.fieldBorder,
                  ),
                ),
                onChanged: (String value) {
                  final int parsed = parseWholeNumber(value) ?? -1;
                  if (parsed >= 0) {
                    _controller.setProbability(parsed);
                  }
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _deadlineSection(
    AppLocalizations l10n,
    TheoryFormState state,
    AppPalette palette,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _sectionTitle(l10n.formDeadlineLabel, palette),
        const SizedBox(height: AppSpacing.sm),
        SegmentedButton<DeadlinePrecision>(
          segments: <ButtonSegment<DeadlinePrecision>>[
            ButtonSegment<DeadlinePrecision>(
              value: DeadlinePrecision.month,
              label: Text(l10n.formDeadlineMonth),
            ),
            ButtonSegment<DeadlinePrecision>(
              value: DeadlinePrecision.year,
              label: Text(l10n.formDeadlineYear),
            ),
          ],
          selected: <DeadlinePrecision>{state.deadlinePrecision},
          showSelectedIcon: false,
          style: SegmentedButton.styleFrom(
            textStyle: AppTypography.bodySmall,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          ),
          onSelectionChanged: (Set<DeadlinePrecision> selection) =>
              _controller.setDeadlinePrecision(selection.first),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: <Widget>[
            SizedBox(
              width: 120,
              child: _textField(
                controller: _year,
                label: l10n.formYearLabel,
                keyboardType: TextInputType.number,
                onChanged: _controller.setExpectedYear,
              ),
            ),
            if (state.deadlinePrecision == DeadlinePrecision.month) ...<Widget>[
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: DropdownButtonFormField<int>(
                  initialValue: state.expectedMonth,
                  decoration: InputDecoration(
                    labelText: l10n.formMonthLabel,
                    border: const OutlineInputBorder(
                      borderRadius: AppRadius.fieldBorder,
                    ),
                  ),
                  items: <DropdownMenuItem<int>>[
                    for (int month = 1; month <= 12; month++)
                      DropdownMenuItem<int>(
                        value: month,
                        child: Text(_monthName(l10n, month)),
                      ),
                  ],
                  onChanged: (int? value) {
                    if (value != null) {
                      _controller.setExpectedMonth(value);
                    }
                  },
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.formDeadlineHint(formatDisplayDate(state.deadlineDate)),
          style: AppTypography.caption.copyWith(color: palette.textSecondary),
        ),
      ],
    );
  }

  Widget _criteriaSection(
    AppLocalizations l10n,
    TheoryFormState state,
    AppPalette palette,
  ) {
    if (!state.isQualitative) {
      return _textField(
        controller: _confirmationCriteria,
        label: l10n.formCriteriaLabel,
        maxLines: 3,
        onChanged: _controller.setConfirmationCriteria,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _sectionTitle(l10n.formCriteriaLabel, palette),
        for (int index = 0; index < _criteria.length; index++) ...<Widget>[
          const SizedBox(height: AppSpacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: _textField(
                  controller: _criteria[index],
                  label: l10n.formCriterionLabel(index + 1),
                  onChanged: (String value) =>
                      _controller.setCriterion(index, value),
                ),
              ),
              if (_criteria.length > 1)
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  tooltip: l10n.formCriterionRemove,
                  onPressed: () => _removeCriterion(index),
                ),
            ],
          ),
        ],
        const SizedBox(height: AppSpacing.sm),
        TextButton.icon(
          onPressed: _addCriterion,
          icon: const Icon(Icons.add),
          label: Text(l10n.formCriterionAdd),
        ),
      ],
    );
  }

  Widget _numericSection(
    AppLocalizations l10n,
    TheoryFormState state,
    AppPalette palette,
  ) {
    final double? predicted = parseDecimal(state.predictedValueText);
    final bool zeroPrediction = predicted == 0;
    final NumericComparison? comparison = state.comparisonType;
    final double? rangeMin = parseDecimal(state.rangeMinText);
    final double? rangeMax = parseDecimal(state.rangeMaxText);
    final String unit = state.measurementUnit.trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _sectionTitle(l10n.formNumericSection, palette),
        const SizedBox(height: AppSpacing.md),
        DropdownButtonFormField<NumericComparison>(
          initialValue: comparison,
          decoration: InputDecoration(
            labelText: l10n.formComparisonLabel,
            border: const OutlineInputBorder(
              borderRadius: AppRadius.fieldBorder,
            ),
          ),
          items: <DropdownMenuItem<NumericComparison>>[
            for (final NumericComparison value in NumericComparison.values)
              if (!(zeroPrediction && value == NumericComparison.relative))
                DropdownMenuItem<NumericComparison>(
                  value: value,
                  child: Text(_comparisonText(l10n, value)),
                ),
          ],
          onChanged: (NumericComparison? value) {
            if (value != null) {
              _controller.setComparisonType(value);
            }
          },
        ),
        const SizedBox(height: AppSpacing.md),
        _textField(
          controller: _predictedValue,
          label: l10n.formPredictedValueLabel,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: _controller.setPredictedValueText,
        ),
        const SizedBox(height: AppSpacing.md),
        _textField(
          controller: _measurementUnit,
          label: l10n.formMeasurementUnitLabel,
          onChanged: _controller.setMeasurementUnit,
        ),
        if (comparison == NumericComparison.relative) ...<Widget>[
          const SizedBox(height: AppSpacing.md),
          _textField(
            controller: _relativeThreshold,
            label: l10n.formRelativeThresholdLabel,
            keyboardType: TextInputType.number,
            onChanged: _controller.setRelativeThresholdText,
          ),
        ],
        if (comparison == NumericComparison.absolute) ...<Widget>[
          const SizedBox(height: AppSpacing.md),
          _textField(
            controller: _absoluteTolerance,
            label: l10n.formAbsoluteToleranceLabel,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: _controller.setAbsoluteToleranceText,
          ),
        ],
        if (comparison == NumericComparison.range) ...<Widget>[
          const SizedBox(height: AppSpacing.md),
          Row(
            children: <Widget>[
              Expanded(
                child: _textField(
                  controller: _rangeMin,
                  label: l10n.formRangeMinLabel,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: _controller.setRangeMinText,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _textField(
                  controller: _rangeMax,
                  label: l10n.formRangeMaxLabel,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: _controller.setRangeMaxText,
                ),
              ),
            ],
          ),
          if (rangeMin != null && rangeMax != null) ...<Widget>[
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.formRangeHint(
                formatDecimal(rangeMin),
                formatDecimal(rangeMax),
                unit,
              ),
              style: AppTypography.caption.copyWith(
                color: palette.textSecondary,
              ),
            ),
          ],
        ],
      ],
    );
  }

  Widget _errorBanner(
    AppLocalizations l10n,
    TheoryValidationError error,
    AppPalette palette,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: palette.surfaceMuted,
        borderRadius: AppRadius.cardBorder,
        border: Border.all(color: palette.failure),
      ),
      child: Row(
        children: <Widget>[
          Icon(Icons.error_outline, color: palette.failure),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              _errorText(l10n, error),
              style: AppTypography.bodySmall.copyWith(
                color: palette.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
