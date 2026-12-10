// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $TheoriesTable extends Theories
    with TableInfo<$TheoriesTable, TheoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TheoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  late final GeneratedColumnWithTypeConverter<TheoryType, String> theoryType =
      GeneratedColumn<String>(
        'theory_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TheoryType>($TheoriesTable.$convertertheoryType);
  static const VerificationMeta _ideaDateMeta = const VerificationMeta(
    'ideaDate',
  );
  @override
  late final GeneratedColumn<String> ideaDate = GeneratedColumn<String>(
    'idea_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _probabilityMeta = const VerificationMeta(
    'probability',
  );
  @override
  late final GeneratedColumn<int> probability = GeneratedColumn<int>(
    'probability',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedYearMeta = const VerificationMeta(
    'expectedYear',
  );
  @override
  late final GeneratedColumn<int> expectedYear = GeneratedColumn<int>(
    'expected_year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedMonthMeta = const VerificationMeta(
    'expectedMonth',
  );
  @override
  late final GeneratedColumn<int> expectedMonth = GeneratedColumn<int>(
    'expected_month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DeadlinePrecision, String>
  deadlinePrecision =
      GeneratedColumn<String>(
        'deadline_precision',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DeadlinePrecision>(
        $TheoriesTable.$converterdeadlinePrecision,
      );
  static const VerificationMeta _deadlineDateMeta = const VerificationMeta(
    'deadlineDate',
  );
  @override
  late final GeneratedColumn<String> deadlineDate = GeneratedColumn<String>(
    'deadline_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _confirmationCriteriaMeta =
      const VerificationMeta('confirmationCriteria');
  @override
  late final GeneratedColumn<String> confirmationCriteria =
      GeneratedColumn<String>(
        'confirmation_criteria',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _predictedValueMeta = const VerificationMeta(
    'predictedValue',
  );
  @override
  late final GeneratedColumn<double> predictedValue = GeneratedColumn<double>(
    'predicted_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _measurementUnitMeta = const VerificationMeta(
    'measurementUnit',
  );
  @override
  late final GeneratedColumn<String> measurementUnit = GeneratedColumn<String>(
    'measurement_unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<NumericComparison?, String>
  comparisonType = GeneratedColumn<String>(
    'comparison_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<NumericComparison?>($TheoriesTable.$convertercomparisonType);
  static const VerificationMeta _relativeAccuracyThresholdMeta =
      const VerificationMeta('relativeAccuracyThreshold');
  @override
  late final GeneratedColumn<int> relativeAccuracyThreshold =
      GeneratedColumn<int>(
        'relative_accuracy_threshold',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _absoluteToleranceMeta = const VerificationMeta(
    'absoluteTolerance',
  );
  @override
  late final GeneratedColumn<double> absoluteTolerance =
      GeneratedColumn<double>(
        'absolute_tolerance',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _rangeMinMeta = const VerificationMeta(
    'rangeMin',
  );
  @override
  late final GeneratedColumn<double> rangeMin = GeneratedColumn<double>(
    'range_min',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rangeMaxMeta = const VerificationMeta(
    'rangeMax',
  );
  @override
  late final GeneratedColumn<double> rangeMax = GeneratedColumn<double>(
    'range_max',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    theoryType,
    ideaDate,
    createdAt,
    updatedAt,
    probability,
    expectedYear,
    expectedMonth,
    deadlinePrecision,
    deadlineDate,
    confirmationCriteria,
    predictedValue,
    measurementUnit,
    comparisonType,
    relativeAccuracyThreshold,
    absoluteTolerance,
    rangeMin,
    rangeMax,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'theories';
  @override
  VerificationContext validateIntegrity(
    Insertable<TheoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('idea_date')) {
      context.handle(
        _ideaDateMeta,
        ideaDate.isAcceptableOrUnknown(data['idea_date']!, _ideaDateMeta),
      );
    } else if (isInserting) {
      context.missing(_ideaDateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('probability')) {
      context.handle(
        _probabilityMeta,
        probability.isAcceptableOrUnknown(
          data['probability']!,
          _probabilityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_probabilityMeta);
    }
    if (data.containsKey('expected_year')) {
      context.handle(
        _expectedYearMeta,
        expectedYear.isAcceptableOrUnknown(
          data['expected_year']!,
          _expectedYearMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedYearMeta);
    }
    if (data.containsKey('expected_month')) {
      context.handle(
        _expectedMonthMeta,
        expectedMonth.isAcceptableOrUnknown(
          data['expected_month']!,
          _expectedMonthMeta,
        ),
      );
    }
    if (data.containsKey('deadline_date')) {
      context.handle(
        _deadlineDateMeta,
        deadlineDate.isAcceptableOrUnknown(
          data['deadline_date']!,
          _deadlineDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_deadlineDateMeta);
    }
    if (data.containsKey('confirmation_criteria')) {
      context.handle(
        _confirmationCriteriaMeta,
        confirmationCriteria.isAcceptableOrUnknown(
          data['confirmation_criteria']!,
          _confirmationCriteriaMeta,
        ),
      );
    }
    if (data.containsKey('predicted_value')) {
      context.handle(
        _predictedValueMeta,
        predictedValue.isAcceptableOrUnknown(
          data['predicted_value']!,
          _predictedValueMeta,
        ),
      );
    }
    if (data.containsKey('measurement_unit')) {
      context.handle(
        _measurementUnitMeta,
        measurementUnit.isAcceptableOrUnknown(
          data['measurement_unit']!,
          _measurementUnitMeta,
        ),
      );
    }
    if (data.containsKey('relative_accuracy_threshold')) {
      context.handle(
        _relativeAccuracyThresholdMeta,
        relativeAccuracyThreshold.isAcceptableOrUnknown(
          data['relative_accuracy_threshold']!,
          _relativeAccuracyThresholdMeta,
        ),
      );
    }
    if (data.containsKey('absolute_tolerance')) {
      context.handle(
        _absoluteToleranceMeta,
        absoluteTolerance.isAcceptableOrUnknown(
          data['absolute_tolerance']!,
          _absoluteToleranceMeta,
        ),
      );
    }
    if (data.containsKey('range_min')) {
      context.handle(
        _rangeMinMeta,
        rangeMin.isAcceptableOrUnknown(data['range_min']!, _rangeMinMeta),
      );
    }
    if (data.containsKey('range_max')) {
      context.handle(
        _rangeMaxMeta,
        rangeMax.isAcceptableOrUnknown(data['range_max']!, _rangeMaxMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TheoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TheoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      theoryType: $TheoriesTable.$convertertheoryType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}theory_type'],
        )!,
      ),
      ideaDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}idea_date'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      probability: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}probability'],
      )!,
      expectedYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expected_year'],
      )!,
      expectedMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expected_month'],
      ),
      deadlinePrecision: $TheoriesTable.$converterdeadlinePrecision.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}deadline_precision'],
        )!,
      ),
      deadlineDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deadline_date'],
      )!,
      confirmationCriteria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confirmation_criteria'],
      )!,
      predictedValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}predicted_value'],
      ),
      measurementUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measurement_unit'],
      ),
      comparisonType: $TheoriesTable.$convertercomparisonType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}comparison_type'],
        ),
      ),
      relativeAccuracyThreshold: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}relative_accuracy_threshold'],
      ),
      absoluteTolerance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}absolute_tolerance'],
      ),
      rangeMin: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}range_min'],
      ),
      rangeMax: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}range_max'],
      ),
    );
  }

  @override
  $TheoriesTable createAlias(String alias) {
    return $TheoriesTable(attachedDatabase, alias);
  }

  static TypeConverter<TheoryType, String> $convertertheoryType =
      const TheoryTypeConverter();
  static TypeConverter<DeadlinePrecision, String> $converterdeadlinePrecision =
      const DeadlinePrecisionConverter();
  static TypeConverter<NumericComparison?, String?> $convertercomparisonType =
      const OptionalNumericComparisonConverter();
}

class TheoryRow extends DataClass implements Insertable<TheoryRow> {
  final int id;
  final String title;
  final String description;
  final TheoryType theoryType;
  final String ideaDate;
  final String createdAt;
  final String updatedAt;
  final int probability;
  final int expectedYear;
  final int? expectedMonth;
  final DeadlinePrecision deadlinePrecision;
  final String deadlineDate;
  final String confirmationCriteria;
  final double? predictedValue;
  final String? measurementUnit;
  final NumericComparison? comparisonType;
  final int? relativeAccuracyThreshold;
  final double? absoluteTolerance;
  final double? rangeMin;
  final double? rangeMax;
  const TheoryRow({
    required this.id,
    required this.title,
    required this.description,
    required this.theoryType,
    required this.ideaDate,
    required this.createdAt,
    required this.updatedAt,
    required this.probability,
    required this.expectedYear,
    this.expectedMonth,
    required this.deadlinePrecision,
    required this.deadlineDate,
    required this.confirmationCriteria,
    this.predictedValue,
    this.measurementUnit,
    this.comparisonType,
    this.relativeAccuracyThreshold,
    this.absoluteTolerance,
    this.rangeMin,
    this.rangeMax,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    {
      map['theory_type'] = Variable<String>(
        $TheoriesTable.$convertertheoryType.toSql(theoryType),
      );
    }
    map['idea_date'] = Variable<String>(ideaDate);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    map['probability'] = Variable<int>(probability);
    map['expected_year'] = Variable<int>(expectedYear);
    if (!nullToAbsent || expectedMonth != null) {
      map['expected_month'] = Variable<int>(expectedMonth);
    }
    {
      map['deadline_precision'] = Variable<String>(
        $TheoriesTable.$converterdeadlinePrecision.toSql(deadlinePrecision),
      );
    }
    map['deadline_date'] = Variable<String>(deadlineDate);
    map['confirmation_criteria'] = Variable<String>(confirmationCriteria);
    if (!nullToAbsent || predictedValue != null) {
      map['predicted_value'] = Variable<double>(predictedValue);
    }
    if (!nullToAbsent || measurementUnit != null) {
      map['measurement_unit'] = Variable<String>(measurementUnit);
    }
    if (!nullToAbsent || comparisonType != null) {
      map['comparison_type'] = Variable<String>(
        $TheoriesTable.$convertercomparisonType.toSql(comparisonType),
      );
    }
    if (!nullToAbsent || relativeAccuracyThreshold != null) {
      map['relative_accuracy_threshold'] = Variable<int>(
        relativeAccuracyThreshold,
      );
    }
    if (!nullToAbsent || absoluteTolerance != null) {
      map['absolute_tolerance'] = Variable<double>(absoluteTolerance);
    }
    if (!nullToAbsent || rangeMin != null) {
      map['range_min'] = Variable<double>(rangeMin);
    }
    if (!nullToAbsent || rangeMax != null) {
      map['range_max'] = Variable<double>(rangeMax);
    }
    return map;
  }

  TheoriesCompanion toCompanion(bool nullToAbsent) {
    return TheoriesCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      theoryType: Value(theoryType),
      ideaDate: Value(ideaDate),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      probability: Value(probability),
      expectedYear: Value(expectedYear),
      expectedMonth: expectedMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(expectedMonth),
      deadlinePrecision: Value(deadlinePrecision),
      deadlineDate: Value(deadlineDate),
      confirmationCriteria: Value(confirmationCriteria),
      predictedValue: predictedValue == null && nullToAbsent
          ? const Value.absent()
          : Value(predictedValue),
      measurementUnit: measurementUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(measurementUnit),
      comparisonType: comparisonType == null && nullToAbsent
          ? const Value.absent()
          : Value(comparisonType),
      relativeAccuracyThreshold:
          relativeAccuracyThreshold == null && nullToAbsent
          ? const Value.absent()
          : Value(relativeAccuracyThreshold),
      absoluteTolerance: absoluteTolerance == null && nullToAbsent
          ? const Value.absent()
          : Value(absoluteTolerance),
      rangeMin: rangeMin == null && nullToAbsent
          ? const Value.absent()
          : Value(rangeMin),
      rangeMax: rangeMax == null && nullToAbsent
          ? const Value.absent()
          : Value(rangeMax),
    );
  }

  factory TheoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TheoryRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      theoryType: serializer.fromJson<TheoryType>(json['theoryType']),
      ideaDate: serializer.fromJson<String>(json['ideaDate']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      probability: serializer.fromJson<int>(json['probability']),
      expectedYear: serializer.fromJson<int>(json['expectedYear']),
      expectedMonth: serializer.fromJson<int?>(json['expectedMonth']),
      deadlinePrecision: serializer.fromJson<DeadlinePrecision>(
        json['deadlinePrecision'],
      ),
      deadlineDate: serializer.fromJson<String>(json['deadlineDate']),
      confirmationCriteria: serializer.fromJson<String>(
        json['confirmationCriteria'],
      ),
      predictedValue: serializer.fromJson<double?>(json['predictedValue']),
      measurementUnit: serializer.fromJson<String?>(json['measurementUnit']),
      comparisonType: serializer.fromJson<NumericComparison?>(
        json['comparisonType'],
      ),
      relativeAccuracyThreshold: serializer.fromJson<int?>(
        json['relativeAccuracyThreshold'],
      ),
      absoluteTolerance: serializer.fromJson<double?>(
        json['absoluteTolerance'],
      ),
      rangeMin: serializer.fromJson<double?>(json['rangeMin']),
      rangeMax: serializer.fromJson<double?>(json['rangeMax']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'theoryType': serializer.toJson<TheoryType>(theoryType),
      'ideaDate': serializer.toJson<String>(ideaDate),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'probability': serializer.toJson<int>(probability),
      'expectedYear': serializer.toJson<int>(expectedYear),
      'expectedMonth': serializer.toJson<int?>(expectedMonth),
      'deadlinePrecision': serializer.toJson<DeadlinePrecision>(
        deadlinePrecision,
      ),
      'deadlineDate': serializer.toJson<String>(deadlineDate),
      'confirmationCriteria': serializer.toJson<String>(confirmationCriteria),
      'predictedValue': serializer.toJson<double?>(predictedValue),
      'measurementUnit': serializer.toJson<String?>(measurementUnit),
      'comparisonType': serializer.toJson<NumericComparison?>(comparisonType),
      'relativeAccuracyThreshold': serializer.toJson<int?>(
        relativeAccuracyThreshold,
      ),
      'absoluteTolerance': serializer.toJson<double?>(absoluteTolerance),
      'rangeMin': serializer.toJson<double?>(rangeMin),
      'rangeMax': serializer.toJson<double?>(rangeMax),
    };
  }

  TheoryRow copyWith({
    int? id,
    String? title,
    String? description,
    TheoryType? theoryType,
    String? ideaDate,
    String? createdAt,
    String? updatedAt,
    int? probability,
    int? expectedYear,
    Value<int?> expectedMonth = const Value.absent(),
    DeadlinePrecision? deadlinePrecision,
    String? deadlineDate,
    String? confirmationCriteria,
    Value<double?> predictedValue = const Value.absent(),
    Value<String?> measurementUnit = const Value.absent(),
    Value<NumericComparison?> comparisonType = const Value.absent(),
    Value<int?> relativeAccuracyThreshold = const Value.absent(),
    Value<double?> absoluteTolerance = const Value.absent(),
    Value<double?> rangeMin = const Value.absent(),
    Value<double?> rangeMax = const Value.absent(),
  }) => TheoryRow(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    theoryType: theoryType ?? this.theoryType,
    ideaDate: ideaDate ?? this.ideaDate,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    probability: probability ?? this.probability,
    expectedYear: expectedYear ?? this.expectedYear,
    expectedMonth: expectedMonth.present
        ? expectedMonth.value
        : this.expectedMonth,
    deadlinePrecision: deadlinePrecision ?? this.deadlinePrecision,
    deadlineDate: deadlineDate ?? this.deadlineDate,
    confirmationCriteria: confirmationCriteria ?? this.confirmationCriteria,
    predictedValue: predictedValue.present
        ? predictedValue.value
        : this.predictedValue,
    measurementUnit: measurementUnit.present
        ? measurementUnit.value
        : this.measurementUnit,
    comparisonType: comparisonType.present
        ? comparisonType.value
        : this.comparisonType,
    relativeAccuracyThreshold: relativeAccuracyThreshold.present
        ? relativeAccuracyThreshold.value
        : this.relativeAccuracyThreshold,
    absoluteTolerance: absoluteTolerance.present
        ? absoluteTolerance.value
        : this.absoluteTolerance,
    rangeMin: rangeMin.present ? rangeMin.value : this.rangeMin,
    rangeMax: rangeMax.present ? rangeMax.value : this.rangeMax,
  );
  TheoryRow copyWithCompanion(TheoriesCompanion data) {
    return TheoryRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      theoryType: data.theoryType.present
          ? data.theoryType.value
          : this.theoryType,
      ideaDate: data.ideaDate.present ? data.ideaDate.value : this.ideaDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      probability: data.probability.present
          ? data.probability.value
          : this.probability,
      expectedYear: data.expectedYear.present
          ? data.expectedYear.value
          : this.expectedYear,
      expectedMonth: data.expectedMonth.present
          ? data.expectedMonth.value
          : this.expectedMonth,
      deadlinePrecision: data.deadlinePrecision.present
          ? data.deadlinePrecision.value
          : this.deadlinePrecision,
      deadlineDate: data.deadlineDate.present
          ? data.deadlineDate.value
          : this.deadlineDate,
      confirmationCriteria: data.confirmationCriteria.present
          ? data.confirmationCriteria.value
          : this.confirmationCriteria,
      predictedValue: data.predictedValue.present
          ? data.predictedValue.value
          : this.predictedValue,
      measurementUnit: data.measurementUnit.present
          ? data.measurementUnit.value
          : this.measurementUnit,
      comparisonType: data.comparisonType.present
          ? data.comparisonType.value
          : this.comparisonType,
      relativeAccuracyThreshold: data.relativeAccuracyThreshold.present
          ? data.relativeAccuracyThreshold.value
          : this.relativeAccuracyThreshold,
      absoluteTolerance: data.absoluteTolerance.present
          ? data.absoluteTolerance.value
          : this.absoluteTolerance,
      rangeMin: data.rangeMin.present ? data.rangeMin.value : this.rangeMin,
      rangeMax: data.rangeMax.present ? data.rangeMax.value : this.rangeMax,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TheoryRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('theoryType: $theoryType, ')
          ..write('ideaDate: $ideaDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('probability: $probability, ')
          ..write('expectedYear: $expectedYear, ')
          ..write('expectedMonth: $expectedMonth, ')
          ..write('deadlinePrecision: $deadlinePrecision, ')
          ..write('deadlineDate: $deadlineDate, ')
          ..write('confirmationCriteria: $confirmationCriteria, ')
          ..write('predictedValue: $predictedValue, ')
          ..write('measurementUnit: $measurementUnit, ')
          ..write('comparisonType: $comparisonType, ')
          ..write('relativeAccuracyThreshold: $relativeAccuracyThreshold, ')
          ..write('absoluteTolerance: $absoluteTolerance, ')
          ..write('rangeMin: $rangeMin, ')
          ..write('rangeMax: $rangeMax')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    description,
    theoryType,
    ideaDate,
    createdAt,
    updatedAt,
    probability,
    expectedYear,
    expectedMonth,
    deadlinePrecision,
    deadlineDate,
    confirmationCriteria,
    predictedValue,
    measurementUnit,
    comparisonType,
    relativeAccuracyThreshold,
    absoluteTolerance,
    rangeMin,
    rangeMax,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TheoryRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.theoryType == this.theoryType &&
          other.ideaDate == this.ideaDate &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.probability == this.probability &&
          other.expectedYear == this.expectedYear &&
          other.expectedMonth == this.expectedMonth &&
          other.deadlinePrecision == this.deadlinePrecision &&
          other.deadlineDate == this.deadlineDate &&
          other.confirmationCriteria == this.confirmationCriteria &&
          other.predictedValue == this.predictedValue &&
          other.measurementUnit == this.measurementUnit &&
          other.comparisonType == this.comparisonType &&
          other.relativeAccuracyThreshold == this.relativeAccuracyThreshold &&
          other.absoluteTolerance == this.absoluteTolerance &&
          other.rangeMin == this.rangeMin &&
          other.rangeMax == this.rangeMax);
}

class TheoriesCompanion extends UpdateCompanion<TheoryRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> description;
  final Value<TheoryType> theoryType;
  final Value<String> ideaDate;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> probability;
  final Value<int> expectedYear;
  final Value<int?> expectedMonth;
  final Value<DeadlinePrecision> deadlinePrecision;
  final Value<String> deadlineDate;
  final Value<String> confirmationCriteria;
  final Value<double?> predictedValue;
  final Value<String?> measurementUnit;
  final Value<NumericComparison?> comparisonType;
  final Value<int?> relativeAccuracyThreshold;
  final Value<double?> absoluteTolerance;
  final Value<double?> rangeMin;
  final Value<double?> rangeMax;
  const TheoriesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.theoryType = const Value.absent(),
    this.ideaDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.probability = const Value.absent(),
    this.expectedYear = const Value.absent(),
    this.expectedMonth = const Value.absent(),
    this.deadlinePrecision = const Value.absent(),
    this.deadlineDate = const Value.absent(),
    this.confirmationCriteria = const Value.absent(),
    this.predictedValue = const Value.absent(),
    this.measurementUnit = const Value.absent(),
    this.comparisonType = const Value.absent(),
    this.relativeAccuracyThreshold = const Value.absent(),
    this.absoluteTolerance = const Value.absent(),
    this.rangeMin = const Value.absent(),
    this.rangeMax = const Value.absent(),
  });
  TheoriesCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    required TheoryType theoryType,
    required String ideaDate,
    required String createdAt,
    required String updatedAt,
    required int probability,
    required int expectedYear,
    this.expectedMonth = const Value.absent(),
    required DeadlinePrecision deadlinePrecision,
    required String deadlineDate,
    this.confirmationCriteria = const Value.absent(),
    this.predictedValue = const Value.absent(),
    this.measurementUnit = const Value.absent(),
    this.comparisonType = const Value.absent(),
    this.relativeAccuracyThreshold = const Value.absent(),
    this.absoluteTolerance = const Value.absent(),
    this.rangeMin = const Value.absent(),
    this.rangeMax = const Value.absent(),
  }) : title = Value(title),
       theoryType = Value(theoryType),
       ideaDate = Value(ideaDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       probability = Value(probability),
       expectedYear = Value(expectedYear),
       deadlinePrecision = Value(deadlinePrecision),
       deadlineDate = Value(deadlineDate);
  static Insertable<TheoryRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? theoryType,
    Expression<String>? ideaDate,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? probability,
    Expression<int>? expectedYear,
    Expression<int>? expectedMonth,
    Expression<String>? deadlinePrecision,
    Expression<String>? deadlineDate,
    Expression<String>? confirmationCriteria,
    Expression<double>? predictedValue,
    Expression<String>? measurementUnit,
    Expression<String>? comparisonType,
    Expression<int>? relativeAccuracyThreshold,
    Expression<double>? absoluteTolerance,
    Expression<double>? rangeMin,
    Expression<double>? rangeMax,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (theoryType != null) 'theory_type': theoryType,
      if (ideaDate != null) 'idea_date': ideaDate,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (probability != null) 'probability': probability,
      if (expectedYear != null) 'expected_year': expectedYear,
      if (expectedMonth != null) 'expected_month': expectedMonth,
      if (deadlinePrecision != null) 'deadline_precision': deadlinePrecision,
      if (deadlineDate != null) 'deadline_date': deadlineDate,
      if (confirmationCriteria != null)
        'confirmation_criteria': confirmationCriteria,
      if (predictedValue != null) 'predicted_value': predictedValue,
      if (measurementUnit != null) 'measurement_unit': measurementUnit,
      if (comparisonType != null) 'comparison_type': comparisonType,
      if (relativeAccuracyThreshold != null)
        'relative_accuracy_threshold': relativeAccuracyThreshold,
      if (absoluteTolerance != null) 'absolute_tolerance': absoluteTolerance,
      if (rangeMin != null) 'range_min': rangeMin,
      if (rangeMax != null) 'range_max': rangeMax,
    });
  }

  TheoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? description,
    Value<TheoryType>? theoryType,
    Value<String>? ideaDate,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? probability,
    Value<int>? expectedYear,
    Value<int?>? expectedMonth,
    Value<DeadlinePrecision>? deadlinePrecision,
    Value<String>? deadlineDate,
    Value<String>? confirmationCriteria,
    Value<double?>? predictedValue,
    Value<String?>? measurementUnit,
    Value<NumericComparison?>? comparisonType,
    Value<int?>? relativeAccuracyThreshold,
    Value<double?>? absoluteTolerance,
    Value<double?>? rangeMin,
    Value<double?>? rangeMax,
  }) {
    return TheoriesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      theoryType: theoryType ?? this.theoryType,
      ideaDate: ideaDate ?? this.ideaDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      probability: probability ?? this.probability,
      expectedYear: expectedYear ?? this.expectedYear,
      expectedMonth: expectedMonth ?? this.expectedMonth,
      deadlinePrecision: deadlinePrecision ?? this.deadlinePrecision,
      deadlineDate: deadlineDate ?? this.deadlineDate,
      confirmationCriteria: confirmationCriteria ?? this.confirmationCriteria,
      predictedValue: predictedValue ?? this.predictedValue,
      measurementUnit: measurementUnit ?? this.measurementUnit,
      comparisonType: comparisonType ?? this.comparisonType,
      relativeAccuracyThreshold:
          relativeAccuracyThreshold ?? this.relativeAccuracyThreshold,
      absoluteTolerance: absoluteTolerance ?? this.absoluteTolerance,
      rangeMin: rangeMin ?? this.rangeMin,
      rangeMax: rangeMax ?? this.rangeMax,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (theoryType.present) {
      map['theory_type'] = Variable<String>(
        $TheoriesTable.$convertertheoryType.toSql(theoryType.value),
      );
    }
    if (ideaDate.present) {
      map['idea_date'] = Variable<String>(ideaDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (probability.present) {
      map['probability'] = Variable<int>(probability.value);
    }
    if (expectedYear.present) {
      map['expected_year'] = Variable<int>(expectedYear.value);
    }
    if (expectedMonth.present) {
      map['expected_month'] = Variable<int>(expectedMonth.value);
    }
    if (deadlinePrecision.present) {
      map['deadline_precision'] = Variable<String>(
        $TheoriesTable.$converterdeadlinePrecision.toSql(
          deadlinePrecision.value,
        ),
      );
    }
    if (deadlineDate.present) {
      map['deadline_date'] = Variable<String>(deadlineDate.value);
    }
    if (confirmationCriteria.present) {
      map['confirmation_criteria'] = Variable<String>(
        confirmationCriteria.value,
      );
    }
    if (predictedValue.present) {
      map['predicted_value'] = Variable<double>(predictedValue.value);
    }
    if (measurementUnit.present) {
      map['measurement_unit'] = Variable<String>(measurementUnit.value);
    }
    if (comparisonType.present) {
      map['comparison_type'] = Variable<String>(
        $TheoriesTable.$convertercomparisonType.toSql(comparisonType.value),
      );
    }
    if (relativeAccuracyThreshold.present) {
      map['relative_accuracy_threshold'] = Variable<int>(
        relativeAccuracyThreshold.value,
      );
    }
    if (absoluteTolerance.present) {
      map['absolute_tolerance'] = Variable<double>(absoluteTolerance.value);
    }
    if (rangeMin.present) {
      map['range_min'] = Variable<double>(rangeMin.value);
    }
    if (rangeMax.present) {
      map['range_max'] = Variable<double>(rangeMax.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TheoriesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('theoryType: $theoryType, ')
          ..write('ideaDate: $ideaDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('probability: $probability, ')
          ..write('expectedYear: $expectedYear, ')
          ..write('expectedMonth: $expectedMonth, ')
          ..write('deadlinePrecision: $deadlinePrecision, ')
          ..write('deadlineDate: $deadlineDate, ')
          ..write('confirmationCriteria: $confirmationCriteria, ')
          ..write('predictedValue: $predictedValue, ')
          ..write('measurementUnit: $measurementUnit, ')
          ..write('comparisonType: $comparisonType, ')
          ..write('relativeAccuracyThreshold: $relativeAccuracyThreshold, ')
          ..write('absoluteTolerance: $absoluteTolerance, ')
          ..write('rangeMin: $rangeMin, ')
          ..write('rangeMax: $rangeMax')
          ..write(')'))
        .toString();
  }
}

class $TheoryRevisionsTable extends TheoryRevisions
    with TableInfo<$TheoryRevisionsTable, TheoryRevisionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TheoryRevisionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _theoryIdMeta = const VerificationMeta(
    'theoryId',
  );
  @override
  late final GeneratedColumn<int> theoryId = GeneratedColumn<int>(
    'theory_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES theories (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _revisionNumberMeta = const VerificationMeta(
    'revisionNumber',
  );
  @override
  late final GeneratedColumn<int> revisionNumber = GeneratedColumn<int>(
    'revision_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _snapshotMeta = const VerificationMeta(
    'snapshot',
  );
  @override
  late final GeneratedColumn<String> snapshot = GeneratedColumn<String>(
    'snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changeDescriptionMeta = const VerificationMeta(
    'changeDescription',
  );
  @override
  late final GeneratedColumn<String> changeDescription =
      GeneratedColumn<String>(
        'change_description',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    theoryId,
    revisionNumber,
    createdAt,
    snapshot,
    changeDescription,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'theory_revisions';
  @override
  VerificationContext validateIntegrity(
    Insertable<TheoryRevisionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('theory_id')) {
      context.handle(
        _theoryIdMeta,
        theoryId.isAcceptableOrUnknown(data['theory_id']!, _theoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_theoryIdMeta);
    }
    if (data.containsKey('revision_number')) {
      context.handle(
        _revisionNumberMeta,
        revisionNumber.isAcceptableOrUnknown(
          data['revision_number']!,
          _revisionNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_revisionNumberMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('snapshot')) {
      context.handle(
        _snapshotMeta,
        snapshot.isAcceptableOrUnknown(data['snapshot']!, _snapshotMeta),
      );
    } else if (isInserting) {
      context.missing(_snapshotMeta);
    }
    if (data.containsKey('change_description')) {
      context.handle(
        _changeDescriptionMeta,
        changeDescription.isAcceptableOrUnknown(
          data['change_description']!,
          _changeDescriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {theoryId, id},
  ];
  @override
  TheoryRevisionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TheoryRevisionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      theoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}theory_id'],
      )!,
      revisionNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision_number'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      snapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot'],
      )!,
      changeDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}change_description'],
      )!,
    );
  }

  @override
  $TheoryRevisionsTable createAlias(String alias) {
    return $TheoryRevisionsTable(attachedDatabase, alias);
  }
}

class TheoryRevisionRow extends DataClass
    implements Insertable<TheoryRevisionRow> {
  final int id;
  final int theoryId;
  final int revisionNumber;
  final String createdAt;
  final String snapshot;
  final String changeDescription;
  const TheoryRevisionRow({
    required this.id,
    required this.theoryId,
    required this.revisionNumber,
    required this.createdAt,
    required this.snapshot,
    required this.changeDescription,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['theory_id'] = Variable<int>(theoryId);
    map['revision_number'] = Variable<int>(revisionNumber);
    map['created_at'] = Variable<String>(createdAt);
    map['snapshot'] = Variable<String>(snapshot);
    map['change_description'] = Variable<String>(changeDescription);
    return map;
  }

  TheoryRevisionsCompanion toCompanion(bool nullToAbsent) {
    return TheoryRevisionsCompanion(
      id: Value(id),
      theoryId: Value(theoryId),
      revisionNumber: Value(revisionNumber),
      createdAt: Value(createdAt),
      snapshot: Value(snapshot),
      changeDescription: Value(changeDescription),
    );
  }

  factory TheoryRevisionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TheoryRevisionRow(
      id: serializer.fromJson<int>(json['id']),
      theoryId: serializer.fromJson<int>(json['theoryId']),
      revisionNumber: serializer.fromJson<int>(json['revisionNumber']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      snapshot: serializer.fromJson<String>(json['snapshot']),
      changeDescription: serializer.fromJson<String>(json['changeDescription']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'theoryId': serializer.toJson<int>(theoryId),
      'revisionNumber': serializer.toJson<int>(revisionNumber),
      'createdAt': serializer.toJson<String>(createdAt),
      'snapshot': serializer.toJson<String>(snapshot),
      'changeDescription': serializer.toJson<String>(changeDescription),
    };
  }

  TheoryRevisionRow copyWith({
    int? id,
    int? theoryId,
    int? revisionNumber,
    String? createdAt,
    String? snapshot,
    String? changeDescription,
  }) => TheoryRevisionRow(
    id: id ?? this.id,
    theoryId: theoryId ?? this.theoryId,
    revisionNumber: revisionNumber ?? this.revisionNumber,
    createdAt: createdAt ?? this.createdAt,
    snapshot: snapshot ?? this.snapshot,
    changeDescription: changeDescription ?? this.changeDescription,
  );
  TheoryRevisionRow copyWithCompanion(TheoryRevisionsCompanion data) {
    return TheoryRevisionRow(
      id: data.id.present ? data.id.value : this.id,
      theoryId: data.theoryId.present ? data.theoryId.value : this.theoryId,
      revisionNumber: data.revisionNumber.present
          ? data.revisionNumber.value
          : this.revisionNumber,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      snapshot: data.snapshot.present ? data.snapshot.value : this.snapshot,
      changeDescription: data.changeDescription.present
          ? data.changeDescription.value
          : this.changeDescription,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TheoryRevisionRow(')
          ..write('id: $id, ')
          ..write('theoryId: $theoryId, ')
          ..write('revisionNumber: $revisionNumber, ')
          ..write('createdAt: $createdAt, ')
          ..write('snapshot: $snapshot, ')
          ..write('changeDescription: $changeDescription')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    theoryId,
    revisionNumber,
    createdAt,
    snapshot,
    changeDescription,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TheoryRevisionRow &&
          other.id == this.id &&
          other.theoryId == this.theoryId &&
          other.revisionNumber == this.revisionNumber &&
          other.createdAt == this.createdAt &&
          other.snapshot == this.snapshot &&
          other.changeDescription == this.changeDescription);
}

class TheoryRevisionsCompanion extends UpdateCompanion<TheoryRevisionRow> {
  final Value<int> id;
  final Value<int> theoryId;
  final Value<int> revisionNumber;
  final Value<String> createdAt;
  final Value<String> snapshot;
  final Value<String> changeDescription;
  const TheoryRevisionsCompanion({
    this.id = const Value.absent(),
    this.theoryId = const Value.absent(),
    this.revisionNumber = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.snapshot = const Value.absent(),
    this.changeDescription = const Value.absent(),
  });
  TheoryRevisionsCompanion.insert({
    this.id = const Value.absent(),
    required int theoryId,
    required int revisionNumber,
    required String createdAt,
    required String snapshot,
    this.changeDescription = const Value.absent(),
  }) : theoryId = Value(theoryId),
       revisionNumber = Value(revisionNumber),
       createdAt = Value(createdAt),
       snapshot = Value(snapshot);
  static Insertable<TheoryRevisionRow> custom({
    Expression<int>? id,
    Expression<int>? theoryId,
    Expression<int>? revisionNumber,
    Expression<String>? createdAt,
    Expression<String>? snapshot,
    Expression<String>? changeDescription,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (theoryId != null) 'theory_id': theoryId,
      if (revisionNumber != null) 'revision_number': revisionNumber,
      if (createdAt != null) 'created_at': createdAt,
      if (snapshot != null) 'snapshot': snapshot,
      if (changeDescription != null) 'change_description': changeDescription,
    });
  }

  TheoryRevisionsCompanion copyWith({
    Value<int>? id,
    Value<int>? theoryId,
    Value<int>? revisionNumber,
    Value<String>? createdAt,
    Value<String>? snapshot,
    Value<String>? changeDescription,
  }) {
    return TheoryRevisionsCompanion(
      id: id ?? this.id,
      theoryId: theoryId ?? this.theoryId,
      revisionNumber: revisionNumber ?? this.revisionNumber,
      createdAt: createdAt ?? this.createdAt,
      snapshot: snapshot ?? this.snapshot,
      changeDescription: changeDescription ?? this.changeDescription,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (theoryId.present) {
      map['theory_id'] = Variable<int>(theoryId.value);
    }
    if (revisionNumber.present) {
      map['revision_number'] = Variable<int>(revisionNumber.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (snapshot.present) {
      map['snapshot'] = Variable<String>(snapshot.value);
    }
    if (changeDescription.present) {
      map['change_description'] = Variable<String>(changeDescription.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TheoryRevisionsCompanion(')
          ..write('id: $id, ')
          ..write('theoryId: $theoryId, ')
          ..write('revisionNumber: $revisionNumber, ')
          ..write('createdAt: $createdAt, ')
          ..write('snapshot: $snapshot, ')
          ..write('changeDescription: $changeDescription')
          ..write(')'))
        .toString();
  }
}

class $TheoryChecksTable extends TheoryChecks
    with TableInfo<$TheoryChecksTable, TheoryCheckRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TheoryChecksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _theoryIdMeta = const VerificationMeta(
    'theoryId',
  );
  @override
  late final GeneratedColumn<int> theoryId = GeneratedColumn<int>(
    'theory_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES theories (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _checkedAtMeta = const VerificationMeta(
    'checkedAt',
  );
  @override
  late final GeneratedColumn<String> checkedAt = GeneratedColumn<String>(
    'checked_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualEventDateMeta = const VerificationMeta(
    'actualEventDate',
  );
  @override
  late final GeneratedColumn<String> actualEventDate = GeneratedColumn<String>(
    'actual_event_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actualDescriptionMeta = const VerificationMeta(
    'actualDescription',
  );
  @override
  late final GeneratedColumn<String> actualDescription =
      GeneratedColumn<String>(
        'actual_description',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _actualValueMeta = const VerificationMeta(
    'actualValue',
  );
  @override
  late final GeneratedColumn<double> actualValue = GeneratedColumn<double>(
    'actual_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviationValueMeta = const VerificationMeta(
    'deviationValue',
  );
  @override
  late final GeneratedColumn<double> deviationValue = GeneratedColumn<double>(
    'deviation_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accuracyMeta = const VerificationMeta(
    'accuracy',
  );
  @override
  late final GeneratedColumn<double> accuracy = GeneratedColumn<double>(
    'accuracy',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CheckStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<CheckStatus>($TheoryChecksTable.$converterstatus);
  @override
  late final GeneratedColumnWithTypeConverter<DeadlineCompliance, String>
  deadlineCompliance =
      GeneratedColumn<String>(
        'deadline_compliance',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DeadlineCompliance>(
        $TheoryChecksTable.$converterdeadlineCompliance,
      );
  static const VerificationMeta _userCommentMeta = const VerificationMeta(
    'userComment',
  );
  @override
  late final GeneratedColumn<String> userComment = GeneratedColumn<String>(
    'user_comment',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _evaluatedRevisionIdMeta =
      const VerificationMeta('evaluatedRevisionId');
  @override
  late final GeneratedColumn<int> evaluatedRevisionId = GeneratedColumn<int>(
    'evaluated_revision_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    theoryId,
    checkedAt,
    actualEventDate,
    actualDescription,
    actualValue,
    deviationValue,
    accuracy,
    status,
    deadlineCompliance,
    userComment,
    evaluatedRevisionId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'theory_checks';
  @override
  VerificationContext validateIntegrity(
    Insertable<TheoryCheckRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('theory_id')) {
      context.handle(
        _theoryIdMeta,
        theoryId.isAcceptableOrUnknown(data['theory_id']!, _theoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_theoryIdMeta);
    }
    if (data.containsKey('checked_at')) {
      context.handle(
        _checkedAtMeta,
        checkedAt.isAcceptableOrUnknown(data['checked_at']!, _checkedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_checkedAtMeta);
    }
    if (data.containsKey('actual_event_date')) {
      context.handle(
        _actualEventDateMeta,
        actualEventDate.isAcceptableOrUnknown(
          data['actual_event_date']!,
          _actualEventDateMeta,
        ),
      );
    }
    if (data.containsKey('actual_description')) {
      context.handle(
        _actualDescriptionMeta,
        actualDescription.isAcceptableOrUnknown(
          data['actual_description']!,
          _actualDescriptionMeta,
        ),
      );
    }
    if (data.containsKey('actual_value')) {
      context.handle(
        _actualValueMeta,
        actualValue.isAcceptableOrUnknown(
          data['actual_value']!,
          _actualValueMeta,
        ),
      );
    }
    if (data.containsKey('deviation_value')) {
      context.handle(
        _deviationValueMeta,
        deviationValue.isAcceptableOrUnknown(
          data['deviation_value']!,
          _deviationValueMeta,
        ),
      );
    }
    if (data.containsKey('accuracy')) {
      context.handle(
        _accuracyMeta,
        accuracy.isAcceptableOrUnknown(data['accuracy']!, _accuracyMeta),
      );
    }
    if (data.containsKey('user_comment')) {
      context.handle(
        _userCommentMeta,
        userComment.isAcceptableOrUnknown(
          data['user_comment']!,
          _userCommentMeta,
        ),
      );
    }
    if (data.containsKey('evaluated_revision_id')) {
      context.handle(
        _evaluatedRevisionIdMeta,
        evaluatedRevisionId.isAcceptableOrUnknown(
          data['evaluated_revision_id']!,
          _evaluatedRevisionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_evaluatedRevisionIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TheoryCheckRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TheoryCheckRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      theoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}theory_id'],
      )!,
      checkedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}checked_at'],
      )!,
      actualEventDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actual_event_date'],
      ),
      actualDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actual_description'],
      )!,
      actualValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}actual_value'],
      ),
      deviationValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}deviation_value'],
      ),
      accuracy: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy'],
      ),
      status: $TheoryChecksTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      deadlineCompliance: $TheoryChecksTable.$converterdeadlineCompliance
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}deadline_compliance'],
            )!,
          ),
      userComment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_comment'],
      )!,
      evaluatedRevisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}evaluated_revision_id'],
      )!,
    );
  }

  @override
  $TheoryChecksTable createAlias(String alias) {
    return $TheoryChecksTable(attachedDatabase, alias);
  }

  static TypeConverter<CheckStatus, String> $converterstatus =
      const CheckStatusConverter();
  static TypeConverter<DeadlineCompliance, String>
  $converterdeadlineCompliance = const DeadlineComplianceConverter();
}

class TheoryCheckRow extends DataClass implements Insertable<TheoryCheckRow> {
  final int id;
  final int theoryId;
  final String checkedAt;
  final String? actualEventDate;
  final String actualDescription;
  final double? actualValue;
  final double? deviationValue;
  final double? accuracy;
  final CheckStatus status;
  final DeadlineCompliance deadlineCompliance;
  final String userComment;
  final int evaluatedRevisionId;
  const TheoryCheckRow({
    required this.id,
    required this.theoryId,
    required this.checkedAt,
    this.actualEventDate,
    required this.actualDescription,
    this.actualValue,
    this.deviationValue,
    this.accuracy,
    required this.status,
    required this.deadlineCompliance,
    required this.userComment,
    required this.evaluatedRevisionId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['theory_id'] = Variable<int>(theoryId);
    map['checked_at'] = Variable<String>(checkedAt);
    if (!nullToAbsent || actualEventDate != null) {
      map['actual_event_date'] = Variable<String>(actualEventDate);
    }
    map['actual_description'] = Variable<String>(actualDescription);
    if (!nullToAbsent || actualValue != null) {
      map['actual_value'] = Variable<double>(actualValue);
    }
    if (!nullToAbsent || deviationValue != null) {
      map['deviation_value'] = Variable<double>(deviationValue);
    }
    if (!nullToAbsent || accuracy != null) {
      map['accuracy'] = Variable<double>(accuracy);
    }
    {
      map['status'] = Variable<String>(
        $TheoryChecksTable.$converterstatus.toSql(status),
      );
    }
    {
      map['deadline_compliance'] = Variable<String>(
        $TheoryChecksTable.$converterdeadlineCompliance.toSql(
          deadlineCompliance,
        ),
      );
    }
    map['user_comment'] = Variable<String>(userComment);
    map['evaluated_revision_id'] = Variable<int>(evaluatedRevisionId);
    return map;
  }

  TheoryChecksCompanion toCompanion(bool nullToAbsent) {
    return TheoryChecksCompanion(
      id: Value(id),
      theoryId: Value(theoryId),
      checkedAt: Value(checkedAt),
      actualEventDate: actualEventDate == null && nullToAbsent
          ? const Value.absent()
          : Value(actualEventDate),
      actualDescription: Value(actualDescription),
      actualValue: actualValue == null && nullToAbsent
          ? const Value.absent()
          : Value(actualValue),
      deviationValue: deviationValue == null && nullToAbsent
          ? const Value.absent()
          : Value(deviationValue),
      accuracy: accuracy == null && nullToAbsent
          ? const Value.absent()
          : Value(accuracy),
      status: Value(status),
      deadlineCompliance: Value(deadlineCompliance),
      userComment: Value(userComment),
      evaluatedRevisionId: Value(evaluatedRevisionId),
    );
  }

  factory TheoryCheckRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TheoryCheckRow(
      id: serializer.fromJson<int>(json['id']),
      theoryId: serializer.fromJson<int>(json['theoryId']),
      checkedAt: serializer.fromJson<String>(json['checkedAt']),
      actualEventDate: serializer.fromJson<String?>(json['actualEventDate']),
      actualDescription: serializer.fromJson<String>(json['actualDescription']),
      actualValue: serializer.fromJson<double?>(json['actualValue']),
      deviationValue: serializer.fromJson<double?>(json['deviationValue']),
      accuracy: serializer.fromJson<double?>(json['accuracy']),
      status: serializer.fromJson<CheckStatus>(json['status']),
      deadlineCompliance: serializer.fromJson<DeadlineCompliance>(
        json['deadlineCompliance'],
      ),
      userComment: serializer.fromJson<String>(json['userComment']),
      evaluatedRevisionId: serializer.fromJson<int>(
        json['evaluatedRevisionId'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'theoryId': serializer.toJson<int>(theoryId),
      'checkedAt': serializer.toJson<String>(checkedAt),
      'actualEventDate': serializer.toJson<String?>(actualEventDate),
      'actualDescription': serializer.toJson<String>(actualDescription),
      'actualValue': serializer.toJson<double?>(actualValue),
      'deviationValue': serializer.toJson<double?>(deviationValue),
      'accuracy': serializer.toJson<double?>(accuracy),
      'status': serializer.toJson<CheckStatus>(status),
      'deadlineCompliance': serializer.toJson<DeadlineCompliance>(
        deadlineCompliance,
      ),
      'userComment': serializer.toJson<String>(userComment),
      'evaluatedRevisionId': serializer.toJson<int>(evaluatedRevisionId),
    };
  }

  TheoryCheckRow copyWith({
    int? id,
    int? theoryId,
    String? checkedAt,
    Value<String?> actualEventDate = const Value.absent(),
    String? actualDescription,
    Value<double?> actualValue = const Value.absent(),
    Value<double?> deviationValue = const Value.absent(),
    Value<double?> accuracy = const Value.absent(),
    CheckStatus? status,
    DeadlineCompliance? deadlineCompliance,
    String? userComment,
    int? evaluatedRevisionId,
  }) => TheoryCheckRow(
    id: id ?? this.id,
    theoryId: theoryId ?? this.theoryId,
    checkedAt: checkedAt ?? this.checkedAt,
    actualEventDate: actualEventDate.present
        ? actualEventDate.value
        : this.actualEventDate,
    actualDescription: actualDescription ?? this.actualDescription,
    actualValue: actualValue.present ? actualValue.value : this.actualValue,
    deviationValue: deviationValue.present
        ? deviationValue.value
        : this.deviationValue,
    accuracy: accuracy.present ? accuracy.value : this.accuracy,
    status: status ?? this.status,
    deadlineCompliance: deadlineCompliance ?? this.deadlineCompliance,
    userComment: userComment ?? this.userComment,
    evaluatedRevisionId: evaluatedRevisionId ?? this.evaluatedRevisionId,
  );
  TheoryCheckRow copyWithCompanion(TheoryChecksCompanion data) {
    return TheoryCheckRow(
      id: data.id.present ? data.id.value : this.id,
      theoryId: data.theoryId.present ? data.theoryId.value : this.theoryId,
      checkedAt: data.checkedAt.present ? data.checkedAt.value : this.checkedAt,
      actualEventDate: data.actualEventDate.present
          ? data.actualEventDate.value
          : this.actualEventDate,
      actualDescription: data.actualDescription.present
          ? data.actualDescription.value
          : this.actualDescription,
      actualValue: data.actualValue.present
          ? data.actualValue.value
          : this.actualValue,
      deviationValue: data.deviationValue.present
          ? data.deviationValue.value
          : this.deviationValue,
      accuracy: data.accuracy.present ? data.accuracy.value : this.accuracy,
      status: data.status.present ? data.status.value : this.status,
      deadlineCompliance: data.deadlineCompliance.present
          ? data.deadlineCompliance.value
          : this.deadlineCompliance,
      userComment: data.userComment.present
          ? data.userComment.value
          : this.userComment,
      evaluatedRevisionId: data.evaluatedRevisionId.present
          ? data.evaluatedRevisionId.value
          : this.evaluatedRevisionId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TheoryCheckRow(')
          ..write('id: $id, ')
          ..write('theoryId: $theoryId, ')
          ..write('checkedAt: $checkedAt, ')
          ..write('actualEventDate: $actualEventDate, ')
          ..write('actualDescription: $actualDescription, ')
          ..write('actualValue: $actualValue, ')
          ..write('deviationValue: $deviationValue, ')
          ..write('accuracy: $accuracy, ')
          ..write('status: $status, ')
          ..write('deadlineCompliance: $deadlineCompliance, ')
          ..write('userComment: $userComment, ')
          ..write('evaluatedRevisionId: $evaluatedRevisionId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    theoryId,
    checkedAt,
    actualEventDate,
    actualDescription,
    actualValue,
    deviationValue,
    accuracy,
    status,
    deadlineCompliance,
    userComment,
    evaluatedRevisionId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TheoryCheckRow &&
          other.id == this.id &&
          other.theoryId == this.theoryId &&
          other.checkedAt == this.checkedAt &&
          other.actualEventDate == this.actualEventDate &&
          other.actualDescription == this.actualDescription &&
          other.actualValue == this.actualValue &&
          other.deviationValue == this.deviationValue &&
          other.accuracy == this.accuracy &&
          other.status == this.status &&
          other.deadlineCompliance == this.deadlineCompliance &&
          other.userComment == this.userComment &&
          other.evaluatedRevisionId == this.evaluatedRevisionId);
}

class TheoryChecksCompanion extends UpdateCompanion<TheoryCheckRow> {
  final Value<int> id;
  final Value<int> theoryId;
  final Value<String> checkedAt;
  final Value<String?> actualEventDate;
  final Value<String> actualDescription;
  final Value<double?> actualValue;
  final Value<double?> deviationValue;
  final Value<double?> accuracy;
  final Value<CheckStatus> status;
  final Value<DeadlineCompliance> deadlineCompliance;
  final Value<String> userComment;
  final Value<int> evaluatedRevisionId;
  const TheoryChecksCompanion({
    this.id = const Value.absent(),
    this.theoryId = const Value.absent(),
    this.checkedAt = const Value.absent(),
    this.actualEventDate = const Value.absent(),
    this.actualDescription = const Value.absent(),
    this.actualValue = const Value.absent(),
    this.deviationValue = const Value.absent(),
    this.accuracy = const Value.absent(),
    this.status = const Value.absent(),
    this.deadlineCompliance = const Value.absent(),
    this.userComment = const Value.absent(),
    this.evaluatedRevisionId = const Value.absent(),
  });
  TheoryChecksCompanion.insert({
    this.id = const Value.absent(),
    required int theoryId,
    required String checkedAt,
    this.actualEventDate = const Value.absent(),
    this.actualDescription = const Value.absent(),
    this.actualValue = const Value.absent(),
    this.deviationValue = const Value.absent(),
    this.accuracy = const Value.absent(),
    required CheckStatus status,
    required DeadlineCompliance deadlineCompliance,
    this.userComment = const Value.absent(),
    required int evaluatedRevisionId,
  }) : theoryId = Value(theoryId),
       checkedAt = Value(checkedAt),
       status = Value(status),
       deadlineCompliance = Value(deadlineCompliance),
       evaluatedRevisionId = Value(evaluatedRevisionId);
  static Insertable<TheoryCheckRow> custom({
    Expression<int>? id,
    Expression<int>? theoryId,
    Expression<String>? checkedAt,
    Expression<String>? actualEventDate,
    Expression<String>? actualDescription,
    Expression<double>? actualValue,
    Expression<double>? deviationValue,
    Expression<double>? accuracy,
    Expression<String>? status,
    Expression<String>? deadlineCompliance,
    Expression<String>? userComment,
    Expression<int>? evaluatedRevisionId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (theoryId != null) 'theory_id': theoryId,
      if (checkedAt != null) 'checked_at': checkedAt,
      if (actualEventDate != null) 'actual_event_date': actualEventDate,
      if (actualDescription != null) 'actual_description': actualDescription,
      if (actualValue != null) 'actual_value': actualValue,
      if (deviationValue != null) 'deviation_value': deviationValue,
      if (accuracy != null) 'accuracy': accuracy,
      if (status != null) 'status': status,
      if (deadlineCompliance != null) 'deadline_compliance': deadlineCompliance,
      if (userComment != null) 'user_comment': userComment,
      if (evaluatedRevisionId != null)
        'evaluated_revision_id': evaluatedRevisionId,
    });
  }

  TheoryChecksCompanion copyWith({
    Value<int>? id,
    Value<int>? theoryId,
    Value<String>? checkedAt,
    Value<String?>? actualEventDate,
    Value<String>? actualDescription,
    Value<double?>? actualValue,
    Value<double?>? deviationValue,
    Value<double?>? accuracy,
    Value<CheckStatus>? status,
    Value<DeadlineCompliance>? deadlineCompliance,
    Value<String>? userComment,
    Value<int>? evaluatedRevisionId,
  }) {
    return TheoryChecksCompanion(
      id: id ?? this.id,
      theoryId: theoryId ?? this.theoryId,
      checkedAt: checkedAt ?? this.checkedAt,
      actualEventDate: actualEventDate ?? this.actualEventDate,
      actualDescription: actualDescription ?? this.actualDescription,
      actualValue: actualValue ?? this.actualValue,
      deviationValue: deviationValue ?? this.deviationValue,
      accuracy: accuracy ?? this.accuracy,
      status: status ?? this.status,
      deadlineCompliance: deadlineCompliance ?? this.deadlineCompliance,
      userComment: userComment ?? this.userComment,
      evaluatedRevisionId: evaluatedRevisionId ?? this.evaluatedRevisionId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (theoryId.present) {
      map['theory_id'] = Variable<int>(theoryId.value);
    }
    if (checkedAt.present) {
      map['checked_at'] = Variable<String>(checkedAt.value);
    }
    if (actualEventDate.present) {
      map['actual_event_date'] = Variable<String>(actualEventDate.value);
    }
    if (actualDescription.present) {
      map['actual_description'] = Variable<String>(actualDescription.value);
    }
    if (actualValue.present) {
      map['actual_value'] = Variable<double>(actualValue.value);
    }
    if (deviationValue.present) {
      map['deviation_value'] = Variable<double>(deviationValue.value);
    }
    if (accuracy.present) {
      map['accuracy'] = Variable<double>(accuracy.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $TheoryChecksTable.$converterstatus.toSql(status.value),
      );
    }
    if (deadlineCompliance.present) {
      map['deadline_compliance'] = Variable<String>(
        $TheoryChecksTable.$converterdeadlineCompliance.toSql(
          deadlineCompliance.value,
        ),
      );
    }
    if (userComment.present) {
      map['user_comment'] = Variable<String>(userComment.value);
    }
    if (evaluatedRevisionId.present) {
      map['evaluated_revision_id'] = Variable<int>(evaluatedRevisionId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TheoryChecksCompanion(')
          ..write('id: $id, ')
          ..write('theoryId: $theoryId, ')
          ..write('checkedAt: $checkedAt, ')
          ..write('actualEventDate: $actualEventDate, ')
          ..write('actualDescription: $actualDescription, ')
          ..write('actualValue: $actualValue, ')
          ..write('deviationValue: $deviationValue, ')
          ..write('accuracy: $accuracy, ')
          ..write('status: $status, ')
          ..write('deadlineCompliance: $deadlineCompliance, ')
          ..write('userComment: $userComment, ')
          ..write('evaluatedRevisionId: $evaluatedRevisionId')
          ..write(')'))
        .toString();
  }
}

class $CheckEvidenceTable extends CheckEvidence
    with TableInfo<$CheckEvidenceTable, CheckEvidenceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CheckEvidenceTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _checkIdMeta = const VerificationMeta(
    'checkId',
  );
  @override
  late final GeneratedColumn<int> checkId = GeneratedColumn<int>(
    'check_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES theory_checks (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<EvidenceType, String>
  evidenceType = GeneratedColumn<String>(
    'evidence_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<EvidenceType>($CheckEvidenceTable.$converterevidenceType);
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    checkId,
    evidenceType,
    content,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'check_evidence';
  @override
  VerificationContext validateIntegrity(
    Insertable<CheckEvidenceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('check_id')) {
      context.handle(
        _checkIdMeta,
        checkId.isAcceptableOrUnknown(data['check_id']!, _checkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_checkIdMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CheckEvidenceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CheckEvidenceRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      checkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}check_id'],
      )!,
      evidenceType: $CheckEvidenceTable.$converterevidenceType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}evidence_type'],
        )!,
      ),
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CheckEvidenceTable createAlias(String alias) {
    return $CheckEvidenceTable(attachedDatabase, alias);
  }

  static TypeConverter<EvidenceType, String> $converterevidenceType =
      const EvidenceTypeConverter();
}

class CheckEvidenceRow extends DataClass
    implements Insertable<CheckEvidenceRow> {
  final int id;
  final int checkId;
  final EvidenceType evidenceType;
  final String content;
  final String createdAt;
  const CheckEvidenceRow({
    required this.id,
    required this.checkId,
    required this.evidenceType,
    required this.content,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['check_id'] = Variable<int>(checkId);
    {
      map['evidence_type'] = Variable<String>(
        $CheckEvidenceTable.$converterevidenceType.toSql(evidenceType),
      );
    }
    map['content'] = Variable<String>(content);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  CheckEvidenceCompanion toCompanion(bool nullToAbsent) {
    return CheckEvidenceCompanion(
      id: Value(id),
      checkId: Value(checkId),
      evidenceType: Value(evidenceType),
      content: Value(content),
      createdAt: Value(createdAt),
    );
  }

  factory CheckEvidenceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CheckEvidenceRow(
      id: serializer.fromJson<int>(json['id']),
      checkId: serializer.fromJson<int>(json['checkId']),
      evidenceType: serializer.fromJson<EvidenceType>(json['evidenceType']),
      content: serializer.fromJson<String>(json['content']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'checkId': serializer.toJson<int>(checkId),
      'evidenceType': serializer.toJson<EvidenceType>(evidenceType),
      'content': serializer.toJson<String>(content),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  CheckEvidenceRow copyWith({
    int? id,
    int? checkId,
    EvidenceType? evidenceType,
    String? content,
    String? createdAt,
  }) => CheckEvidenceRow(
    id: id ?? this.id,
    checkId: checkId ?? this.checkId,
    evidenceType: evidenceType ?? this.evidenceType,
    content: content ?? this.content,
    createdAt: createdAt ?? this.createdAt,
  );
  CheckEvidenceRow copyWithCompanion(CheckEvidenceCompanion data) {
    return CheckEvidenceRow(
      id: data.id.present ? data.id.value : this.id,
      checkId: data.checkId.present ? data.checkId.value : this.checkId,
      evidenceType: data.evidenceType.present
          ? data.evidenceType.value
          : this.evidenceType,
      content: data.content.present ? data.content.value : this.content,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CheckEvidenceRow(')
          ..write('id: $id, ')
          ..write('checkId: $checkId, ')
          ..write('evidenceType: $evidenceType, ')
          ..write('content: $content, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, checkId, evidenceType, content, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CheckEvidenceRow &&
          other.id == this.id &&
          other.checkId == this.checkId &&
          other.evidenceType == this.evidenceType &&
          other.content == this.content &&
          other.createdAt == this.createdAt);
}

class CheckEvidenceCompanion extends UpdateCompanion<CheckEvidenceRow> {
  final Value<int> id;
  final Value<int> checkId;
  final Value<EvidenceType> evidenceType;
  final Value<String> content;
  final Value<String> createdAt;
  const CheckEvidenceCompanion({
    this.id = const Value.absent(),
    this.checkId = const Value.absent(),
    this.evidenceType = const Value.absent(),
    this.content = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  CheckEvidenceCompanion.insert({
    this.id = const Value.absent(),
    required int checkId,
    required EvidenceType evidenceType,
    required String content,
    required String createdAt,
  }) : checkId = Value(checkId),
       evidenceType = Value(evidenceType),
       content = Value(content),
       createdAt = Value(createdAt);
  static Insertable<CheckEvidenceRow> custom({
    Expression<int>? id,
    Expression<int>? checkId,
    Expression<String>? evidenceType,
    Expression<String>? content,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (checkId != null) 'check_id': checkId,
      if (evidenceType != null) 'evidence_type': evidenceType,
      if (content != null) 'content': content,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  CheckEvidenceCompanion copyWith({
    Value<int>? id,
    Value<int>? checkId,
    Value<EvidenceType>? evidenceType,
    Value<String>? content,
    Value<String>? createdAt,
  }) {
    return CheckEvidenceCompanion(
      id: id ?? this.id,
      checkId: checkId ?? this.checkId,
      evidenceType: evidenceType ?? this.evidenceType,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (checkId.present) {
      map['check_id'] = Variable<int>(checkId.value);
    }
    if (evidenceType.present) {
      map['evidence_type'] = Variable<String>(
        $CheckEvidenceTable.$converterevidenceType.toSql(evidenceType.value),
      );
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CheckEvidenceCompanion(')
          ..write('id: $id, ')
          ..write('checkId: $checkId, ')
          ..write('evidenceType: $evidenceType, ')
          ..write('content: $content, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $BiasAssessmentsTable extends BiasAssessments
    with TableInfo<$BiasAssessmentsTable, BiasAssessmentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BiasAssessmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _checkIdMeta = const VerificationMeta(
    'checkId',
  );
  @override
  late final GeneratedColumn<int> checkId = GeneratedColumn<int>(
    'check_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES theory_checks (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _meaningChangeScoreMeta =
      const VerificationMeta('meaningChangeScore');
  @override
  late final GeneratedColumn<double> meaningChangeScore =
      GeneratedColumn<double>(
        'meaning_change_score',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _ignoredConditionsScoreMeta =
      const VerificationMeta('ignoredConditionsScore');
  @override
  late final GeneratedColumn<double> ignoredConditionsScore =
      GeneratedColumn<double>(
        'ignored_conditions_score',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _deadlineExpansionScoreMeta =
      const VerificationMeta('deadlineExpansionScore');
  @override
  late final GeneratedColumn<double> deadlineExpansionScore =
      GeneratedColumn<double>(
        'deadline_expansion_score',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _interpretationScoreMeta =
      const VerificationMeta('interpretationScore');
  @override
  late final GeneratedColumn<double> interpretationScore =
      GeneratedColumn<double>(
        'interpretation_score',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _insufficientEvidenceScoreMeta =
      const VerificationMeta('insufficientEvidenceScore');
  @override
  late final GeneratedColumn<double> insufficientEvidenceScore =
      GeneratedColumn<double>(
        'insufficient_evidence_score',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _calculatedScoreMeta = const VerificationMeta(
    'calculatedScore',
  );
  @override
  late final GeneratedColumn<double> calculatedScore = GeneratedColumn<double>(
    'calculated_score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _methodologyVersionMeta =
      const VerificationMeta('methodologyVersion');
  @override
  late final GeneratedColumn<String> methodologyVersion =
      GeneratedColumn<String>(
        'methodology_version',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    checkId,
    meaningChangeScore,
    ignoredConditionsScore,
    deadlineExpansionScore,
    interpretationScore,
    insufficientEvidenceScore,
    calculatedScore,
    methodologyVersion,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bias_assessments';
  @override
  VerificationContext validateIntegrity(
    Insertable<BiasAssessmentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('check_id')) {
      context.handle(
        _checkIdMeta,
        checkId.isAcceptableOrUnknown(data['check_id']!, _checkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_checkIdMeta);
    }
    if (data.containsKey('meaning_change_score')) {
      context.handle(
        _meaningChangeScoreMeta,
        meaningChangeScore.isAcceptableOrUnknown(
          data['meaning_change_score']!,
          _meaningChangeScoreMeta,
        ),
      );
    }
    if (data.containsKey('ignored_conditions_score')) {
      context.handle(
        _ignoredConditionsScoreMeta,
        ignoredConditionsScore.isAcceptableOrUnknown(
          data['ignored_conditions_score']!,
          _ignoredConditionsScoreMeta,
        ),
      );
    }
    if (data.containsKey('deadline_expansion_score')) {
      context.handle(
        _deadlineExpansionScoreMeta,
        deadlineExpansionScore.isAcceptableOrUnknown(
          data['deadline_expansion_score']!,
          _deadlineExpansionScoreMeta,
        ),
      );
    }
    if (data.containsKey('interpretation_score')) {
      context.handle(
        _interpretationScoreMeta,
        interpretationScore.isAcceptableOrUnknown(
          data['interpretation_score']!,
          _interpretationScoreMeta,
        ),
      );
    }
    if (data.containsKey('insufficient_evidence_score')) {
      context.handle(
        _insufficientEvidenceScoreMeta,
        insufficientEvidenceScore.isAcceptableOrUnknown(
          data['insufficient_evidence_score']!,
          _insufficientEvidenceScoreMeta,
        ),
      );
    }
    if (data.containsKey('calculated_score')) {
      context.handle(
        _calculatedScoreMeta,
        calculatedScore.isAcceptableOrUnknown(
          data['calculated_score']!,
          _calculatedScoreMeta,
        ),
      );
    }
    if (data.containsKey('methodology_version')) {
      context.handle(
        _methodologyVersionMeta,
        methodologyVersion.isAcceptableOrUnknown(
          data['methodology_version']!,
          _methodologyVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_methodologyVersionMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {checkId},
  ];
  @override
  BiasAssessmentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BiasAssessmentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      checkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}check_id'],
      )!,
      meaningChangeScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}meaning_change_score'],
      ),
      ignoredConditionsScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ignored_conditions_score'],
      ),
      deadlineExpansionScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}deadline_expansion_score'],
      ),
      interpretationScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}interpretation_score'],
      ),
      insufficientEvidenceScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}insufficient_evidence_score'],
      ),
      calculatedScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calculated_score'],
      ),
      methodologyVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}methodology_version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BiasAssessmentsTable createAlias(String alias) {
    return $BiasAssessmentsTable(attachedDatabase, alias);
  }
}

class BiasAssessmentRow extends DataClass
    implements Insertable<BiasAssessmentRow> {
  final int id;
  final int checkId;
  final double? meaningChangeScore;
  final double? ignoredConditionsScore;
  final double? deadlineExpansionScore;
  final double? interpretationScore;
  final double? insufficientEvidenceScore;
  final double? calculatedScore;
  final String methodologyVersion;
  final String createdAt;
  const BiasAssessmentRow({
    required this.id,
    required this.checkId,
    this.meaningChangeScore,
    this.ignoredConditionsScore,
    this.deadlineExpansionScore,
    this.interpretationScore,
    this.insufficientEvidenceScore,
    this.calculatedScore,
    required this.methodologyVersion,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['check_id'] = Variable<int>(checkId);
    if (!nullToAbsent || meaningChangeScore != null) {
      map['meaning_change_score'] = Variable<double>(meaningChangeScore);
    }
    if (!nullToAbsent || ignoredConditionsScore != null) {
      map['ignored_conditions_score'] = Variable<double>(
        ignoredConditionsScore,
      );
    }
    if (!nullToAbsent || deadlineExpansionScore != null) {
      map['deadline_expansion_score'] = Variable<double>(
        deadlineExpansionScore,
      );
    }
    if (!nullToAbsent || interpretationScore != null) {
      map['interpretation_score'] = Variable<double>(interpretationScore);
    }
    if (!nullToAbsent || insufficientEvidenceScore != null) {
      map['insufficient_evidence_score'] = Variable<double>(
        insufficientEvidenceScore,
      );
    }
    if (!nullToAbsent || calculatedScore != null) {
      map['calculated_score'] = Variable<double>(calculatedScore);
    }
    map['methodology_version'] = Variable<String>(methodologyVersion);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  BiasAssessmentsCompanion toCompanion(bool nullToAbsent) {
    return BiasAssessmentsCompanion(
      id: Value(id),
      checkId: Value(checkId),
      meaningChangeScore: meaningChangeScore == null && nullToAbsent
          ? const Value.absent()
          : Value(meaningChangeScore),
      ignoredConditionsScore: ignoredConditionsScore == null && nullToAbsent
          ? const Value.absent()
          : Value(ignoredConditionsScore),
      deadlineExpansionScore: deadlineExpansionScore == null && nullToAbsent
          ? const Value.absent()
          : Value(deadlineExpansionScore),
      interpretationScore: interpretationScore == null && nullToAbsent
          ? const Value.absent()
          : Value(interpretationScore),
      insufficientEvidenceScore:
          insufficientEvidenceScore == null && nullToAbsent
          ? const Value.absent()
          : Value(insufficientEvidenceScore),
      calculatedScore: calculatedScore == null && nullToAbsent
          ? const Value.absent()
          : Value(calculatedScore),
      methodologyVersion: Value(methodologyVersion),
      createdAt: Value(createdAt),
    );
  }

  factory BiasAssessmentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BiasAssessmentRow(
      id: serializer.fromJson<int>(json['id']),
      checkId: serializer.fromJson<int>(json['checkId']),
      meaningChangeScore: serializer.fromJson<double?>(
        json['meaningChangeScore'],
      ),
      ignoredConditionsScore: serializer.fromJson<double?>(
        json['ignoredConditionsScore'],
      ),
      deadlineExpansionScore: serializer.fromJson<double?>(
        json['deadlineExpansionScore'],
      ),
      interpretationScore: serializer.fromJson<double?>(
        json['interpretationScore'],
      ),
      insufficientEvidenceScore: serializer.fromJson<double?>(
        json['insufficientEvidenceScore'],
      ),
      calculatedScore: serializer.fromJson<double?>(json['calculatedScore']),
      methodologyVersion: serializer.fromJson<String>(
        json['methodologyVersion'],
      ),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'checkId': serializer.toJson<int>(checkId),
      'meaningChangeScore': serializer.toJson<double?>(meaningChangeScore),
      'ignoredConditionsScore': serializer.toJson<double?>(
        ignoredConditionsScore,
      ),
      'deadlineExpansionScore': serializer.toJson<double?>(
        deadlineExpansionScore,
      ),
      'interpretationScore': serializer.toJson<double?>(interpretationScore),
      'insufficientEvidenceScore': serializer.toJson<double?>(
        insufficientEvidenceScore,
      ),
      'calculatedScore': serializer.toJson<double?>(calculatedScore),
      'methodologyVersion': serializer.toJson<String>(methodologyVersion),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  BiasAssessmentRow copyWith({
    int? id,
    int? checkId,
    Value<double?> meaningChangeScore = const Value.absent(),
    Value<double?> ignoredConditionsScore = const Value.absent(),
    Value<double?> deadlineExpansionScore = const Value.absent(),
    Value<double?> interpretationScore = const Value.absent(),
    Value<double?> insufficientEvidenceScore = const Value.absent(),
    Value<double?> calculatedScore = const Value.absent(),
    String? methodologyVersion,
    String? createdAt,
  }) => BiasAssessmentRow(
    id: id ?? this.id,
    checkId: checkId ?? this.checkId,
    meaningChangeScore: meaningChangeScore.present
        ? meaningChangeScore.value
        : this.meaningChangeScore,
    ignoredConditionsScore: ignoredConditionsScore.present
        ? ignoredConditionsScore.value
        : this.ignoredConditionsScore,
    deadlineExpansionScore: deadlineExpansionScore.present
        ? deadlineExpansionScore.value
        : this.deadlineExpansionScore,
    interpretationScore: interpretationScore.present
        ? interpretationScore.value
        : this.interpretationScore,
    insufficientEvidenceScore: insufficientEvidenceScore.present
        ? insufficientEvidenceScore.value
        : this.insufficientEvidenceScore,
    calculatedScore: calculatedScore.present
        ? calculatedScore.value
        : this.calculatedScore,
    methodologyVersion: methodologyVersion ?? this.methodologyVersion,
    createdAt: createdAt ?? this.createdAt,
  );
  BiasAssessmentRow copyWithCompanion(BiasAssessmentsCompanion data) {
    return BiasAssessmentRow(
      id: data.id.present ? data.id.value : this.id,
      checkId: data.checkId.present ? data.checkId.value : this.checkId,
      meaningChangeScore: data.meaningChangeScore.present
          ? data.meaningChangeScore.value
          : this.meaningChangeScore,
      ignoredConditionsScore: data.ignoredConditionsScore.present
          ? data.ignoredConditionsScore.value
          : this.ignoredConditionsScore,
      deadlineExpansionScore: data.deadlineExpansionScore.present
          ? data.deadlineExpansionScore.value
          : this.deadlineExpansionScore,
      interpretationScore: data.interpretationScore.present
          ? data.interpretationScore.value
          : this.interpretationScore,
      insufficientEvidenceScore: data.insufficientEvidenceScore.present
          ? data.insufficientEvidenceScore.value
          : this.insufficientEvidenceScore,
      calculatedScore: data.calculatedScore.present
          ? data.calculatedScore.value
          : this.calculatedScore,
      methodologyVersion: data.methodologyVersion.present
          ? data.methodologyVersion.value
          : this.methodologyVersion,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BiasAssessmentRow(')
          ..write('id: $id, ')
          ..write('checkId: $checkId, ')
          ..write('meaningChangeScore: $meaningChangeScore, ')
          ..write('ignoredConditionsScore: $ignoredConditionsScore, ')
          ..write('deadlineExpansionScore: $deadlineExpansionScore, ')
          ..write('interpretationScore: $interpretationScore, ')
          ..write('insufficientEvidenceScore: $insufficientEvidenceScore, ')
          ..write('calculatedScore: $calculatedScore, ')
          ..write('methodologyVersion: $methodologyVersion, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    checkId,
    meaningChangeScore,
    ignoredConditionsScore,
    deadlineExpansionScore,
    interpretationScore,
    insufficientEvidenceScore,
    calculatedScore,
    methodologyVersion,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BiasAssessmentRow &&
          other.id == this.id &&
          other.checkId == this.checkId &&
          other.meaningChangeScore == this.meaningChangeScore &&
          other.ignoredConditionsScore == this.ignoredConditionsScore &&
          other.deadlineExpansionScore == this.deadlineExpansionScore &&
          other.interpretationScore == this.interpretationScore &&
          other.insufficientEvidenceScore == this.insufficientEvidenceScore &&
          other.calculatedScore == this.calculatedScore &&
          other.methodologyVersion == this.methodologyVersion &&
          other.createdAt == this.createdAt);
}

class BiasAssessmentsCompanion extends UpdateCompanion<BiasAssessmentRow> {
  final Value<int> id;
  final Value<int> checkId;
  final Value<double?> meaningChangeScore;
  final Value<double?> ignoredConditionsScore;
  final Value<double?> deadlineExpansionScore;
  final Value<double?> interpretationScore;
  final Value<double?> insufficientEvidenceScore;
  final Value<double?> calculatedScore;
  final Value<String> methodologyVersion;
  final Value<String> createdAt;
  const BiasAssessmentsCompanion({
    this.id = const Value.absent(),
    this.checkId = const Value.absent(),
    this.meaningChangeScore = const Value.absent(),
    this.ignoredConditionsScore = const Value.absent(),
    this.deadlineExpansionScore = const Value.absent(),
    this.interpretationScore = const Value.absent(),
    this.insufficientEvidenceScore = const Value.absent(),
    this.calculatedScore = const Value.absent(),
    this.methodologyVersion = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BiasAssessmentsCompanion.insert({
    this.id = const Value.absent(),
    required int checkId,
    this.meaningChangeScore = const Value.absent(),
    this.ignoredConditionsScore = const Value.absent(),
    this.deadlineExpansionScore = const Value.absent(),
    this.interpretationScore = const Value.absent(),
    this.insufficientEvidenceScore = const Value.absent(),
    this.calculatedScore = const Value.absent(),
    required String methodologyVersion,
    required String createdAt,
  }) : checkId = Value(checkId),
       methodologyVersion = Value(methodologyVersion),
       createdAt = Value(createdAt);
  static Insertable<BiasAssessmentRow> custom({
    Expression<int>? id,
    Expression<int>? checkId,
    Expression<double>? meaningChangeScore,
    Expression<double>? ignoredConditionsScore,
    Expression<double>? deadlineExpansionScore,
    Expression<double>? interpretationScore,
    Expression<double>? insufficientEvidenceScore,
    Expression<double>? calculatedScore,
    Expression<String>? methodologyVersion,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (checkId != null) 'check_id': checkId,
      if (meaningChangeScore != null)
        'meaning_change_score': meaningChangeScore,
      if (ignoredConditionsScore != null)
        'ignored_conditions_score': ignoredConditionsScore,
      if (deadlineExpansionScore != null)
        'deadline_expansion_score': deadlineExpansionScore,
      if (interpretationScore != null)
        'interpretation_score': interpretationScore,
      if (insufficientEvidenceScore != null)
        'insufficient_evidence_score': insufficientEvidenceScore,
      if (calculatedScore != null) 'calculated_score': calculatedScore,
      if (methodologyVersion != null) 'methodology_version': methodologyVersion,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BiasAssessmentsCompanion copyWith({
    Value<int>? id,
    Value<int>? checkId,
    Value<double?>? meaningChangeScore,
    Value<double?>? ignoredConditionsScore,
    Value<double?>? deadlineExpansionScore,
    Value<double?>? interpretationScore,
    Value<double?>? insufficientEvidenceScore,
    Value<double?>? calculatedScore,
    Value<String>? methodologyVersion,
    Value<String>? createdAt,
  }) {
    return BiasAssessmentsCompanion(
      id: id ?? this.id,
      checkId: checkId ?? this.checkId,
      meaningChangeScore: meaningChangeScore ?? this.meaningChangeScore,
      ignoredConditionsScore:
          ignoredConditionsScore ?? this.ignoredConditionsScore,
      deadlineExpansionScore:
          deadlineExpansionScore ?? this.deadlineExpansionScore,
      interpretationScore: interpretationScore ?? this.interpretationScore,
      insufficientEvidenceScore:
          insufficientEvidenceScore ?? this.insufficientEvidenceScore,
      calculatedScore: calculatedScore ?? this.calculatedScore,
      methodologyVersion: methodologyVersion ?? this.methodologyVersion,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (checkId.present) {
      map['check_id'] = Variable<int>(checkId.value);
    }
    if (meaningChangeScore.present) {
      map['meaning_change_score'] = Variable<double>(meaningChangeScore.value);
    }
    if (ignoredConditionsScore.present) {
      map['ignored_conditions_score'] = Variable<double>(
        ignoredConditionsScore.value,
      );
    }
    if (deadlineExpansionScore.present) {
      map['deadline_expansion_score'] = Variable<double>(
        deadlineExpansionScore.value,
      );
    }
    if (interpretationScore.present) {
      map['interpretation_score'] = Variable<double>(interpretationScore.value);
    }
    if (insufficientEvidenceScore.present) {
      map['insufficient_evidence_score'] = Variable<double>(
        insufficientEvidenceScore.value,
      );
    }
    if (calculatedScore.present) {
      map['calculated_score'] = Variable<double>(calculatedScore.value);
    }
    if (methodologyVersion.present) {
      map['methodology_version'] = Variable<String>(methodologyVersion.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BiasAssessmentsCompanion(')
          ..write('id: $id, ')
          ..write('checkId: $checkId, ')
          ..write('meaningChangeScore: $meaningChangeScore, ')
          ..write('ignoredConditionsScore: $ignoredConditionsScore, ')
          ..write('deadlineExpansionScore: $deadlineExpansionScore, ')
          ..write('interpretationScore: $interpretationScore, ')
          ..write('insufficientEvidenceScore: $insufficientEvidenceScore, ')
          ..write('calculatedScore: $calculatedScore, ')
          ..write('methodologyVersion: $methodologyVersion, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $TheoryCriteriaTable extends TheoryCriteria
    with TableInfo<$TheoryCriteriaTable, TheoryCriterionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TheoryCriteriaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _theoryIdMeta = const VerificationMeta(
    'theoryId',
  );
  @override
  late final GeneratedColumn<int> theoryId = GeneratedColumn<int>(
    'theory_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES theories (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _criterionTextMeta = const VerificationMeta(
    'criterionText',
  );
  @override
  late final GeneratedColumn<String> criterionText = GeneratedColumn<String>(
    'text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, theoryId, position, criterionText];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'theory_criteria';
  @override
  VerificationContext validateIntegrity(
    Insertable<TheoryCriterionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('theory_id')) {
      context.handle(
        _theoryIdMeta,
        theoryId.isAcceptableOrUnknown(data['theory_id']!, _theoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_theoryIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('text')) {
      context.handle(
        _criterionTextMeta,
        criterionText.isAcceptableOrUnknown(data['text']!, _criterionTextMeta),
      );
    } else if (isInserting) {
      context.missing(_criterionTextMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TheoryCriterionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TheoryCriterionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      theoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}theory_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      criterionText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text'],
      )!,
    );
  }

  @override
  $TheoryCriteriaTable createAlias(String alias) {
    return $TheoryCriteriaTable(attachedDatabase, alias);
  }
}

class TheoryCriterionRow extends DataClass
    implements Insertable<TheoryCriterionRow> {
  final int id;
  final int theoryId;
  final int position;
  final String criterionText;
  const TheoryCriterionRow({
    required this.id,
    required this.theoryId,
    required this.position,
    required this.criterionText,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['theory_id'] = Variable<int>(theoryId);
    map['position'] = Variable<int>(position);
    map['text'] = Variable<String>(criterionText);
    return map;
  }

  TheoryCriteriaCompanion toCompanion(bool nullToAbsent) {
    return TheoryCriteriaCompanion(
      id: Value(id),
      theoryId: Value(theoryId),
      position: Value(position),
      criterionText: Value(criterionText),
    );
  }

  factory TheoryCriterionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TheoryCriterionRow(
      id: serializer.fromJson<int>(json['id']),
      theoryId: serializer.fromJson<int>(json['theoryId']),
      position: serializer.fromJson<int>(json['position']),
      criterionText: serializer.fromJson<String>(json['criterionText']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'theoryId': serializer.toJson<int>(theoryId),
      'position': serializer.toJson<int>(position),
      'criterionText': serializer.toJson<String>(criterionText),
    };
  }

  TheoryCriterionRow copyWith({
    int? id,
    int? theoryId,
    int? position,
    String? criterionText,
  }) => TheoryCriterionRow(
    id: id ?? this.id,
    theoryId: theoryId ?? this.theoryId,
    position: position ?? this.position,
    criterionText: criterionText ?? this.criterionText,
  );
  TheoryCriterionRow copyWithCompanion(TheoryCriteriaCompanion data) {
    return TheoryCriterionRow(
      id: data.id.present ? data.id.value : this.id,
      theoryId: data.theoryId.present ? data.theoryId.value : this.theoryId,
      position: data.position.present ? data.position.value : this.position,
      criterionText: data.criterionText.present
          ? data.criterionText.value
          : this.criterionText,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TheoryCriterionRow(')
          ..write('id: $id, ')
          ..write('theoryId: $theoryId, ')
          ..write('position: $position, ')
          ..write('criterionText: $criterionText')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, theoryId, position, criterionText);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TheoryCriterionRow &&
          other.id == this.id &&
          other.theoryId == this.theoryId &&
          other.position == this.position &&
          other.criterionText == this.criterionText);
}

class TheoryCriteriaCompanion extends UpdateCompanion<TheoryCriterionRow> {
  final Value<int> id;
  final Value<int> theoryId;
  final Value<int> position;
  final Value<String> criterionText;
  const TheoryCriteriaCompanion({
    this.id = const Value.absent(),
    this.theoryId = const Value.absent(),
    this.position = const Value.absent(),
    this.criterionText = const Value.absent(),
  });
  TheoryCriteriaCompanion.insert({
    this.id = const Value.absent(),
    required int theoryId,
    required int position,
    required String criterionText,
  }) : theoryId = Value(theoryId),
       position = Value(position),
       criterionText = Value(criterionText);
  static Insertable<TheoryCriterionRow> custom({
    Expression<int>? id,
    Expression<int>? theoryId,
    Expression<int>? position,
    Expression<String>? criterionText,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (theoryId != null) 'theory_id': theoryId,
      if (position != null) 'position': position,
      if (criterionText != null) 'text': criterionText,
    });
  }

  TheoryCriteriaCompanion copyWith({
    Value<int>? id,
    Value<int>? theoryId,
    Value<int>? position,
    Value<String>? criterionText,
  }) {
    return TheoryCriteriaCompanion(
      id: id ?? this.id,
      theoryId: theoryId ?? this.theoryId,
      position: position ?? this.position,
      criterionText: criterionText ?? this.criterionText,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (theoryId.present) {
      map['theory_id'] = Variable<int>(theoryId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (criterionText.present) {
      map['text'] = Variable<String>(criterionText.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TheoryCriteriaCompanion(')
          ..write('id: $id, ')
          ..write('theoryId: $theoryId, ')
          ..write('position: $position, ')
          ..write('criterionText: $criterionText')
          ..write(')'))
        .toString();
  }
}

class $TagsTable extends Tags with TableInfo<$TagsTable, TagRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedNameMeta = const VerificationMeta(
    'normalizedName',
  );
  @override
  late final GeneratedColumn<String> normalizedName = GeneratedColumn<String>(
    'normalized_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, normalizedName, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<TagRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('normalized_name')) {
      context.handle(
        _normalizedNameMeta,
        normalizedName.isAcceptableOrUnknown(
          data['normalized_name']!,
          _normalizedNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedNameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TagRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TagRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      normalizedName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_name'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $TagsTable createAlias(String alias) {
    return $TagsTable(attachedDatabase, alias);
  }
}

class TagRow extends DataClass implements Insertable<TagRow> {
  final int id;
  final String name;
  final String normalizedName;
  final String createdAt;
  const TagRow({
    required this.id,
    required this.name,
    required this.normalizedName,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['normalized_name'] = Variable<String>(normalizedName);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  TagsCompanion toCompanion(bool nullToAbsent) {
    return TagsCompanion(
      id: Value(id),
      name: Value(name),
      normalizedName: Value(normalizedName),
      createdAt: Value(createdAt),
    );
  }

  factory TagRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TagRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      normalizedName: serializer.fromJson<String>(json['normalizedName']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'normalizedName': serializer.toJson<String>(normalizedName),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  TagRow copyWith({
    int? id,
    String? name,
    String? normalizedName,
    String? createdAt,
  }) => TagRow(
    id: id ?? this.id,
    name: name ?? this.name,
    normalizedName: normalizedName ?? this.normalizedName,
    createdAt: createdAt ?? this.createdAt,
  );
  TagRow copyWithCompanion(TagsCompanion data) {
    return TagRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      normalizedName: data.normalizedName.present
          ? data.normalizedName.value
          : this.normalizedName,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TagRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, normalizedName, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TagRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.normalizedName == this.normalizedName &&
          other.createdAt == this.createdAt);
}

class TagsCompanion extends UpdateCompanion<TagRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> normalizedName;
  final Value<String> createdAt;
  const TagsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.normalizedName = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TagsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String normalizedName,
    required String createdAt,
  }) : name = Value(name),
       normalizedName = Value(normalizedName),
       createdAt = Value(createdAt);
  static Insertable<TagRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? normalizedName,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (normalizedName != null) 'normalized_name': normalizedName,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TagsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? normalizedName,
    Value<String>? createdAt,
  }) {
    return TagsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      normalizedName: normalizedName ?? this.normalizedName,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (normalizedName.present) {
      map['normalized_name'] = Variable<String>(normalizedName.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $TheoryTagsTable extends TheoryTags
    with TableInfo<$TheoryTagsTable, TheoryTagRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TheoryTagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _theoryIdMeta = const VerificationMeta(
    'theoryId',
  );
  @override
  late final GeneratedColumn<int> theoryId = GeneratedColumn<int>(
    'theory_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES theories (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<int> tagId = GeneratedColumn<int>(
    'tag_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tags (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [theoryId, tagId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'theory_tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<TheoryTagRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('theory_id')) {
      context.handle(
        _theoryIdMeta,
        theoryId.isAcceptableOrUnknown(data['theory_id']!, _theoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_theoryIdMeta);
    }
    if (data.containsKey('tag_id')) {
      context.handle(
        _tagIdMeta,
        tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tagIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {theoryId, tagId};
  @override
  TheoryTagRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TheoryTagRow(
      theoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}theory_id'],
      )!,
      tagId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tag_id'],
      )!,
    );
  }

  @override
  $TheoryTagsTable createAlias(String alias) {
    return $TheoryTagsTable(attachedDatabase, alias);
  }
}

class TheoryTagRow extends DataClass implements Insertable<TheoryTagRow> {
  final int theoryId;
  final int tagId;
  const TheoryTagRow({required this.theoryId, required this.tagId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['theory_id'] = Variable<int>(theoryId);
    map['tag_id'] = Variable<int>(tagId);
    return map;
  }

  TheoryTagsCompanion toCompanion(bool nullToAbsent) {
    return TheoryTagsCompanion(theoryId: Value(theoryId), tagId: Value(tagId));
  }

  factory TheoryTagRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TheoryTagRow(
      theoryId: serializer.fromJson<int>(json['theoryId']),
      tagId: serializer.fromJson<int>(json['tagId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'theoryId': serializer.toJson<int>(theoryId),
      'tagId': serializer.toJson<int>(tagId),
    };
  }

  TheoryTagRow copyWith({int? theoryId, int? tagId}) => TheoryTagRow(
    theoryId: theoryId ?? this.theoryId,
    tagId: tagId ?? this.tagId,
  );
  TheoryTagRow copyWithCompanion(TheoryTagsCompanion data) {
    return TheoryTagRow(
      theoryId: data.theoryId.present ? data.theoryId.value : this.theoryId,
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TheoryTagRow(')
          ..write('theoryId: $theoryId, ')
          ..write('tagId: $tagId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(theoryId, tagId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TheoryTagRow &&
          other.theoryId == this.theoryId &&
          other.tagId == this.tagId);
}

class TheoryTagsCompanion extends UpdateCompanion<TheoryTagRow> {
  final Value<int> theoryId;
  final Value<int> tagId;
  final Value<int> rowid;
  const TheoryTagsCompanion({
    this.theoryId = const Value.absent(),
    this.tagId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TheoryTagsCompanion.insert({
    required int theoryId,
    required int tagId,
    this.rowid = const Value.absent(),
  }) : theoryId = Value(theoryId),
       tagId = Value(tagId);
  static Insertable<TheoryTagRow> custom({
    Expression<int>? theoryId,
    Expression<int>? tagId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (theoryId != null) 'theory_id': theoryId,
      if (tagId != null) 'tag_id': tagId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TheoryTagsCompanion copyWith({
    Value<int>? theoryId,
    Value<int>? tagId,
    Value<int>? rowid,
  }) {
    return TheoryTagsCompanion(
      theoryId: theoryId ?? this.theoryId,
      tagId: tagId ?? this.tagId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (theoryId.present) {
      map['theory_id'] = Variable<int>(theoryId.value);
    }
    if (tagId.present) {
      map['tag_id'] = Variable<int>(tagId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TheoryTagsCompanion(')
          ..write('theoryId: $theoryId, ')
          ..write('tagId: $tagId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSettingRow extends DataClass implements Insertable<AppSettingRow> {
  final String key;
  final String value;
  final String updatedAt;
  const AppSettingRow({
    required this.key,
    required this.value,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      key: Value(key),
      value: Value(value),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppSettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AppSettingRow copyWith({String? key, String? value, String? updatedAt}) =>
      AppSettingRow(
        key: key ?? this.key,
        value: value ?? this.value,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AppSettingRow copyWithCompanion(AppSettingsCompanion data) {
    return AppSettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingRow(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingRow &&
          other.key == this.key &&
          other.value == this.value &&
          other.updatedAt == this.updatedAt);
}

class AppSettingsCompanion extends UpdateCompanion<AppSettingRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value),
       updatedAt = Value(updatedAt);
  static Insertable<AppSettingRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TheoriesTable theories = $TheoriesTable(this);
  late final $TheoryRevisionsTable theoryRevisions = $TheoryRevisionsTable(
    this,
  );
  late final $TheoryChecksTable theoryChecks = $TheoryChecksTable(this);
  late final $CheckEvidenceTable checkEvidence = $CheckEvidenceTable(this);
  late final $BiasAssessmentsTable biasAssessments = $BiasAssessmentsTable(
    this,
  );
  late final $TheoryCriteriaTable theoryCriteria = $TheoryCriteriaTable(this);
  late final $TagsTable tags = $TagsTable(this);
  late final $TheoryTagsTable theoryTags = $TheoryTagsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final Index idxTheoriesCreatedAt = Index(
    'idx_theories_created_at',
    'CREATE INDEX idx_theories_created_at ON theories (created_at)',
  );
  late final Index idxTheoriesIdeaDate = Index(
    'idx_theories_idea_date',
    'CREATE INDEX idx_theories_idea_date ON theories (idea_date)',
  );
  late final Index idxTheoriesDeadlineDate = Index(
    'idx_theories_deadline_date',
    'CREATE INDEX idx_theories_deadline_date ON theories (deadline_date)',
  );
  late final Index idxTheoriesProbability = Index(
    'idx_theories_probability',
    'CREATE INDEX idx_theories_probability ON theories (probability)',
  );
  late final Index idxTheoriesType = Index(
    'idx_theories_type',
    'CREATE INDEX idx_theories_type ON theories (theory_type)',
  );
  late final Index idxRevisionsTheoryNumber = Index(
    'idx_revisions_theory_number',
    'CREATE UNIQUE INDEX idx_revisions_theory_number ON theory_revisions (theory_id, revision_number)',
  );
  late final Index idxChecksTheoryChecked = Index(
    'idx_checks_theory_checked',
    'CREATE INDEX idx_checks_theory_checked ON theory_checks (theory_id, checked_at DESC, id DESC)',
  );
  late final Index idxEvidenceCheck = Index(
    'idx_evidence_check',
    'CREATE INDEX idx_evidence_check ON check_evidence (check_id)',
  );
  late final Index idxCriteriaTheoryPosition = Index(
    'idx_criteria_theory_position',
    'CREATE UNIQUE INDEX idx_criteria_theory_position ON theory_criteria (theory_id, position)',
  );
  late final Index idxTagsNormalized = Index(
    'idx_tags_normalized',
    'CREATE UNIQUE INDEX idx_tags_normalized ON tags (normalized_name)',
  );
  late final Index idxTheoryTagsTag = Index(
    'idx_theory_tags_tag',
    'CREATE INDEX idx_theory_tags_tag ON theory_tags (tag_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    theories,
    theoryRevisions,
    theoryChecks,
    checkEvidence,
    biasAssessments,
    theoryCriteria,
    tags,
    theoryTags,
    appSettings,
    idxTheoriesCreatedAt,
    idxTheoriesIdeaDate,
    idxTheoriesDeadlineDate,
    idxTheoriesProbability,
    idxTheoriesType,
    idxRevisionsTheoryNumber,
    idxChecksTheoryChecked,
    idxEvidenceCheck,
    idxCriteriaTheoryPosition,
    idxTagsNormalized,
    idxTheoryTagsTag,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'theories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('theory_revisions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'theories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('theory_checks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'theory_checks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('check_evidence', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'theory_checks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('bias_assessments', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'theories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('theory_criteria', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'theories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('theory_tags', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tags',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('theory_tags', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$TheoriesTableCreateCompanionBuilder = TheoriesCompanion Function({
  Value<int> id,
  required String title,
  Value<String> description,
  required TheoryType theoryType,
  required String ideaDate,
  required String createdAt,
  required String updatedAt,
  required int probability,
  required int expectedYear,
  Value<int?> expectedMonth,
  required DeadlinePrecision deadlinePrecision,
  required String deadlineDate,
  Value<String> confirmationCriteria,
  Value<double?> predictedValue,
  Value<String?> measurementUnit,
  Value<NumericComparison?> comparisonType,
  Value<int?> relativeAccuracyThreshold,
  Value<double?> absoluteTolerance,
  Value<double?> rangeMin,
  Value<double?> rangeMax,
});
typedef $$TheoriesTableUpdateCompanionBuilder = TheoriesCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String> description,
  Value<TheoryType> theoryType,
  Value<String> ideaDate,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> probability,
  Value<int> expectedYear,
  Value<int?> expectedMonth,
  Value<DeadlinePrecision> deadlinePrecision,
  Value<String> deadlineDate,
  Value<String> confirmationCriteria,
  Value<double?> predictedValue,
  Value<String?> measurementUnit,
  Value<NumericComparison?> comparisonType,
  Value<int?> relativeAccuracyThreshold,
  Value<double?> absoluteTolerance,
  Value<double?> rangeMin,
  Value<double?> rangeMax,
});

final class $$TheoriesTableReferences
    extends BaseReferences<_$AppDatabase, $TheoriesTable, TheoryRow> {
  $$TheoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TheoryRevisionsTable, List<TheoryRevisionRow>>
  _theoryRevisionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.theoryRevisions,
    aliasName: 'theories__id__theory_revisions__theory_id',
  );

  $$TheoryRevisionsTableProcessedTableManager get theoryRevisionsRefs {
    final manager = $$TheoryRevisionsTableTableManager(
      $_db,
      $_db.theoryRevisions,
    ).filter((f) => f.theoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _theoryRevisionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TheoryChecksTable, List<TheoryCheckRow>>
  _theoryChecksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.theoryChecks,
    aliasName: 'theories__id__theory_checks__theory_id',
  );

  $$TheoryChecksTableProcessedTableManager get theoryChecksRefs {
    final manager = $$TheoryChecksTableTableManager(
      $_db,
      $_db.theoryChecks,
    ).filter((f) => f.theoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_theoryChecksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TheoryCriteriaTable, List<TheoryCriterionRow>>
  _theoryCriteriaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.theoryCriteria,
    aliasName: 'theories__id__theory_criteria__theory_id',
  );

  $$TheoryCriteriaTableProcessedTableManager get theoryCriteriaRefs {
    final manager = $$TheoryCriteriaTableTableManager(
      $_db,
      $_db.theoryCriteria,
    ).filter((f) => f.theoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_theoryCriteriaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TheoryTagsTable, List<TheoryTagRow>>
  _theoryTagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.theoryTags,
    aliasName: 'theories__id__theory_tags__theory_id',
  );

  $$TheoryTagsTableProcessedTableManager get theoryTagsRefs {
    final manager = $$TheoryTagsTableTableManager(
      $_db,
      $_db.theoryTags,
    ).filter((f) => f.theoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_theoryTagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TheoriesTableFilterComposer
    extends Composer<_$AppDatabase, $TheoriesTable> {
  $$TheoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TheoryType, TheoryType, String>
  get theoryType => $composableBuilder(
    column: $table.theoryType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get ideaDate => $composableBuilder(
    column: $table.ideaDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get probability => $composableBuilder(
    column: $table.probability,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedYear => $composableBuilder(
    column: $table.expectedYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedMonth => $composableBuilder(
    column: $table.expectedMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DeadlinePrecision, DeadlinePrecision, String>
  get deadlinePrecision => $composableBuilder(
    column: $table.deadlinePrecision,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get deadlineDate => $composableBuilder(
    column: $table.deadlineDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confirmationCriteria => $composableBuilder(
    column: $table.confirmationCriteria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get predictedValue => $composableBuilder(
    column: $table.predictedValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get measurementUnit => $composableBuilder(
    column: $table.measurementUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<NumericComparison?, NumericComparison, String>
  get comparisonType => $composableBuilder(
    column: $table.comparisonType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get relativeAccuracyThreshold => $composableBuilder(
    column: $table.relativeAccuracyThreshold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get absoluteTolerance => $composableBuilder(
    column: $table.absoluteTolerance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rangeMin => $composableBuilder(
    column: $table.rangeMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rangeMax => $composableBuilder(
    column: $table.rangeMax,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> theoryRevisionsRefs(
    Expression<bool> Function($$TheoryRevisionsTableFilterComposer f) f,
  ) {
    final $$TheoryRevisionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.theoryRevisions,
      getReferencedColumn: (t) => t.theoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryRevisionsTableFilterComposer(
            $db: $db,
            $table: $db.theoryRevisions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> theoryChecksRefs(
    Expression<bool> Function($$TheoryChecksTableFilterComposer f) f,
  ) {
    final $$TheoryChecksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.theoryChecks,
      getReferencedColumn: (t) => t.theoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryChecksTableFilterComposer(
            $db: $db,
            $table: $db.theoryChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> theoryCriteriaRefs(
    Expression<bool> Function($$TheoryCriteriaTableFilterComposer f) f,
  ) {
    final $$TheoryCriteriaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.theoryCriteria,
      getReferencedColumn: (t) => t.theoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryCriteriaTableFilterComposer(
            $db: $db,
            $table: $db.theoryCriteria,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> theoryTagsRefs(
    Expression<bool> Function($$TheoryTagsTableFilterComposer f) f,
  ) {
    final $$TheoryTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.theoryTags,
      getReferencedColumn: (t) => t.theoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryTagsTableFilterComposer(
            $db: $db,
            $table: $db.theoryTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TheoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $TheoriesTable> {
  $$TheoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get theoryType => $composableBuilder(
    column: $table.theoryType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ideaDate => $composableBuilder(
    column: $table.ideaDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get probability => $composableBuilder(
    column: $table.probability,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedYear => $composableBuilder(
    column: $table.expectedYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedMonth => $composableBuilder(
    column: $table.expectedMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deadlinePrecision => $composableBuilder(
    column: $table.deadlinePrecision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deadlineDate => $composableBuilder(
    column: $table.deadlineDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confirmationCriteria => $composableBuilder(
    column: $table.confirmationCriteria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get predictedValue => $composableBuilder(
    column: $table.predictedValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get measurementUnit => $composableBuilder(
    column: $table.measurementUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get comparisonType => $composableBuilder(
    column: $table.comparisonType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get relativeAccuracyThreshold => $composableBuilder(
    column: $table.relativeAccuracyThreshold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get absoluteTolerance => $composableBuilder(
    column: $table.absoluteTolerance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rangeMin => $composableBuilder(
    column: $table.rangeMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rangeMax => $composableBuilder(
    column: $table.rangeMax,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TheoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TheoriesTable> {
  $$TheoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<TheoryType, String> get theoryType =>
      $composableBuilder(
        column: $table.theoryType,
        builder: (column) => column,
      );

  GeneratedColumn<String> get ideaDate =>
      $composableBuilder(column: $table.ideaDate, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get probability => $composableBuilder(
    column: $table.probability,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expectedYear => $composableBuilder(
    column: $table.expectedYear,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expectedMonth => $composableBuilder(
    column: $table.expectedMonth,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DeadlinePrecision, String>
  get deadlinePrecision => $composableBuilder(
    column: $table.deadlinePrecision,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deadlineDate => $composableBuilder(
    column: $table.deadlineDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get confirmationCriteria => $composableBuilder(
    column: $table.confirmationCriteria,
    builder: (column) => column,
  );

  GeneratedColumn<double> get predictedValue => $composableBuilder(
    column: $table.predictedValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get measurementUnit => $composableBuilder(
    column: $table.measurementUnit,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<NumericComparison?, String>
  get comparisonType => $composableBuilder(
    column: $table.comparisonType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get relativeAccuracyThreshold => $composableBuilder(
    column: $table.relativeAccuracyThreshold,
    builder: (column) => column,
  );

  GeneratedColumn<double> get absoluteTolerance => $composableBuilder(
    column: $table.absoluteTolerance,
    builder: (column) => column,
  );

  GeneratedColumn<double> get rangeMin =>
      $composableBuilder(column: $table.rangeMin, builder: (column) => column);

  GeneratedColumn<double> get rangeMax =>
      $composableBuilder(column: $table.rangeMax, builder: (column) => column);

  Expression<T> theoryRevisionsRefs<T extends Object>(
    Expression<T> Function($$TheoryRevisionsTableAnnotationComposer a) f,
  ) {
    final $$TheoryRevisionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.theoryRevisions,
      getReferencedColumn: (t) => t.theoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryRevisionsTableAnnotationComposer(
            $db: $db,
            $table: $db.theoryRevisions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> theoryChecksRefs<T extends Object>(
    Expression<T> Function($$TheoryChecksTableAnnotationComposer a) f,
  ) {
    final $$TheoryChecksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.theoryChecks,
      getReferencedColumn: (t) => t.theoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryChecksTableAnnotationComposer(
            $db: $db,
            $table: $db.theoryChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> theoryCriteriaRefs<T extends Object>(
    Expression<T> Function($$TheoryCriteriaTableAnnotationComposer a) f,
  ) {
    final $$TheoryCriteriaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.theoryCriteria,
      getReferencedColumn: (t) => t.theoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryCriteriaTableAnnotationComposer(
            $db: $db,
            $table: $db.theoryCriteria,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> theoryTagsRefs<T extends Object>(
    Expression<T> Function($$TheoryTagsTableAnnotationComposer a) f,
  ) {
    final $$TheoryTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.theoryTags,
      getReferencedColumn: (t) => t.theoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.theoryTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TheoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TheoriesTable,
          TheoryRow,
          $$TheoriesTableFilterComposer,
          $$TheoriesTableOrderingComposer,
          $$TheoriesTableAnnotationComposer,
          $$TheoriesTableCreateCompanionBuilder,
          $$TheoriesTableUpdateCompanionBuilder,
          (TheoryRow, $$TheoriesTableReferences),
          TheoryRow,
          PrefetchHooks Function({
            bool theoryRevisionsRefs,
            bool theoryChecksRefs,
            bool theoryCriteriaRefs,
            bool theoryTagsRefs,
          })
        > {
  $$TheoriesTableTableManager(_$AppDatabase db, $TheoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TheoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TheoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TheoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<TheoryType> theoryType = const Value.absent(),
                Value<String> ideaDate = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> probability = const Value.absent(),
                Value<int> expectedYear = const Value.absent(),
                Value<int?> expectedMonth = const Value.absent(),
                Value<DeadlinePrecision> deadlinePrecision =
                    const Value.absent(),
                Value<String> deadlineDate = const Value.absent(),
                Value<String> confirmationCriteria = const Value.absent(),
                Value<double?> predictedValue = const Value.absent(),
                Value<String?> measurementUnit = const Value.absent(),
                Value<NumericComparison?> comparisonType = const Value.absent(),
                Value<int?> relativeAccuracyThreshold = const Value.absent(),
                Value<double?> absoluteTolerance = const Value.absent(),
                Value<double?> rangeMin = const Value.absent(),
                Value<double?> rangeMax = const Value.absent(),
              }) => TheoriesCompanion(
                id: id,
                title: title,
                description: description,
                theoryType: theoryType,
                ideaDate: ideaDate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                probability: probability,
                expectedYear: expectedYear,
                expectedMonth: expectedMonth,
                deadlinePrecision: deadlinePrecision,
                deadlineDate: deadlineDate,
                confirmationCriteria: confirmationCriteria,
                predictedValue: predictedValue,
                measurementUnit: measurementUnit,
                comparisonType: comparisonType,
                relativeAccuracyThreshold: relativeAccuracyThreshold,
                absoluteTolerance: absoluteTolerance,
                rangeMin: rangeMin,
                rangeMax: rangeMax,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                Value<String> description = const Value.absent(),
                required TheoryType theoryType,
                required String ideaDate,
                required String createdAt,
                required String updatedAt,
                required int probability,
                required int expectedYear,
                Value<int?> expectedMonth = const Value.absent(),
                required DeadlinePrecision deadlinePrecision,
                required String deadlineDate,
                Value<String> confirmationCriteria = const Value.absent(),
                Value<double?> predictedValue = const Value.absent(),
                Value<String?> measurementUnit = const Value.absent(),
                Value<NumericComparison?> comparisonType = const Value.absent(),
                Value<int?> relativeAccuracyThreshold = const Value.absent(),
                Value<double?> absoluteTolerance = const Value.absent(),
                Value<double?> rangeMin = const Value.absent(),
                Value<double?> rangeMax = const Value.absent(),
              }) => TheoriesCompanion.insert(
                id: id,
                title: title,
                description: description,
                theoryType: theoryType,
                ideaDate: ideaDate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                probability: probability,
                expectedYear: expectedYear,
                expectedMonth: expectedMonth,
                deadlinePrecision: deadlinePrecision,
                deadlineDate: deadlineDate,
                confirmationCriteria: confirmationCriteria,
                predictedValue: predictedValue,
                measurementUnit: measurementUnit,
                comparisonType: comparisonType,
                relativeAccuracyThreshold: relativeAccuracyThreshold,
                absoluteTolerance: absoluteTolerance,
                rangeMin: rangeMin,
                rangeMax: rangeMax,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TheoriesTable, TheoryRow>(table),
                  $$TheoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                theoryRevisionsRefs = false,
                theoryChecksRefs = false,
                theoryCriteriaRefs = false,
                theoryTagsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (theoryRevisionsRefs) db.theoryRevisions,
                    if (theoryChecksRefs) db.theoryChecks,
                    if (theoryCriteriaRefs) db.theoryCriteria,
                    if (theoryTagsRefs) db.theoryTags,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (theoryRevisionsRefs)
                        await $_getPrefetchedDataByColumns<
                          TheoryRow,
                          $TheoriesTable,
                          TheoryRevisionRow,
                          $TheoryRevisionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TheoriesTableReferences
                              ._theoryRevisionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TheoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).theoryRevisionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'theory_id',
                          typedResults: items,
                        ),
                      if (theoryChecksRefs)
                        await $_getPrefetchedDataByColumns<
                          TheoryRow,
                          $TheoriesTable,
                          TheoryCheckRow,
                          $TheoryChecksTable
                        >(
                          currentTable: table,
                          referencedTable: $$TheoriesTableReferences
                              ._theoryChecksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TheoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).theoryChecksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'theory_id',
                          typedResults: items,
                        ),
                      if (theoryCriteriaRefs)
                        await $_getPrefetchedDataByColumns<
                          TheoryRow,
                          $TheoriesTable,
                          TheoryCriterionRow,
                          $TheoryCriteriaTable
                        >(
                          currentTable: table,
                          referencedTable: $$TheoriesTableReferences
                              ._theoryCriteriaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TheoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).theoryCriteriaRefs,
                          currentColumn: 'id',
                          referencedColumn: 'theory_id',
                          typedResults: items,
                        ),
                      if (theoryTagsRefs)
                        await $_getPrefetchedDataByColumns<
                          TheoryRow,
                          $TheoriesTable,
                          TheoryTagRow,
                          $TheoryTagsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TheoriesTableReferences
                              ._theoryTagsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TheoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).theoryTagsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'theory_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TheoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TheoriesTable,
      TheoryRow,
      $$TheoriesTableFilterComposer,
      $$TheoriesTableOrderingComposer,
      $$TheoriesTableAnnotationComposer,
      $$TheoriesTableCreateCompanionBuilder,
      $$TheoriesTableUpdateCompanionBuilder,
      (TheoryRow, $$TheoriesTableReferences),
      TheoryRow,
      PrefetchHooks Function({
        bool theoryRevisionsRefs,
        bool theoryChecksRefs,
        bool theoryCriteriaRefs,
        bool theoryTagsRefs,
      })
    >;
typedef $$TheoryRevisionsTableCreateCompanionBuilder =
    TheoryRevisionsCompanion Function({
      Value<int> id,
      required int theoryId,
      required int revisionNumber,
      required String createdAt,
      required String snapshot,
      Value<String> changeDescription,
    });
typedef $$TheoryRevisionsTableUpdateCompanionBuilder =
    TheoryRevisionsCompanion Function({
      Value<int> id,
      Value<int> theoryId,
      Value<int> revisionNumber,
      Value<String> createdAt,
      Value<String> snapshot,
      Value<String> changeDescription,
    });

final class $$TheoryRevisionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TheoryRevisionsTable,
          TheoryRevisionRow
        > {
  $$TheoryRevisionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TheoriesTable _theoryIdTable(_$AppDatabase db) =>
      db.theories.createAlias('theory_revisions__theory_id__theories__id');

  $$TheoriesTableProcessedTableManager get theoryId {
    final $_column = $_itemColumn<int>('theory_id')!;

    final manager = $$TheoriesTableTableManager(
      $_db,
      $_db.theories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_theoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TheoryRevisionsTableFilterComposer
    extends Composer<_$AppDatabase, $TheoryRevisionsTable> {
  $$TheoryRevisionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get revisionNumber => $composableBuilder(
    column: $table.revisionNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get snapshot => $composableBuilder(
    column: $table.snapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get changeDescription => $composableBuilder(
    column: $table.changeDescription,
    builder: (column) => ColumnFilters(column),
  );

  $$TheoriesTableFilterComposer get theoryId {
    final $$TheoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.theoryId,
      referencedTable: $db.theories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoriesTableFilterComposer(
            $db: $db,
            $table: $db.theories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TheoryRevisionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TheoryRevisionsTable> {
  $$TheoryRevisionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get revisionNumber => $composableBuilder(
    column: $table.revisionNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshot => $composableBuilder(
    column: $table.snapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get changeDescription => $composableBuilder(
    column: $table.changeDescription,
    builder: (column) => ColumnOrderings(column),
  );

  $$TheoriesTableOrderingComposer get theoryId {
    final $$TheoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.theoryId,
      referencedTable: $db.theories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoriesTableOrderingComposer(
            $db: $db,
            $table: $db.theories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TheoryRevisionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TheoryRevisionsTable> {
  $$TheoryRevisionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get revisionNumber => $composableBuilder(
    column: $table.revisionNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get snapshot =>
      $composableBuilder(column: $table.snapshot, builder: (column) => column);

  GeneratedColumn<String> get changeDescription => $composableBuilder(
    column: $table.changeDescription,
    builder: (column) => column,
  );

  $$TheoriesTableAnnotationComposer get theoryId {
    final $$TheoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.theoryId,
      referencedTable: $db.theories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.theories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TheoryRevisionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TheoryRevisionsTable,
          TheoryRevisionRow,
          $$TheoryRevisionsTableFilterComposer,
          $$TheoryRevisionsTableOrderingComposer,
          $$TheoryRevisionsTableAnnotationComposer,
          $$TheoryRevisionsTableCreateCompanionBuilder,
          $$TheoryRevisionsTableUpdateCompanionBuilder,
          (TheoryRevisionRow, $$TheoryRevisionsTableReferences),
          TheoryRevisionRow,
          PrefetchHooks Function({bool theoryId})
        > {
  $$TheoryRevisionsTableTableManager(
    _$AppDatabase db,
    $TheoryRevisionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TheoryRevisionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TheoryRevisionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TheoryRevisionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> theoryId = const Value.absent(),
                Value<int> revisionNumber = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> snapshot = const Value.absent(),
                Value<String> changeDescription = const Value.absent(),
              }) => TheoryRevisionsCompanion(
                id: id,
                theoryId: theoryId,
                revisionNumber: revisionNumber,
                createdAt: createdAt,
                snapshot: snapshot,
                changeDescription: changeDescription,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int theoryId,
                required int revisionNumber,
                required String createdAt,
                required String snapshot,
                Value<String> changeDescription = const Value.absent(),
              }) => TheoryRevisionsCompanion.insert(
                id: id,
                theoryId: theoryId,
                revisionNumber: revisionNumber,
                createdAt: createdAt,
                snapshot: snapshot,
                changeDescription: changeDescription,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TheoryRevisionsTable, TheoryRevisionRow>(table),
                  $$TheoryRevisionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({theoryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (theoryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.theoryId,
                        referencedTable: $$TheoryRevisionsTableReferences
                            ._theoryIdTable(db),
                        referencedColumn: $$TheoryRevisionsTableReferences
                            ._theoryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TheoryRevisionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TheoryRevisionsTable,
      TheoryRevisionRow,
      $$TheoryRevisionsTableFilterComposer,
      $$TheoryRevisionsTableOrderingComposer,
      $$TheoryRevisionsTableAnnotationComposer,
      $$TheoryRevisionsTableCreateCompanionBuilder,
      $$TheoryRevisionsTableUpdateCompanionBuilder,
      (TheoryRevisionRow, $$TheoryRevisionsTableReferences),
      TheoryRevisionRow,
      PrefetchHooks Function({bool theoryId})
    >;
typedef $$TheoryChecksTableCreateCompanionBuilder =
    TheoryChecksCompanion Function({
      Value<int> id,
      required int theoryId,
      required String checkedAt,
      Value<String?> actualEventDate,
      Value<String> actualDescription,
      Value<double?> actualValue,
      Value<double?> deviationValue,
      Value<double?> accuracy,
      required CheckStatus status,
      required DeadlineCompliance deadlineCompliance,
      Value<String> userComment,
      required int evaluatedRevisionId,
    });
typedef $$TheoryChecksTableUpdateCompanionBuilder =
    TheoryChecksCompanion Function({
      Value<int> id,
      Value<int> theoryId,
      Value<String> checkedAt,
      Value<String?> actualEventDate,
      Value<String> actualDescription,
      Value<double?> actualValue,
      Value<double?> deviationValue,
      Value<double?> accuracy,
      Value<CheckStatus> status,
      Value<DeadlineCompliance> deadlineCompliance,
      Value<String> userComment,
      Value<int> evaluatedRevisionId,
    });

final class $$TheoryChecksTableReferences
    extends BaseReferences<_$AppDatabase, $TheoryChecksTable, TheoryCheckRow> {
  $$TheoryChecksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TheoriesTable _theoryIdTable(_$AppDatabase db) =>
      db.theories.createAlias('theory_checks__theory_id__theories__id');

  $$TheoriesTableProcessedTableManager get theoryId {
    final $_column = $_itemColumn<int>('theory_id')!;

    final manager = $$TheoriesTableTableManager(
      $_db,
      $_db.theories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_theoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CheckEvidenceTable, List<CheckEvidenceRow>>
  _checkEvidenceRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.checkEvidence,
    aliasName: 'theory_checks__id__check_evidence__check_id',
  );

  $$CheckEvidenceTableProcessedTableManager get checkEvidenceRefs {
    final manager = $$CheckEvidenceTableTableManager(
      $_db,
      $_db.checkEvidence,
    ).filter((f) => f.checkId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_checkEvidenceRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BiasAssessmentsTable, List<BiasAssessmentRow>>
  _biasAssessmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.biasAssessments,
    aliasName: 'theory_checks__id__bias_assessments__check_id',
  );

  $$BiasAssessmentsTableProcessedTableManager get biasAssessmentsRefs {
    final manager = $$BiasAssessmentsTableTableManager(
      $_db,
      $_db.biasAssessments,
    ).filter((f) => f.checkId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _biasAssessmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TheoryChecksTableFilterComposer
    extends Composer<_$AppDatabase, $TheoryChecksTable> {
  $$TheoryChecksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checkedAt => $composableBuilder(
    column: $table.checkedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualEventDate => $composableBuilder(
    column: $table.actualEventDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualDescription => $composableBuilder(
    column: $table.actualDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get actualValue => $composableBuilder(
    column: $table.actualValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get deviationValue => $composableBuilder(
    column: $table.deviationValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CheckStatus, CheckStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DeadlineCompliance, DeadlineCompliance, String>
  get deadlineCompliance => $composableBuilder(
    column: $table.deadlineCompliance,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get userComment => $composableBuilder(
    column: $table.userComment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get evaluatedRevisionId => $composableBuilder(
    column: $table.evaluatedRevisionId,
    builder: (column) => ColumnFilters(column),
  );

  $$TheoriesTableFilterComposer get theoryId {
    final $$TheoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.theoryId,
      referencedTable: $db.theories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoriesTableFilterComposer(
            $db: $db,
            $table: $db.theories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> checkEvidenceRefs(
    Expression<bool> Function($$CheckEvidenceTableFilterComposer f) f,
  ) {
    final $$CheckEvidenceTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.checkEvidence,
      getReferencedColumn: (t) => t.checkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CheckEvidenceTableFilterComposer(
            $db: $db,
            $table: $db.checkEvidence,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> biasAssessmentsRefs(
    Expression<bool> Function($$BiasAssessmentsTableFilterComposer f) f,
  ) {
    final $$BiasAssessmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.biasAssessments,
      getReferencedColumn: (t) => t.checkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BiasAssessmentsTableFilterComposer(
            $db: $db,
            $table: $db.biasAssessments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TheoryChecksTableOrderingComposer
    extends Composer<_$AppDatabase, $TheoryChecksTable> {
  $$TheoryChecksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checkedAt => $composableBuilder(
    column: $table.checkedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualEventDate => $composableBuilder(
    column: $table.actualEventDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualDescription => $composableBuilder(
    column: $table.actualDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get actualValue => $composableBuilder(
    column: $table.actualValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get deviationValue => $composableBuilder(
    column: $table.deviationValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deadlineCompliance => $composableBuilder(
    column: $table.deadlineCompliance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userComment => $composableBuilder(
    column: $table.userComment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get evaluatedRevisionId => $composableBuilder(
    column: $table.evaluatedRevisionId,
    builder: (column) => ColumnOrderings(column),
  );

  $$TheoriesTableOrderingComposer get theoryId {
    final $$TheoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.theoryId,
      referencedTable: $db.theories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoriesTableOrderingComposer(
            $db: $db,
            $table: $db.theories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TheoryChecksTableAnnotationComposer
    extends Composer<_$AppDatabase, $TheoryChecksTable> {
  $$TheoryChecksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get checkedAt =>
      $composableBuilder(column: $table.checkedAt, builder: (column) => column);

  GeneratedColumn<String> get actualEventDate => $composableBuilder(
    column: $table.actualEventDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actualDescription => $composableBuilder(
    column: $table.actualDescription,
    builder: (column) => column,
  );

  GeneratedColumn<double> get actualValue => $composableBuilder(
    column: $table.actualValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get deviationValue => $composableBuilder(
    column: $table.deviationValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get accuracy =>
      $composableBuilder(column: $table.accuracy, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CheckStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DeadlineCompliance, String>
  get deadlineCompliance => $composableBuilder(
    column: $table.deadlineCompliance,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userComment => $composableBuilder(
    column: $table.userComment,
    builder: (column) => column,
  );

  GeneratedColumn<int> get evaluatedRevisionId => $composableBuilder(
    column: $table.evaluatedRevisionId,
    builder: (column) => column,
  );

  $$TheoriesTableAnnotationComposer get theoryId {
    final $$TheoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.theoryId,
      referencedTable: $db.theories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.theories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> checkEvidenceRefs<T extends Object>(
    Expression<T> Function($$CheckEvidenceTableAnnotationComposer a) f,
  ) {
    final $$CheckEvidenceTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.checkEvidence,
      getReferencedColumn: (t) => t.checkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CheckEvidenceTableAnnotationComposer(
            $db: $db,
            $table: $db.checkEvidence,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> biasAssessmentsRefs<T extends Object>(
    Expression<T> Function($$BiasAssessmentsTableAnnotationComposer a) f,
  ) {
    final $$BiasAssessmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.biasAssessments,
      getReferencedColumn: (t) => t.checkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BiasAssessmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.biasAssessments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TheoryChecksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TheoryChecksTable,
          TheoryCheckRow,
          $$TheoryChecksTableFilterComposer,
          $$TheoryChecksTableOrderingComposer,
          $$TheoryChecksTableAnnotationComposer,
          $$TheoryChecksTableCreateCompanionBuilder,
          $$TheoryChecksTableUpdateCompanionBuilder,
          (TheoryCheckRow, $$TheoryChecksTableReferences),
          TheoryCheckRow,
          PrefetchHooks Function({
            bool theoryId,
            bool checkEvidenceRefs,
            bool biasAssessmentsRefs,
          })
        > {
  $$TheoryChecksTableTableManager(_$AppDatabase db, $TheoryChecksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TheoryChecksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TheoryChecksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TheoryChecksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> theoryId = const Value.absent(),
                Value<String> checkedAt = const Value.absent(),
                Value<String?> actualEventDate = const Value.absent(),
                Value<String> actualDescription = const Value.absent(),
                Value<double?> actualValue = const Value.absent(),
                Value<double?> deviationValue = const Value.absent(),
                Value<double?> accuracy = const Value.absent(),
                Value<CheckStatus> status = const Value.absent(),
                Value<DeadlineCompliance> deadlineCompliance =
                    const Value.absent(),
                Value<String> userComment = const Value.absent(),
                Value<int> evaluatedRevisionId = const Value.absent(),
              }) => TheoryChecksCompanion(
                id: id,
                theoryId: theoryId,
                checkedAt: checkedAt,
                actualEventDate: actualEventDate,
                actualDescription: actualDescription,
                actualValue: actualValue,
                deviationValue: deviationValue,
                accuracy: accuracy,
                status: status,
                deadlineCompliance: deadlineCompliance,
                userComment: userComment,
                evaluatedRevisionId: evaluatedRevisionId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int theoryId,
                required String checkedAt,
                Value<String?> actualEventDate = const Value.absent(),
                Value<String> actualDescription = const Value.absent(),
                Value<double?> actualValue = const Value.absent(),
                Value<double?> deviationValue = const Value.absent(),
                Value<double?> accuracy = const Value.absent(),
                required CheckStatus status,
                required DeadlineCompliance deadlineCompliance,
                Value<String> userComment = const Value.absent(),
                required int evaluatedRevisionId,
              }) => TheoryChecksCompanion.insert(
                id: id,
                theoryId: theoryId,
                checkedAt: checkedAt,
                actualEventDate: actualEventDate,
                actualDescription: actualDescription,
                actualValue: actualValue,
                deviationValue: deviationValue,
                accuracy: accuracy,
                status: status,
                deadlineCompliance: deadlineCompliance,
                userComment: userComment,
                evaluatedRevisionId: evaluatedRevisionId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TheoryChecksTable, TheoryCheckRow>(table),
                  $$TheoryChecksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                theoryId = false,
                checkEvidenceRefs = false,
                biasAssessmentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (checkEvidenceRefs) db.checkEvidence,
                    if (biasAssessmentsRefs) db.biasAssessments,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (theoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.theoryId,
                            referencedTable: $$TheoryChecksTableReferences
                                ._theoryIdTable(db),
                            referencedColumn: $$TheoryChecksTableReferences
                                ._theoryIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (checkEvidenceRefs)
                        await $_getPrefetchedDataByColumns<
                          TheoryCheckRow,
                          $TheoryChecksTable,
                          CheckEvidenceRow,
                          $CheckEvidenceTable
                        >(
                          currentTable: table,
                          referencedTable: $$TheoryChecksTableReferences
                              ._checkEvidenceRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TheoryChecksTableReferences(
                                db,
                                table,
                                p0,
                              ).checkEvidenceRefs,
                          currentColumn: 'id',
                          referencedColumn: 'check_id',
                          typedResults: items,
                        ),
                      if (biasAssessmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          TheoryCheckRow,
                          $TheoryChecksTable,
                          BiasAssessmentRow,
                          $BiasAssessmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TheoryChecksTableReferences
                              ._biasAssessmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TheoryChecksTableReferences(
                                db,
                                table,
                                p0,
                              ).biasAssessmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'check_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TheoryChecksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TheoryChecksTable,
      TheoryCheckRow,
      $$TheoryChecksTableFilterComposer,
      $$TheoryChecksTableOrderingComposer,
      $$TheoryChecksTableAnnotationComposer,
      $$TheoryChecksTableCreateCompanionBuilder,
      $$TheoryChecksTableUpdateCompanionBuilder,
      (TheoryCheckRow, $$TheoryChecksTableReferences),
      TheoryCheckRow,
      PrefetchHooks Function({
        bool theoryId,
        bool checkEvidenceRefs,
        bool biasAssessmentsRefs,
      })
    >;
typedef $$CheckEvidenceTableCreateCompanionBuilder =
    CheckEvidenceCompanion Function({
      Value<int> id,
      required int checkId,
      required EvidenceType evidenceType,
      required String content,
      required String createdAt,
    });
typedef $$CheckEvidenceTableUpdateCompanionBuilder =
    CheckEvidenceCompanion Function({
      Value<int> id,
      Value<int> checkId,
      Value<EvidenceType> evidenceType,
      Value<String> content,
      Value<String> createdAt,
    });

final class $$CheckEvidenceTableReferences
    extends
        BaseReferences<_$AppDatabase, $CheckEvidenceTable, CheckEvidenceRow> {
  $$CheckEvidenceTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TheoryChecksTable _checkIdTable(_$AppDatabase db) => db.theoryChecks
      .createAlias('check_evidence__check_id__theory_checks__id');

  $$TheoryChecksTableProcessedTableManager get checkId {
    final $_column = $_itemColumn<int>('check_id')!;

    final manager = $$TheoryChecksTableTableManager(
      $_db,
      $_db.theoryChecks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_checkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CheckEvidenceTableFilterComposer
    extends Composer<_$AppDatabase, $CheckEvidenceTable> {
  $$CheckEvidenceTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EvidenceType, EvidenceType, String>
  get evidenceType => $composableBuilder(
    column: $table.evidenceType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TheoryChecksTableFilterComposer get checkId {
    final $$TheoryChecksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.checkId,
      referencedTable: $db.theoryChecks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryChecksTableFilterComposer(
            $db: $db,
            $table: $db.theoryChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CheckEvidenceTableOrderingComposer
    extends Composer<_$AppDatabase, $CheckEvidenceTable> {
  $$CheckEvidenceTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get evidenceType => $composableBuilder(
    column: $table.evidenceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TheoryChecksTableOrderingComposer get checkId {
    final $$TheoryChecksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.checkId,
      referencedTable: $db.theoryChecks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryChecksTableOrderingComposer(
            $db: $db,
            $table: $db.theoryChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CheckEvidenceTableAnnotationComposer
    extends Composer<_$AppDatabase, $CheckEvidenceTable> {
  $$CheckEvidenceTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EvidenceType, String> get evidenceType =>
      $composableBuilder(
        column: $table.evidenceType,
        builder: (column) => column,
      );

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$TheoryChecksTableAnnotationComposer get checkId {
    final $$TheoryChecksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.checkId,
      referencedTable: $db.theoryChecks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryChecksTableAnnotationComposer(
            $db: $db,
            $table: $db.theoryChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CheckEvidenceTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CheckEvidenceTable,
          CheckEvidenceRow,
          $$CheckEvidenceTableFilterComposer,
          $$CheckEvidenceTableOrderingComposer,
          $$CheckEvidenceTableAnnotationComposer,
          $$CheckEvidenceTableCreateCompanionBuilder,
          $$CheckEvidenceTableUpdateCompanionBuilder,
          (CheckEvidenceRow, $$CheckEvidenceTableReferences),
          CheckEvidenceRow,
          PrefetchHooks Function({bool checkId})
        > {
  $$CheckEvidenceTableTableManager(_$AppDatabase db, $CheckEvidenceTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CheckEvidenceTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CheckEvidenceTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CheckEvidenceTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> checkId = const Value.absent(),
                Value<EvidenceType> evidenceType = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => CheckEvidenceCompanion(
                id: id,
                checkId: checkId,
                evidenceType: evidenceType,
                content: content,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int checkId,
                required EvidenceType evidenceType,
                required String content,
                required String createdAt,
              }) => CheckEvidenceCompanion.insert(
                id: id,
                checkId: checkId,
                evidenceType: evidenceType,
                content: content,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CheckEvidenceTable, CheckEvidenceRow>(table),
                  $$CheckEvidenceTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({checkId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (checkId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.checkId,
                        referencedTable: $$CheckEvidenceTableReferences
                            ._checkIdTable(db),
                        referencedColumn: $$CheckEvidenceTableReferences
                            ._checkIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CheckEvidenceTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CheckEvidenceTable,
      CheckEvidenceRow,
      $$CheckEvidenceTableFilterComposer,
      $$CheckEvidenceTableOrderingComposer,
      $$CheckEvidenceTableAnnotationComposer,
      $$CheckEvidenceTableCreateCompanionBuilder,
      $$CheckEvidenceTableUpdateCompanionBuilder,
      (CheckEvidenceRow, $$CheckEvidenceTableReferences),
      CheckEvidenceRow,
      PrefetchHooks Function({bool checkId})
    >;
typedef $$BiasAssessmentsTableCreateCompanionBuilder =
    BiasAssessmentsCompanion Function({
      Value<int> id,
      required int checkId,
      Value<double?> meaningChangeScore,
      Value<double?> ignoredConditionsScore,
      Value<double?> deadlineExpansionScore,
      Value<double?> interpretationScore,
      Value<double?> insufficientEvidenceScore,
      Value<double?> calculatedScore,
      required String methodologyVersion,
      required String createdAt,
    });
typedef $$BiasAssessmentsTableUpdateCompanionBuilder =
    BiasAssessmentsCompanion Function({
      Value<int> id,
      Value<int> checkId,
      Value<double?> meaningChangeScore,
      Value<double?> ignoredConditionsScore,
      Value<double?> deadlineExpansionScore,
      Value<double?> interpretationScore,
      Value<double?> insufficientEvidenceScore,
      Value<double?> calculatedScore,
      Value<String> methodologyVersion,
      Value<String> createdAt,
    });

final class $$BiasAssessmentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $BiasAssessmentsTable,
          BiasAssessmentRow
        > {
  $$BiasAssessmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TheoryChecksTable _checkIdTable(_$AppDatabase db) => db.theoryChecks
      .createAlias('bias_assessments__check_id__theory_checks__id');

  $$TheoryChecksTableProcessedTableManager get checkId {
    final $_column = $_itemColumn<int>('check_id')!;

    final manager = $$TheoryChecksTableTableManager(
      $_db,
      $_db.theoryChecks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_checkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BiasAssessmentsTableFilterComposer
    extends Composer<_$AppDatabase, $BiasAssessmentsTable> {
  $$BiasAssessmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get meaningChangeScore => $composableBuilder(
    column: $table.meaningChangeScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ignoredConditionsScore => $composableBuilder(
    column: $table.ignoredConditionsScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get deadlineExpansionScore => $composableBuilder(
    column: $table.deadlineExpansionScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get interpretationScore => $composableBuilder(
    column: $table.interpretationScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get insufficientEvidenceScore => $composableBuilder(
    column: $table.insufficientEvidenceScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get calculatedScore => $composableBuilder(
    column: $table.calculatedScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get methodologyVersion => $composableBuilder(
    column: $table.methodologyVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TheoryChecksTableFilterComposer get checkId {
    final $$TheoryChecksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.checkId,
      referencedTable: $db.theoryChecks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryChecksTableFilterComposer(
            $db: $db,
            $table: $db.theoryChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BiasAssessmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $BiasAssessmentsTable> {
  $$BiasAssessmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get meaningChangeScore => $composableBuilder(
    column: $table.meaningChangeScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ignoredConditionsScore => $composableBuilder(
    column: $table.ignoredConditionsScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get deadlineExpansionScore => $composableBuilder(
    column: $table.deadlineExpansionScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get interpretationScore => $composableBuilder(
    column: $table.interpretationScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get insufficientEvidenceScore => $composableBuilder(
    column: $table.insufficientEvidenceScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get calculatedScore => $composableBuilder(
    column: $table.calculatedScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get methodologyVersion => $composableBuilder(
    column: $table.methodologyVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TheoryChecksTableOrderingComposer get checkId {
    final $$TheoryChecksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.checkId,
      referencedTable: $db.theoryChecks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryChecksTableOrderingComposer(
            $db: $db,
            $table: $db.theoryChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BiasAssessmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BiasAssessmentsTable> {
  $$BiasAssessmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get meaningChangeScore => $composableBuilder(
    column: $table.meaningChangeScore,
    builder: (column) => column,
  );

  GeneratedColumn<double> get ignoredConditionsScore => $composableBuilder(
    column: $table.ignoredConditionsScore,
    builder: (column) => column,
  );

  GeneratedColumn<double> get deadlineExpansionScore => $composableBuilder(
    column: $table.deadlineExpansionScore,
    builder: (column) => column,
  );

  GeneratedColumn<double> get interpretationScore => $composableBuilder(
    column: $table.interpretationScore,
    builder: (column) => column,
  );

  GeneratedColumn<double> get insufficientEvidenceScore => $composableBuilder(
    column: $table.insufficientEvidenceScore,
    builder: (column) => column,
  );

  GeneratedColumn<double> get calculatedScore => $composableBuilder(
    column: $table.calculatedScore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get methodologyVersion => $composableBuilder(
    column: $table.methodologyVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$TheoryChecksTableAnnotationComposer get checkId {
    final $$TheoryChecksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.checkId,
      referencedTable: $db.theoryChecks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryChecksTableAnnotationComposer(
            $db: $db,
            $table: $db.theoryChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BiasAssessmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BiasAssessmentsTable,
          BiasAssessmentRow,
          $$BiasAssessmentsTableFilterComposer,
          $$BiasAssessmentsTableOrderingComposer,
          $$BiasAssessmentsTableAnnotationComposer,
          $$BiasAssessmentsTableCreateCompanionBuilder,
          $$BiasAssessmentsTableUpdateCompanionBuilder,
          (BiasAssessmentRow, $$BiasAssessmentsTableReferences),
          BiasAssessmentRow,
          PrefetchHooks Function({bool checkId})
        > {
  $$BiasAssessmentsTableTableManager(
    _$AppDatabase db,
    $BiasAssessmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BiasAssessmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BiasAssessmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BiasAssessmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> checkId = const Value.absent(),
                Value<double?> meaningChangeScore = const Value.absent(),
                Value<double?> ignoredConditionsScore = const Value.absent(),
                Value<double?> deadlineExpansionScore = const Value.absent(),
                Value<double?> interpretationScore = const Value.absent(),
                Value<double?> insufficientEvidenceScore = const Value.absent(),
                Value<double?> calculatedScore = const Value.absent(),
                Value<String> methodologyVersion = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => BiasAssessmentsCompanion(
                id: id,
                checkId: checkId,
                meaningChangeScore: meaningChangeScore,
                ignoredConditionsScore: ignoredConditionsScore,
                deadlineExpansionScore: deadlineExpansionScore,
                interpretationScore: interpretationScore,
                insufficientEvidenceScore: insufficientEvidenceScore,
                calculatedScore: calculatedScore,
                methodologyVersion: methodologyVersion,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int checkId,
                Value<double?> meaningChangeScore = const Value.absent(),
                Value<double?> ignoredConditionsScore = const Value.absent(),
                Value<double?> deadlineExpansionScore = const Value.absent(),
                Value<double?> interpretationScore = const Value.absent(),
                Value<double?> insufficientEvidenceScore = const Value.absent(),
                Value<double?> calculatedScore = const Value.absent(),
                required String methodologyVersion,
                required String createdAt,
              }) => BiasAssessmentsCompanion.insert(
                id: id,
                checkId: checkId,
                meaningChangeScore: meaningChangeScore,
                ignoredConditionsScore: ignoredConditionsScore,
                deadlineExpansionScore: deadlineExpansionScore,
                interpretationScore: interpretationScore,
                insufficientEvidenceScore: insufficientEvidenceScore,
                calculatedScore: calculatedScore,
                methodologyVersion: methodologyVersion,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BiasAssessmentsTable, BiasAssessmentRow>(table),
                  $$BiasAssessmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({checkId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (checkId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.checkId,
                        referencedTable: $$BiasAssessmentsTableReferences
                            ._checkIdTable(db),
                        referencedColumn: $$BiasAssessmentsTableReferences
                            ._checkIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$BiasAssessmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BiasAssessmentsTable,
      BiasAssessmentRow,
      $$BiasAssessmentsTableFilterComposer,
      $$BiasAssessmentsTableOrderingComposer,
      $$BiasAssessmentsTableAnnotationComposer,
      $$BiasAssessmentsTableCreateCompanionBuilder,
      $$BiasAssessmentsTableUpdateCompanionBuilder,
      (BiasAssessmentRow, $$BiasAssessmentsTableReferences),
      BiasAssessmentRow,
      PrefetchHooks Function({bool checkId})
    >;
typedef $$TheoryCriteriaTableCreateCompanionBuilder =
    TheoryCriteriaCompanion Function({
      Value<int> id,
      required int theoryId,
      required int position,
      required String criterionText,
    });
typedef $$TheoryCriteriaTableUpdateCompanionBuilder =
    TheoryCriteriaCompanion Function({
      Value<int> id,
      Value<int> theoryId,
      Value<int> position,
      Value<String> criterionText,
    });

final class $$TheoryCriteriaTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TheoryCriteriaTable,
          TheoryCriterionRow
        > {
  $$TheoryCriteriaTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TheoriesTable _theoryIdTable(_$AppDatabase db) =>
      db.theories.createAlias('theory_criteria__theory_id__theories__id');

  $$TheoriesTableProcessedTableManager get theoryId {
    final $_column = $_itemColumn<int>('theory_id')!;

    final manager = $$TheoriesTableTableManager(
      $_db,
      $_db.theories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_theoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TheoryCriteriaTableFilterComposer
    extends Composer<_$AppDatabase, $TheoryCriteriaTable> {
  $$TheoryCriteriaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get criterionText => $composableBuilder(
    column: $table.criterionText,
    builder: (column) => ColumnFilters(column),
  );

  $$TheoriesTableFilterComposer get theoryId {
    final $$TheoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.theoryId,
      referencedTable: $db.theories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoriesTableFilterComposer(
            $db: $db,
            $table: $db.theories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TheoryCriteriaTableOrderingComposer
    extends Composer<_$AppDatabase, $TheoryCriteriaTable> {
  $$TheoryCriteriaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get criterionText => $composableBuilder(
    column: $table.criterionText,
    builder: (column) => ColumnOrderings(column),
  );

  $$TheoriesTableOrderingComposer get theoryId {
    final $$TheoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.theoryId,
      referencedTable: $db.theories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoriesTableOrderingComposer(
            $db: $db,
            $table: $db.theories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TheoryCriteriaTableAnnotationComposer
    extends Composer<_$AppDatabase, $TheoryCriteriaTable> {
  $$TheoryCriteriaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get criterionText => $composableBuilder(
    column: $table.criterionText,
    builder: (column) => column,
  );

  $$TheoriesTableAnnotationComposer get theoryId {
    final $$TheoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.theoryId,
      referencedTable: $db.theories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.theories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TheoryCriteriaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TheoryCriteriaTable,
          TheoryCriterionRow,
          $$TheoryCriteriaTableFilterComposer,
          $$TheoryCriteriaTableOrderingComposer,
          $$TheoryCriteriaTableAnnotationComposer,
          $$TheoryCriteriaTableCreateCompanionBuilder,
          $$TheoryCriteriaTableUpdateCompanionBuilder,
          (TheoryCriterionRow, $$TheoryCriteriaTableReferences),
          TheoryCriterionRow,
          PrefetchHooks Function({bool theoryId})
        > {
  $$TheoryCriteriaTableTableManager(
    _$AppDatabase db,
    $TheoryCriteriaTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TheoryCriteriaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TheoryCriteriaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TheoryCriteriaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> theoryId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> criterionText = const Value.absent(),
              }) => TheoryCriteriaCompanion(
                id: id,
                theoryId: theoryId,
                position: position,
                criterionText: criterionText,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int theoryId,
                required int position,
                required String criterionText,
              }) => TheoryCriteriaCompanion.insert(
                id: id,
                theoryId: theoryId,
                position: position,
                criterionText: criterionText,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TheoryCriteriaTable, TheoryCriterionRow>(table),
                  $$TheoryCriteriaTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({theoryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (theoryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.theoryId,
                        referencedTable: $$TheoryCriteriaTableReferences
                            ._theoryIdTable(db),
                        referencedColumn: $$TheoryCriteriaTableReferences
                            ._theoryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TheoryCriteriaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TheoryCriteriaTable,
      TheoryCriterionRow,
      $$TheoryCriteriaTableFilterComposer,
      $$TheoryCriteriaTableOrderingComposer,
      $$TheoryCriteriaTableAnnotationComposer,
      $$TheoryCriteriaTableCreateCompanionBuilder,
      $$TheoryCriteriaTableUpdateCompanionBuilder,
      (TheoryCriterionRow, $$TheoryCriteriaTableReferences),
      TheoryCriterionRow,
      PrefetchHooks Function({bool theoryId})
    >;
typedef $$TagsTableCreateCompanionBuilder = TagsCompanion Function({
  Value<int> id,
  required String name,
  required String normalizedName,
  required String createdAt,
});
typedef $$TagsTableUpdateCompanionBuilder = TagsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> normalizedName,
  Value<String> createdAt,
});

final class $$TagsTableReferences
    extends BaseReferences<_$AppDatabase, $TagsTable, TagRow> {
  $$TagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TheoryTagsTable, List<TheoryTagRow>>
  _theoryTagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.theoryTags,
    aliasName: 'tags__id__theory_tags__tag_id',
  );

  $$TheoryTagsTableProcessedTableManager get theoryTagsRefs {
    final manager = $$TheoryTagsTableTableManager(
      $_db,
      $_db.theoryTags,
    ).filter((f) => f.tagId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_theoryTagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TagsTableFilterComposer extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> theoryTagsRefs(
    Expression<bool> Function($$TheoryTagsTableFilterComposer f) f,
  ) {
    final $$TheoryTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.theoryTags,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryTagsTableFilterComposer(
            $db: $db,
            $table: $db.theoryTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TagsTableOrderingComposer extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> theoryTagsRefs<T extends Object>(
    Expression<T> Function($$TheoryTagsTableAnnotationComposer a) f,
  ) {
    final $$TheoryTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.theoryTags,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoryTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.theoryTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TagsTable,
          TagRow,
          $$TagsTableFilterComposer,
          $$TagsTableOrderingComposer,
          $$TagsTableAnnotationComposer,
          $$TagsTableCreateCompanionBuilder,
          $$TagsTableUpdateCompanionBuilder,
          (TagRow, $$TagsTableReferences),
          TagRow,
          PrefetchHooks Function({bool theoryTagsRefs})
        > {
  $$TagsTableTableManager(_$AppDatabase db, $TagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> normalizedName = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => TagsCompanion(
                id: id,
                name: name,
                normalizedName: normalizedName,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String normalizedName,
                required String createdAt,
              }) => TagsCompanion.insert(
                id: id,
                name: name,
                normalizedName: normalizedName,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TagsTable, TagRow>(table),
                  $$TagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({theoryTagsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (theoryTagsRefs) db.theoryTags],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (theoryTagsRefs)
                    await $_getPrefetchedDataByColumns<
                      TagRow,
                      $TagsTable,
                      TheoryTagRow,
                      $TheoryTagsTable
                    >(
                      currentTable: table,
                      referencedTable: $$TagsTableReferences
                          ._theoryTagsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TagsTableReferences(db, table, p0).theoryTagsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'tag_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TagsTable,
      TagRow,
      $$TagsTableFilterComposer,
      $$TagsTableOrderingComposer,
      $$TagsTableAnnotationComposer,
      $$TagsTableCreateCompanionBuilder,
      $$TagsTableUpdateCompanionBuilder,
      (TagRow, $$TagsTableReferences),
      TagRow,
      PrefetchHooks Function({bool theoryTagsRefs})
    >;
typedef $$TheoryTagsTableCreateCompanionBuilder = TheoryTagsCompanion Function({
  required int theoryId,
  required int tagId,
  Value<int> rowid,
});
typedef $$TheoryTagsTableUpdateCompanionBuilder = TheoryTagsCompanion Function({
  Value<int> theoryId,
  Value<int> tagId,
  Value<int> rowid,
});

final class $$TheoryTagsTableReferences
    extends BaseReferences<_$AppDatabase, $TheoryTagsTable, TheoryTagRow> {
  $$TheoryTagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TheoriesTable _theoryIdTable(_$AppDatabase db) =>
      db.theories.createAlias('theory_tags__theory_id__theories__id');

  $$TheoriesTableProcessedTableManager get theoryId {
    final $_column = $_itemColumn<int>('theory_id')!;

    final manager = $$TheoriesTableTableManager(
      $_db,
      $_db.theories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_theoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TagsTable _tagIdTable(_$AppDatabase db) =>
      db.tags.createAlias('theory_tags__tag_id__tags__id');

  $$TagsTableProcessedTableManager get tagId {
    final $_column = $_itemColumn<int>('tag_id')!;

    final manager = $$TagsTableTableManager(
      $_db,
      $_db.tags,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TheoryTagsTableFilterComposer
    extends Composer<_$AppDatabase, $TheoryTagsTable> {
  $$TheoryTagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$TheoriesTableFilterComposer get theoryId {
    final $$TheoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.theoryId,
      referencedTable: $db.theories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoriesTableFilterComposer(
            $db: $db,
            $table: $db.theories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagsTableFilterComposer get tagId {
    final $$TagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableFilterComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TheoryTagsTableOrderingComposer
    extends Composer<_$AppDatabase, $TheoryTagsTable> {
  $$TheoryTagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$TheoriesTableOrderingComposer get theoryId {
    final $$TheoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.theoryId,
      referencedTable: $db.theories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoriesTableOrderingComposer(
            $db: $db,
            $table: $db.theories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagsTableOrderingComposer get tagId {
    final $$TagsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableOrderingComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TheoryTagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TheoryTagsTable> {
  $$TheoryTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$TheoriesTableAnnotationComposer get theoryId {
    final $$TheoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.theoryId,
      referencedTable: $db.theories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TheoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.theories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagsTableAnnotationComposer get tagId {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableAnnotationComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TheoryTagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TheoryTagsTable,
          TheoryTagRow,
          $$TheoryTagsTableFilterComposer,
          $$TheoryTagsTableOrderingComposer,
          $$TheoryTagsTableAnnotationComposer,
          $$TheoryTagsTableCreateCompanionBuilder,
          $$TheoryTagsTableUpdateCompanionBuilder,
          (TheoryTagRow, $$TheoryTagsTableReferences),
          TheoryTagRow,
          PrefetchHooks Function({bool theoryId, bool tagId})
        > {
  $$TheoryTagsTableTableManager(_$AppDatabase db, $TheoryTagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TheoryTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TheoryTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TheoryTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> theoryId = const Value.absent(),
                Value<int> tagId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TheoryTagsCompanion(
                theoryId: theoryId,
                tagId: tagId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int theoryId,
                required int tagId,
                Value<int> rowid = const Value.absent(),
              }) => TheoryTagsCompanion.insert(
                theoryId: theoryId,
                tagId: tagId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TheoryTagsTable, TheoryTagRow>(table),
                  $$TheoryTagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({theoryId = false, tagId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (theoryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.theoryId,
                        referencedTable: $$TheoryTagsTableReferences
                            ._theoryIdTable(db),
                        referencedColumn: $$TheoryTagsTableReferences
                            ._theoryIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (tagId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.tagId,
                        referencedTable: $$TheoryTagsTableReferences
                            ._tagIdTable(db),
                        referencedColumn: $$TheoryTagsTableReferences
                            ._tagIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TheoryTagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TheoryTagsTable,
      TheoryTagRow,
      $$TheoryTagsTableFilterComposer,
      $$TheoryTagsTableOrderingComposer,
      $$TheoryTagsTableAnnotationComposer,
      $$TheoryTagsTableCreateCompanionBuilder,
      $$TheoryTagsTableUpdateCompanionBuilder,
      (TheoryTagRow, $$TheoryTagsTableReferences),
      TheoryTagRow,
      PrefetchHooks Function({bool theoryId, bool tagId})
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String key,
      required String value,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSettingRow,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSettingRow,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
          ),
          AppSettingRow,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(
                key: key,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSettingRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppSettingsTable,
                    AppSettingRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSettingRow,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSettingRow,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
      ),
      AppSettingRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TheoriesTableTableManager get theories =>
      $$TheoriesTableTableManager(_db, _db.theories);
  $$TheoryRevisionsTableTableManager get theoryRevisions =>
      $$TheoryRevisionsTableTableManager(_db, _db.theoryRevisions);
  $$TheoryChecksTableTableManager get theoryChecks =>
      $$TheoryChecksTableTableManager(_db, _db.theoryChecks);
  $$CheckEvidenceTableTableManager get checkEvidence =>
      $$CheckEvidenceTableTableManager(_db, _db.checkEvidence);
  $$BiasAssessmentsTableTableManager get biasAssessments =>
      $$BiasAssessmentsTableTableManager(_db, _db.biasAssessments);
  $$TheoryCriteriaTableTableManager get theoryCriteria =>
      $$TheoryCriteriaTableTableManager(_db, _db.theoryCriteria);
  $$TagsTableTableManager get tags => $$TagsTableTableManager(_db, _db.tags);
  $$TheoryTagsTableTableManager get theoryTags =>
      $$TheoryTagsTableTableManager(_db, _db.theoryTags);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
