// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProgramsTable extends Programs with TableInfo<$ProgramsTable, Program> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgramsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _quizLanguageMeta = const VerificationMeta(
    'quizLanguage',
  );
  @override
  late final GeneratedColumn<String> quizLanguage = GeneratedColumn<String>(
    'quiz_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('auto'),
  );
  static const VerificationMeta _preferredModeMeta = const VerificationMeta(
    'preferredMode',
  );
  @override
  late final GeneratedColumn<String> preferredMode = GeneratedColumn<String>(
    'preferred_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('listen'),
  );
  static const VerificationMeta _freezeTokensMeta = const VerificationMeta(
    'freezeTokens',
  );
  @override
  late final GeneratedColumn<int> freezeTokens = GeneratedColumn<int>(
    'freeze_tokens',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _isDemoMeta = const VerificationMeta('isDemo');
  @override
  late final GeneratedColumn<bool> isDemo = GeneratedColumn<bool>(
    'is_demo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_demo" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    quizLanguage,
    preferredMode,
    freezeTokens,
    status,
    isDemo,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'programs';
  @override
  VerificationContext validateIntegrity(
    Insertable<Program> instance, {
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
    if (data.containsKey('quiz_language')) {
      context.handle(
        _quizLanguageMeta,
        quizLanguage.isAcceptableOrUnknown(
          data['quiz_language']!,
          _quizLanguageMeta,
        ),
      );
    }
    if (data.containsKey('preferred_mode')) {
      context.handle(
        _preferredModeMeta,
        preferredMode.isAcceptableOrUnknown(
          data['preferred_mode']!,
          _preferredModeMeta,
        ),
      );
    }
    if (data.containsKey('freeze_tokens')) {
      context.handle(
        _freezeTokensMeta,
        freezeTokens.isAcceptableOrUnknown(
          data['freeze_tokens']!,
          _freezeTokensMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('is_demo')) {
      context.handle(
        _isDemoMeta,
        isDemo.isAcceptableOrUnknown(data['is_demo']!, _isDemoMeta),
      );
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
  Program map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Program(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      quizLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quiz_language'],
      )!,
      preferredMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_mode'],
      )!,
      freezeTokens: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}freeze_tokens'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      isDemo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_demo'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ProgramsTable createAlias(String alias) {
    return $ProgramsTable(attachedDatabase, alias);
  }
}

class Program extends DataClass implements Insertable<Program> {
  final int id;
  final String name;
  final String quizLanguage;
  final String preferredMode;
  final int freezeTokens;
  final String status;
  final bool isDemo;
  final DateTime createdAt;
  const Program({
    required this.id,
    required this.name,
    required this.quizLanguage,
    required this.preferredMode,
    required this.freezeTokens,
    required this.status,
    required this.isDemo,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['quiz_language'] = Variable<String>(quizLanguage);
    map['preferred_mode'] = Variable<String>(preferredMode);
    map['freeze_tokens'] = Variable<int>(freezeTokens);
    map['status'] = Variable<String>(status);
    map['is_demo'] = Variable<bool>(isDemo);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ProgramsCompanion toCompanion(bool nullToAbsent) {
    return ProgramsCompanion(
      id: Value(id),
      name: Value(name),
      quizLanguage: Value(quizLanguage),
      preferredMode: Value(preferredMode),
      freezeTokens: Value(freezeTokens),
      status: Value(status),
      isDemo: Value(isDemo),
      createdAt: Value(createdAt),
    );
  }

  factory Program.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Program(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      quizLanguage: serializer.fromJson<String>(json['quizLanguage']),
      preferredMode: serializer.fromJson<String>(json['preferredMode']),
      freezeTokens: serializer.fromJson<int>(json['freezeTokens']),
      status: serializer.fromJson<String>(json['status']),
      isDemo: serializer.fromJson<bool>(json['isDemo']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'quizLanguage': serializer.toJson<String>(quizLanguage),
      'preferredMode': serializer.toJson<String>(preferredMode),
      'freezeTokens': serializer.toJson<int>(freezeTokens),
      'status': serializer.toJson<String>(status),
      'isDemo': serializer.toJson<bool>(isDemo),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Program copyWith({
    int? id,
    String? name,
    String? quizLanguage,
    String? preferredMode,
    int? freezeTokens,
    String? status,
    bool? isDemo,
    DateTime? createdAt,
  }) => Program(
    id: id ?? this.id,
    name: name ?? this.name,
    quizLanguage: quizLanguage ?? this.quizLanguage,
    preferredMode: preferredMode ?? this.preferredMode,
    freezeTokens: freezeTokens ?? this.freezeTokens,
    status: status ?? this.status,
    isDemo: isDemo ?? this.isDemo,
    createdAt: createdAt ?? this.createdAt,
  );
  Program copyWithCompanion(ProgramsCompanion data) {
    return Program(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      quizLanguage: data.quizLanguage.present
          ? data.quizLanguage.value
          : this.quizLanguage,
      preferredMode: data.preferredMode.present
          ? data.preferredMode.value
          : this.preferredMode,
      freezeTokens: data.freezeTokens.present
          ? data.freezeTokens.value
          : this.freezeTokens,
      status: data.status.present ? data.status.value : this.status,
      isDemo: data.isDemo.present ? data.isDemo.value : this.isDemo,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Program(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('quizLanguage: $quizLanguage, ')
          ..write('preferredMode: $preferredMode, ')
          ..write('freezeTokens: $freezeTokens, ')
          ..write('status: $status, ')
          ..write('isDemo: $isDemo, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    quizLanguage,
    preferredMode,
    freezeTokens,
    status,
    isDemo,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Program &&
          other.id == this.id &&
          other.name == this.name &&
          other.quizLanguage == this.quizLanguage &&
          other.preferredMode == this.preferredMode &&
          other.freezeTokens == this.freezeTokens &&
          other.status == this.status &&
          other.isDemo == this.isDemo &&
          other.createdAt == this.createdAt);
}

class ProgramsCompanion extends UpdateCompanion<Program> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> quizLanguage;
  final Value<String> preferredMode;
  final Value<int> freezeTokens;
  final Value<String> status;
  final Value<bool> isDemo;
  final Value<DateTime> createdAt;
  const ProgramsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.quizLanguage = const Value.absent(),
    this.preferredMode = const Value.absent(),
    this.freezeTokens = const Value.absent(),
    this.status = const Value.absent(),
    this.isDemo = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ProgramsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.quizLanguage = const Value.absent(),
    this.preferredMode = const Value.absent(),
    this.freezeTokens = const Value.absent(),
    this.status = const Value.absent(),
    this.isDemo = const Value.absent(),
    required DateTime createdAt,
  }) : name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<Program> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? quizLanguage,
    Expression<String>? preferredMode,
    Expression<int>? freezeTokens,
    Expression<String>? status,
    Expression<bool>? isDemo,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (quizLanguage != null) 'quiz_language': quizLanguage,
      if (preferredMode != null) 'preferred_mode': preferredMode,
      if (freezeTokens != null) 'freeze_tokens': freezeTokens,
      if (status != null) 'status': status,
      if (isDemo != null) 'is_demo': isDemo,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ProgramsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? quizLanguage,
    Value<String>? preferredMode,
    Value<int>? freezeTokens,
    Value<String>? status,
    Value<bool>? isDemo,
    Value<DateTime>? createdAt,
  }) {
    return ProgramsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      quizLanguage: quizLanguage ?? this.quizLanguage,
      preferredMode: preferredMode ?? this.preferredMode,
      freezeTokens: freezeTokens ?? this.freezeTokens,
      status: status ?? this.status,
      isDemo: isDemo ?? this.isDemo,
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
    if (quizLanguage.present) {
      map['quiz_language'] = Variable<String>(quizLanguage.value);
    }
    if (preferredMode.present) {
      map['preferred_mode'] = Variable<String>(preferredMode.value);
    }
    if (freezeTokens.present) {
      map['freeze_tokens'] = Variable<int>(freezeTokens.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isDemo.present) {
      map['is_demo'] = Variable<bool>(isDemo.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgramsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('quizLanguage: $quizLanguage, ')
          ..write('preferredMode: $preferredMode, ')
          ..write('freezeTokens: $freezeTokens, ')
          ..write('status: $status, ')
          ..write('isDemo: $isDemo, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ProgramConfigVersionsTable extends ProgramConfigVersions
    with TableInfo<$ProgramConfigVersionsTable, ProgramConfigVersion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgramConfigVersionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<int> programId = GeneratedColumn<int>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES programs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _windowStartMinMeta = const VerificationMeta(
    'windowStartMin',
  );
  @override
  late final GeneratedColumn<int> windowStartMin = GeneratedColumn<int>(
    'window_start_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _windowEndMinMeta = const VerificationMeta(
    'windowEndMin',
  );
  @override
  late final GeneratedColumn<int> windowEndMin = GeneratedColumn<int>(
    'window_end_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reminderLeadMinMeta = const VerificationMeta(
    'reminderLeadMin',
  );
  @override
  late final GeneratedColumn<int> reminderLeadMin = GeneratedColumn<int>(
    'reminder_lead_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _holidayWeekdayMeta = const VerificationMeta(
    'holidayWeekday',
  );
  @override
  late final GeneratedColumn<int> holidayWeekday = GeneratedColumn<int>(
    'holiday_weekday',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quizWeekdayMeta = const VerificationMeta(
    'quizWeekday',
  );
  @override
  late final GeneratedColumn<int> quizWeekday = GeneratedColumn<int>(
    'quiz_weekday',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effectiveFromDateMeta = const VerificationMeta(
    'effectiveFromDate',
  );
  @override
  late final GeneratedColumn<String> effectiveFromDate =
      GeneratedColumn<String>(
        'effective_from_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    programId,
    windowStartMin,
    windowEndMin,
    reminderLeadMin,
    holidayWeekday,
    quizWeekday,
    effectiveFromDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'program_config_versions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgramConfigVersion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('window_start_min')) {
      context.handle(
        _windowStartMinMeta,
        windowStartMin.isAcceptableOrUnknown(
          data['window_start_min']!,
          _windowStartMinMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_windowStartMinMeta);
    }
    if (data.containsKey('window_end_min')) {
      context.handle(
        _windowEndMinMeta,
        windowEndMin.isAcceptableOrUnknown(
          data['window_end_min']!,
          _windowEndMinMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_windowEndMinMeta);
    }
    if (data.containsKey('reminder_lead_min')) {
      context.handle(
        _reminderLeadMinMeta,
        reminderLeadMin.isAcceptableOrUnknown(
          data['reminder_lead_min']!,
          _reminderLeadMinMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reminderLeadMinMeta);
    }
    if (data.containsKey('holiday_weekday')) {
      context.handle(
        _holidayWeekdayMeta,
        holidayWeekday.isAcceptableOrUnknown(
          data['holiday_weekday']!,
          _holidayWeekdayMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_holidayWeekdayMeta);
    }
    if (data.containsKey('quiz_weekday')) {
      context.handle(
        _quizWeekdayMeta,
        quizWeekday.isAcceptableOrUnknown(
          data['quiz_weekday']!,
          _quizWeekdayMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quizWeekdayMeta);
    }
    if (data.containsKey('effective_from_date')) {
      context.handle(
        _effectiveFromDateMeta,
        effectiveFromDate.isAcceptableOrUnknown(
          data['effective_from_date']!,
          _effectiveFromDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveFromDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProgramConfigVersion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgramConfigVersion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}program_id'],
      )!,
      windowStartMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}window_start_min'],
      )!,
      windowEndMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}window_end_min'],
      )!,
      reminderLeadMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_lead_min'],
      )!,
      holidayWeekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}holiday_weekday'],
      )!,
      quizWeekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiz_weekday'],
      )!,
      effectiveFromDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}effective_from_date'],
      )!,
    );
  }

  @override
  $ProgramConfigVersionsTable createAlias(String alias) {
    return $ProgramConfigVersionsTable(attachedDatabase, alias);
  }
}

class ProgramConfigVersion extends DataClass
    implements Insertable<ProgramConfigVersion> {
  final int id;
  final int programId;
  final int windowStartMin;
  final int windowEndMin;
  final int reminderLeadMin;
  final int holidayWeekday;
  final int quizWeekday;
  final String effectiveFromDate;
  const ProgramConfigVersion({
    required this.id,
    required this.programId,
    required this.windowStartMin,
    required this.windowEndMin,
    required this.reminderLeadMin,
    required this.holidayWeekday,
    required this.quizWeekday,
    required this.effectiveFromDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['program_id'] = Variable<int>(programId);
    map['window_start_min'] = Variable<int>(windowStartMin);
    map['window_end_min'] = Variable<int>(windowEndMin);
    map['reminder_lead_min'] = Variable<int>(reminderLeadMin);
    map['holiday_weekday'] = Variable<int>(holidayWeekday);
    map['quiz_weekday'] = Variable<int>(quizWeekday);
    map['effective_from_date'] = Variable<String>(effectiveFromDate);
    return map;
  }

  ProgramConfigVersionsCompanion toCompanion(bool nullToAbsent) {
    return ProgramConfigVersionsCompanion(
      id: Value(id),
      programId: Value(programId),
      windowStartMin: Value(windowStartMin),
      windowEndMin: Value(windowEndMin),
      reminderLeadMin: Value(reminderLeadMin),
      holidayWeekday: Value(holidayWeekday),
      quizWeekday: Value(quizWeekday),
      effectiveFromDate: Value(effectiveFromDate),
    );
  }

  factory ProgramConfigVersion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgramConfigVersion(
      id: serializer.fromJson<int>(json['id']),
      programId: serializer.fromJson<int>(json['programId']),
      windowStartMin: serializer.fromJson<int>(json['windowStartMin']),
      windowEndMin: serializer.fromJson<int>(json['windowEndMin']),
      reminderLeadMin: serializer.fromJson<int>(json['reminderLeadMin']),
      holidayWeekday: serializer.fromJson<int>(json['holidayWeekday']),
      quizWeekday: serializer.fromJson<int>(json['quizWeekday']),
      effectiveFromDate: serializer.fromJson<String>(json['effectiveFromDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'programId': serializer.toJson<int>(programId),
      'windowStartMin': serializer.toJson<int>(windowStartMin),
      'windowEndMin': serializer.toJson<int>(windowEndMin),
      'reminderLeadMin': serializer.toJson<int>(reminderLeadMin),
      'holidayWeekday': serializer.toJson<int>(holidayWeekday),
      'quizWeekday': serializer.toJson<int>(quizWeekday),
      'effectiveFromDate': serializer.toJson<String>(effectiveFromDate),
    };
  }

  ProgramConfigVersion copyWith({
    int? id,
    int? programId,
    int? windowStartMin,
    int? windowEndMin,
    int? reminderLeadMin,
    int? holidayWeekday,
    int? quizWeekday,
    String? effectiveFromDate,
  }) => ProgramConfigVersion(
    id: id ?? this.id,
    programId: programId ?? this.programId,
    windowStartMin: windowStartMin ?? this.windowStartMin,
    windowEndMin: windowEndMin ?? this.windowEndMin,
    reminderLeadMin: reminderLeadMin ?? this.reminderLeadMin,
    holidayWeekday: holidayWeekday ?? this.holidayWeekday,
    quizWeekday: quizWeekday ?? this.quizWeekday,
    effectiveFromDate: effectiveFromDate ?? this.effectiveFromDate,
  );
  ProgramConfigVersion copyWithCompanion(ProgramConfigVersionsCompanion data) {
    return ProgramConfigVersion(
      id: data.id.present ? data.id.value : this.id,
      programId: data.programId.present ? data.programId.value : this.programId,
      windowStartMin: data.windowStartMin.present
          ? data.windowStartMin.value
          : this.windowStartMin,
      windowEndMin: data.windowEndMin.present
          ? data.windowEndMin.value
          : this.windowEndMin,
      reminderLeadMin: data.reminderLeadMin.present
          ? data.reminderLeadMin.value
          : this.reminderLeadMin,
      holidayWeekday: data.holidayWeekday.present
          ? data.holidayWeekday.value
          : this.holidayWeekday,
      quizWeekday: data.quizWeekday.present
          ? data.quizWeekday.value
          : this.quizWeekday,
      effectiveFromDate: data.effectiveFromDate.present
          ? data.effectiveFromDate.value
          : this.effectiveFromDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgramConfigVersion(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('windowStartMin: $windowStartMin, ')
          ..write('windowEndMin: $windowEndMin, ')
          ..write('reminderLeadMin: $reminderLeadMin, ')
          ..write('holidayWeekday: $holidayWeekday, ')
          ..write('quizWeekday: $quizWeekday, ')
          ..write('effectiveFromDate: $effectiveFromDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    programId,
    windowStartMin,
    windowEndMin,
    reminderLeadMin,
    holidayWeekday,
    quizWeekday,
    effectiveFromDate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgramConfigVersion &&
          other.id == this.id &&
          other.programId == this.programId &&
          other.windowStartMin == this.windowStartMin &&
          other.windowEndMin == this.windowEndMin &&
          other.reminderLeadMin == this.reminderLeadMin &&
          other.holidayWeekday == this.holidayWeekday &&
          other.quizWeekday == this.quizWeekday &&
          other.effectiveFromDate == this.effectiveFromDate);
}

class ProgramConfigVersionsCompanion
    extends UpdateCompanion<ProgramConfigVersion> {
  final Value<int> id;
  final Value<int> programId;
  final Value<int> windowStartMin;
  final Value<int> windowEndMin;
  final Value<int> reminderLeadMin;
  final Value<int> holidayWeekday;
  final Value<int> quizWeekday;
  final Value<String> effectiveFromDate;
  const ProgramConfigVersionsCompanion({
    this.id = const Value.absent(),
    this.programId = const Value.absent(),
    this.windowStartMin = const Value.absent(),
    this.windowEndMin = const Value.absent(),
    this.reminderLeadMin = const Value.absent(),
    this.holidayWeekday = const Value.absent(),
    this.quizWeekday = const Value.absent(),
    this.effectiveFromDate = const Value.absent(),
  });
  ProgramConfigVersionsCompanion.insert({
    this.id = const Value.absent(),
    required int programId,
    required int windowStartMin,
    required int windowEndMin,
    required int reminderLeadMin,
    required int holidayWeekday,
    required int quizWeekday,
    required String effectiveFromDate,
  }) : programId = Value(programId),
       windowStartMin = Value(windowStartMin),
       windowEndMin = Value(windowEndMin),
       reminderLeadMin = Value(reminderLeadMin),
       holidayWeekday = Value(holidayWeekday),
       quizWeekday = Value(quizWeekday),
       effectiveFromDate = Value(effectiveFromDate);
  static Insertable<ProgramConfigVersion> custom({
    Expression<int>? id,
    Expression<int>? programId,
    Expression<int>? windowStartMin,
    Expression<int>? windowEndMin,
    Expression<int>? reminderLeadMin,
    Expression<int>? holidayWeekday,
    Expression<int>? quizWeekday,
    Expression<String>? effectiveFromDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programId != null) 'program_id': programId,
      if (windowStartMin != null) 'window_start_min': windowStartMin,
      if (windowEndMin != null) 'window_end_min': windowEndMin,
      if (reminderLeadMin != null) 'reminder_lead_min': reminderLeadMin,
      if (holidayWeekday != null) 'holiday_weekday': holidayWeekday,
      if (quizWeekday != null) 'quiz_weekday': quizWeekday,
      if (effectiveFromDate != null) 'effective_from_date': effectiveFromDate,
    });
  }

  ProgramConfigVersionsCompanion copyWith({
    Value<int>? id,
    Value<int>? programId,
    Value<int>? windowStartMin,
    Value<int>? windowEndMin,
    Value<int>? reminderLeadMin,
    Value<int>? holidayWeekday,
    Value<int>? quizWeekday,
    Value<String>? effectiveFromDate,
  }) {
    return ProgramConfigVersionsCompanion(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      windowStartMin: windowStartMin ?? this.windowStartMin,
      windowEndMin: windowEndMin ?? this.windowEndMin,
      reminderLeadMin: reminderLeadMin ?? this.reminderLeadMin,
      holidayWeekday: holidayWeekday ?? this.holidayWeekday,
      quizWeekday: quizWeekday ?? this.quizWeekday,
      effectiveFromDate: effectiveFromDate ?? this.effectiveFromDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (programId.present) {
      map['program_id'] = Variable<int>(programId.value);
    }
    if (windowStartMin.present) {
      map['window_start_min'] = Variable<int>(windowStartMin.value);
    }
    if (windowEndMin.present) {
      map['window_end_min'] = Variable<int>(windowEndMin.value);
    }
    if (reminderLeadMin.present) {
      map['reminder_lead_min'] = Variable<int>(reminderLeadMin.value);
    }
    if (holidayWeekday.present) {
      map['holiday_weekday'] = Variable<int>(holidayWeekday.value);
    }
    if (quizWeekday.present) {
      map['quiz_weekday'] = Variable<int>(quizWeekday.value);
    }
    if (effectiveFromDate.present) {
      map['effective_from_date'] = Variable<String>(effectiveFromDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgramConfigVersionsCompanion(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('windowStartMin: $windowStartMin, ')
          ..write('windowEndMin: $windowEndMin, ')
          ..write('reminderLeadMin: $reminderLeadMin, ')
          ..write('holidayWeekday: $holidayWeekday, ')
          ..write('quizWeekday: $quizWeekday, ')
          ..write('effectiveFromDate: $effectiveFromDate')
          ..write(')'))
        .toString();
  }
}

class $ProgramActivationPeriodsTable extends ProgramActivationPeriods
    with TableInfo<$ProgramActivationPeriodsTable, ProgramActivationPeriod> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgramActivationPeriodsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<int> programId = GeneratedColumn<int>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES programs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _activatedAtMeta = const VerificationMeta(
    'activatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> activatedAt = GeneratedColumn<DateTime>(
    'activated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activatedDateMeta = const VerificationMeta(
    'activatedDate',
  );
  @override
  late final GeneratedColumn<String> activatedDate = GeneratedColumn<String>(
    'activated_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pausedAtMeta = const VerificationMeta(
    'pausedAt',
  );
  @override
  late final GeneratedColumn<DateTime> pausedAt = GeneratedColumn<DateTime>(
    'paused_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pausedDateMeta = const VerificationMeta(
    'pausedDate',
  );
  @override
  late final GeneratedColumn<String> pausedDate = GeneratedColumn<String>(
    'paused_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    programId,
    activatedAt,
    activatedDate,
    pausedAt,
    pausedDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'program_activation_periods';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgramActivationPeriod> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('activated_at')) {
      context.handle(
        _activatedAtMeta,
        activatedAt.isAcceptableOrUnknown(
          data['activated_at']!,
          _activatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activatedAtMeta);
    }
    if (data.containsKey('activated_date')) {
      context.handle(
        _activatedDateMeta,
        activatedDate.isAcceptableOrUnknown(
          data['activated_date']!,
          _activatedDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activatedDateMeta);
    }
    if (data.containsKey('paused_at')) {
      context.handle(
        _pausedAtMeta,
        pausedAt.isAcceptableOrUnknown(data['paused_at']!, _pausedAtMeta),
      );
    }
    if (data.containsKey('paused_date')) {
      context.handle(
        _pausedDateMeta,
        pausedDate.isAcceptableOrUnknown(data['paused_date']!, _pausedDateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProgramActivationPeriod map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgramActivationPeriod(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}program_id'],
      )!,
      activatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}activated_at'],
      )!,
      activatedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activated_date'],
      )!,
      pausedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paused_at'],
      ),
      pausedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paused_date'],
      ),
    );
  }

  @override
  $ProgramActivationPeriodsTable createAlias(String alias) {
    return $ProgramActivationPeriodsTable(attachedDatabase, alias);
  }
}

class ProgramActivationPeriod extends DataClass
    implements Insertable<ProgramActivationPeriod> {
  final int id;
  final int programId;
  final DateTime activatedAt;
  final String activatedDate;
  final DateTime? pausedAt;
  final String? pausedDate;
  const ProgramActivationPeriod({
    required this.id,
    required this.programId,
    required this.activatedAt,
    required this.activatedDate,
    this.pausedAt,
    this.pausedDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['program_id'] = Variable<int>(programId);
    map['activated_at'] = Variable<DateTime>(activatedAt);
    map['activated_date'] = Variable<String>(activatedDate);
    if (!nullToAbsent || pausedAt != null) {
      map['paused_at'] = Variable<DateTime>(pausedAt);
    }
    if (!nullToAbsent || pausedDate != null) {
      map['paused_date'] = Variable<String>(pausedDate);
    }
    return map;
  }

  ProgramActivationPeriodsCompanion toCompanion(bool nullToAbsent) {
    return ProgramActivationPeriodsCompanion(
      id: Value(id),
      programId: Value(programId),
      activatedAt: Value(activatedAt),
      activatedDate: Value(activatedDate),
      pausedAt: pausedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(pausedAt),
      pausedDate: pausedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(pausedDate),
    );
  }

  factory ProgramActivationPeriod.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgramActivationPeriod(
      id: serializer.fromJson<int>(json['id']),
      programId: serializer.fromJson<int>(json['programId']),
      activatedAt: serializer.fromJson<DateTime>(json['activatedAt']),
      activatedDate: serializer.fromJson<String>(json['activatedDate']),
      pausedAt: serializer.fromJson<DateTime?>(json['pausedAt']),
      pausedDate: serializer.fromJson<String?>(json['pausedDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'programId': serializer.toJson<int>(programId),
      'activatedAt': serializer.toJson<DateTime>(activatedAt),
      'activatedDate': serializer.toJson<String>(activatedDate),
      'pausedAt': serializer.toJson<DateTime?>(pausedAt),
      'pausedDate': serializer.toJson<String?>(pausedDate),
    };
  }

  ProgramActivationPeriod copyWith({
    int? id,
    int? programId,
    DateTime? activatedAt,
    String? activatedDate,
    Value<DateTime?> pausedAt = const Value.absent(),
    Value<String?> pausedDate = const Value.absent(),
  }) => ProgramActivationPeriod(
    id: id ?? this.id,
    programId: programId ?? this.programId,
    activatedAt: activatedAt ?? this.activatedAt,
    activatedDate: activatedDate ?? this.activatedDate,
    pausedAt: pausedAt.present ? pausedAt.value : this.pausedAt,
    pausedDate: pausedDate.present ? pausedDate.value : this.pausedDate,
  );
  ProgramActivationPeriod copyWithCompanion(
    ProgramActivationPeriodsCompanion data,
  ) {
    return ProgramActivationPeriod(
      id: data.id.present ? data.id.value : this.id,
      programId: data.programId.present ? data.programId.value : this.programId,
      activatedAt: data.activatedAt.present
          ? data.activatedAt.value
          : this.activatedAt,
      activatedDate: data.activatedDate.present
          ? data.activatedDate.value
          : this.activatedDate,
      pausedAt: data.pausedAt.present ? data.pausedAt.value : this.pausedAt,
      pausedDate: data.pausedDate.present
          ? data.pausedDate.value
          : this.pausedDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgramActivationPeriod(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('activatedAt: $activatedAt, ')
          ..write('activatedDate: $activatedDate, ')
          ..write('pausedAt: $pausedAt, ')
          ..write('pausedDate: $pausedDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    programId,
    activatedAt,
    activatedDate,
    pausedAt,
    pausedDate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgramActivationPeriod &&
          other.id == this.id &&
          other.programId == this.programId &&
          other.activatedAt == this.activatedAt &&
          other.activatedDate == this.activatedDate &&
          other.pausedAt == this.pausedAt &&
          other.pausedDate == this.pausedDate);
}

class ProgramActivationPeriodsCompanion
    extends UpdateCompanion<ProgramActivationPeriod> {
  final Value<int> id;
  final Value<int> programId;
  final Value<DateTime> activatedAt;
  final Value<String> activatedDate;
  final Value<DateTime?> pausedAt;
  final Value<String?> pausedDate;
  const ProgramActivationPeriodsCompanion({
    this.id = const Value.absent(),
    this.programId = const Value.absent(),
    this.activatedAt = const Value.absent(),
    this.activatedDate = const Value.absent(),
    this.pausedAt = const Value.absent(),
    this.pausedDate = const Value.absent(),
  });
  ProgramActivationPeriodsCompanion.insert({
    this.id = const Value.absent(),
    required int programId,
    required DateTime activatedAt,
    required String activatedDate,
    this.pausedAt = const Value.absent(),
    this.pausedDate = const Value.absent(),
  }) : programId = Value(programId),
       activatedAt = Value(activatedAt),
       activatedDate = Value(activatedDate);
  static Insertable<ProgramActivationPeriod> custom({
    Expression<int>? id,
    Expression<int>? programId,
    Expression<DateTime>? activatedAt,
    Expression<String>? activatedDate,
    Expression<DateTime>? pausedAt,
    Expression<String>? pausedDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programId != null) 'program_id': programId,
      if (activatedAt != null) 'activated_at': activatedAt,
      if (activatedDate != null) 'activated_date': activatedDate,
      if (pausedAt != null) 'paused_at': pausedAt,
      if (pausedDate != null) 'paused_date': pausedDate,
    });
  }

  ProgramActivationPeriodsCompanion copyWith({
    Value<int>? id,
    Value<int>? programId,
    Value<DateTime>? activatedAt,
    Value<String>? activatedDate,
    Value<DateTime?>? pausedAt,
    Value<String?>? pausedDate,
  }) {
    return ProgramActivationPeriodsCompanion(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      activatedAt: activatedAt ?? this.activatedAt,
      activatedDate: activatedDate ?? this.activatedDate,
      pausedAt: pausedAt ?? this.pausedAt,
      pausedDate: pausedDate ?? this.pausedDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (programId.present) {
      map['program_id'] = Variable<int>(programId.value);
    }
    if (activatedAt.present) {
      map['activated_at'] = Variable<DateTime>(activatedAt.value);
    }
    if (activatedDate.present) {
      map['activated_date'] = Variable<String>(activatedDate.value);
    }
    if (pausedAt.present) {
      map['paused_at'] = Variable<DateTime>(pausedAt.value);
    }
    if (pausedDate.present) {
      map['paused_date'] = Variable<String>(pausedDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgramActivationPeriodsCompanion(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('activatedAt: $activatedAt, ')
          ..write('activatedDate: $activatedDate, ')
          ..write('pausedAt: $pausedAt, ')
          ..write('pausedDate: $pausedDate')
          ..write(')'))
        .toString();
  }
}

class $SourcesTable extends Sources with TableInfo<$SourcesTable, Source> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SourcesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<int> programId = GeneratedColumn<int>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES programs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _youtubeVideoIdMeta = const VerificationMeta(
    'youtubeVideoId',
  );
  @override
  late final GeneratedColumn<String> youtubeVideoId = GeneratedColumn<String>(
    'youtube_video_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _thumbnailUrlMeta = const VerificationMeta(
    'thumbnailUrl',
  );
  @override
  late final GeneratedColumn<String> thumbnailUrl = GeneratedColumn<String>(
    'thumbnail_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationSecMeta = const VerificationMeta(
    'durationSec',
  );
  @override
  late final GeneratedColumn<int> durationSec = GeneratedColumn<int>(
    'duration_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _failedModesJsonMeta = const VerificationMeta(
    'failedModesJson',
  );
  @override
  late final GeneratedColumn<String> failedModesJson = GeneratedColumn<String>(
    'failed_modes_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _manualTranscriptMeta = const VerificationMeta(
    'manualTranscript',
  );
  @override
  late final GeneratedColumn<String> manualTranscript = GeneratedColumn<String>(
    'manual_transcript',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _statusMessageMeta = const VerificationMeta(
    'statusMessage',
  );
  @override
  late final GeneratedColumn<String> statusMessage = GeneratedColumn<String>(
    'status_message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    programId,
    youtubeVideoId,
    title,
    thumbnailUrl,
    durationSec,
    sortOrder,
    failedModesJson,
    manualTranscript,
    status,
    statusMessage,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sources';
  @override
  VerificationContext validateIntegrity(
    Insertable<Source> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('youtube_video_id')) {
      context.handle(
        _youtubeVideoIdMeta,
        youtubeVideoId.isAcceptableOrUnknown(
          data['youtube_video_id']!,
          _youtubeVideoIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_youtubeVideoIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('thumbnail_url')) {
      context.handle(
        _thumbnailUrlMeta,
        thumbnailUrl.isAcceptableOrUnknown(
          data['thumbnail_url']!,
          _thumbnailUrlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_thumbnailUrlMeta);
    }
    if (data.containsKey('duration_sec')) {
      context.handle(
        _durationSecMeta,
        durationSec.isAcceptableOrUnknown(
          data['duration_sec']!,
          _durationSecMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationSecMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('failed_modes_json')) {
      context.handle(
        _failedModesJsonMeta,
        failedModesJson.isAcceptableOrUnknown(
          data['failed_modes_json']!,
          _failedModesJsonMeta,
        ),
      );
    }
    if (data.containsKey('manual_transcript')) {
      context.handle(
        _manualTranscriptMeta,
        manualTranscript.isAcceptableOrUnknown(
          data['manual_transcript']!,
          _manualTranscriptMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('status_message')) {
      context.handle(
        _statusMessageMeta,
        statusMessage.isAcceptableOrUnknown(
          data['status_message']!,
          _statusMessageMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Source map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Source(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}program_id'],
      )!,
      youtubeVideoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}youtube_video_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      thumbnailUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail_url'],
      )!,
      durationSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_sec'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      failedModesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}failed_modes_json'],
      )!,
      manualTranscript: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manual_transcript'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      statusMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status_message'],
      ),
    );
  }

  @override
  $SourcesTable createAlias(String alias) {
    return $SourcesTable(attachedDatabase, alias);
  }
}

class Source extends DataClass implements Insertable<Source> {
  final int id;
  final int programId;
  final String youtubeVideoId;
  final String title;
  final String thumbnailUrl;
  final int durationSec;
  final int sortOrder;
  final String failedModesJson;
  final String? manualTranscript;
  final String status;
  final String? statusMessage;
  const Source({
    required this.id,
    required this.programId,
    required this.youtubeVideoId,
    required this.title,
    required this.thumbnailUrl,
    required this.durationSec,
    required this.sortOrder,
    required this.failedModesJson,
    this.manualTranscript,
    required this.status,
    this.statusMessage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['program_id'] = Variable<int>(programId);
    map['youtube_video_id'] = Variable<String>(youtubeVideoId);
    map['title'] = Variable<String>(title);
    map['thumbnail_url'] = Variable<String>(thumbnailUrl);
    map['duration_sec'] = Variable<int>(durationSec);
    map['sort_order'] = Variable<int>(sortOrder);
    map['failed_modes_json'] = Variable<String>(failedModesJson);
    if (!nullToAbsent || manualTranscript != null) {
      map['manual_transcript'] = Variable<String>(manualTranscript);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || statusMessage != null) {
      map['status_message'] = Variable<String>(statusMessage);
    }
    return map;
  }

  SourcesCompanion toCompanion(bool nullToAbsent) {
    return SourcesCompanion(
      id: Value(id),
      programId: Value(programId),
      youtubeVideoId: Value(youtubeVideoId),
      title: Value(title),
      thumbnailUrl: Value(thumbnailUrl),
      durationSec: Value(durationSec),
      sortOrder: Value(sortOrder),
      failedModesJson: Value(failedModesJson),
      manualTranscript: manualTranscript == null && nullToAbsent
          ? const Value.absent()
          : Value(manualTranscript),
      status: Value(status),
      statusMessage: statusMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(statusMessage),
    );
  }

  factory Source.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Source(
      id: serializer.fromJson<int>(json['id']),
      programId: serializer.fromJson<int>(json['programId']),
      youtubeVideoId: serializer.fromJson<String>(json['youtubeVideoId']),
      title: serializer.fromJson<String>(json['title']),
      thumbnailUrl: serializer.fromJson<String>(json['thumbnailUrl']),
      durationSec: serializer.fromJson<int>(json['durationSec']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      failedModesJson: serializer.fromJson<String>(json['failedModesJson']),
      manualTranscript: serializer.fromJson<String?>(json['manualTranscript']),
      status: serializer.fromJson<String>(json['status']),
      statusMessage: serializer.fromJson<String?>(json['statusMessage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'programId': serializer.toJson<int>(programId),
      'youtubeVideoId': serializer.toJson<String>(youtubeVideoId),
      'title': serializer.toJson<String>(title),
      'thumbnailUrl': serializer.toJson<String>(thumbnailUrl),
      'durationSec': serializer.toJson<int>(durationSec),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'failedModesJson': serializer.toJson<String>(failedModesJson),
      'manualTranscript': serializer.toJson<String?>(manualTranscript),
      'status': serializer.toJson<String>(status),
      'statusMessage': serializer.toJson<String?>(statusMessage),
    };
  }

  Source copyWith({
    int? id,
    int? programId,
    String? youtubeVideoId,
    String? title,
    String? thumbnailUrl,
    int? durationSec,
    int? sortOrder,
    String? failedModesJson,
    Value<String?> manualTranscript = const Value.absent(),
    String? status,
    Value<String?> statusMessage = const Value.absent(),
  }) => Source(
    id: id ?? this.id,
    programId: programId ?? this.programId,
    youtubeVideoId: youtubeVideoId ?? this.youtubeVideoId,
    title: title ?? this.title,
    thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
    durationSec: durationSec ?? this.durationSec,
    sortOrder: sortOrder ?? this.sortOrder,
    failedModesJson: failedModesJson ?? this.failedModesJson,
    manualTranscript: manualTranscript.present
        ? manualTranscript.value
        : this.manualTranscript,
    status: status ?? this.status,
    statusMessage: statusMessage.present
        ? statusMessage.value
        : this.statusMessage,
  );
  Source copyWithCompanion(SourcesCompanion data) {
    return Source(
      id: data.id.present ? data.id.value : this.id,
      programId: data.programId.present ? data.programId.value : this.programId,
      youtubeVideoId: data.youtubeVideoId.present
          ? data.youtubeVideoId.value
          : this.youtubeVideoId,
      title: data.title.present ? data.title.value : this.title,
      thumbnailUrl: data.thumbnailUrl.present
          ? data.thumbnailUrl.value
          : this.thumbnailUrl,
      durationSec: data.durationSec.present
          ? data.durationSec.value
          : this.durationSec,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      failedModesJson: data.failedModesJson.present
          ? data.failedModesJson.value
          : this.failedModesJson,
      manualTranscript: data.manualTranscript.present
          ? data.manualTranscript.value
          : this.manualTranscript,
      status: data.status.present ? data.status.value : this.status,
      statusMessage: data.statusMessage.present
          ? data.statusMessage.value
          : this.statusMessage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Source(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('youtubeVideoId: $youtubeVideoId, ')
          ..write('title: $title, ')
          ..write('thumbnailUrl: $thumbnailUrl, ')
          ..write('durationSec: $durationSec, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('failedModesJson: $failedModesJson, ')
          ..write('manualTranscript: $manualTranscript, ')
          ..write('status: $status, ')
          ..write('statusMessage: $statusMessage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    programId,
    youtubeVideoId,
    title,
    thumbnailUrl,
    durationSec,
    sortOrder,
    failedModesJson,
    manualTranscript,
    status,
    statusMessage,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Source &&
          other.id == this.id &&
          other.programId == this.programId &&
          other.youtubeVideoId == this.youtubeVideoId &&
          other.title == this.title &&
          other.thumbnailUrl == this.thumbnailUrl &&
          other.durationSec == this.durationSec &&
          other.sortOrder == this.sortOrder &&
          other.failedModesJson == this.failedModesJson &&
          other.manualTranscript == this.manualTranscript &&
          other.status == this.status &&
          other.statusMessage == this.statusMessage);
}

class SourcesCompanion extends UpdateCompanion<Source> {
  final Value<int> id;
  final Value<int> programId;
  final Value<String> youtubeVideoId;
  final Value<String> title;
  final Value<String> thumbnailUrl;
  final Value<int> durationSec;
  final Value<int> sortOrder;
  final Value<String> failedModesJson;
  final Value<String?> manualTranscript;
  final Value<String> status;
  final Value<String?> statusMessage;
  const SourcesCompanion({
    this.id = const Value.absent(),
    this.programId = const Value.absent(),
    this.youtubeVideoId = const Value.absent(),
    this.title = const Value.absent(),
    this.thumbnailUrl = const Value.absent(),
    this.durationSec = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.failedModesJson = const Value.absent(),
    this.manualTranscript = const Value.absent(),
    this.status = const Value.absent(),
    this.statusMessage = const Value.absent(),
  });
  SourcesCompanion.insert({
    this.id = const Value.absent(),
    required int programId,
    required String youtubeVideoId,
    required String title,
    required String thumbnailUrl,
    required int durationSec,
    required int sortOrder,
    this.failedModesJson = const Value.absent(),
    this.manualTranscript = const Value.absent(),
    this.status = const Value.absent(),
    this.statusMessage = const Value.absent(),
  }) : programId = Value(programId),
       youtubeVideoId = Value(youtubeVideoId),
       title = Value(title),
       thumbnailUrl = Value(thumbnailUrl),
       durationSec = Value(durationSec),
       sortOrder = Value(sortOrder);
  static Insertable<Source> custom({
    Expression<int>? id,
    Expression<int>? programId,
    Expression<String>? youtubeVideoId,
    Expression<String>? title,
    Expression<String>? thumbnailUrl,
    Expression<int>? durationSec,
    Expression<int>? sortOrder,
    Expression<String>? failedModesJson,
    Expression<String>? manualTranscript,
    Expression<String>? status,
    Expression<String>? statusMessage,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programId != null) 'program_id': programId,
      if (youtubeVideoId != null) 'youtube_video_id': youtubeVideoId,
      if (title != null) 'title': title,
      if (thumbnailUrl != null) 'thumbnail_url': thumbnailUrl,
      if (durationSec != null) 'duration_sec': durationSec,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (failedModesJson != null) 'failed_modes_json': failedModesJson,
      if (manualTranscript != null) 'manual_transcript': manualTranscript,
      if (status != null) 'status': status,
      if (statusMessage != null) 'status_message': statusMessage,
    });
  }

  SourcesCompanion copyWith({
    Value<int>? id,
    Value<int>? programId,
    Value<String>? youtubeVideoId,
    Value<String>? title,
    Value<String>? thumbnailUrl,
    Value<int>? durationSec,
    Value<int>? sortOrder,
    Value<String>? failedModesJson,
    Value<String?>? manualTranscript,
    Value<String>? status,
    Value<String?>? statusMessage,
  }) {
    return SourcesCompanion(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      youtubeVideoId: youtubeVideoId ?? this.youtubeVideoId,
      title: title ?? this.title,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      durationSec: durationSec ?? this.durationSec,
      sortOrder: sortOrder ?? this.sortOrder,
      failedModesJson: failedModesJson ?? this.failedModesJson,
      manualTranscript: manualTranscript ?? this.manualTranscript,
      status: status ?? this.status,
      statusMessage: statusMessage ?? this.statusMessage,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (programId.present) {
      map['program_id'] = Variable<int>(programId.value);
    }
    if (youtubeVideoId.present) {
      map['youtube_video_id'] = Variable<String>(youtubeVideoId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (thumbnailUrl.present) {
      map['thumbnail_url'] = Variable<String>(thumbnailUrl.value);
    }
    if (durationSec.present) {
      map['duration_sec'] = Variable<int>(durationSec.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (failedModesJson.present) {
      map['failed_modes_json'] = Variable<String>(failedModesJson.value);
    }
    if (manualTranscript.present) {
      map['manual_transcript'] = Variable<String>(manualTranscript.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (statusMessage.present) {
      map['status_message'] = Variable<String>(statusMessage.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SourcesCompanion(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('youtubeVideoId: $youtubeVideoId, ')
          ..write('title: $title, ')
          ..write('thumbnailUrl: $thumbnailUrl, ')
          ..write('durationSec: $durationSec, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('failedModesJson: $failedModesJson, ')
          ..write('manualTranscript: $manualTranscript, ')
          ..write('status: $status, ')
          ..write('statusMessage: $statusMessage')
          ..write(')'))
        .toString();
  }
}

class $ChunksTable extends Chunks with TableInfo<$ChunksTable, Chunk> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChunksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<int> programId = GeneratedColumn<int>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES programs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sources (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _chunkIndexMeta = const VerificationMeta(
    'chunkIndex',
  );
  @override
  late final GeneratedColumn<int> chunkIndex = GeneratedColumn<int>(
    'chunk_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _globalOrderMeta = const VerificationMeta(
    'globalOrder',
  );
  @override
  late final GeneratedColumn<int> globalOrder = GeneratedColumn<int>(
    'global_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startSecMeta = const VerificationMeta(
    'startSec',
  );
  @override
  late final GeneratedColumn<int> startSec = GeneratedColumn<int>(
    'start_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endSecMeta = const VerificationMeta('endSec');
  @override
  late final GeneratedColumn<int> endSec = GeneratedColumn<int>(
    'end_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _keyPointsJsonMeta = const VerificationMeta(
    'keyPointsJson',
  );
  @override
  late final GeneratedColumn<String> keyPointsJson = GeneratedColumn<String>(
    'key_points_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ready'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    programId,
    sourceId,
    chunkIndex,
    globalOrder,
    startSec,
    endSec,
    title,
    keyPointsJson,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chunks';
  @override
  VerificationContext validateIntegrity(
    Insertable<Chunk> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('chunk_index')) {
      context.handle(
        _chunkIndexMeta,
        chunkIndex.isAcceptableOrUnknown(data['chunk_index']!, _chunkIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_chunkIndexMeta);
    }
    if (data.containsKey('global_order')) {
      context.handle(
        _globalOrderMeta,
        globalOrder.isAcceptableOrUnknown(
          data['global_order']!,
          _globalOrderMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_globalOrderMeta);
    }
    if (data.containsKey('start_sec')) {
      context.handle(
        _startSecMeta,
        startSec.isAcceptableOrUnknown(data['start_sec']!, _startSecMeta),
      );
    } else if (isInserting) {
      context.missing(_startSecMeta);
    }
    if (data.containsKey('end_sec')) {
      context.handle(
        _endSecMeta,
        endSec.isAcceptableOrUnknown(data['end_sec']!, _endSecMeta),
      );
    } else if (isInserting) {
      context.missing(_endSecMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('key_points_json')) {
      context.handle(
        _keyPointsJsonMeta,
        keyPointsJson.isAcceptableOrUnknown(
          data['key_points_json']!,
          _keyPointsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_keyPointsJsonMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Chunk map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Chunk(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}program_id'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      )!,
      chunkIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chunk_index'],
      )!,
      globalOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}global_order'],
      )!,
      startSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_sec'],
      )!,
      endSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_sec'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      keyPointsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key_points_json'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $ChunksTable createAlias(String alias) {
    return $ChunksTable(attachedDatabase, alias);
  }
}

class Chunk extends DataClass implements Insertable<Chunk> {
  final int id;
  final int programId;
  final int sourceId;
  final int chunkIndex;
  final int globalOrder;
  final int startSec;
  final int endSec;
  final String title;
  final String keyPointsJson;
  final String status;
  const Chunk({
    required this.id,
    required this.programId,
    required this.sourceId,
    required this.chunkIndex,
    required this.globalOrder,
    required this.startSec,
    required this.endSec,
    required this.title,
    required this.keyPointsJson,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['program_id'] = Variable<int>(programId);
    map['source_id'] = Variable<int>(sourceId);
    map['chunk_index'] = Variable<int>(chunkIndex);
    map['global_order'] = Variable<int>(globalOrder);
    map['start_sec'] = Variable<int>(startSec);
    map['end_sec'] = Variable<int>(endSec);
    map['title'] = Variable<String>(title);
    map['key_points_json'] = Variable<String>(keyPointsJson);
    map['status'] = Variable<String>(status);
    return map;
  }

  ChunksCompanion toCompanion(bool nullToAbsent) {
    return ChunksCompanion(
      id: Value(id),
      programId: Value(programId),
      sourceId: Value(sourceId),
      chunkIndex: Value(chunkIndex),
      globalOrder: Value(globalOrder),
      startSec: Value(startSec),
      endSec: Value(endSec),
      title: Value(title),
      keyPointsJson: Value(keyPointsJson),
      status: Value(status),
    );
  }

  factory Chunk.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Chunk(
      id: serializer.fromJson<int>(json['id']),
      programId: serializer.fromJson<int>(json['programId']),
      sourceId: serializer.fromJson<int>(json['sourceId']),
      chunkIndex: serializer.fromJson<int>(json['chunkIndex']),
      globalOrder: serializer.fromJson<int>(json['globalOrder']),
      startSec: serializer.fromJson<int>(json['startSec']),
      endSec: serializer.fromJson<int>(json['endSec']),
      title: serializer.fromJson<String>(json['title']),
      keyPointsJson: serializer.fromJson<String>(json['keyPointsJson']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'programId': serializer.toJson<int>(programId),
      'sourceId': serializer.toJson<int>(sourceId),
      'chunkIndex': serializer.toJson<int>(chunkIndex),
      'globalOrder': serializer.toJson<int>(globalOrder),
      'startSec': serializer.toJson<int>(startSec),
      'endSec': serializer.toJson<int>(endSec),
      'title': serializer.toJson<String>(title),
      'keyPointsJson': serializer.toJson<String>(keyPointsJson),
      'status': serializer.toJson<String>(status),
    };
  }

  Chunk copyWith({
    int? id,
    int? programId,
    int? sourceId,
    int? chunkIndex,
    int? globalOrder,
    int? startSec,
    int? endSec,
    String? title,
    String? keyPointsJson,
    String? status,
  }) => Chunk(
    id: id ?? this.id,
    programId: programId ?? this.programId,
    sourceId: sourceId ?? this.sourceId,
    chunkIndex: chunkIndex ?? this.chunkIndex,
    globalOrder: globalOrder ?? this.globalOrder,
    startSec: startSec ?? this.startSec,
    endSec: endSec ?? this.endSec,
    title: title ?? this.title,
    keyPointsJson: keyPointsJson ?? this.keyPointsJson,
    status: status ?? this.status,
  );
  Chunk copyWithCompanion(ChunksCompanion data) {
    return Chunk(
      id: data.id.present ? data.id.value : this.id,
      programId: data.programId.present ? data.programId.value : this.programId,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      chunkIndex: data.chunkIndex.present
          ? data.chunkIndex.value
          : this.chunkIndex,
      globalOrder: data.globalOrder.present
          ? data.globalOrder.value
          : this.globalOrder,
      startSec: data.startSec.present ? data.startSec.value : this.startSec,
      endSec: data.endSec.present ? data.endSec.value : this.endSec,
      title: data.title.present ? data.title.value : this.title,
      keyPointsJson: data.keyPointsJson.present
          ? data.keyPointsJson.value
          : this.keyPointsJson,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Chunk(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('sourceId: $sourceId, ')
          ..write('chunkIndex: $chunkIndex, ')
          ..write('globalOrder: $globalOrder, ')
          ..write('startSec: $startSec, ')
          ..write('endSec: $endSec, ')
          ..write('title: $title, ')
          ..write('keyPointsJson: $keyPointsJson, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    programId,
    sourceId,
    chunkIndex,
    globalOrder,
    startSec,
    endSec,
    title,
    keyPointsJson,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Chunk &&
          other.id == this.id &&
          other.programId == this.programId &&
          other.sourceId == this.sourceId &&
          other.chunkIndex == this.chunkIndex &&
          other.globalOrder == this.globalOrder &&
          other.startSec == this.startSec &&
          other.endSec == this.endSec &&
          other.title == this.title &&
          other.keyPointsJson == this.keyPointsJson &&
          other.status == this.status);
}

class ChunksCompanion extends UpdateCompanion<Chunk> {
  final Value<int> id;
  final Value<int> programId;
  final Value<int> sourceId;
  final Value<int> chunkIndex;
  final Value<int> globalOrder;
  final Value<int> startSec;
  final Value<int> endSec;
  final Value<String> title;
  final Value<String> keyPointsJson;
  final Value<String> status;
  const ChunksCompanion({
    this.id = const Value.absent(),
    this.programId = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.chunkIndex = const Value.absent(),
    this.globalOrder = const Value.absent(),
    this.startSec = const Value.absent(),
    this.endSec = const Value.absent(),
    this.title = const Value.absent(),
    this.keyPointsJson = const Value.absent(),
    this.status = const Value.absent(),
  });
  ChunksCompanion.insert({
    this.id = const Value.absent(),
    required int programId,
    required int sourceId,
    required int chunkIndex,
    required int globalOrder,
    required int startSec,
    required int endSec,
    required String title,
    required String keyPointsJson,
    this.status = const Value.absent(),
  }) : programId = Value(programId),
       sourceId = Value(sourceId),
       chunkIndex = Value(chunkIndex),
       globalOrder = Value(globalOrder),
       startSec = Value(startSec),
       endSec = Value(endSec),
       title = Value(title),
       keyPointsJson = Value(keyPointsJson);
  static Insertable<Chunk> custom({
    Expression<int>? id,
    Expression<int>? programId,
    Expression<int>? sourceId,
    Expression<int>? chunkIndex,
    Expression<int>? globalOrder,
    Expression<int>? startSec,
    Expression<int>? endSec,
    Expression<String>? title,
    Expression<String>? keyPointsJson,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programId != null) 'program_id': programId,
      if (sourceId != null) 'source_id': sourceId,
      if (chunkIndex != null) 'chunk_index': chunkIndex,
      if (globalOrder != null) 'global_order': globalOrder,
      if (startSec != null) 'start_sec': startSec,
      if (endSec != null) 'end_sec': endSec,
      if (title != null) 'title': title,
      if (keyPointsJson != null) 'key_points_json': keyPointsJson,
      if (status != null) 'status': status,
    });
  }

  ChunksCompanion copyWith({
    Value<int>? id,
    Value<int>? programId,
    Value<int>? sourceId,
    Value<int>? chunkIndex,
    Value<int>? globalOrder,
    Value<int>? startSec,
    Value<int>? endSec,
    Value<String>? title,
    Value<String>? keyPointsJson,
    Value<String>? status,
  }) {
    return ChunksCompanion(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      sourceId: sourceId ?? this.sourceId,
      chunkIndex: chunkIndex ?? this.chunkIndex,
      globalOrder: globalOrder ?? this.globalOrder,
      startSec: startSec ?? this.startSec,
      endSec: endSec ?? this.endSec,
      title: title ?? this.title,
      keyPointsJson: keyPointsJson ?? this.keyPointsJson,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (programId.present) {
      map['program_id'] = Variable<int>(programId.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    if (chunkIndex.present) {
      map['chunk_index'] = Variable<int>(chunkIndex.value);
    }
    if (globalOrder.present) {
      map['global_order'] = Variable<int>(globalOrder.value);
    }
    if (startSec.present) {
      map['start_sec'] = Variable<int>(startSec.value);
    }
    if (endSec.present) {
      map['end_sec'] = Variable<int>(endSec.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (keyPointsJson.present) {
      map['key_points_json'] = Variable<String>(keyPointsJson.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChunksCompanion(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('sourceId: $sourceId, ')
          ..write('chunkIndex: $chunkIndex, ')
          ..write('globalOrder: $globalOrder, ')
          ..write('startSec: $startSec, ')
          ..write('endSec: $endSec, ')
          ..write('title: $title, ')
          ..write('keyPointsJson: $keyPointsJson, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $WeeklyQuizzesTable extends WeeklyQuizzes
    with TableInfo<$WeeklyQuizzesTable, WeeklyQuiz> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeeklyQuizzesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<int> programId = GeneratedColumn<int>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES programs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _quizDateMeta = const VerificationMeta(
    'quizDate',
  );
  @override
  late final GeneratedColumn<String> quizDate = GeneratedColumn<String>(
    'quiz_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _coveredChunkIdsJsonMeta =
      const VerificationMeta('coveredChunkIdsJson');
  @override
  late final GeneratedColumn<String> coveredChunkIdsJson =
      GeneratedColumn<String>(
        'covered_chunk_ids_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    programId,
    quizDate,
    coveredChunkIdsJson,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weekly_quizzes';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeeklyQuiz> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('quiz_date')) {
      context.handle(
        _quizDateMeta,
        quizDate.isAcceptableOrUnknown(data['quiz_date']!, _quizDateMeta),
      );
    } else if (isInserting) {
      context.missing(_quizDateMeta);
    }
    if (data.containsKey('covered_chunk_ids_json')) {
      context.handle(
        _coveredChunkIdsJsonMeta,
        coveredChunkIdsJson.isAcceptableOrUnknown(
          data['covered_chunk_ids_json']!,
          _coveredChunkIdsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_coveredChunkIdsJsonMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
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
  WeeklyQuiz map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeeklyQuiz(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}program_id'],
      )!,
      quizDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quiz_date'],
      )!,
      coveredChunkIdsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}covered_chunk_ids_json'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $WeeklyQuizzesTable createAlias(String alias) {
    return $WeeklyQuizzesTable(attachedDatabase, alias);
  }
}

class WeeklyQuiz extends DataClass implements Insertable<WeeklyQuiz> {
  final int id;
  final int programId;
  final String quizDate;
  final String coveredChunkIdsJson;
  final String status;
  final DateTime createdAt;
  const WeeklyQuiz({
    required this.id,
    required this.programId,
    required this.quizDate,
    required this.coveredChunkIdsJson,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['program_id'] = Variable<int>(programId);
    map['quiz_date'] = Variable<String>(quizDate);
    map['covered_chunk_ids_json'] = Variable<String>(coveredChunkIdsJson);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  WeeklyQuizzesCompanion toCompanion(bool nullToAbsent) {
    return WeeklyQuizzesCompanion(
      id: Value(id),
      programId: Value(programId),
      quizDate: Value(quizDate),
      coveredChunkIdsJson: Value(coveredChunkIdsJson),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory WeeklyQuiz.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeeklyQuiz(
      id: serializer.fromJson<int>(json['id']),
      programId: serializer.fromJson<int>(json['programId']),
      quizDate: serializer.fromJson<String>(json['quizDate']),
      coveredChunkIdsJson: serializer.fromJson<String>(
        json['coveredChunkIdsJson'],
      ),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'programId': serializer.toJson<int>(programId),
      'quizDate': serializer.toJson<String>(quizDate),
      'coveredChunkIdsJson': serializer.toJson<String>(coveredChunkIdsJson),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  WeeklyQuiz copyWith({
    int? id,
    int? programId,
    String? quizDate,
    String? coveredChunkIdsJson,
    String? status,
    DateTime? createdAt,
  }) => WeeklyQuiz(
    id: id ?? this.id,
    programId: programId ?? this.programId,
    quizDate: quizDate ?? this.quizDate,
    coveredChunkIdsJson: coveredChunkIdsJson ?? this.coveredChunkIdsJson,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  WeeklyQuiz copyWithCompanion(WeeklyQuizzesCompanion data) {
    return WeeklyQuiz(
      id: data.id.present ? data.id.value : this.id,
      programId: data.programId.present ? data.programId.value : this.programId,
      quizDate: data.quizDate.present ? data.quizDate.value : this.quizDate,
      coveredChunkIdsJson: data.coveredChunkIdsJson.present
          ? data.coveredChunkIdsJson.value
          : this.coveredChunkIdsJson,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeeklyQuiz(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('quizDate: $quizDate, ')
          ..write('coveredChunkIdsJson: $coveredChunkIdsJson, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    programId,
    quizDate,
    coveredChunkIdsJson,
    status,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeeklyQuiz &&
          other.id == this.id &&
          other.programId == this.programId &&
          other.quizDate == this.quizDate &&
          other.coveredChunkIdsJson == this.coveredChunkIdsJson &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class WeeklyQuizzesCompanion extends UpdateCompanion<WeeklyQuiz> {
  final Value<int> id;
  final Value<int> programId;
  final Value<String> quizDate;
  final Value<String> coveredChunkIdsJson;
  final Value<String> status;
  final Value<DateTime> createdAt;
  const WeeklyQuizzesCompanion({
    this.id = const Value.absent(),
    this.programId = const Value.absent(),
    this.quizDate = const Value.absent(),
    this.coveredChunkIdsJson = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  WeeklyQuizzesCompanion.insert({
    this.id = const Value.absent(),
    required int programId,
    required String quizDate,
    required String coveredChunkIdsJson,
    this.status = const Value.absent(),
    required DateTime createdAt,
  }) : programId = Value(programId),
       quizDate = Value(quizDate),
       coveredChunkIdsJson = Value(coveredChunkIdsJson),
       createdAt = Value(createdAt);
  static Insertable<WeeklyQuiz> custom({
    Expression<int>? id,
    Expression<int>? programId,
    Expression<String>? quizDate,
    Expression<String>? coveredChunkIdsJson,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programId != null) 'program_id': programId,
      if (quizDate != null) 'quiz_date': quizDate,
      if (coveredChunkIdsJson != null)
        'covered_chunk_ids_json': coveredChunkIdsJson,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  WeeklyQuizzesCompanion copyWith({
    Value<int>? id,
    Value<int>? programId,
    Value<String>? quizDate,
    Value<String>? coveredChunkIdsJson,
    Value<String>? status,
    Value<DateTime>? createdAt,
  }) {
    return WeeklyQuizzesCompanion(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      quizDate: quizDate ?? this.quizDate,
      coveredChunkIdsJson: coveredChunkIdsJson ?? this.coveredChunkIdsJson,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (programId.present) {
      map['program_id'] = Variable<int>(programId.value);
    }
    if (quizDate.present) {
      map['quiz_date'] = Variable<String>(quizDate.value);
    }
    if (coveredChunkIdsJson.present) {
      map['covered_chunk_ids_json'] = Variable<String>(
        coveredChunkIdsJson.value,
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeeklyQuizzesCompanion(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('quizDate: $quizDate, ')
          ..write('coveredChunkIdsJson: $coveredChunkIdsJson, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $QuestionsTable extends Questions
    with TableInfo<$QuestionsTable, Question> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuestionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _chunkIdMeta = const VerificationMeta(
    'chunkId',
  );
  @override
  late final GeneratedColumn<int> chunkId = GeneratedColumn<int>(
    'chunk_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chunks (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _weeklyQuizIdMeta = const VerificationMeta(
    'weeklyQuizId',
  );
  @override
  late final GeneratedColumn<int> weeklyQuizId = GeneratedColumn<int>(
    'weekly_quiz_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES weekly_quizzes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _questionTextMeta = const VerificationMeta(
    'questionText',
  );
  @override
  late final GeneratedColumn<String> questionText = GeneratedColumn<String>(
    'question_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _optionsJsonMeta = const VerificationMeta(
    'optionsJson',
  );
  @override
  late final GeneratedColumn<String> optionsJson = GeneratedColumn<String>(
    'options_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correctIndexMeta = const VerificationMeta(
    'correctIndex',
  );
  @override
  late final GeneratedColumn<int> correctIndex = GeneratedColumn<int>(
    'correct_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _explanationMeta = const VerificationMeta(
    'explanation',
  );
  @override
  late final GeneratedColumn<String> explanation = GeneratedColumn<String>(
    'explanation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    chunkId,
    weeklyQuizId,
    questionText,
    optionsJson,
    correctIndex,
    explanation,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'questions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Question> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('chunk_id')) {
      context.handle(
        _chunkIdMeta,
        chunkId.isAcceptableOrUnknown(data['chunk_id']!, _chunkIdMeta),
      );
    }
    if (data.containsKey('weekly_quiz_id')) {
      context.handle(
        _weeklyQuizIdMeta,
        weeklyQuizId.isAcceptableOrUnknown(
          data['weekly_quiz_id']!,
          _weeklyQuizIdMeta,
        ),
      );
    }
    if (data.containsKey('question_text')) {
      context.handle(
        _questionTextMeta,
        questionText.isAcceptableOrUnknown(
          data['question_text']!,
          _questionTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_questionTextMeta);
    }
    if (data.containsKey('options_json')) {
      context.handle(
        _optionsJsonMeta,
        optionsJson.isAcceptableOrUnknown(
          data['options_json']!,
          _optionsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_optionsJsonMeta);
    }
    if (data.containsKey('correct_index')) {
      context.handle(
        _correctIndexMeta,
        correctIndex.isAcceptableOrUnknown(
          data['correct_index']!,
          _correctIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_correctIndexMeta);
    }
    if (data.containsKey('explanation')) {
      context.handle(
        _explanationMeta,
        explanation.isAcceptableOrUnknown(
          data['explanation']!,
          _explanationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_explanationMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Question map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Question(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      chunkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chunk_id'],
      ),
      weeklyQuizId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_quiz_id'],
      ),
      questionText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}question_text'],
      )!,
      optionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}options_json'],
      )!,
      correctIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}correct_index'],
      )!,
      explanation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}explanation'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $QuestionsTable createAlias(String alias) {
    return $QuestionsTable(attachedDatabase, alias);
  }
}

class Question extends DataClass implements Insertable<Question> {
  final int id;
  final int? chunkId;
  final int? weeklyQuizId;
  final String questionText;
  final String optionsJson;
  final int correctIndex;
  final String explanation;
  final int sortOrder;
  const Question({
    required this.id,
    this.chunkId,
    this.weeklyQuizId,
    required this.questionText,
    required this.optionsJson,
    required this.correctIndex,
    required this.explanation,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || chunkId != null) {
      map['chunk_id'] = Variable<int>(chunkId);
    }
    if (!nullToAbsent || weeklyQuizId != null) {
      map['weekly_quiz_id'] = Variable<int>(weeklyQuizId);
    }
    map['question_text'] = Variable<String>(questionText);
    map['options_json'] = Variable<String>(optionsJson);
    map['correct_index'] = Variable<int>(correctIndex);
    map['explanation'] = Variable<String>(explanation);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  QuestionsCompanion toCompanion(bool nullToAbsent) {
    return QuestionsCompanion(
      id: Value(id),
      chunkId: chunkId == null && nullToAbsent
          ? const Value.absent()
          : Value(chunkId),
      weeklyQuizId: weeklyQuizId == null && nullToAbsent
          ? const Value.absent()
          : Value(weeklyQuizId),
      questionText: Value(questionText),
      optionsJson: Value(optionsJson),
      correctIndex: Value(correctIndex),
      explanation: Value(explanation),
      sortOrder: Value(sortOrder),
    );
  }

  factory Question.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Question(
      id: serializer.fromJson<int>(json['id']),
      chunkId: serializer.fromJson<int?>(json['chunkId']),
      weeklyQuizId: serializer.fromJson<int?>(json['weeklyQuizId']),
      questionText: serializer.fromJson<String>(json['questionText']),
      optionsJson: serializer.fromJson<String>(json['optionsJson']),
      correctIndex: serializer.fromJson<int>(json['correctIndex']),
      explanation: serializer.fromJson<String>(json['explanation']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'chunkId': serializer.toJson<int?>(chunkId),
      'weeklyQuizId': serializer.toJson<int?>(weeklyQuizId),
      'questionText': serializer.toJson<String>(questionText),
      'optionsJson': serializer.toJson<String>(optionsJson),
      'correctIndex': serializer.toJson<int>(correctIndex),
      'explanation': serializer.toJson<String>(explanation),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  Question copyWith({
    int? id,
    Value<int?> chunkId = const Value.absent(),
    Value<int?> weeklyQuizId = const Value.absent(),
    String? questionText,
    String? optionsJson,
    int? correctIndex,
    String? explanation,
    int? sortOrder,
  }) => Question(
    id: id ?? this.id,
    chunkId: chunkId.present ? chunkId.value : this.chunkId,
    weeklyQuizId: weeklyQuizId.present ? weeklyQuizId.value : this.weeklyQuizId,
    questionText: questionText ?? this.questionText,
    optionsJson: optionsJson ?? this.optionsJson,
    correctIndex: correctIndex ?? this.correctIndex,
    explanation: explanation ?? this.explanation,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  Question copyWithCompanion(QuestionsCompanion data) {
    return Question(
      id: data.id.present ? data.id.value : this.id,
      chunkId: data.chunkId.present ? data.chunkId.value : this.chunkId,
      weeklyQuizId: data.weeklyQuizId.present
          ? data.weeklyQuizId.value
          : this.weeklyQuizId,
      questionText: data.questionText.present
          ? data.questionText.value
          : this.questionText,
      optionsJson: data.optionsJson.present
          ? data.optionsJson.value
          : this.optionsJson,
      correctIndex: data.correctIndex.present
          ? data.correctIndex.value
          : this.correctIndex,
      explanation: data.explanation.present
          ? data.explanation.value
          : this.explanation,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Question(')
          ..write('id: $id, ')
          ..write('chunkId: $chunkId, ')
          ..write('weeklyQuizId: $weeklyQuizId, ')
          ..write('questionText: $questionText, ')
          ..write('optionsJson: $optionsJson, ')
          ..write('correctIndex: $correctIndex, ')
          ..write('explanation: $explanation, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    chunkId,
    weeklyQuizId,
    questionText,
    optionsJson,
    correctIndex,
    explanation,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Question &&
          other.id == this.id &&
          other.chunkId == this.chunkId &&
          other.weeklyQuizId == this.weeklyQuizId &&
          other.questionText == this.questionText &&
          other.optionsJson == this.optionsJson &&
          other.correctIndex == this.correctIndex &&
          other.explanation == this.explanation &&
          other.sortOrder == this.sortOrder);
}

class QuestionsCompanion extends UpdateCompanion<Question> {
  final Value<int> id;
  final Value<int?> chunkId;
  final Value<int?> weeklyQuizId;
  final Value<String> questionText;
  final Value<String> optionsJson;
  final Value<int> correctIndex;
  final Value<String> explanation;
  final Value<int> sortOrder;
  const QuestionsCompanion({
    this.id = const Value.absent(),
    this.chunkId = const Value.absent(),
    this.weeklyQuizId = const Value.absent(),
    this.questionText = const Value.absent(),
    this.optionsJson = const Value.absent(),
    this.correctIndex = const Value.absent(),
    this.explanation = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  QuestionsCompanion.insert({
    this.id = const Value.absent(),
    this.chunkId = const Value.absent(),
    this.weeklyQuizId = const Value.absent(),
    required String questionText,
    required String optionsJson,
    required int correctIndex,
    required String explanation,
    required int sortOrder,
  }) : questionText = Value(questionText),
       optionsJson = Value(optionsJson),
       correctIndex = Value(correctIndex),
       explanation = Value(explanation),
       sortOrder = Value(sortOrder);
  static Insertable<Question> custom({
    Expression<int>? id,
    Expression<int>? chunkId,
    Expression<int>? weeklyQuizId,
    Expression<String>? questionText,
    Expression<String>? optionsJson,
    Expression<int>? correctIndex,
    Expression<String>? explanation,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chunkId != null) 'chunk_id': chunkId,
      if (weeklyQuizId != null) 'weekly_quiz_id': weeklyQuizId,
      if (questionText != null) 'question_text': questionText,
      if (optionsJson != null) 'options_json': optionsJson,
      if (correctIndex != null) 'correct_index': correctIndex,
      if (explanation != null) 'explanation': explanation,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  QuestionsCompanion copyWith({
    Value<int>? id,
    Value<int?>? chunkId,
    Value<int?>? weeklyQuizId,
    Value<String>? questionText,
    Value<String>? optionsJson,
    Value<int>? correctIndex,
    Value<String>? explanation,
    Value<int>? sortOrder,
  }) {
    return QuestionsCompanion(
      id: id ?? this.id,
      chunkId: chunkId ?? this.chunkId,
      weeklyQuizId: weeklyQuizId ?? this.weeklyQuizId,
      questionText: questionText ?? this.questionText,
      optionsJson: optionsJson ?? this.optionsJson,
      correctIndex: correctIndex ?? this.correctIndex,
      explanation: explanation ?? this.explanation,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (chunkId.present) {
      map['chunk_id'] = Variable<int>(chunkId.value);
    }
    if (weeklyQuizId.present) {
      map['weekly_quiz_id'] = Variable<int>(weeklyQuizId.value);
    }
    if (questionText.present) {
      map['question_text'] = Variable<String>(questionText.value);
    }
    if (optionsJson.present) {
      map['options_json'] = Variable<String>(optionsJson.value);
    }
    if (correctIndex.present) {
      map['correct_index'] = Variable<int>(correctIndex.value);
    }
    if (explanation.present) {
      map['explanation'] = Variable<String>(explanation.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuestionsCompanion(')
          ..write('id: $id, ')
          ..write('chunkId: $chunkId, ')
          ..write('weeklyQuizId: $weeklyQuizId, ')
          ..write('questionText: $questionText, ')
          ..write('optionsJson: $optionsJson, ')
          ..write('correctIndex: $correctIndex, ')
          ..write('explanation: $explanation, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $DayRecordsTable extends DayRecords
    with TableInfo<$DayRecordsTable, DayRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DayRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<int> programId = GeneratedColumn<int>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES programs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dateYmdMeta = const VerificationMeta(
    'dateYmd',
  );
  @override
  late final GeneratedColumn<String> dateYmd = GeneratedColumn<String>(
    'date_ymd',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assignedChunkIdMeta = const VerificationMeta(
    'assignedChunkId',
  );
  @override
  late final GeneratedColumn<int> assignedChunkId = GeneratedColumn<int>(
    'assigned_chunk_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chunks (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _weeklyQuizIdMeta = const VerificationMeta(
    'weeklyQuizId',
  );
  @override
  late final GeneratedColumn<int> weeklyQuizId = GeneratedColumn<int>(
    'weekly_quiz_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES weekly_quizzes (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _playbackPositionSecMeta =
      const VerificationMeta('playbackPositionSec');
  @override
  late final GeneratedColumn<int> playbackPositionSec = GeneratedColumn<int>(
    'playback_position_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _listenedAtMeta = const VerificationMeta(
    'listenedAt',
  );
  @override
  late final GeneratedColumn<DateTime> listenedAt = GeneratedColumn<DateTime>(
    'listened_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _quizAnsweredAtMeta = const VerificationMeta(
    'quizAnsweredAt',
  );
  @override
  late final GeneratedColumn<DateTime> quizAnsweredAt =
      GeneratedColumn<DateTime>(
        'quiz_answered_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _answersJsonMeta = const VerificationMeta(
    'answersJson',
  );
  @override
  late final GeneratedColumn<String> answersJson = GeneratedColumn<String>(
    'answers_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<int> score = GeneratedColumn<int>(
    'score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalQuestionsMeta = const VerificationMeta(
    'totalQuestions',
  );
  @override
  late final GeneratedColumn<int> totalQuestions = GeneratedColumn<int>(
    'total_questions',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    programId,
    dateYmd,
    assignedChunkId,
    weeklyQuizId,
    playbackPositionSec,
    listenedAt,
    quizAnsweredAt,
    answersJson,
    score,
    totalQuestions,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'day_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<DayRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('date_ymd')) {
      context.handle(
        _dateYmdMeta,
        dateYmd.isAcceptableOrUnknown(data['date_ymd']!, _dateYmdMeta),
      );
    } else if (isInserting) {
      context.missing(_dateYmdMeta);
    }
    if (data.containsKey('assigned_chunk_id')) {
      context.handle(
        _assignedChunkIdMeta,
        assignedChunkId.isAcceptableOrUnknown(
          data['assigned_chunk_id']!,
          _assignedChunkIdMeta,
        ),
      );
    }
    if (data.containsKey('weekly_quiz_id')) {
      context.handle(
        _weeklyQuizIdMeta,
        weeklyQuizId.isAcceptableOrUnknown(
          data['weekly_quiz_id']!,
          _weeklyQuizIdMeta,
        ),
      );
    }
    if (data.containsKey('playback_position_sec')) {
      context.handle(
        _playbackPositionSecMeta,
        playbackPositionSec.isAcceptableOrUnknown(
          data['playback_position_sec']!,
          _playbackPositionSecMeta,
        ),
      );
    }
    if (data.containsKey('listened_at')) {
      context.handle(
        _listenedAtMeta,
        listenedAt.isAcceptableOrUnknown(data['listened_at']!, _listenedAtMeta),
      );
    }
    if (data.containsKey('quiz_answered_at')) {
      context.handle(
        _quizAnsweredAtMeta,
        quizAnsweredAt.isAcceptableOrUnknown(
          data['quiz_answered_at']!,
          _quizAnsweredAtMeta,
        ),
      );
    }
    if (data.containsKey('answers_json')) {
      context.handle(
        _answersJsonMeta,
        answersJson.isAcceptableOrUnknown(
          data['answers_json']!,
          _answersJsonMeta,
        ),
      );
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    }
    if (data.containsKey('total_questions')) {
      context.handle(
        _totalQuestionsMeta,
        totalQuestions.isAcceptableOrUnknown(
          data['total_questions']!,
          _totalQuestionsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {programId, dateYmd},
  ];
  @override
  DayRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DayRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}program_id'],
      )!,
      dateYmd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_ymd'],
      )!,
      assignedChunkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}assigned_chunk_id'],
      ),
      weeklyQuizId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_quiz_id'],
      ),
      playbackPositionSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}playback_position_sec'],
      )!,
      listenedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}listened_at'],
      ),
      quizAnsweredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}quiz_answered_at'],
      ),
      answersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answers_json'],
      ),
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score'],
      ),
      totalQuestions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_questions'],
      ),
    );
  }

  @override
  $DayRecordsTable createAlias(String alias) {
    return $DayRecordsTable(attachedDatabase, alias);
  }
}

class DayRecord extends DataClass implements Insertable<DayRecord> {
  final int id;
  final int programId;
  final String dateYmd;
  final int? assignedChunkId;
  final int? weeklyQuizId;
  final int playbackPositionSec;
  final DateTime? listenedAt;
  final DateTime? quizAnsweredAt;
  final String? answersJson;
  final int? score;
  final int? totalQuestions;
  const DayRecord({
    required this.id,
    required this.programId,
    required this.dateYmd,
    this.assignedChunkId,
    this.weeklyQuizId,
    required this.playbackPositionSec,
    this.listenedAt,
    this.quizAnsweredAt,
    this.answersJson,
    this.score,
    this.totalQuestions,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['program_id'] = Variable<int>(programId);
    map['date_ymd'] = Variable<String>(dateYmd);
    if (!nullToAbsent || assignedChunkId != null) {
      map['assigned_chunk_id'] = Variable<int>(assignedChunkId);
    }
    if (!nullToAbsent || weeklyQuizId != null) {
      map['weekly_quiz_id'] = Variable<int>(weeklyQuizId);
    }
    map['playback_position_sec'] = Variable<int>(playbackPositionSec);
    if (!nullToAbsent || listenedAt != null) {
      map['listened_at'] = Variable<DateTime>(listenedAt);
    }
    if (!nullToAbsent || quizAnsweredAt != null) {
      map['quiz_answered_at'] = Variable<DateTime>(quizAnsweredAt);
    }
    if (!nullToAbsent || answersJson != null) {
      map['answers_json'] = Variable<String>(answersJson);
    }
    if (!nullToAbsent || score != null) {
      map['score'] = Variable<int>(score);
    }
    if (!nullToAbsent || totalQuestions != null) {
      map['total_questions'] = Variable<int>(totalQuestions);
    }
    return map;
  }

  DayRecordsCompanion toCompanion(bool nullToAbsent) {
    return DayRecordsCompanion(
      id: Value(id),
      programId: Value(programId),
      dateYmd: Value(dateYmd),
      assignedChunkId: assignedChunkId == null && nullToAbsent
          ? const Value.absent()
          : Value(assignedChunkId),
      weeklyQuizId: weeklyQuizId == null && nullToAbsent
          ? const Value.absent()
          : Value(weeklyQuizId),
      playbackPositionSec: Value(playbackPositionSec),
      listenedAt: listenedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(listenedAt),
      quizAnsweredAt: quizAnsweredAt == null && nullToAbsent
          ? const Value.absent()
          : Value(quizAnsweredAt),
      answersJson: answersJson == null && nullToAbsent
          ? const Value.absent()
          : Value(answersJson),
      score: score == null && nullToAbsent
          ? const Value.absent()
          : Value(score),
      totalQuestions: totalQuestions == null && nullToAbsent
          ? const Value.absent()
          : Value(totalQuestions),
    );
  }

  factory DayRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DayRecord(
      id: serializer.fromJson<int>(json['id']),
      programId: serializer.fromJson<int>(json['programId']),
      dateYmd: serializer.fromJson<String>(json['dateYmd']),
      assignedChunkId: serializer.fromJson<int?>(json['assignedChunkId']),
      weeklyQuizId: serializer.fromJson<int?>(json['weeklyQuizId']),
      playbackPositionSec: serializer.fromJson<int>(
        json['playbackPositionSec'],
      ),
      listenedAt: serializer.fromJson<DateTime?>(json['listenedAt']),
      quizAnsweredAt: serializer.fromJson<DateTime?>(json['quizAnsweredAt']),
      answersJson: serializer.fromJson<String?>(json['answersJson']),
      score: serializer.fromJson<int?>(json['score']),
      totalQuestions: serializer.fromJson<int?>(json['totalQuestions']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'programId': serializer.toJson<int>(programId),
      'dateYmd': serializer.toJson<String>(dateYmd),
      'assignedChunkId': serializer.toJson<int?>(assignedChunkId),
      'weeklyQuizId': serializer.toJson<int?>(weeklyQuizId),
      'playbackPositionSec': serializer.toJson<int>(playbackPositionSec),
      'listenedAt': serializer.toJson<DateTime?>(listenedAt),
      'quizAnsweredAt': serializer.toJson<DateTime?>(quizAnsweredAt),
      'answersJson': serializer.toJson<String?>(answersJson),
      'score': serializer.toJson<int?>(score),
      'totalQuestions': serializer.toJson<int?>(totalQuestions),
    };
  }

  DayRecord copyWith({
    int? id,
    int? programId,
    String? dateYmd,
    Value<int?> assignedChunkId = const Value.absent(),
    Value<int?> weeklyQuizId = const Value.absent(),
    int? playbackPositionSec,
    Value<DateTime?> listenedAt = const Value.absent(),
    Value<DateTime?> quizAnsweredAt = const Value.absent(),
    Value<String?> answersJson = const Value.absent(),
    Value<int?> score = const Value.absent(),
    Value<int?> totalQuestions = const Value.absent(),
  }) => DayRecord(
    id: id ?? this.id,
    programId: programId ?? this.programId,
    dateYmd: dateYmd ?? this.dateYmd,
    assignedChunkId: assignedChunkId.present
        ? assignedChunkId.value
        : this.assignedChunkId,
    weeklyQuizId: weeklyQuizId.present ? weeklyQuizId.value : this.weeklyQuizId,
    playbackPositionSec: playbackPositionSec ?? this.playbackPositionSec,
    listenedAt: listenedAt.present ? listenedAt.value : this.listenedAt,
    quizAnsweredAt: quizAnsweredAt.present
        ? quizAnsweredAt.value
        : this.quizAnsweredAt,
    answersJson: answersJson.present ? answersJson.value : this.answersJson,
    score: score.present ? score.value : this.score,
    totalQuestions: totalQuestions.present
        ? totalQuestions.value
        : this.totalQuestions,
  );
  DayRecord copyWithCompanion(DayRecordsCompanion data) {
    return DayRecord(
      id: data.id.present ? data.id.value : this.id,
      programId: data.programId.present ? data.programId.value : this.programId,
      dateYmd: data.dateYmd.present ? data.dateYmd.value : this.dateYmd,
      assignedChunkId: data.assignedChunkId.present
          ? data.assignedChunkId.value
          : this.assignedChunkId,
      weeklyQuizId: data.weeklyQuizId.present
          ? data.weeklyQuizId.value
          : this.weeklyQuizId,
      playbackPositionSec: data.playbackPositionSec.present
          ? data.playbackPositionSec.value
          : this.playbackPositionSec,
      listenedAt: data.listenedAt.present
          ? data.listenedAt.value
          : this.listenedAt,
      quizAnsweredAt: data.quizAnsweredAt.present
          ? data.quizAnsweredAt.value
          : this.quizAnsweredAt,
      answersJson: data.answersJson.present
          ? data.answersJson.value
          : this.answersJson,
      score: data.score.present ? data.score.value : this.score,
      totalQuestions: data.totalQuestions.present
          ? data.totalQuestions.value
          : this.totalQuestions,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DayRecord(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('dateYmd: $dateYmd, ')
          ..write('assignedChunkId: $assignedChunkId, ')
          ..write('weeklyQuizId: $weeklyQuizId, ')
          ..write('playbackPositionSec: $playbackPositionSec, ')
          ..write('listenedAt: $listenedAt, ')
          ..write('quizAnsweredAt: $quizAnsweredAt, ')
          ..write('answersJson: $answersJson, ')
          ..write('score: $score, ')
          ..write('totalQuestions: $totalQuestions')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    programId,
    dateYmd,
    assignedChunkId,
    weeklyQuizId,
    playbackPositionSec,
    listenedAt,
    quizAnsweredAt,
    answersJson,
    score,
    totalQuestions,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DayRecord &&
          other.id == this.id &&
          other.programId == this.programId &&
          other.dateYmd == this.dateYmd &&
          other.assignedChunkId == this.assignedChunkId &&
          other.weeklyQuizId == this.weeklyQuizId &&
          other.playbackPositionSec == this.playbackPositionSec &&
          other.listenedAt == this.listenedAt &&
          other.quizAnsweredAt == this.quizAnsweredAt &&
          other.answersJson == this.answersJson &&
          other.score == this.score &&
          other.totalQuestions == this.totalQuestions);
}

class DayRecordsCompanion extends UpdateCompanion<DayRecord> {
  final Value<int> id;
  final Value<int> programId;
  final Value<String> dateYmd;
  final Value<int?> assignedChunkId;
  final Value<int?> weeklyQuizId;
  final Value<int> playbackPositionSec;
  final Value<DateTime?> listenedAt;
  final Value<DateTime?> quizAnsweredAt;
  final Value<String?> answersJson;
  final Value<int?> score;
  final Value<int?> totalQuestions;
  const DayRecordsCompanion({
    this.id = const Value.absent(),
    this.programId = const Value.absent(),
    this.dateYmd = const Value.absent(),
    this.assignedChunkId = const Value.absent(),
    this.weeklyQuizId = const Value.absent(),
    this.playbackPositionSec = const Value.absent(),
    this.listenedAt = const Value.absent(),
    this.quizAnsweredAt = const Value.absent(),
    this.answersJson = const Value.absent(),
    this.score = const Value.absent(),
    this.totalQuestions = const Value.absent(),
  });
  DayRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int programId,
    required String dateYmd,
    this.assignedChunkId = const Value.absent(),
    this.weeklyQuizId = const Value.absent(),
    this.playbackPositionSec = const Value.absent(),
    this.listenedAt = const Value.absent(),
    this.quizAnsweredAt = const Value.absent(),
    this.answersJson = const Value.absent(),
    this.score = const Value.absent(),
    this.totalQuestions = const Value.absent(),
  }) : programId = Value(programId),
       dateYmd = Value(dateYmd);
  static Insertable<DayRecord> custom({
    Expression<int>? id,
    Expression<int>? programId,
    Expression<String>? dateYmd,
    Expression<int>? assignedChunkId,
    Expression<int>? weeklyQuizId,
    Expression<int>? playbackPositionSec,
    Expression<DateTime>? listenedAt,
    Expression<DateTime>? quizAnsweredAt,
    Expression<String>? answersJson,
    Expression<int>? score,
    Expression<int>? totalQuestions,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programId != null) 'program_id': programId,
      if (dateYmd != null) 'date_ymd': dateYmd,
      if (assignedChunkId != null) 'assigned_chunk_id': assignedChunkId,
      if (weeklyQuizId != null) 'weekly_quiz_id': weeklyQuizId,
      if (playbackPositionSec != null)
        'playback_position_sec': playbackPositionSec,
      if (listenedAt != null) 'listened_at': listenedAt,
      if (quizAnsweredAt != null) 'quiz_answered_at': quizAnsweredAt,
      if (answersJson != null) 'answers_json': answersJson,
      if (score != null) 'score': score,
      if (totalQuestions != null) 'total_questions': totalQuestions,
    });
  }

  DayRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? programId,
    Value<String>? dateYmd,
    Value<int?>? assignedChunkId,
    Value<int?>? weeklyQuizId,
    Value<int>? playbackPositionSec,
    Value<DateTime?>? listenedAt,
    Value<DateTime?>? quizAnsweredAt,
    Value<String?>? answersJson,
    Value<int?>? score,
    Value<int?>? totalQuestions,
  }) {
    return DayRecordsCompanion(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      dateYmd: dateYmd ?? this.dateYmd,
      assignedChunkId: assignedChunkId ?? this.assignedChunkId,
      weeklyQuizId: weeklyQuizId ?? this.weeklyQuizId,
      playbackPositionSec: playbackPositionSec ?? this.playbackPositionSec,
      listenedAt: listenedAt ?? this.listenedAt,
      quizAnsweredAt: quizAnsweredAt ?? this.quizAnsweredAt,
      answersJson: answersJson ?? this.answersJson,
      score: score ?? this.score,
      totalQuestions: totalQuestions ?? this.totalQuestions,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (programId.present) {
      map['program_id'] = Variable<int>(programId.value);
    }
    if (dateYmd.present) {
      map['date_ymd'] = Variable<String>(dateYmd.value);
    }
    if (assignedChunkId.present) {
      map['assigned_chunk_id'] = Variable<int>(assignedChunkId.value);
    }
    if (weeklyQuizId.present) {
      map['weekly_quiz_id'] = Variable<int>(weeklyQuizId.value);
    }
    if (playbackPositionSec.present) {
      map['playback_position_sec'] = Variable<int>(playbackPositionSec.value);
    }
    if (listenedAt.present) {
      map['listened_at'] = Variable<DateTime>(listenedAt.value);
    }
    if (quizAnsweredAt.present) {
      map['quiz_answered_at'] = Variable<DateTime>(quizAnsweredAt.value);
    }
    if (answersJson.present) {
      map['answers_json'] = Variable<String>(answersJson.value);
    }
    if (score.present) {
      map['score'] = Variable<int>(score.value);
    }
    if (totalQuestions.present) {
      map['total_questions'] = Variable<int>(totalQuestions.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DayRecordsCompanion(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('dateYmd: $dateYmd, ')
          ..write('assignedChunkId: $assignedChunkId, ')
          ..write('weeklyQuizId: $weeklyQuizId, ')
          ..write('playbackPositionSec: $playbackPositionSec, ')
          ..write('listenedAt: $listenedAt, ')
          ..write('quizAnsweredAt: $quizAnsweredAt, ')
          ..write('answersJson: $answersJson, ')
          ..write('score: $score, ')
          ..write('totalQuestions: $totalQuestions')
          ..write(')'))
        .toString();
  }
}

class $IngestionJobsTable extends IngestionJobs
    with TableInfo<$IngestionJobsTable, IngestionJob> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IngestionJobsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<int> programId = GeneratedColumn<int>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES programs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sources (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _weeklyQuizDateMeta = const VerificationMeta(
    'weeklyQuizDate',
  );
  @override
  late final GeneratedColumn<String> weeklyQuizDate = GeneratedColumn<String>(
    'weekly_quiz_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _jobTypeMeta = const VerificationMeta(
    'jobType',
  );
  @override
  late final GeneratedColumn<String> jobType = GeneratedColumn<String>(
    'job_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('queued'),
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nextRetryAtMeta = const VerificationMeta(
    'nextRetryAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextRetryAt = GeneratedColumn<DateTime>(
    'next_retry_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    programId,
    sourceId,
    weeklyQuizDate,
    jobType,
    status,
    attempts,
    nextRetryAt,
    lastError,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ingestion_jobs';
  @override
  VerificationContext validateIntegrity(
    Insertable<IngestionJob> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    }
    if (data.containsKey('weekly_quiz_date')) {
      context.handle(
        _weeklyQuizDateMeta,
        weeklyQuizDate.isAcceptableOrUnknown(
          data['weekly_quiz_date']!,
          _weeklyQuizDateMeta,
        ),
      );
    }
    if (data.containsKey('job_type')) {
      context.handle(
        _jobTypeMeta,
        jobType.isAcceptableOrUnknown(data['job_type']!, _jobTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_jobTypeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('next_retry_at')) {
      context.handle(
        _nextRetryAtMeta,
        nextRetryAt.isAcceptableOrUnknown(
          data['next_retry_at']!,
          _nextRetryAtMeta,
        ),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IngestionJob map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IngestionJob(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}program_id'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      ),
      weeklyQuizDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weekly_quiz_date'],
      ),
      jobType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_type'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      nextRetryAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_retry_at'],
      ),
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $IngestionJobsTable createAlias(String alias) {
    return $IngestionJobsTable(attachedDatabase, alias);
  }
}

class IngestionJob extends DataClass implements Insertable<IngestionJob> {
  final int id;
  final int programId;
  final int? sourceId;
  final String? weeklyQuizDate;
  final String jobType;
  final String status;
  final int attempts;
  final DateTime? nextRetryAt;
  final String? lastError;
  final DateTime updatedAt;
  const IngestionJob({
    required this.id,
    required this.programId,
    this.sourceId,
    this.weeklyQuizDate,
    required this.jobType,
    required this.status,
    required this.attempts,
    this.nextRetryAt,
    this.lastError,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['program_id'] = Variable<int>(programId);
    if (!nullToAbsent || sourceId != null) {
      map['source_id'] = Variable<int>(sourceId);
    }
    if (!nullToAbsent || weeklyQuizDate != null) {
      map['weekly_quiz_date'] = Variable<String>(weeklyQuizDate);
    }
    map['job_type'] = Variable<String>(jobType);
    map['status'] = Variable<String>(status);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || nextRetryAt != null) {
      map['next_retry_at'] = Variable<DateTime>(nextRetryAt);
    }
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  IngestionJobsCompanion toCompanion(bool nullToAbsent) {
    return IngestionJobsCompanion(
      id: Value(id),
      programId: Value(programId),
      sourceId: sourceId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceId),
      weeklyQuizDate: weeklyQuizDate == null && nullToAbsent
          ? const Value.absent()
          : Value(weeklyQuizDate),
      jobType: Value(jobType),
      status: Value(status),
      attempts: Value(attempts),
      nextRetryAt: nextRetryAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextRetryAt),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      updatedAt: Value(updatedAt),
    );
  }

  factory IngestionJob.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IngestionJob(
      id: serializer.fromJson<int>(json['id']),
      programId: serializer.fromJson<int>(json['programId']),
      sourceId: serializer.fromJson<int?>(json['sourceId']),
      weeklyQuizDate: serializer.fromJson<String?>(json['weeklyQuizDate']),
      jobType: serializer.fromJson<String>(json['jobType']),
      status: serializer.fromJson<String>(json['status']),
      attempts: serializer.fromJson<int>(json['attempts']),
      nextRetryAt: serializer.fromJson<DateTime?>(json['nextRetryAt']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'programId': serializer.toJson<int>(programId),
      'sourceId': serializer.toJson<int?>(sourceId),
      'weeklyQuizDate': serializer.toJson<String?>(weeklyQuizDate),
      'jobType': serializer.toJson<String>(jobType),
      'status': serializer.toJson<String>(status),
      'attempts': serializer.toJson<int>(attempts),
      'nextRetryAt': serializer.toJson<DateTime?>(nextRetryAt),
      'lastError': serializer.toJson<String?>(lastError),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  IngestionJob copyWith({
    int? id,
    int? programId,
    Value<int?> sourceId = const Value.absent(),
    Value<String?> weeklyQuizDate = const Value.absent(),
    String? jobType,
    String? status,
    int? attempts,
    Value<DateTime?> nextRetryAt = const Value.absent(),
    Value<String?> lastError = const Value.absent(),
    DateTime? updatedAt,
  }) => IngestionJob(
    id: id ?? this.id,
    programId: programId ?? this.programId,
    sourceId: sourceId.present ? sourceId.value : this.sourceId,
    weeklyQuizDate: weeklyQuizDate.present
        ? weeklyQuizDate.value
        : this.weeklyQuizDate,
    jobType: jobType ?? this.jobType,
    status: status ?? this.status,
    attempts: attempts ?? this.attempts,
    nextRetryAt: nextRetryAt.present ? nextRetryAt.value : this.nextRetryAt,
    lastError: lastError.present ? lastError.value : this.lastError,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  IngestionJob copyWithCompanion(IngestionJobsCompanion data) {
    return IngestionJob(
      id: data.id.present ? data.id.value : this.id,
      programId: data.programId.present ? data.programId.value : this.programId,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      weeklyQuizDate: data.weeklyQuizDate.present
          ? data.weeklyQuizDate.value
          : this.weeklyQuizDate,
      jobType: data.jobType.present ? data.jobType.value : this.jobType,
      status: data.status.present ? data.status.value : this.status,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      nextRetryAt: data.nextRetryAt.present
          ? data.nextRetryAt.value
          : this.nextRetryAt,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IngestionJob(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('sourceId: $sourceId, ')
          ..write('weeklyQuizDate: $weeklyQuizDate, ')
          ..write('jobType: $jobType, ')
          ..write('status: $status, ')
          ..write('attempts: $attempts, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('lastError: $lastError, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    programId,
    sourceId,
    weeklyQuizDate,
    jobType,
    status,
    attempts,
    nextRetryAt,
    lastError,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IngestionJob &&
          other.id == this.id &&
          other.programId == this.programId &&
          other.sourceId == this.sourceId &&
          other.weeklyQuizDate == this.weeklyQuizDate &&
          other.jobType == this.jobType &&
          other.status == this.status &&
          other.attempts == this.attempts &&
          other.nextRetryAt == this.nextRetryAt &&
          other.lastError == this.lastError &&
          other.updatedAt == this.updatedAt);
}

class IngestionJobsCompanion extends UpdateCompanion<IngestionJob> {
  final Value<int> id;
  final Value<int> programId;
  final Value<int?> sourceId;
  final Value<String?> weeklyQuizDate;
  final Value<String> jobType;
  final Value<String> status;
  final Value<int> attempts;
  final Value<DateTime?> nextRetryAt;
  final Value<String?> lastError;
  final Value<DateTime> updatedAt;
  const IngestionJobsCompanion({
    this.id = const Value.absent(),
    this.programId = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.weeklyQuizDate = const Value.absent(),
    this.jobType = const Value.absent(),
    this.status = const Value.absent(),
    this.attempts = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  IngestionJobsCompanion.insert({
    this.id = const Value.absent(),
    required int programId,
    this.sourceId = const Value.absent(),
    this.weeklyQuizDate = const Value.absent(),
    required String jobType,
    this.status = const Value.absent(),
    this.attempts = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime updatedAt,
  }) : programId = Value(programId),
       jobType = Value(jobType),
       updatedAt = Value(updatedAt);
  static Insertable<IngestionJob> custom({
    Expression<int>? id,
    Expression<int>? programId,
    Expression<int>? sourceId,
    Expression<String>? weeklyQuizDate,
    Expression<String>? jobType,
    Expression<String>? status,
    Expression<int>? attempts,
    Expression<DateTime>? nextRetryAt,
    Expression<String>? lastError,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programId != null) 'program_id': programId,
      if (sourceId != null) 'source_id': sourceId,
      if (weeklyQuizDate != null) 'weekly_quiz_date': weeklyQuizDate,
      if (jobType != null) 'job_type': jobType,
      if (status != null) 'status': status,
      if (attempts != null) 'attempts': attempts,
      if (nextRetryAt != null) 'next_retry_at': nextRetryAt,
      if (lastError != null) 'last_error': lastError,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  IngestionJobsCompanion copyWith({
    Value<int>? id,
    Value<int>? programId,
    Value<int?>? sourceId,
    Value<String?>? weeklyQuizDate,
    Value<String>? jobType,
    Value<String>? status,
    Value<int>? attempts,
    Value<DateTime?>? nextRetryAt,
    Value<String?>? lastError,
    Value<DateTime>? updatedAt,
  }) {
    return IngestionJobsCompanion(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      sourceId: sourceId ?? this.sourceId,
      weeklyQuizDate: weeklyQuizDate ?? this.weeklyQuizDate,
      jobType: jobType ?? this.jobType,
      status: status ?? this.status,
      attempts: attempts ?? this.attempts,
      nextRetryAt: nextRetryAt ?? this.nextRetryAt,
      lastError: lastError ?? this.lastError,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (programId.present) {
      map['program_id'] = Variable<int>(programId.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    if (weeklyQuizDate.present) {
      map['weekly_quiz_date'] = Variable<String>(weeklyQuizDate.value);
    }
    if (jobType.present) {
      map['job_type'] = Variable<String>(jobType.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (nextRetryAt.present) {
      map['next_retry_at'] = Variable<DateTime>(nextRetryAt.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IngestionJobsCompanion(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('sourceId: $sourceId, ')
          ..write('weeklyQuizDate: $weeklyQuizDate, ')
          ..write('jobType: $jobType, ')
          ..write('status: $status, ')
          ..write('attempts: $attempts, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('lastError: $lastError, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _onboardingCompletedMeta =
      const VerificationMeta('onboardingCompleted');
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
    'onboarding_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _activeProgramIdMeta = const VerificationMeta(
    'activeProgramId',
  );
  @override
  late final GeneratedColumn<int> activeProgramId = GeneratedColumn<int>(
    'active_program_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dailyVideoSecondsUsedMeta =
      const VerificationMeta('dailyVideoSecondsUsed');
  @override
  late final GeneratedColumn<int> dailyVideoSecondsUsed = GeneratedColumn<int>(
    'daily_video_seconds_used',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dailyVideoSecondsDateMeta =
      const VerificationMeta('dailyVideoSecondsDate');
  @override
  late final GeneratedColumn<String> dailyVideoSecondsDate =
      GeneratedColumn<String>(
        'daily_video_seconds_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    onboardingCompleted,
    themeMode,
    activeProgramId,
    dailyVideoSecondsUsed,
    dailyVideoSecondsDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
        _onboardingCompletedMeta,
        onboardingCompleted.isAcceptableOrUnknown(
          data['onboarding_completed']!,
          _onboardingCompletedMeta,
        ),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('active_program_id')) {
      context.handle(
        _activeProgramIdMeta,
        activeProgramId.isAcceptableOrUnknown(
          data['active_program_id']!,
          _activeProgramIdMeta,
        ),
      );
    }
    if (data.containsKey('daily_video_seconds_used')) {
      context.handle(
        _dailyVideoSecondsUsedMeta,
        dailyVideoSecondsUsed.isAcceptableOrUnknown(
          data['daily_video_seconds_used']!,
          _dailyVideoSecondsUsedMeta,
        ),
      );
    }
    if (data.containsKey('daily_video_seconds_date')) {
      context.handle(
        _dailyVideoSecondsDateMeta,
        dailyVideoSecondsDate.isAcceptableOrUnknown(
          data['daily_video_seconds_date']!,
          _dailyVideoSecondsDateMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      onboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_completed'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      activeProgramId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}active_program_id'],
      ),
      dailyVideoSecondsUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_video_seconds_used'],
      )!,
      dailyVideoSecondsDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}daily_video_seconds_date'],
      ),
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final int id;
  final bool onboardingCompleted;
  final String themeMode;
  final int? activeProgramId;
  final int dailyVideoSecondsUsed;
  final String? dailyVideoSecondsDate;
  const AppSetting({
    required this.id,
    required this.onboardingCompleted,
    required this.themeMode,
    this.activeProgramId,
    required this.dailyVideoSecondsUsed,
    this.dailyVideoSecondsDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    map['theme_mode'] = Variable<String>(themeMode);
    if (!nullToAbsent || activeProgramId != null) {
      map['active_program_id'] = Variable<int>(activeProgramId);
    }
    map['daily_video_seconds_used'] = Variable<int>(dailyVideoSecondsUsed);
    if (!nullToAbsent || dailyVideoSecondsDate != null) {
      map['daily_video_seconds_date'] = Variable<String>(dailyVideoSecondsDate);
    }
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      onboardingCompleted: Value(onboardingCompleted),
      themeMode: Value(themeMode),
      activeProgramId: activeProgramId == null && nullToAbsent
          ? const Value.absent()
          : Value(activeProgramId),
      dailyVideoSecondsUsed: Value(dailyVideoSecondsUsed),
      dailyVideoSecondsDate: dailyVideoSecondsDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyVideoSecondsDate),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      onboardingCompleted: serializer.fromJson<bool>(
        json['onboardingCompleted'],
      ),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      activeProgramId: serializer.fromJson<int?>(json['activeProgramId']),
      dailyVideoSecondsUsed: serializer.fromJson<int>(
        json['dailyVideoSecondsUsed'],
      ),
      dailyVideoSecondsDate: serializer.fromJson<String?>(
        json['dailyVideoSecondsDate'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
      'themeMode': serializer.toJson<String>(themeMode),
      'activeProgramId': serializer.toJson<int?>(activeProgramId),
      'dailyVideoSecondsUsed': serializer.toJson<int>(dailyVideoSecondsUsed),
      'dailyVideoSecondsDate': serializer.toJson<String?>(
        dailyVideoSecondsDate,
      ),
    };
  }

  AppSetting copyWith({
    int? id,
    bool? onboardingCompleted,
    String? themeMode,
    Value<int?> activeProgramId = const Value.absent(),
    int? dailyVideoSecondsUsed,
    Value<String?> dailyVideoSecondsDate = const Value.absent(),
  }) => AppSetting(
    id: id ?? this.id,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    themeMode: themeMode ?? this.themeMode,
    activeProgramId: activeProgramId.present
        ? activeProgramId.value
        : this.activeProgramId,
    dailyVideoSecondsUsed: dailyVideoSecondsUsed ?? this.dailyVideoSecondsUsed,
    dailyVideoSecondsDate: dailyVideoSecondsDate.present
        ? dailyVideoSecondsDate.value
        : this.dailyVideoSecondsDate,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      activeProgramId: data.activeProgramId.present
          ? data.activeProgramId.value
          : this.activeProgramId,
      dailyVideoSecondsUsed: data.dailyVideoSecondsUsed.present
          ? data.dailyVideoSecondsUsed.value
          : this.dailyVideoSecondsUsed,
      dailyVideoSecondsDate: data.dailyVideoSecondsDate.present
          ? data.dailyVideoSecondsDate.value
          : this.dailyVideoSecondsDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('themeMode: $themeMode, ')
          ..write('activeProgramId: $activeProgramId, ')
          ..write('dailyVideoSecondsUsed: $dailyVideoSecondsUsed, ')
          ..write('dailyVideoSecondsDate: $dailyVideoSecondsDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    onboardingCompleted,
    themeMode,
    activeProgramId,
    dailyVideoSecondsUsed,
    dailyVideoSecondsDate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.onboardingCompleted == this.onboardingCompleted &&
          other.themeMode == this.themeMode &&
          other.activeProgramId == this.activeProgramId &&
          other.dailyVideoSecondsUsed == this.dailyVideoSecondsUsed &&
          other.dailyVideoSecondsDate == this.dailyVideoSecondsDate);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<bool> onboardingCompleted;
  final Value<String> themeMode;
  final Value<int?> activeProgramId;
  final Value<int> dailyVideoSecondsUsed;
  final Value<String?> dailyVideoSecondsDate;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.activeProgramId = const Value.absent(),
    this.dailyVideoSecondsUsed = const Value.absent(),
    this.dailyVideoSecondsDate = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.activeProgramId = const Value.absent(),
    this.dailyVideoSecondsUsed = const Value.absent(),
    this.dailyVideoSecondsDate = const Value.absent(),
  });
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<bool>? onboardingCompleted,
    Expression<String>? themeMode,
    Expression<int>? activeProgramId,
    Expression<int>? dailyVideoSecondsUsed,
    Expression<String>? dailyVideoSecondsDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
      if (themeMode != null) 'theme_mode': themeMode,
      if (activeProgramId != null) 'active_program_id': activeProgramId,
      if (dailyVideoSecondsUsed != null)
        'daily_video_seconds_used': dailyVideoSecondsUsed,
      if (dailyVideoSecondsDate != null)
        'daily_video_seconds_date': dailyVideoSecondsDate,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<bool>? onboardingCompleted,
    Value<String>? themeMode,
    Value<int?>? activeProgramId,
    Value<int>? dailyVideoSecondsUsed,
    Value<String?>? dailyVideoSecondsDate,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      themeMode: themeMode ?? this.themeMode,
      activeProgramId: activeProgramId ?? this.activeProgramId,
      dailyVideoSecondsUsed:
          dailyVideoSecondsUsed ?? this.dailyVideoSecondsUsed,
      dailyVideoSecondsDate:
          dailyVideoSecondsDate ?? this.dailyVideoSecondsDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (activeProgramId.present) {
      map['active_program_id'] = Variable<int>(activeProgramId.value);
    }
    if (dailyVideoSecondsUsed.present) {
      map['daily_video_seconds_used'] = Variable<int>(
        dailyVideoSecondsUsed.value,
      );
    }
    if (dailyVideoSecondsDate.present) {
      map['daily_video_seconds_date'] = Variable<String>(
        dailyVideoSecondsDate.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('themeMode: $themeMode, ')
          ..write('activeProgramId: $activeProgramId, ')
          ..write('dailyVideoSecondsUsed: $dailyVideoSecondsUsed, ')
          ..write('dailyVideoSecondsDate: $dailyVideoSecondsDate')
          ..write(')'))
        .toString();
  }
}

class $ProgramDocumentsTable extends ProgramDocuments
    with TableInfo<$ProgramDocumentsTable, ProgramDocument> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgramDocumentsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<int> programId = GeneratedColumn<int>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES programs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _docRoleMeta = const VerificationMeta(
    'docRole',
  );
  @override
  late final GeneratedColumn<String> docRole = GeneratedColumn<String>(
    'doc_role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
    'origin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remoteFileIdMeta = const VerificationMeta(
    'remoteFileId',
  );
  @override
  late final GeneratedColumn<String> remoteFileId = GeneratedColumn<String>(
    'remote_file_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteFolderIdMeta = const VerificationMeta(
    'remoteFolderId',
  );
  @override
  late final GeneratedColumn<String> remoteFolderId = GeneratedColumn<String>(
    'remote_folder_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pageCountMeta = const VerificationMeta(
    'pageCount',
  );
  @override
  late final GeneratedColumn<int> pageCount = GeneratedColumn<int>(
    'page_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _outlineJsonMeta = const VerificationMeta(
    'outlineJson',
  );
  @override
  late final GeneratedColumn<String> outlineJson = GeneratedColumn<String>(
    'outline_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _firstPageExcerptMeta = const VerificationMeta(
    'firstPageExcerpt',
  );
  @override
  late final GeneratedColumn<String> firstPageExcerpt = GeneratedColumn<String>(
    'first_page_excerpt',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _downloadStatusMeta = const VerificationMeta(
    'downloadStatus',
  );
  @override
  late final GeneratedColumn<String> downloadStatus = GeneratedColumn<String>(
    'download_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    programId,
    docRole,
    origin,
    remoteFileId,
    remoteFolderId,
    title,
    localPath,
    pageCount,
    outlineJson,
    firstPageExcerpt,
    downloadStatus,
    sortOrder,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'program_documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgramDocument> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('doc_role')) {
      context.handle(
        _docRoleMeta,
        docRole.isAcceptableOrUnknown(data['doc_role']!, _docRoleMeta),
      );
    } else if (isInserting) {
      context.missing(_docRoleMeta);
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
      );
    } else if (isInserting) {
      context.missing(_originMeta);
    }
    if (data.containsKey('remote_file_id')) {
      context.handle(
        _remoteFileIdMeta,
        remoteFileId.isAcceptableOrUnknown(
          data['remote_file_id']!,
          _remoteFileIdMeta,
        ),
      );
    }
    if (data.containsKey('remote_folder_id')) {
      context.handle(
        _remoteFolderIdMeta,
        remoteFolderId.isAcceptableOrUnknown(
          data['remote_folder_id']!,
          _remoteFolderIdMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    } else if (isInserting) {
      context.missing(_localPathMeta);
    }
    if (data.containsKey('page_count')) {
      context.handle(
        _pageCountMeta,
        pageCount.isAcceptableOrUnknown(data['page_count']!, _pageCountMeta),
      );
    }
    if (data.containsKey('outline_json')) {
      context.handle(
        _outlineJsonMeta,
        outlineJson.isAcceptableOrUnknown(
          data['outline_json']!,
          _outlineJsonMeta,
        ),
      );
    }
    if (data.containsKey('first_page_excerpt')) {
      context.handle(
        _firstPageExcerptMeta,
        firstPageExcerpt.isAcceptableOrUnknown(
          data['first_page_excerpt']!,
          _firstPageExcerptMeta,
        ),
      );
    }
    if (data.containsKey('download_status')) {
      context.handle(
        _downloadStatusMeta,
        downloadStatus.isAcceptableOrUnknown(
          data['download_status']!,
          _downloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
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
  ProgramDocument map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgramDocument(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}program_id'],
      )!,
      docRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}doc_role'],
      )!,
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin'],
      )!,
      remoteFileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_file_id'],
      ),
      remoteFolderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_folder_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      )!,
      pageCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page_count'],
      )!,
      outlineJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outline_json'],
      ),
      firstPageExcerpt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_page_excerpt'],
      ),
      downloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}download_status'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ProgramDocumentsTable createAlias(String alias) {
    return $ProgramDocumentsTable(attachedDatabase, alias);
  }
}

class ProgramDocument extends DataClass implements Insertable<ProgramDocument> {
  final int id;
  final int programId;
  final String docRole;
  final String origin;
  final String? remoteFileId;
  final String? remoteFolderId;
  final String title;
  final String localPath;
  final int pageCount;
  final String? outlineJson;
  final String? firstPageExcerpt;
  final String downloadStatus;
  final int sortOrder;
  final DateTime createdAt;
  const ProgramDocument({
    required this.id,
    required this.programId,
    required this.docRole,
    required this.origin,
    this.remoteFileId,
    this.remoteFolderId,
    required this.title,
    required this.localPath,
    required this.pageCount,
    this.outlineJson,
    this.firstPageExcerpt,
    required this.downloadStatus,
    required this.sortOrder,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['program_id'] = Variable<int>(programId);
    map['doc_role'] = Variable<String>(docRole);
    map['origin'] = Variable<String>(origin);
    if (!nullToAbsent || remoteFileId != null) {
      map['remote_file_id'] = Variable<String>(remoteFileId);
    }
    if (!nullToAbsent || remoteFolderId != null) {
      map['remote_folder_id'] = Variable<String>(remoteFolderId);
    }
    map['title'] = Variable<String>(title);
    map['local_path'] = Variable<String>(localPath);
    map['page_count'] = Variable<int>(pageCount);
    if (!nullToAbsent || outlineJson != null) {
      map['outline_json'] = Variable<String>(outlineJson);
    }
    if (!nullToAbsent || firstPageExcerpt != null) {
      map['first_page_excerpt'] = Variable<String>(firstPageExcerpt);
    }
    map['download_status'] = Variable<String>(downloadStatus);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ProgramDocumentsCompanion toCompanion(bool nullToAbsent) {
    return ProgramDocumentsCompanion(
      id: Value(id),
      programId: Value(programId),
      docRole: Value(docRole),
      origin: Value(origin),
      remoteFileId: remoteFileId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteFileId),
      remoteFolderId: remoteFolderId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteFolderId),
      title: Value(title),
      localPath: Value(localPath),
      pageCount: Value(pageCount),
      outlineJson: outlineJson == null && nullToAbsent
          ? const Value.absent()
          : Value(outlineJson),
      firstPageExcerpt: firstPageExcerpt == null && nullToAbsent
          ? const Value.absent()
          : Value(firstPageExcerpt),
      downloadStatus: Value(downloadStatus),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
    );
  }

  factory ProgramDocument.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgramDocument(
      id: serializer.fromJson<int>(json['id']),
      programId: serializer.fromJson<int>(json['programId']),
      docRole: serializer.fromJson<String>(json['docRole']),
      origin: serializer.fromJson<String>(json['origin']),
      remoteFileId: serializer.fromJson<String?>(json['remoteFileId']),
      remoteFolderId: serializer.fromJson<String?>(json['remoteFolderId']),
      title: serializer.fromJson<String>(json['title']),
      localPath: serializer.fromJson<String>(json['localPath']),
      pageCount: serializer.fromJson<int>(json['pageCount']),
      outlineJson: serializer.fromJson<String?>(json['outlineJson']),
      firstPageExcerpt: serializer.fromJson<String?>(json['firstPageExcerpt']),
      downloadStatus: serializer.fromJson<String>(json['downloadStatus']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'programId': serializer.toJson<int>(programId),
      'docRole': serializer.toJson<String>(docRole),
      'origin': serializer.toJson<String>(origin),
      'remoteFileId': serializer.toJson<String?>(remoteFileId),
      'remoteFolderId': serializer.toJson<String?>(remoteFolderId),
      'title': serializer.toJson<String>(title),
      'localPath': serializer.toJson<String>(localPath),
      'pageCount': serializer.toJson<int>(pageCount),
      'outlineJson': serializer.toJson<String?>(outlineJson),
      'firstPageExcerpt': serializer.toJson<String?>(firstPageExcerpt),
      'downloadStatus': serializer.toJson<String>(downloadStatus),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ProgramDocument copyWith({
    int? id,
    int? programId,
    String? docRole,
    String? origin,
    Value<String?> remoteFileId = const Value.absent(),
    Value<String?> remoteFolderId = const Value.absent(),
    String? title,
    String? localPath,
    int? pageCount,
    Value<String?> outlineJson = const Value.absent(),
    Value<String?> firstPageExcerpt = const Value.absent(),
    String? downloadStatus,
    int? sortOrder,
    DateTime? createdAt,
  }) => ProgramDocument(
    id: id ?? this.id,
    programId: programId ?? this.programId,
    docRole: docRole ?? this.docRole,
    origin: origin ?? this.origin,
    remoteFileId: remoteFileId.present ? remoteFileId.value : this.remoteFileId,
    remoteFolderId: remoteFolderId.present
        ? remoteFolderId.value
        : this.remoteFolderId,
    title: title ?? this.title,
    localPath: localPath ?? this.localPath,
    pageCount: pageCount ?? this.pageCount,
    outlineJson: outlineJson.present ? outlineJson.value : this.outlineJson,
    firstPageExcerpt: firstPageExcerpt.present
        ? firstPageExcerpt.value
        : this.firstPageExcerpt,
    downloadStatus: downloadStatus ?? this.downloadStatus,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
  );
  ProgramDocument copyWithCompanion(ProgramDocumentsCompanion data) {
    return ProgramDocument(
      id: data.id.present ? data.id.value : this.id,
      programId: data.programId.present ? data.programId.value : this.programId,
      docRole: data.docRole.present ? data.docRole.value : this.docRole,
      origin: data.origin.present ? data.origin.value : this.origin,
      remoteFileId: data.remoteFileId.present
          ? data.remoteFileId.value
          : this.remoteFileId,
      remoteFolderId: data.remoteFolderId.present
          ? data.remoteFolderId.value
          : this.remoteFolderId,
      title: data.title.present ? data.title.value : this.title,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      pageCount: data.pageCount.present ? data.pageCount.value : this.pageCount,
      outlineJson: data.outlineJson.present
          ? data.outlineJson.value
          : this.outlineJson,
      firstPageExcerpt: data.firstPageExcerpt.present
          ? data.firstPageExcerpt.value
          : this.firstPageExcerpt,
      downloadStatus: data.downloadStatus.present
          ? data.downloadStatus.value
          : this.downloadStatus,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgramDocument(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('docRole: $docRole, ')
          ..write('origin: $origin, ')
          ..write('remoteFileId: $remoteFileId, ')
          ..write('remoteFolderId: $remoteFolderId, ')
          ..write('title: $title, ')
          ..write('localPath: $localPath, ')
          ..write('pageCount: $pageCount, ')
          ..write('outlineJson: $outlineJson, ')
          ..write('firstPageExcerpt: $firstPageExcerpt, ')
          ..write('downloadStatus: $downloadStatus, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    programId,
    docRole,
    origin,
    remoteFileId,
    remoteFolderId,
    title,
    localPath,
    pageCount,
    outlineJson,
    firstPageExcerpt,
    downloadStatus,
    sortOrder,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgramDocument &&
          other.id == this.id &&
          other.programId == this.programId &&
          other.docRole == this.docRole &&
          other.origin == this.origin &&
          other.remoteFileId == this.remoteFileId &&
          other.remoteFolderId == this.remoteFolderId &&
          other.title == this.title &&
          other.localPath == this.localPath &&
          other.pageCount == this.pageCount &&
          other.outlineJson == this.outlineJson &&
          other.firstPageExcerpt == this.firstPageExcerpt &&
          other.downloadStatus == this.downloadStatus &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt);
}

class ProgramDocumentsCompanion extends UpdateCompanion<ProgramDocument> {
  final Value<int> id;
  final Value<int> programId;
  final Value<String> docRole;
  final Value<String> origin;
  final Value<String?> remoteFileId;
  final Value<String?> remoteFolderId;
  final Value<String> title;
  final Value<String> localPath;
  final Value<int> pageCount;
  final Value<String?> outlineJson;
  final Value<String?> firstPageExcerpt;
  final Value<String> downloadStatus;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  const ProgramDocumentsCompanion({
    this.id = const Value.absent(),
    this.programId = const Value.absent(),
    this.docRole = const Value.absent(),
    this.origin = const Value.absent(),
    this.remoteFileId = const Value.absent(),
    this.remoteFolderId = const Value.absent(),
    this.title = const Value.absent(),
    this.localPath = const Value.absent(),
    this.pageCount = const Value.absent(),
    this.outlineJson = const Value.absent(),
    this.firstPageExcerpt = const Value.absent(),
    this.downloadStatus = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ProgramDocumentsCompanion.insert({
    this.id = const Value.absent(),
    required int programId,
    required String docRole,
    required String origin,
    this.remoteFileId = const Value.absent(),
    this.remoteFolderId = const Value.absent(),
    required String title,
    required String localPath,
    this.pageCount = const Value.absent(),
    this.outlineJson = const Value.absent(),
    this.firstPageExcerpt = const Value.absent(),
    this.downloadStatus = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
  }) : programId = Value(programId),
       docRole = Value(docRole),
       origin = Value(origin),
       title = Value(title),
       localPath = Value(localPath),
       createdAt = Value(createdAt);
  static Insertable<ProgramDocument> custom({
    Expression<int>? id,
    Expression<int>? programId,
    Expression<String>? docRole,
    Expression<String>? origin,
    Expression<String>? remoteFileId,
    Expression<String>? remoteFolderId,
    Expression<String>? title,
    Expression<String>? localPath,
    Expression<int>? pageCount,
    Expression<String>? outlineJson,
    Expression<String>? firstPageExcerpt,
    Expression<String>? downloadStatus,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programId != null) 'program_id': programId,
      if (docRole != null) 'doc_role': docRole,
      if (origin != null) 'origin': origin,
      if (remoteFileId != null) 'remote_file_id': remoteFileId,
      if (remoteFolderId != null) 'remote_folder_id': remoteFolderId,
      if (title != null) 'title': title,
      if (localPath != null) 'local_path': localPath,
      if (pageCount != null) 'page_count': pageCount,
      if (outlineJson != null) 'outline_json': outlineJson,
      if (firstPageExcerpt != null) 'first_page_excerpt': firstPageExcerpt,
      if (downloadStatus != null) 'download_status': downloadStatus,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ProgramDocumentsCompanion copyWith({
    Value<int>? id,
    Value<int>? programId,
    Value<String>? docRole,
    Value<String>? origin,
    Value<String?>? remoteFileId,
    Value<String?>? remoteFolderId,
    Value<String>? title,
    Value<String>? localPath,
    Value<int>? pageCount,
    Value<String?>? outlineJson,
    Value<String?>? firstPageExcerpt,
    Value<String>? downloadStatus,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
  }) {
    return ProgramDocumentsCompanion(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      docRole: docRole ?? this.docRole,
      origin: origin ?? this.origin,
      remoteFileId: remoteFileId ?? this.remoteFileId,
      remoteFolderId: remoteFolderId ?? this.remoteFolderId,
      title: title ?? this.title,
      localPath: localPath ?? this.localPath,
      pageCount: pageCount ?? this.pageCount,
      outlineJson: outlineJson ?? this.outlineJson,
      firstPageExcerpt: firstPageExcerpt ?? this.firstPageExcerpt,
      downloadStatus: downloadStatus ?? this.downloadStatus,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (programId.present) {
      map['program_id'] = Variable<int>(programId.value);
    }
    if (docRole.present) {
      map['doc_role'] = Variable<String>(docRole.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    if (remoteFileId.present) {
      map['remote_file_id'] = Variable<String>(remoteFileId.value);
    }
    if (remoteFolderId.present) {
      map['remote_folder_id'] = Variable<String>(remoteFolderId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (pageCount.present) {
      map['page_count'] = Variable<int>(pageCount.value);
    }
    if (outlineJson.present) {
      map['outline_json'] = Variable<String>(outlineJson.value);
    }
    if (firstPageExcerpt.present) {
      map['first_page_excerpt'] = Variable<String>(firstPageExcerpt.value);
    }
    if (downloadStatus.present) {
      map['download_status'] = Variable<String>(downloadStatus.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgramDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('docRole: $docRole, ')
          ..write('origin: $origin, ')
          ..write('remoteFileId: $remoteFileId, ')
          ..write('remoteFolderId: $remoteFolderId, ')
          ..write('title: $title, ')
          ..write('localPath: $localPath, ')
          ..write('pageCount: $pageCount, ')
          ..write('outlineJson: $outlineJson, ')
          ..write('firstPageExcerpt: $firstPageExcerpt, ')
          ..write('downloadStatus: $downloadStatus, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ChunkDocumentLinksTable extends ChunkDocumentLinks
    with TableInfo<$ChunkDocumentLinksTable, ChunkDocumentLink> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChunkDocumentLinksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _chunkIdMeta = const VerificationMeta(
    'chunkId',
  );
  @override
  late final GeneratedColumn<int> chunkId = GeneratedColumn<int>(
    'chunk_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chunks (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _documentIdMeta = const VerificationMeta(
    'documentId',
  );
  @override
  late final GeneratedColumn<int> documentId = GeneratedColumn<int>(
    'document_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES program_documents (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _startPageMeta = const VerificationMeta(
    'startPage',
  );
  @override
  late final GeneratedColumn<int> startPage = GeneratedColumn<int>(
    'start_page',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endPageMeta = const VerificationMeta(
    'endPage',
  );
  @override
  late final GeneratedColumn<int> endPage = GeneratedColumn<int>(
    'end_page',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _matchMethodMeta = const VerificationMeta(
    'matchMethod',
  );
  @override
  late final GeneratedColumn<String> matchMethod = GeneratedColumn<String>(
    'match_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manual'),
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
    'confidence',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    chunkId,
    documentId,
    startPage,
    endPage,
    matchMethod,
    confidence,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chunk_document_links';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChunkDocumentLink> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('chunk_id')) {
      context.handle(
        _chunkIdMeta,
        chunkId.isAcceptableOrUnknown(data['chunk_id']!, _chunkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chunkIdMeta);
    }
    if (data.containsKey('document_id')) {
      context.handle(
        _documentIdMeta,
        documentId.isAcceptableOrUnknown(data['document_id']!, _documentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('start_page')) {
      context.handle(
        _startPageMeta,
        startPage.isAcceptableOrUnknown(data['start_page']!, _startPageMeta),
      );
    }
    if (data.containsKey('end_page')) {
      context.handle(
        _endPageMeta,
        endPage.isAcceptableOrUnknown(data['end_page']!, _endPageMeta),
      );
    }
    if (data.containsKey('match_method')) {
      context.handle(
        _matchMethodMeta,
        matchMethod.isAcceptableOrUnknown(
          data['match_method']!,
          _matchMethodMeta,
        ),
      );
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChunkDocumentLink map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChunkDocumentLink(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      chunkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chunk_id'],
      )!,
      documentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}document_id'],
      )!,
      startPage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_page'],
      ),
      endPage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_page'],
      ),
      matchMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}match_method'],
      )!,
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ChunkDocumentLinksTable createAlias(String alias) {
    return $ChunkDocumentLinksTable(attachedDatabase, alias);
  }
}

class ChunkDocumentLink extends DataClass
    implements Insertable<ChunkDocumentLink> {
  final int id;
  final int chunkId;
  final int documentId;
  final int? startPage;
  final int? endPage;
  final String matchMethod;
  final double? confidence;
  final DateTime updatedAt;
  const ChunkDocumentLink({
    required this.id,
    required this.chunkId,
    required this.documentId,
    this.startPage,
    this.endPage,
    required this.matchMethod,
    this.confidence,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['chunk_id'] = Variable<int>(chunkId);
    map['document_id'] = Variable<int>(documentId);
    if (!nullToAbsent || startPage != null) {
      map['start_page'] = Variable<int>(startPage);
    }
    if (!nullToAbsent || endPage != null) {
      map['end_page'] = Variable<int>(endPage);
    }
    map['match_method'] = Variable<String>(matchMethod);
    if (!nullToAbsent || confidence != null) {
      map['confidence'] = Variable<double>(confidence);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ChunkDocumentLinksCompanion toCompanion(bool nullToAbsent) {
    return ChunkDocumentLinksCompanion(
      id: Value(id),
      chunkId: Value(chunkId),
      documentId: Value(documentId),
      startPage: startPage == null && nullToAbsent
          ? const Value.absent()
          : Value(startPage),
      endPage: endPage == null && nullToAbsent
          ? const Value.absent()
          : Value(endPage),
      matchMethod: Value(matchMethod),
      confidence: confidence == null && nullToAbsent
          ? const Value.absent()
          : Value(confidence),
      updatedAt: Value(updatedAt),
    );
  }

  factory ChunkDocumentLink.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChunkDocumentLink(
      id: serializer.fromJson<int>(json['id']),
      chunkId: serializer.fromJson<int>(json['chunkId']),
      documentId: serializer.fromJson<int>(json['documentId']),
      startPage: serializer.fromJson<int?>(json['startPage']),
      endPage: serializer.fromJson<int?>(json['endPage']),
      matchMethod: serializer.fromJson<String>(json['matchMethod']),
      confidence: serializer.fromJson<double?>(json['confidence']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'chunkId': serializer.toJson<int>(chunkId),
      'documentId': serializer.toJson<int>(documentId),
      'startPage': serializer.toJson<int?>(startPage),
      'endPage': serializer.toJson<int?>(endPage),
      'matchMethod': serializer.toJson<String>(matchMethod),
      'confidence': serializer.toJson<double?>(confidence),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ChunkDocumentLink copyWith({
    int? id,
    int? chunkId,
    int? documentId,
    Value<int?> startPage = const Value.absent(),
    Value<int?> endPage = const Value.absent(),
    String? matchMethod,
    Value<double?> confidence = const Value.absent(),
    DateTime? updatedAt,
  }) => ChunkDocumentLink(
    id: id ?? this.id,
    chunkId: chunkId ?? this.chunkId,
    documentId: documentId ?? this.documentId,
    startPage: startPage.present ? startPage.value : this.startPage,
    endPage: endPage.present ? endPage.value : this.endPage,
    matchMethod: matchMethod ?? this.matchMethod,
    confidence: confidence.present ? confidence.value : this.confidence,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ChunkDocumentLink copyWithCompanion(ChunkDocumentLinksCompanion data) {
    return ChunkDocumentLink(
      id: data.id.present ? data.id.value : this.id,
      chunkId: data.chunkId.present ? data.chunkId.value : this.chunkId,
      documentId: data.documentId.present
          ? data.documentId.value
          : this.documentId,
      startPage: data.startPage.present ? data.startPage.value : this.startPage,
      endPage: data.endPage.present ? data.endPage.value : this.endPage,
      matchMethod: data.matchMethod.present
          ? data.matchMethod.value
          : this.matchMethod,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChunkDocumentLink(')
          ..write('id: $id, ')
          ..write('chunkId: $chunkId, ')
          ..write('documentId: $documentId, ')
          ..write('startPage: $startPage, ')
          ..write('endPage: $endPage, ')
          ..write('matchMethod: $matchMethod, ')
          ..write('confidence: $confidence, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    chunkId,
    documentId,
    startPage,
    endPage,
    matchMethod,
    confidence,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChunkDocumentLink &&
          other.id == this.id &&
          other.chunkId == this.chunkId &&
          other.documentId == this.documentId &&
          other.startPage == this.startPage &&
          other.endPage == this.endPage &&
          other.matchMethod == this.matchMethod &&
          other.confidence == this.confidence &&
          other.updatedAt == this.updatedAt);
}

class ChunkDocumentLinksCompanion extends UpdateCompanion<ChunkDocumentLink> {
  final Value<int> id;
  final Value<int> chunkId;
  final Value<int> documentId;
  final Value<int?> startPage;
  final Value<int?> endPage;
  final Value<String> matchMethod;
  final Value<double?> confidence;
  final Value<DateTime> updatedAt;
  const ChunkDocumentLinksCompanion({
    this.id = const Value.absent(),
    this.chunkId = const Value.absent(),
    this.documentId = const Value.absent(),
    this.startPage = const Value.absent(),
    this.endPage = const Value.absent(),
    this.matchMethod = const Value.absent(),
    this.confidence = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ChunkDocumentLinksCompanion.insert({
    this.id = const Value.absent(),
    required int chunkId,
    required int documentId,
    this.startPage = const Value.absent(),
    this.endPage = const Value.absent(),
    this.matchMethod = const Value.absent(),
    this.confidence = const Value.absent(),
    required DateTime updatedAt,
  }) : chunkId = Value(chunkId),
       documentId = Value(documentId),
       updatedAt = Value(updatedAt);
  static Insertable<ChunkDocumentLink> custom({
    Expression<int>? id,
    Expression<int>? chunkId,
    Expression<int>? documentId,
    Expression<int>? startPage,
    Expression<int>? endPage,
    Expression<String>? matchMethod,
    Expression<double>? confidence,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chunkId != null) 'chunk_id': chunkId,
      if (documentId != null) 'document_id': documentId,
      if (startPage != null) 'start_page': startPage,
      if (endPage != null) 'end_page': endPage,
      if (matchMethod != null) 'match_method': matchMethod,
      if (confidence != null) 'confidence': confidence,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ChunkDocumentLinksCompanion copyWith({
    Value<int>? id,
    Value<int>? chunkId,
    Value<int>? documentId,
    Value<int?>? startPage,
    Value<int?>? endPage,
    Value<String>? matchMethod,
    Value<double?>? confidence,
    Value<DateTime>? updatedAt,
  }) {
    return ChunkDocumentLinksCompanion(
      id: id ?? this.id,
      chunkId: chunkId ?? this.chunkId,
      documentId: documentId ?? this.documentId,
      startPage: startPage ?? this.startPage,
      endPage: endPage ?? this.endPage,
      matchMethod: matchMethod ?? this.matchMethod,
      confidence: confidence ?? this.confidence,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (chunkId.present) {
      map['chunk_id'] = Variable<int>(chunkId.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<int>(documentId.value);
    }
    if (startPage.present) {
      map['start_page'] = Variable<int>(startPage.value);
    }
    if (endPage.present) {
      map['end_page'] = Variable<int>(endPage.value);
    }
    if (matchMethod.present) {
      map['match_method'] = Variable<String>(matchMethod.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChunkDocumentLinksCompanion(')
          ..write('id: $id, ')
          ..write('chunkId: $chunkId, ')
          ..write('documentId: $documentId, ')
          ..write('startPage: $startPage, ')
          ..write('endPage: $endPage, ')
          ..write('matchMethod: $matchMethod, ')
          ..write('confidence: $confidence, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $LessonNotesTable extends LessonNotes
    with TableInfo<$LessonNotesTable, LessonNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LessonNotesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _chunkIdMeta = const VerificationMeta(
    'chunkId',
  );
  @override
  late final GeneratedColumn<int> chunkId = GeneratedColumn<int>(
    'chunk_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES chunks (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<int> programId = GeneratedColumn<int>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES programs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _quillDeltaJsonMeta = const VerificationMeta(
    'quillDeltaJson',
  );
  @override
  late final GeneratedColumn<String> quillDeltaJson = GeneratedColumn<String>(
    'quill_delta_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _strokesJsonMeta = const VerificationMeta(
    'strokesJson',
  );
  @override
  late final GeneratedColumn<String> strokesJson = GeneratedColumn<String>(
    'strokes_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _plainTextPreviewMeta = const VerificationMeta(
    'plainTextPreview',
  );
  @override
  late final GeneratedColumn<String> plainTextPreview = GeneratedColumn<String>(
    'plain_text_preview',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    chunkId,
    programId,
    quillDeltaJson,
    strokesJson,
    plainTextPreview,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lesson_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<LessonNote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('chunk_id')) {
      context.handle(
        _chunkIdMeta,
        chunkId.isAcceptableOrUnknown(data['chunk_id']!, _chunkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chunkIdMeta);
    }
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('quill_delta_json')) {
      context.handle(
        _quillDeltaJsonMeta,
        quillDeltaJson.isAcceptableOrUnknown(
          data['quill_delta_json']!,
          _quillDeltaJsonMeta,
        ),
      );
    }
    if (data.containsKey('strokes_json')) {
      context.handle(
        _strokesJsonMeta,
        strokesJson.isAcceptableOrUnknown(
          data['strokes_json']!,
          _strokesJsonMeta,
        ),
      );
    }
    if (data.containsKey('plain_text_preview')) {
      context.handle(
        _plainTextPreviewMeta,
        plainTextPreview.isAcceptableOrUnknown(
          data['plain_text_preview']!,
          _plainTextPreviewMeta,
        ),
      );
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LessonNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LessonNote(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      chunkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chunk_id'],
      )!,
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}program_id'],
      )!,
      quillDeltaJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quill_delta_json'],
      ),
      strokesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}strokes_json'],
      ),
      plainTextPreview: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plain_text_preview'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LessonNotesTable createAlias(String alias) {
    return $LessonNotesTable(attachedDatabase, alias);
  }
}

class LessonNote extends DataClass implements Insertable<LessonNote> {
  final int id;
  final int chunkId;
  final int programId;
  final String? quillDeltaJson;
  final String? strokesJson;
  final String? plainTextPreview;
  final DateTime updatedAt;
  const LessonNote({
    required this.id,
    required this.chunkId,
    required this.programId,
    this.quillDeltaJson,
    this.strokesJson,
    this.plainTextPreview,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['chunk_id'] = Variable<int>(chunkId);
    map['program_id'] = Variable<int>(programId);
    if (!nullToAbsent || quillDeltaJson != null) {
      map['quill_delta_json'] = Variable<String>(quillDeltaJson);
    }
    if (!nullToAbsent || strokesJson != null) {
      map['strokes_json'] = Variable<String>(strokesJson);
    }
    if (!nullToAbsent || plainTextPreview != null) {
      map['plain_text_preview'] = Variable<String>(plainTextPreview);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LessonNotesCompanion toCompanion(bool nullToAbsent) {
    return LessonNotesCompanion(
      id: Value(id),
      chunkId: Value(chunkId),
      programId: Value(programId),
      quillDeltaJson: quillDeltaJson == null && nullToAbsent
          ? const Value.absent()
          : Value(quillDeltaJson),
      strokesJson: strokesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(strokesJson),
      plainTextPreview: plainTextPreview == null && nullToAbsent
          ? const Value.absent()
          : Value(plainTextPreview),
      updatedAt: Value(updatedAt),
    );
  }

  factory LessonNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LessonNote(
      id: serializer.fromJson<int>(json['id']),
      chunkId: serializer.fromJson<int>(json['chunkId']),
      programId: serializer.fromJson<int>(json['programId']),
      quillDeltaJson: serializer.fromJson<String?>(json['quillDeltaJson']),
      strokesJson: serializer.fromJson<String?>(json['strokesJson']),
      plainTextPreview: serializer.fromJson<String?>(json['plainTextPreview']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'chunkId': serializer.toJson<int>(chunkId),
      'programId': serializer.toJson<int>(programId),
      'quillDeltaJson': serializer.toJson<String?>(quillDeltaJson),
      'strokesJson': serializer.toJson<String?>(strokesJson),
      'plainTextPreview': serializer.toJson<String?>(plainTextPreview),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LessonNote copyWith({
    int? id,
    int? chunkId,
    int? programId,
    Value<String?> quillDeltaJson = const Value.absent(),
    Value<String?> strokesJson = const Value.absent(),
    Value<String?> plainTextPreview = const Value.absent(),
    DateTime? updatedAt,
  }) => LessonNote(
    id: id ?? this.id,
    chunkId: chunkId ?? this.chunkId,
    programId: programId ?? this.programId,
    quillDeltaJson: quillDeltaJson.present
        ? quillDeltaJson.value
        : this.quillDeltaJson,
    strokesJson: strokesJson.present ? strokesJson.value : this.strokesJson,
    plainTextPreview: plainTextPreview.present
        ? plainTextPreview.value
        : this.plainTextPreview,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LessonNote copyWithCompanion(LessonNotesCompanion data) {
    return LessonNote(
      id: data.id.present ? data.id.value : this.id,
      chunkId: data.chunkId.present ? data.chunkId.value : this.chunkId,
      programId: data.programId.present ? data.programId.value : this.programId,
      quillDeltaJson: data.quillDeltaJson.present
          ? data.quillDeltaJson.value
          : this.quillDeltaJson,
      strokesJson: data.strokesJson.present
          ? data.strokesJson.value
          : this.strokesJson,
      plainTextPreview: data.plainTextPreview.present
          ? data.plainTextPreview.value
          : this.plainTextPreview,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LessonNote(')
          ..write('id: $id, ')
          ..write('chunkId: $chunkId, ')
          ..write('programId: $programId, ')
          ..write('quillDeltaJson: $quillDeltaJson, ')
          ..write('strokesJson: $strokesJson, ')
          ..write('plainTextPreview: $plainTextPreview, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    chunkId,
    programId,
    quillDeltaJson,
    strokesJson,
    plainTextPreview,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LessonNote &&
          other.id == this.id &&
          other.chunkId == this.chunkId &&
          other.programId == this.programId &&
          other.quillDeltaJson == this.quillDeltaJson &&
          other.strokesJson == this.strokesJson &&
          other.plainTextPreview == this.plainTextPreview &&
          other.updatedAt == this.updatedAt);
}

class LessonNotesCompanion extends UpdateCompanion<LessonNote> {
  final Value<int> id;
  final Value<int> chunkId;
  final Value<int> programId;
  final Value<String?> quillDeltaJson;
  final Value<String?> strokesJson;
  final Value<String?> plainTextPreview;
  final Value<DateTime> updatedAt;
  const LessonNotesCompanion({
    this.id = const Value.absent(),
    this.chunkId = const Value.absent(),
    this.programId = const Value.absent(),
    this.quillDeltaJson = const Value.absent(),
    this.strokesJson = const Value.absent(),
    this.plainTextPreview = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  LessonNotesCompanion.insert({
    this.id = const Value.absent(),
    required int chunkId,
    required int programId,
    this.quillDeltaJson = const Value.absent(),
    this.strokesJson = const Value.absent(),
    this.plainTextPreview = const Value.absent(),
    required DateTime updatedAt,
  }) : chunkId = Value(chunkId),
       programId = Value(programId),
       updatedAt = Value(updatedAt);
  static Insertable<LessonNote> custom({
    Expression<int>? id,
    Expression<int>? chunkId,
    Expression<int>? programId,
    Expression<String>? quillDeltaJson,
    Expression<String>? strokesJson,
    Expression<String>? plainTextPreview,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chunkId != null) 'chunk_id': chunkId,
      if (programId != null) 'program_id': programId,
      if (quillDeltaJson != null) 'quill_delta_json': quillDeltaJson,
      if (strokesJson != null) 'strokes_json': strokesJson,
      if (plainTextPreview != null) 'plain_text_preview': plainTextPreview,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  LessonNotesCompanion copyWith({
    Value<int>? id,
    Value<int>? chunkId,
    Value<int>? programId,
    Value<String?>? quillDeltaJson,
    Value<String?>? strokesJson,
    Value<String?>? plainTextPreview,
    Value<DateTime>? updatedAt,
  }) {
    return LessonNotesCompanion(
      id: id ?? this.id,
      chunkId: chunkId ?? this.chunkId,
      programId: programId ?? this.programId,
      quillDeltaJson: quillDeltaJson ?? this.quillDeltaJson,
      strokesJson: strokesJson ?? this.strokesJson,
      plainTextPreview: plainTextPreview ?? this.plainTextPreview,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (chunkId.present) {
      map['chunk_id'] = Variable<int>(chunkId.value);
    }
    if (programId.present) {
      map['program_id'] = Variable<int>(programId.value);
    }
    if (quillDeltaJson.present) {
      map['quill_delta_json'] = Variable<String>(quillDeltaJson.value);
    }
    if (strokesJson.present) {
      map['strokes_json'] = Variable<String>(strokesJson.value);
    }
    if (plainTextPreview.present) {
      map['plain_text_preview'] = Variable<String>(plainTextPreview.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LessonNotesCompanion(')
          ..write('id: $id, ')
          ..write('chunkId: $chunkId, ')
          ..write('programId: $programId, ')
          ..write('quillDeltaJson: $quillDeltaJson, ')
          ..write('strokesJson: $strokesJson, ')
          ..write('plainTextPreview: $plainTextPreview, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProgramsTable programs = $ProgramsTable(this);
  late final $ProgramConfigVersionsTable programConfigVersions =
      $ProgramConfigVersionsTable(this);
  late final $ProgramActivationPeriodsTable programActivationPeriods =
      $ProgramActivationPeriodsTable(this);
  late final $SourcesTable sources = $SourcesTable(this);
  late final $ChunksTable chunks = $ChunksTable(this);
  late final $WeeklyQuizzesTable weeklyQuizzes = $WeeklyQuizzesTable(this);
  late final $QuestionsTable questions = $QuestionsTable(this);
  late final $DayRecordsTable dayRecords = $DayRecordsTable(this);
  late final $IngestionJobsTable ingestionJobs = $IngestionJobsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $ProgramDocumentsTable programDocuments = $ProgramDocumentsTable(
    this,
  );
  late final $ChunkDocumentLinksTable chunkDocumentLinks =
      $ChunkDocumentLinksTable(this);
  late final $LessonNotesTable lessonNotes = $LessonNotesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    programs,
    programConfigVersions,
    programActivationPeriods,
    sources,
    chunks,
    weeklyQuizzes,
    questions,
    dayRecords,
    ingestionJobs,
    appSettings,
    programDocuments,
    chunkDocumentLinks,
    lessonNotes,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'programs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('program_config_versions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'programs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('program_activation_periods', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'programs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sources', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'programs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('chunks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sources',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('chunks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'programs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('weekly_quizzes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chunks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('questions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'weekly_quizzes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('questions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'programs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('day_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chunks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('day_records', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'weekly_quizzes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('day_records', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'programs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('ingestion_jobs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sources',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('ingestion_jobs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'programs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('program_documents', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chunks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('chunk_document_links', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'program_documents',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('chunk_document_links', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chunks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('lesson_notes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'programs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('lesson_notes', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ProgramsTableCreateCompanionBuilder = ProgramsCompanion Function({
  Value<int> id,
  required String name,
  Value<String> quizLanguage,
  Value<String> preferredMode,
  Value<int> freezeTokens,
  Value<String> status,
  Value<bool> isDemo,
  required DateTime createdAt,
});
typedef $$ProgramsTableUpdateCompanionBuilder = ProgramsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> quizLanguage,
  Value<String> preferredMode,
  Value<int> freezeTokens,
  Value<String> status,
  Value<bool> isDemo,
  Value<DateTime> createdAt,
});

final class $$ProgramsTableReferences
    extends BaseReferences<_$AppDatabase, $ProgramsTable, Program> {
  $$ProgramsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $ProgramConfigVersionsTable,
    List<ProgramConfigVersion>
  >
  _programConfigVersionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.programConfigVersions,
        aliasName: 'programs__id__program_config_versions__program_id',
      );

  $$ProgramConfigVersionsTableProcessedTableManager
  get programConfigVersionsRefs {
    final manager = $$ProgramConfigVersionsTableTableManager(
      $_db,
      $_db.programConfigVersions,
    ).filter((f) => f.programId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _programConfigVersionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ProgramActivationPeriodsTable,
    List<ProgramActivationPeriod>
  >
  _programActivationPeriodsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.programActivationPeriods,
        aliasName: 'programs__id__program_activation_periods__program_id',
      );

  $$ProgramActivationPeriodsTableProcessedTableManager
  get programActivationPeriodsRefs {
    final manager = $$ProgramActivationPeriodsTableTableManager(
      $_db,
      $_db.programActivationPeriods,
    ).filter((f) => f.programId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _programActivationPeriodsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SourcesTable, List<Source>> _sourcesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sources,
    aliasName: 'programs__id__sources__program_id',
  );

  $$SourcesTableProcessedTableManager get sourcesRefs {
    final manager = $$SourcesTableTableManager(
      $_db,
      $_db.sources,
    ).filter((f) => f.programId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sourcesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ChunksTable, List<Chunk>> _chunksRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.chunks,
    aliasName: 'programs__id__chunks__program_id',
  );

  $$ChunksTableProcessedTableManager get chunksRefs {
    final manager = $$ChunksTableTableManager(
      $_db,
      $_db.chunks,
    ).filter((f) => f.programId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_chunksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WeeklyQuizzesTable, List<WeeklyQuiz>>
  _weeklyQuizzesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.weeklyQuizzes,
    aliasName: 'programs__id__weekly_quizzes__program_id',
  );

  $$WeeklyQuizzesTableProcessedTableManager get weeklyQuizzesRefs {
    final manager = $$WeeklyQuizzesTableTableManager(
      $_db,
      $_db.weeklyQuizzes,
    ).filter((f) => f.programId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_weeklyQuizzesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DayRecordsTable, List<DayRecord>>
  _dayRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dayRecords,
    aliasName: 'programs__id__day_records__program_id',
  );

  $$DayRecordsTableProcessedTableManager get dayRecordsRefs {
    final manager = $$DayRecordsTableTableManager(
      $_db,
      $_db.dayRecords,
    ).filter((f) => f.programId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dayRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$IngestionJobsTable, List<IngestionJob>>
  _ingestionJobsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.ingestionJobs,
    aliasName: 'programs__id__ingestion_jobs__program_id',
  );

  $$IngestionJobsTableProcessedTableManager get ingestionJobsRefs {
    final manager = $$IngestionJobsTableTableManager(
      $_db,
      $_db.ingestionJobs,
    ).filter((f) => f.programId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_ingestionJobsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProgramDocumentsTable, List<ProgramDocument>>
  _programDocumentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.programDocuments,
    aliasName: 'programs__id__program_documents__program_id',
  );

  $$ProgramDocumentsTableProcessedTableManager get programDocumentsRefs {
    final manager = $$ProgramDocumentsTableTableManager(
      $_db,
      $_db.programDocuments,
    ).filter((f) => f.programId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _programDocumentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LessonNotesTable, List<LessonNote>>
  _lessonNotesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.lessonNotes,
    aliasName: 'programs__id__lesson_notes__program_id',
  );

  $$LessonNotesTableProcessedTableManager get lessonNotesRefs {
    final manager = $$LessonNotesTableTableManager(
      $_db,
      $_db.lessonNotes,
    ).filter((f) => f.programId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_lessonNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProgramsTableFilterComposer
    extends Composer<_$AppDatabase, $ProgramsTable> {
  $$ProgramsTableFilterComposer({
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

  ColumnFilters<String> get quizLanguage => $composableBuilder(
    column: $table.quizLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredMode => $composableBuilder(
    column: $table.preferredMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get freezeTokens => $composableBuilder(
    column: $table.freezeTokens,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDemo => $composableBuilder(
    column: $table.isDemo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> programConfigVersionsRefs(
    Expression<bool> Function($$ProgramConfigVersionsTableFilterComposer f) f,
  ) {
    final $$ProgramConfigVersionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.programConfigVersions,
          getReferencedColumn: (t) => t.programId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProgramConfigVersionsTableFilterComposer(
                $db: $db,
                $table: $db.programConfigVersions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> programActivationPeriodsRefs(
    Expression<bool> Function($$ProgramActivationPeriodsTableFilterComposer f)
    f,
  ) {
    final $$ProgramActivationPeriodsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.programActivationPeriods,
          getReferencedColumn: (t) => t.programId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProgramActivationPeriodsTableFilterComposer(
                $db: $db,
                $table: $db.programActivationPeriods,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> sourcesRefs(
    Expression<bool> Function($$SourcesTableFilterComposer f) f,
  ) {
    final $$SourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sources,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourcesTableFilterComposer(
            $db: $db,
            $table: $db.sources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> chunksRefs(
    Expression<bool> Function($$ChunksTableFilterComposer f) f,
  ) {
    final $$ChunksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableFilterComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> weeklyQuizzesRefs(
    Expression<bool> Function($$WeeklyQuizzesTableFilterComposer f) f,
  ) {
    final $$WeeklyQuizzesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.weeklyQuizzes,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeeklyQuizzesTableFilterComposer(
            $db: $db,
            $table: $db.weeklyQuizzes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dayRecordsRefs(
    Expression<bool> Function($$DayRecordsTableFilterComposer f) f,
  ) {
    final $$DayRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dayRecords,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DayRecordsTableFilterComposer(
            $db: $db,
            $table: $db.dayRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ingestionJobsRefs(
    Expression<bool> Function($$IngestionJobsTableFilterComposer f) f,
  ) {
    final $$IngestionJobsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ingestionJobs,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngestionJobsTableFilterComposer(
            $db: $db,
            $table: $db.ingestionJobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> programDocumentsRefs(
    Expression<bool> Function($$ProgramDocumentsTableFilterComposer f) f,
  ) {
    final $$ProgramDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programDocuments,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.programDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> lessonNotesRefs(
    Expression<bool> Function($$LessonNotesTableFilterComposer f) f,
  ) {
    final $$LessonNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lessonNotes,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonNotesTableFilterComposer(
            $db: $db,
            $table: $db.lessonNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProgramsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgramsTable> {
  $$ProgramsTableOrderingComposer({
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

  ColumnOrderings<String> get quizLanguage => $composableBuilder(
    column: $table.quizLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredMode => $composableBuilder(
    column: $table.preferredMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get freezeTokens => $composableBuilder(
    column: $table.freezeTokens,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDemo => $composableBuilder(
    column: $table.isDemo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProgramsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgramsTable> {
  $$ProgramsTableAnnotationComposer({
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

  GeneratedColumn<String> get quizLanguage => $composableBuilder(
    column: $table.quizLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredMode => $composableBuilder(
    column: $table.preferredMode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get freezeTokens => $composableBuilder(
    column: $table.freezeTokens,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isDemo =>
      $composableBuilder(column: $table.isDemo, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> programConfigVersionsRefs<T extends Object>(
    Expression<T> Function($$ProgramConfigVersionsTableAnnotationComposer a) f,
  ) {
    final $$ProgramConfigVersionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.programConfigVersions,
          getReferencedColumn: (t) => t.programId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProgramConfigVersionsTableAnnotationComposer(
                $db: $db,
                $table: $db.programConfigVersions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> programActivationPeriodsRefs<T extends Object>(
    Expression<T> Function($$ProgramActivationPeriodsTableAnnotationComposer a)
    f,
  ) {
    final $$ProgramActivationPeriodsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.programActivationPeriods,
          getReferencedColumn: (t) => t.programId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProgramActivationPeriodsTableAnnotationComposer(
                $db: $db,
                $table: $db.programActivationPeriods,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> sourcesRefs<T extends Object>(
    Expression<T> Function($$SourcesTableAnnotationComposer a) f,
  ) {
    final $$SourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sources,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.sources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> chunksRefs<T extends Object>(
    Expression<T> Function($$ChunksTableAnnotationComposer a) f,
  ) {
    final $$ChunksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableAnnotationComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> weeklyQuizzesRefs<T extends Object>(
    Expression<T> Function($$WeeklyQuizzesTableAnnotationComposer a) f,
  ) {
    final $$WeeklyQuizzesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.weeklyQuizzes,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeeklyQuizzesTableAnnotationComposer(
            $db: $db,
            $table: $db.weeklyQuizzes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> dayRecordsRefs<T extends Object>(
    Expression<T> Function($$DayRecordsTableAnnotationComposer a) f,
  ) {
    final $$DayRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dayRecords,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DayRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.dayRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> ingestionJobsRefs<T extends Object>(
    Expression<T> Function($$IngestionJobsTableAnnotationComposer a) f,
  ) {
    final $$IngestionJobsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ingestionJobs,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngestionJobsTableAnnotationComposer(
            $db: $db,
            $table: $db.ingestionJobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> programDocumentsRefs<T extends Object>(
    Expression<T> Function($$ProgramDocumentsTableAnnotationComposer a) f,
  ) {
    final $$ProgramDocumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programDocuments,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramDocumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.programDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> lessonNotesRefs<T extends Object>(
    Expression<T> Function($$LessonNotesTableAnnotationComposer a) f,
  ) {
    final $$LessonNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lessonNotes,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.lessonNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProgramsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgramsTable,
          Program,
          $$ProgramsTableFilterComposer,
          $$ProgramsTableOrderingComposer,
          $$ProgramsTableAnnotationComposer,
          $$ProgramsTableCreateCompanionBuilder,
          $$ProgramsTableUpdateCompanionBuilder,
          (Program, $$ProgramsTableReferences),
          Program,
          PrefetchHooks Function({
            bool programConfigVersionsRefs,
            bool programActivationPeriodsRefs,
            bool sourcesRefs,
            bool chunksRefs,
            bool weeklyQuizzesRefs,
            bool dayRecordsRefs,
            bool ingestionJobsRefs,
            bool programDocumentsRefs,
            bool lessonNotesRefs,
          })
        > {
  $$ProgramsTableTableManager(_$AppDatabase db, $ProgramsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgramsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgramsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgramsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> quizLanguage = const Value.absent(),
                Value<String> preferredMode = const Value.absent(),
                Value<int> freezeTokens = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> isDemo = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ProgramsCompanion(
                id: id,
                name: name,
                quizLanguage: quizLanguage,
                preferredMode: preferredMode,
                freezeTokens: freezeTokens,
                status: status,
                isDemo: isDemo,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> quizLanguage = const Value.absent(),
                Value<String> preferredMode = const Value.absent(),
                Value<int> freezeTokens = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> isDemo = const Value.absent(),
                required DateTime createdAt,
              }) => ProgramsCompanion.insert(
                id: id,
                name: name,
                quizLanguage: quizLanguage,
                preferredMode: preferredMode,
                freezeTokens: freezeTokens,
                status: status,
                isDemo: isDemo,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProgramsTable, Program>(table),
                  $$ProgramsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                programConfigVersionsRefs = false,
                programActivationPeriodsRefs = false,
                sourcesRefs = false,
                chunksRefs = false,
                weeklyQuizzesRefs = false,
                dayRecordsRefs = false,
                ingestionJobsRefs = false,
                programDocumentsRefs = false,
                lessonNotesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (programConfigVersionsRefs) db.programConfigVersions,
                    if (programActivationPeriodsRefs)
                      db.programActivationPeriods,
                    if (sourcesRefs) db.sources,
                    if (chunksRefs) db.chunks,
                    if (weeklyQuizzesRefs) db.weeklyQuizzes,
                    if (dayRecordsRefs) db.dayRecords,
                    if (ingestionJobsRefs) db.ingestionJobs,
                    if (programDocumentsRefs) db.programDocuments,
                    if (lessonNotesRefs) db.lessonNotes,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (programConfigVersionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Program,
                          $ProgramsTable,
                          ProgramConfigVersion,
                          $ProgramConfigVersionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProgramsTableReferences
                              ._programConfigVersionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgramsTableReferences(
                                db,
                                table,
                                p0,
                              ).programConfigVersionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'program_id',
                          typedResults: items,
                        ),
                      if (programActivationPeriodsRefs)
                        await $_getPrefetchedDataByColumns<
                          Program,
                          $ProgramsTable,
                          ProgramActivationPeriod,
                          $ProgramActivationPeriodsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProgramsTableReferences
                              ._programActivationPeriodsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgramsTableReferences(
                                db,
                                table,
                                p0,
                              ).programActivationPeriodsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'program_id',
                          typedResults: items,
                        ),
                      if (sourcesRefs)
                        await $_getPrefetchedDataByColumns<
                          Program,
                          $ProgramsTable,
                          Source,
                          $SourcesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProgramsTableReferences
                              ._sourcesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgramsTableReferences(
                                db,
                                table,
                                p0,
                              ).sourcesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'program_id',
                          typedResults: items,
                        ),
                      if (chunksRefs)
                        await $_getPrefetchedDataByColumns<
                          Program,
                          $ProgramsTable,
                          Chunk,
                          $ChunksTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProgramsTableReferences
                              ._chunksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgramsTableReferences(
                                db,
                                table,
                                p0,
                              ).chunksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'program_id',
                          typedResults: items,
                        ),
                      if (weeklyQuizzesRefs)
                        await $_getPrefetchedDataByColumns<
                          Program,
                          $ProgramsTable,
                          WeeklyQuiz,
                          $WeeklyQuizzesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProgramsTableReferences
                              ._weeklyQuizzesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgramsTableReferences(
                                db,
                                table,
                                p0,
                              ).weeklyQuizzesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'program_id',
                          typedResults: items,
                        ),
                      if (dayRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Program,
                          $ProgramsTable,
                          DayRecord,
                          $DayRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProgramsTableReferences
                              ._dayRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgramsTableReferences(
                                db,
                                table,
                                p0,
                              ).dayRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'program_id',
                          typedResults: items,
                        ),
                      if (ingestionJobsRefs)
                        await $_getPrefetchedDataByColumns<
                          Program,
                          $ProgramsTable,
                          IngestionJob,
                          $IngestionJobsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProgramsTableReferences
                              ._ingestionJobsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgramsTableReferences(
                                db,
                                table,
                                p0,
                              ).ingestionJobsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'program_id',
                          typedResults: items,
                        ),
                      if (programDocumentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Program,
                          $ProgramsTable,
                          ProgramDocument,
                          $ProgramDocumentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProgramsTableReferences
                              ._programDocumentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgramsTableReferences(
                                db,
                                table,
                                p0,
                              ).programDocumentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'program_id',
                          typedResults: items,
                        ),
                      if (lessonNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          Program,
                          $ProgramsTable,
                          LessonNote,
                          $LessonNotesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProgramsTableReferences
                              ._lessonNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgramsTableReferences(
                                db,
                                table,
                                p0,
                              ).lessonNotesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'program_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProgramsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgramsTable,
      Program,
      $$ProgramsTableFilterComposer,
      $$ProgramsTableOrderingComposer,
      $$ProgramsTableAnnotationComposer,
      $$ProgramsTableCreateCompanionBuilder,
      $$ProgramsTableUpdateCompanionBuilder,
      (Program, $$ProgramsTableReferences),
      Program,
      PrefetchHooks Function({
        bool programConfigVersionsRefs,
        bool programActivationPeriodsRefs,
        bool sourcesRefs,
        bool chunksRefs,
        bool weeklyQuizzesRefs,
        bool dayRecordsRefs,
        bool ingestionJobsRefs,
        bool programDocumentsRefs,
        bool lessonNotesRefs,
      })
    >;
typedef $$ProgramConfigVersionsTableCreateCompanionBuilder =
    ProgramConfigVersionsCompanion Function({
      Value<int> id,
      required int programId,
      required int windowStartMin,
      required int windowEndMin,
      required int reminderLeadMin,
      required int holidayWeekday,
      required int quizWeekday,
      required String effectiveFromDate,
    });
typedef $$ProgramConfigVersionsTableUpdateCompanionBuilder =
    ProgramConfigVersionsCompanion Function({
      Value<int> id,
      Value<int> programId,
      Value<int> windowStartMin,
      Value<int> windowEndMin,
      Value<int> reminderLeadMin,
      Value<int> holidayWeekday,
      Value<int> quizWeekday,
      Value<String> effectiveFromDate,
    });

final class $$ProgramConfigVersionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProgramConfigVersionsTable,
          ProgramConfigVersion
        > {
  $$ProgramConfigVersionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProgramsTable _programIdTable(_$AppDatabase db) => db.programs
      .createAlias('program_config_versions__program_id__programs__id');

  $$ProgramsTableProcessedTableManager get programId {
    final $_column = $_itemColumn<int>('program_id')!;

    final manager = $$ProgramsTableTableManager(
      $_db,
      $_db.programs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProgramConfigVersionsTableFilterComposer
    extends Composer<_$AppDatabase, $ProgramConfigVersionsTable> {
  $$ProgramConfigVersionsTableFilterComposer({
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

  ColumnFilters<int> get windowStartMin => $composableBuilder(
    column: $table.windowStartMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get windowEndMin => $composableBuilder(
    column: $table.windowEndMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderLeadMin => $composableBuilder(
    column: $table.reminderLeadMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get holidayWeekday => $composableBuilder(
    column: $table.holidayWeekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quizWeekday => $composableBuilder(
    column: $table.quizWeekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get effectiveFromDate => $composableBuilder(
    column: $table.effectiveFromDate,
    builder: (column) => ColumnFilters(column),
  );

  $$ProgramsTableFilterComposer get programId {
    final $$ProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableFilterComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramConfigVersionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgramConfigVersionsTable> {
  $$ProgramConfigVersionsTableOrderingComposer({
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

  ColumnOrderings<int> get windowStartMin => $composableBuilder(
    column: $table.windowStartMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get windowEndMin => $composableBuilder(
    column: $table.windowEndMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderLeadMin => $composableBuilder(
    column: $table.reminderLeadMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get holidayWeekday => $composableBuilder(
    column: $table.holidayWeekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quizWeekday => $composableBuilder(
    column: $table.quizWeekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get effectiveFromDate => $composableBuilder(
    column: $table.effectiveFromDate,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProgramsTableOrderingComposer get programId {
    final $$ProgramsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableOrderingComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramConfigVersionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgramConfigVersionsTable> {
  $$ProgramConfigVersionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get windowStartMin => $composableBuilder(
    column: $table.windowStartMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get windowEndMin => $composableBuilder(
    column: $table.windowEndMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderLeadMin => $composableBuilder(
    column: $table.reminderLeadMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get holidayWeekday => $composableBuilder(
    column: $table.holidayWeekday,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quizWeekday => $composableBuilder(
    column: $table.quizWeekday,
    builder: (column) => column,
  );

  GeneratedColumn<String> get effectiveFromDate => $composableBuilder(
    column: $table.effectiveFromDate,
    builder: (column) => column,
  );

  $$ProgramsTableAnnotationComposer get programId {
    final $$ProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramConfigVersionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgramConfigVersionsTable,
          ProgramConfigVersion,
          $$ProgramConfigVersionsTableFilterComposer,
          $$ProgramConfigVersionsTableOrderingComposer,
          $$ProgramConfigVersionsTableAnnotationComposer,
          $$ProgramConfigVersionsTableCreateCompanionBuilder,
          $$ProgramConfigVersionsTableUpdateCompanionBuilder,
          (ProgramConfigVersion, $$ProgramConfigVersionsTableReferences),
          ProgramConfigVersion,
          PrefetchHooks Function({bool programId})
        > {
  $$ProgramConfigVersionsTableTableManager(
    _$AppDatabase db,
    $ProgramConfigVersionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgramConfigVersionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ProgramConfigVersionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ProgramConfigVersionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> programId = const Value.absent(),
                Value<int> windowStartMin = const Value.absent(),
                Value<int> windowEndMin = const Value.absent(),
                Value<int> reminderLeadMin = const Value.absent(),
                Value<int> holidayWeekday = const Value.absent(),
                Value<int> quizWeekday = const Value.absent(),
                Value<String> effectiveFromDate = const Value.absent(),
              }) => ProgramConfigVersionsCompanion(
                id: id,
                programId: programId,
                windowStartMin: windowStartMin,
                windowEndMin: windowEndMin,
                reminderLeadMin: reminderLeadMin,
                holidayWeekday: holidayWeekday,
                quizWeekday: quizWeekday,
                effectiveFromDate: effectiveFromDate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int programId,
                required int windowStartMin,
                required int windowEndMin,
                required int reminderLeadMin,
                required int holidayWeekday,
                required int quizWeekday,
                required String effectiveFromDate,
              }) => ProgramConfigVersionsCompanion.insert(
                id: id,
                programId: programId,
                windowStartMin: windowStartMin,
                windowEndMin: windowEndMin,
                reminderLeadMin: reminderLeadMin,
                holidayWeekday: holidayWeekday,
                quizWeekday: quizWeekday,
                effectiveFromDate: effectiveFromDate,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ProgramConfigVersionsTable,
                    ProgramConfigVersion
                  >(table),
                  $$ProgramConfigVersionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({programId = false}) {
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
                    if (programId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.programId,
                        referencedTable: $$ProgramConfigVersionsTableReferences
                            ._programIdTable(db),
                        referencedColumn: $$ProgramConfigVersionsTableReferences
                            ._programIdTable(db)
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

typedef $$ProgramConfigVersionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgramConfigVersionsTable,
      ProgramConfigVersion,
      $$ProgramConfigVersionsTableFilterComposer,
      $$ProgramConfigVersionsTableOrderingComposer,
      $$ProgramConfigVersionsTableAnnotationComposer,
      $$ProgramConfigVersionsTableCreateCompanionBuilder,
      $$ProgramConfigVersionsTableUpdateCompanionBuilder,
      (ProgramConfigVersion, $$ProgramConfigVersionsTableReferences),
      ProgramConfigVersion,
      PrefetchHooks Function({bool programId})
    >;
typedef $$ProgramActivationPeriodsTableCreateCompanionBuilder =
    ProgramActivationPeriodsCompanion Function({
      Value<int> id,
      required int programId,
      required DateTime activatedAt,
      required String activatedDate,
      Value<DateTime?> pausedAt,
      Value<String?> pausedDate,
    });
typedef $$ProgramActivationPeriodsTableUpdateCompanionBuilder =
    ProgramActivationPeriodsCompanion Function({
      Value<int> id,
      Value<int> programId,
      Value<DateTime> activatedAt,
      Value<String> activatedDate,
      Value<DateTime?> pausedAt,
      Value<String?> pausedDate,
    });

final class $$ProgramActivationPeriodsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProgramActivationPeriodsTable,
          ProgramActivationPeriod
        > {
  $$ProgramActivationPeriodsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProgramsTable _programIdTable(_$AppDatabase db) => db.programs
      .createAlias('program_activation_periods__program_id__programs__id');

  $$ProgramsTableProcessedTableManager get programId {
    final $_column = $_itemColumn<int>('program_id')!;

    final manager = $$ProgramsTableTableManager(
      $_db,
      $_db.programs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProgramActivationPeriodsTableFilterComposer
    extends Composer<_$AppDatabase, $ProgramActivationPeriodsTable> {
  $$ProgramActivationPeriodsTableFilterComposer({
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

  ColumnFilters<DateTime> get activatedAt => $composableBuilder(
    column: $table.activatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activatedDate => $composableBuilder(
    column: $table.activatedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pausedAt => $composableBuilder(
    column: $table.pausedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pausedDate => $composableBuilder(
    column: $table.pausedDate,
    builder: (column) => ColumnFilters(column),
  );

  $$ProgramsTableFilterComposer get programId {
    final $$ProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableFilterComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramActivationPeriodsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgramActivationPeriodsTable> {
  $$ProgramActivationPeriodsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get activatedAt => $composableBuilder(
    column: $table.activatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activatedDate => $composableBuilder(
    column: $table.activatedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pausedAt => $composableBuilder(
    column: $table.pausedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pausedDate => $composableBuilder(
    column: $table.pausedDate,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProgramsTableOrderingComposer get programId {
    final $$ProgramsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableOrderingComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramActivationPeriodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgramActivationPeriodsTable> {
  $$ProgramActivationPeriodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get activatedAt => $composableBuilder(
    column: $table.activatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get activatedDate => $composableBuilder(
    column: $table.activatedDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get pausedAt =>
      $composableBuilder(column: $table.pausedAt, builder: (column) => column);

  GeneratedColumn<String> get pausedDate => $composableBuilder(
    column: $table.pausedDate,
    builder: (column) => column,
  );

  $$ProgramsTableAnnotationComposer get programId {
    final $$ProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramActivationPeriodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgramActivationPeriodsTable,
          ProgramActivationPeriod,
          $$ProgramActivationPeriodsTableFilterComposer,
          $$ProgramActivationPeriodsTableOrderingComposer,
          $$ProgramActivationPeriodsTableAnnotationComposer,
          $$ProgramActivationPeriodsTableCreateCompanionBuilder,
          $$ProgramActivationPeriodsTableUpdateCompanionBuilder,
          (ProgramActivationPeriod, $$ProgramActivationPeriodsTableReferences),
          ProgramActivationPeriod,
          PrefetchHooks Function({bool programId})
        > {
  $$ProgramActivationPeriodsTableTableManager(
    _$AppDatabase db,
    $ProgramActivationPeriodsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgramActivationPeriodsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ProgramActivationPeriodsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ProgramActivationPeriodsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> programId = const Value.absent(),
                Value<DateTime> activatedAt = const Value.absent(),
                Value<String> activatedDate = const Value.absent(),
                Value<DateTime?> pausedAt = const Value.absent(),
                Value<String?> pausedDate = const Value.absent(),
              }) => ProgramActivationPeriodsCompanion(
                id: id,
                programId: programId,
                activatedAt: activatedAt,
                activatedDate: activatedDate,
                pausedAt: pausedAt,
                pausedDate: pausedDate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int programId,
                required DateTime activatedAt,
                required String activatedDate,
                Value<DateTime?> pausedAt = const Value.absent(),
                Value<String?> pausedDate = const Value.absent(),
              }) => ProgramActivationPeriodsCompanion.insert(
                id: id,
                programId: programId,
                activatedAt: activatedAt,
                activatedDate: activatedDate,
                pausedAt: pausedAt,
                pausedDate: pausedDate,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ProgramActivationPeriodsTable,
                    ProgramActivationPeriod
                  >(table),
                  $$ProgramActivationPeriodsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({programId = false}) {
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
                    if (programId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.programId,
                        referencedTable:
                            $$ProgramActivationPeriodsTableReferences
                                ._programIdTable(db),
                        referencedColumn:
                            $$ProgramActivationPeriodsTableReferences
                                ._programIdTable(db)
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

typedef $$ProgramActivationPeriodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgramActivationPeriodsTable,
      ProgramActivationPeriod,
      $$ProgramActivationPeriodsTableFilterComposer,
      $$ProgramActivationPeriodsTableOrderingComposer,
      $$ProgramActivationPeriodsTableAnnotationComposer,
      $$ProgramActivationPeriodsTableCreateCompanionBuilder,
      $$ProgramActivationPeriodsTableUpdateCompanionBuilder,
      (ProgramActivationPeriod, $$ProgramActivationPeriodsTableReferences),
      ProgramActivationPeriod,
      PrefetchHooks Function({bool programId})
    >;
typedef $$SourcesTableCreateCompanionBuilder = SourcesCompanion Function({
  Value<int> id,
  required int programId,
  required String youtubeVideoId,
  required String title,
  required String thumbnailUrl,
  required int durationSec,
  required int sortOrder,
  Value<String> failedModesJson,
  Value<String?> manualTranscript,
  Value<String> status,
  Value<String?> statusMessage,
});
typedef $$SourcesTableUpdateCompanionBuilder = SourcesCompanion Function({
  Value<int> id,
  Value<int> programId,
  Value<String> youtubeVideoId,
  Value<String> title,
  Value<String> thumbnailUrl,
  Value<int> durationSec,
  Value<int> sortOrder,
  Value<String> failedModesJson,
  Value<String?> manualTranscript,
  Value<String> status,
  Value<String?> statusMessage,
});

final class $$SourcesTableReferences
    extends BaseReferences<_$AppDatabase, $SourcesTable, Source> {
  $$SourcesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProgramsTable _programIdTable(_$AppDatabase db) =>
      db.programs.createAlias('sources__program_id__programs__id');

  $$ProgramsTableProcessedTableManager get programId {
    final $_column = $_itemColumn<int>('program_id')!;

    final manager = $$ProgramsTableTableManager(
      $_db,
      $_db.programs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ChunksTable, List<Chunk>> _chunksRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.chunks,
    aliasName: 'sources__id__chunks__source_id',
  );

  $$ChunksTableProcessedTableManager get chunksRefs {
    final manager = $$ChunksTableTableManager(
      $_db,
      $_db.chunks,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_chunksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$IngestionJobsTable, List<IngestionJob>>
  _ingestionJobsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.ingestionJobs,
    aliasName: 'sources__id__ingestion_jobs__source_id',
  );

  $$IngestionJobsTableProcessedTableManager get ingestionJobsRefs {
    final manager = $$IngestionJobsTableTableManager(
      $_db,
      $_db.ingestionJobs,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_ingestionJobsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SourcesTableFilterComposer
    extends Composer<_$AppDatabase, $SourcesTable> {
  $$SourcesTableFilterComposer({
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

  ColumnFilters<String> get youtubeVideoId => $composableBuilder(
    column: $table.youtubeVideoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnailUrl => $composableBuilder(
    column: $table.thumbnailUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get failedModesJson => $composableBuilder(
    column: $table.failedModesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manualTranscript => $composableBuilder(
    column: $table.manualTranscript,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get statusMessage => $composableBuilder(
    column: $table.statusMessage,
    builder: (column) => ColumnFilters(column),
  );

  $$ProgramsTableFilterComposer get programId {
    final $$ProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableFilterComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> chunksRefs(
    Expression<bool> Function($$ChunksTableFilterComposer f) f,
  ) {
    final $$ChunksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableFilterComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ingestionJobsRefs(
    Expression<bool> Function($$IngestionJobsTableFilterComposer f) f,
  ) {
    final $$IngestionJobsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ingestionJobs,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngestionJobsTableFilterComposer(
            $db: $db,
            $table: $db.ingestionJobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SourcesTableOrderingComposer
    extends Composer<_$AppDatabase, $SourcesTable> {
  $$SourcesTableOrderingComposer({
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

  ColumnOrderings<String> get youtubeVideoId => $composableBuilder(
    column: $table.youtubeVideoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnailUrl => $composableBuilder(
    column: $table.thumbnailUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get failedModesJson => $composableBuilder(
    column: $table.failedModesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manualTranscript => $composableBuilder(
    column: $table.manualTranscript,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statusMessage => $composableBuilder(
    column: $table.statusMessage,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProgramsTableOrderingComposer get programId {
    final $$ProgramsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableOrderingComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SourcesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SourcesTable> {
  $$SourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get youtubeVideoId => $composableBuilder(
    column: $table.youtubeVideoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get thumbnailUrl => $composableBuilder(
    column: $table.thumbnailUrl,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get failedModesJson => $composableBuilder(
    column: $table.failedModesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get manualTranscript => $composableBuilder(
    column: $table.manualTranscript,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get statusMessage => $composableBuilder(
    column: $table.statusMessage,
    builder: (column) => column,
  );

  $$ProgramsTableAnnotationComposer get programId {
    final $$ProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> chunksRefs<T extends Object>(
    Expression<T> Function($$ChunksTableAnnotationComposer a) f,
  ) {
    final $$ChunksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableAnnotationComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> ingestionJobsRefs<T extends Object>(
    Expression<T> Function($$IngestionJobsTableAnnotationComposer a) f,
  ) {
    final $$IngestionJobsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ingestionJobs,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngestionJobsTableAnnotationComposer(
            $db: $db,
            $table: $db.ingestionJobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SourcesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SourcesTable,
          Source,
          $$SourcesTableFilterComposer,
          $$SourcesTableOrderingComposer,
          $$SourcesTableAnnotationComposer,
          $$SourcesTableCreateCompanionBuilder,
          $$SourcesTableUpdateCompanionBuilder,
          (Source, $$SourcesTableReferences),
          Source,
          PrefetchHooks Function({
            bool programId,
            bool chunksRefs,
            bool ingestionJobsRefs,
          })
        > {
  $$SourcesTableTableManager(_$AppDatabase db, $SourcesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SourcesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> programId = const Value.absent(),
                Value<String> youtubeVideoId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> thumbnailUrl = const Value.absent(),
                Value<int> durationSec = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> failedModesJson = const Value.absent(),
                Value<String?> manualTranscript = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> statusMessage = const Value.absent(),
              }) => SourcesCompanion(
                id: id,
                programId: programId,
                youtubeVideoId: youtubeVideoId,
                title: title,
                thumbnailUrl: thumbnailUrl,
                durationSec: durationSec,
                sortOrder: sortOrder,
                failedModesJson: failedModesJson,
                manualTranscript: manualTranscript,
                status: status,
                statusMessage: statusMessage,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int programId,
                required String youtubeVideoId,
                required String title,
                required String thumbnailUrl,
                required int durationSec,
                required int sortOrder,
                Value<String> failedModesJson = const Value.absent(),
                Value<String?> manualTranscript = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> statusMessage = const Value.absent(),
              }) => SourcesCompanion.insert(
                id: id,
                programId: programId,
                youtubeVideoId: youtubeVideoId,
                title: title,
                thumbnailUrl: thumbnailUrl,
                durationSec: durationSec,
                sortOrder: sortOrder,
                failedModesJson: failedModesJson,
                manualTranscript: manualTranscript,
                status: status,
                statusMessage: statusMessage,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SourcesTable, Source>(table),
                  $$SourcesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                programId = false,
                chunksRefs = false,
                ingestionJobsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (chunksRefs) db.chunks,
                    if (ingestionJobsRefs) db.ingestionJobs,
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
                        if (programId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.programId,
                            referencedTable: $$SourcesTableReferences
                                ._programIdTable(db),
                            referencedColumn: $$SourcesTableReferences
                                ._programIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (chunksRefs)
                        await $_getPrefetchedDataByColumns<
                          Source,
                          $SourcesTable,
                          Chunk,
                          $ChunksTable
                        >(
                          currentTable: table,
                          referencedTable: $$SourcesTableReferences
                              ._chunksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SourcesTableReferences(
                                db,
                                table,
                                p0,
                              ).chunksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'source_id',
                          typedResults: items,
                        ),
                      if (ingestionJobsRefs)
                        await $_getPrefetchedDataByColumns<
                          Source,
                          $SourcesTable,
                          IngestionJob,
                          $IngestionJobsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SourcesTableReferences
                              ._ingestionJobsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SourcesTableReferences(
                                db,
                                table,
                                p0,
                              ).ingestionJobsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'source_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SourcesTable,
      Source,
      $$SourcesTableFilterComposer,
      $$SourcesTableOrderingComposer,
      $$SourcesTableAnnotationComposer,
      $$SourcesTableCreateCompanionBuilder,
      $$SourcesTableUpdateCompanionBuilder,
      (Source, $$SourcesTableReferences),
      Source,
      PrefetchHooks Function({
        bool programId,
        bool chunksRefs,
        bool ingestionJobsRefs,
      })
    >;
typedef $$ChunksTableCreateCompanionBuilder = ChunksCompanion Function({
  Value<int> id,
  required int programId,
  required int sourceId,
  required int chunkIndex,
  required int globalOrder,
  required int startSec,
  required int endSec,
  required String title,
  required String keyPointsJson,
  Value<String> status,
});
typedef $$ChunksTableUpdateCompanionBuilder = ChunksCompanion Function({
  Value<int> id,
  Value<int> programId,
  Value<int> sourceId,
  Value<int> chunkIndex,
  Value<int> globalOrder,
  Value<int> startSec,
  Value<int> endSec,
  Value<String> title,
  Value<String> keyPointsJson,
  Value<String> status,
});

final class $$ChunksTableReferences
    extends BaseReferences<_$AppDatabase, $ChunksTable, Chunk> {
  $$ChunksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProgramsTable _programIdTable(_$AppDatabase db) =>
      db.programs.createAlias('chunks__program_id__programs__id');

  $$ProgramsTableProcessedTableManager get programId {
    final $_column = $_itemColumn<int>('program_id')!;

    final manager = $$ProgramsTableTableManager(
      $_db,
      $_db.programs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SourcesTable _sourceIdTable(_$AppDatabase db) =>
      db.sources.createAlias('chunks__source_id__sources__id');

  $$SourcesTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<int>('source_id')!;

    final manager = $$SourcesTableTableManager(
      $_db,
      $_db.sources,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$QuestionsTable, List<Question>>
  _questionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.questions,
    aliasName: 'chunks__id__questions__chunk_id',
  );

  $$QuestionsTableProcessedTableManager get questionsRefs {
    final manager = $$QuestionsTableTableManager(
      $_db,
      $_db.questions,
    ).filter((f) => f.chunkId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_questionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DayRecordsTable, List<DayRecord>>
  _dayRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dayRecords,
    aliasName: 'chunks__id__day_records__assigned_chunk_id',
  );

  $$DayRecordsTableProcessedTableManager get dayRecordsRefs {
    final manager = $$DayRecordsTableTableManager(
      $_db,
      $_db.dayRecords,
    ).filter((f) => f.assignedChunkId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dayRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ChunkDocumentLinksTable, List<ChunkDocumentLink>>
  _chunkDocumentLinksRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.chunkDocumentLinks,
        aliasName: 'chunks__id__chunk_document_links__chunk_id',
      );

  $$ChunkDocumentLinksTableProcessedTableManager get chunkDocumentLinksRefs {
    final manager = $$ChunkDocumentLinksTableTableManager(
      $_db,
      $_db.chunkDocumentLinks,
    ).filter((f) => f.chunkId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _chunkDocumentLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LessonNotesTable, List<LessonNote>>
  _lessonNotesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.lessonNotes,
    aliasName: 'chunks__id__lesson_notes__chunk_id',
  );

  $$LessonNotesTableProcessedTableManager get lessonNotesRefs {
    final manager = $$LessonNotesTableTableManager(
      $_db,
      $_db.lessonNotes,
    ).filter((f) => f.chunkId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_lessonNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ChunksTableFilterComposer
    extends Composer<_$AppDatabase, $ChunksTable> {
  $$ChunksTableFilterComposer({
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

  ColumnFilters<int> get chunkIndex => $composableBuilder(
    column: $table.chunkIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get globalOrder => $composableBuilder(
    column: $table.globalOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startSec => $composableBuilder(
    column: $table.startSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endSec => $composableBuilder(
    column: $table.endSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keyPointsJson => $composableBuilder(
    column: $table.keyPointsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$ProgramsTableFilterComposer get programId {
    final $$ProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableFilterComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SourcesTableFilterComposer get sourceId {
    final $$SourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourcesTableFilterComposer(
            $db: $db,
            $table: $db.sources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> questionsRefs(
    Expression<bool> Function($$QuestionsTableFilterComposer f) f,
  ) {
    final $$QuestionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.questions,
      getReferencedColumn: (t) => t.chunkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuestionsTableFilterComposer(
            $db: $db,
            $table: $db.questions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dayRecordsRefs(
    Expression<bool> Function($$DayRecordsTableFilterComposer f) f,
  ) {
    final $$DayRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dayRecords,
      getReferencedColumn: (t) => t.assignedChunkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DayRecordsTableFilterComposer(
            $db: $db,
            $table: $db.dayRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> chunkDocumentLinksRefs(
    Expression<bool> Function($$ChunkDocumentLinksTableFilterComposer f) f,
  ) {
    final $$ChunkDocumentLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chunkDocumentLinks,
      getReferencedColumn: (t) => t.chunkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunkDocumentLinksTableFilterComposer(
            $db: $db,
            $table: $db.chunkDocumentLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> lessonNotesRefs(
    Expression<bool> Function($$LessonNotesTableFilterComposer f) f,
  ) {
    final $$LessonNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lessonNotes,
      getReferencedColumn: (t) => t.chunkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonNotesTableFilterComposer(
            $db: $db,
            $table: $db.lessonNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChunksTableOrderingComposer
    extends Composer<_$AppDatabase, $ChunksTable> {
  $$ChunksTableOrderingComposer({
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

  ColumnOrderings<int> get chunkIndex => $composableBuilder(
    column: $table.chunkIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get globalOrder => $composableBuilder(
    column: $table.globalOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startSec => $composableBuilder(
    column: $table.startSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endSec => $composableBuilder(
    column: $table.endSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keyPointsJson => $composableBuilder(
    column: $table.keyPointsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProgramsTableOrderingComposer get programId {
    final $$ProgramsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableOrderingComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SourcesTableOrderingComposer get sourceId {
    final $$SourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourcesTableOrderingComposer(
            $db: $db,
            $table: $db.sources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChunksTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChunksTable> {
  $$ChunksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get chunkIndex => $composableBuilder(
    column: $table.chunkIndex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get globalOrder => $composableBuilder(
    column: $table.globalOrder,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startSec =>
      $composableBuilder(column: $table.startSec, builder: (column) => column);

  GeneratedColumn<int> get endSec =>
      $composableBuilder(column: $table.endSec, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get keyPointsJson => $composableBuilder(
    column: $table.keyPointsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$ProgramsTableAnnotationComposer get programId {
    final $$ProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SourcesTableAnnotationComposer get sourceId {
    final $$SourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.sources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> questionsRefs<T extends Object>(
    Expression<T> Function($$QuestionsTableAnnotationComposer a) f,
  ) {
    final $$QuestionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.questions,
      getReferencedColumn: (t) => t.chunkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuestionsTableAnnotationComposer(
            $db: $db,
            $table: $db.questions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> dayRecordsRefs<T extends Object>(
    Expression<T> Function($$DayRecordsTableAnnotationComposer a) f,
  ) {
    final $$DayRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dayRecords,
      getReferencedColumn: (t) => t.assignedChunkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DayRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.dayRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> chunkDocumentLinksRefs<T extends Object>(
    Expression<T> Function($$ChunkDocumentLinksTableAnnotationComposer a) f,
  ) {
    final $$ChunkDocumentLinksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.chunkDocumentLinks,
          getReferencedColumn: (t) => t.chunkId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ChunkDocumentLinksTableAnnotationComposer(
                $db: $db,
                $table: $db.chunkDocumentLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> lessonNotesRefs<T extends Object>(
    Expression<T> Function($$LessonNotesTableAnnotationComposer a) f,
  ) {
    final $$LessonNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lessonNotes,
      getReferencedColumn: (t) => t.chunkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LessonNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.lessonNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChunksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChunksTable,
          Chunk,
          $$ChunksTableFilterComposer,
          $$ChunksTableOrderingComposer,
          $$ChunksTableAnnotationComposer,
          $$ChunksTableCreateCompanionBuilder,
          $$ChunksTableUpdateCompanionBuilder,
          (Chunk, $$ChunksTableReferences),
          Chunk,
          PrefetchHooks Function({
            bool programId,
            bool sourceId,
            bool questionsRefs,
            bool dayRecordsRefs,
            bool chunkDocumentLinksRefs,
            bool lessonNotesRefs,
          })
        > {
  $$ChunksTableTableManager(_$AppDatabase db, $ChunksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChunksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChunksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChunksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> programId = const Value.absent(),
                Value<int> sourceId = const Value.absent(),
                Value<int> chunkIndex = const Value.absent(),
                Value<int> globalOrder = const Value.absent(),
                Value<int> startSec = const Value.absent(),
                Value<int> endSec = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> keyPointsJson = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => ChunksCompanion(
                id: id,
                programId: programId,
                sourceId: sourceId,
                chunkIndex: chunkIndex,
                globalOrder: globalOrder,
                startSec: startSec,
                endSec: endSec,
                title: title,
                keyPointsJson: keyPointsJson,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int programId,
                required int sourceId,
                required int chunkIndex,
                required int globalOrder,
                required int startSec,
                required int endSec,
                required String title,
                required String keyPointsJson,
                Value<String> status = const Value.absent(),
              }) => ChunksCompanion.insert(
                id: id,
                programId: programId,
                sourceId: sourceId,
                chunkIndex: chunkIndex,
                globalOrder: globalOrder,
                startSec: startSec,
                endSec: endSec,
                title: title,
                keyPointsJson: keyPointsJson,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChunksTable, Chunk>(table),
                  $$ChunksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                programId = false,
                sourceId = false,
                questionsRefs = false,
                dayRecordsRefs = false,
                chunkDocumentLinksRefs = false,
                lessonNotesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (questionsRefs) db.questions,
                    if (dayRecordsRefs) db.dayRecords,
                    if (chunkDocumentLinksRefs) db.chunkDocumentLinks,
                    if (lessonNotesRefs) db.lessonNotes,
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
                        if (programId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.programId,
                            referencedTable: $$ChunksTableReferences
                                ._programIdTable(db),
                            referencedColumn: $$ChunksTableReferences
                                ._programIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (sourceId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sourceId,
                            referencedTable: $$ChunksTableReferences
                                ._sourceIdTable(db),
                            referencedColumn: $$ChunksTableReferences
                                ._sourceIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (questionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Chunk,
                          $ChunksTable,
                          Question,
                          $QuestionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChunksTableReferences
                              ._questionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChunksTableReferences(
                                db,
                                table,
                                p0,
                              ).questionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'chunk_id',
                          typedResults: items,
                        ),
                      if (dayRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Chunk,
                          $ChunksTable,
                          DayRecord,
                          $DayRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChunksTableReferences
                              ._dayRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChunksTableReferences(
                                db,
                                table,
                                p0,
                              ).dayRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'assigned_chunk_id',
                          typedResults: items,
                        ),
                      if (chunkDocumentLinksRefs)
                        await $_getPrefetchedDataByColumns<
                          Chunk,
                          $ChunksTable,
                          ChunkDocumentLink,
                          $ChunkDocumentLinksTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChunksTableReferences
                              ._chunkDocumentLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChunksTableReferences(
                                db,
                                table,
                                p0,
                              ).chunkDocumentLinksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'chunk_id',
                          typedResults: items,
                        ),
                      if (lessonNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          Chunk,
                          $ChunksTable,
                          LessonNote,
                          $LessonNotesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChunksTableReferences
                              ._lessonNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChunksTableReferences(
                                db,
                                table,
                                p0,
                              ).lessonNotesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'chunk_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ChunksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChunksTable,
      Chunk,
      $$ChunksTableFilterComposer,
      $$ChunksTableOrderingComposer,
      $$ChunksTableAnnotationComposer,
      $$ChunksTableCreateCompanionBuilder,
      $$ChunksTableUpdateCompanionBuilder,
      (Chunk, $$ChunksTableReferences),
      Chunk,
      PrefetchHooks Function({
        bool programId,
        bool sourceId,
        bool questionsRefs,
        bool dayRecordsRefs,
        bool chunkDocumentLinksRefs,
        bool lessonNotesRefs,
      })
    >;
typedef $$WeeklyQuizzesTableCreateCompanionBuilder =
    WeeklyQuizzesCompanion Function({
      Value<int> id,
      required int programId,
      required String quizDate,
      required String coveredChunkIdsJson,
      Value<String> status,
      required DateTime createdAt,
    });
typedef $$WeeklyQuizzesTableUpdateCompanionBuilder =
    WeeklyQuizzesCompanion Function({
      Value<int> id,
      Value<int> programId,
      Value<String> quizDate,
      Value<String> coveredChunkIdsJson,
      Value<String> status,
      Value<DateTime> createdAt,
    });

final class $$WeeklyQuizzesTableReferences
    extends BaseReferences<_$AppDatabase, $WeeklyQuizzesTable, WeeklyQuiz> {
  $$WeeklyQuizzesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProgramsTable _programIdTable(_$AppDatabase db) =>
      db.programs.createAlias('weekly_quizzes__program_id__programs__id');

  $$ProgramsTableProcessedTableManager get programId {
    final $_column = $_itemColumn<int>('program_id')!;

    final manager = $$ProgramsTableTableManager(
      $_db,
      $_db.programs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$QuestionsTable, List<Question>>
  _questionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.questions,
    aliasName: 'weekly_quizzes__id__questions__weekly_quiz_id',
  );

  $$QuestionsTableProcessedTableManager get questionsRefs {
    final manager = $$QuestionsTableTableManager(
      $_db,
      $_db.questions,
    ).filter((f) => f.weeklyQuizId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_questionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DayRecordsTable, List<DayRecord>>
  _dayRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dayRecords,
    aliasName: 'weekly_quizzes__id__day_records__weekly_quiz_id',
  );

  $$DayRecordsTableProcessedTableManager get dayRecordsRefs {
    final manager = $$DayRecordsTableTableManager(
      $_db,
      $_db.dayRecords,
    ).filter((f) => f.weeklyQuizId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dayRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WeeklyQuizzesTableFilterComposer
    extends Composer<_$AppDatabase, $WeeklyQuizzesTable> {
  $$WeeklyQuizzesTableFilterComposer({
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

  ColumnFilters<String> get quizDate => $composableBuilder(
    column: $table.quizDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coveredChunkIdsJson => $composableBuilder(
    column: $table.coveredChunkIdsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProgramsTableFilterComposer get programId {
    final $$ProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableFilterComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> questionsRefs(
    Expression<bool> Function($$QuestionsTableFilterComposer f) f,
  ) {
    final $$QuestionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.questions,
      getReferencedColumn: (t) => t.weeklyQuizId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuestionsTableFilterComposer(
            $db: $db,
            $table: $db.questions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dayRecordsRefs(
    Expression<bool> Function($$DayRecordsTableFilterComposer f) f,
  ) {
    final $$DayRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dayRecords,
      getReferencedColumn: (t) => t.weeklyQuizId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DayRecordsTableFilterComposer(
            $db: $db,
            $table: $db.dayRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WeeklyQuizzesTableOrderingComposer
    extends Composer<_$AppDatabase, $WeeklyQuizzesTable> {
  $$WeeklyQuizzesTableOrderingComposer({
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

  ColumnOrderings<String> get quizDate => $composableBuilder(
    column: $table.quizDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coveredChunkIdsJson => $composableBuilder(
    column: $table.coveredChunkIdsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProgramsTableOrderingComposer get programId {
    final $$ProgramsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableOrderingComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeeklyQuizzesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeeklyQuizzesTable> {
  $$WeeklyQuizzesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get quizDate =>
      $composableBuilder(column: $table.quizDate, builder: (column) => column);

  GeneratedColumn<String> get coveredChunkIdsJson => $composableBuilder(
    column: $table.coveredChunkIdsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProgramsTableAnnotationComposer get programId {
    final $$ProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> questionsRefs<T extends Object>(
    Expression<T> Function($$QuestionsTableAnnotationComposer a) f,
  ) {
    final $$QuestionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.questions,
      getReferencedColumn: (t) => t.weeklyQuizId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuestionsTableAnnotationComposer(
            $db: $db,
            $table: $db.questions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> dayRecordsRefs<T extends Object>(
    Expression<T> Function($$DayRecordsTableAnnotationComposer a) f,
  ) {
    final $$DayRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dayRecords,
      getReferencedColumn: (t) => t.weeklyQuizId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DayRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.dayRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WeeklyQuizzesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeeklyQuizzesTable,
          WeeklyQuiz,
          $$WeeklyQuizzesTableFilterComposer,
          $$WeeklyQuizzesTableOrderingComposer,
          $$WeeklyQuizzesTableAnnotationComposer,
          $$WeeklyQuizzesTableCreateCompanionBuilder,
          $$WeeklyQuizzesTableUpdateCompanionBuilder,
          (WeeklyQuiz, $$WeeklyQuizzesTableReferences),
          WeeklyQuiz,
          PrefetchHooks Function({
            bool programId,
            bool questionsRefs,
            bool dayRecordsRefs,
          })
        > {
  $$WeeklyQuizzesTableTableManager(_$AppDatabase db, $WeeklyQuizzesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeeklyQuizzesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeeklyQuizzesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeeklyQuizzesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> programId = const Value.absent(),
                Value<String> quizDate = const Value.absent(),
                Value<String> coveredChunkIdsJson = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => WeeklyQuizzesCompanion(
                id: id,
                programId: programId,
                quizDate: quizDate,
                coveredChunkIdsJson: coveredChunkIdsJson,
                status: status,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int programId,
                required String quizDate,
                required String coveredChunkIdsJson,
                Value<String> status = const Value.absent(),
                required DateTime createdAt,
              }) => WeeklyQuizzesCompanion.insert(
                id: id,
                programId: programId,
                quizDate: quizDate,
                coveredChunkIdsJson: coveredChunkIdsJson,
                status: status,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WeeklyQuizzesTable, WeeklyQuiz>(table),
                  $$WeeklyQuizzesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                programId = false,
                questionsRefs = false,
                dayRecordsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (questionsRefs) db.questions,
                    if (dayRecordsRefs) db.dayRecords,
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
                        if (programId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.programId,
                            referencedTable: $$WeeklyQuizzesTableReferences
                                ._programIdTable(db),
                            referencedColumn: $$WeeklyQuizzesTableReferences
                                ._programIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (questionsRefs)
                        await $_getPrefetchedDataByColumns<
                          WeeklyQuiz,
                          $WeeklyQuizzesTable,
                          Question,
                          $QuestionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$WeeklyQuizzesTableReferences
                              ._questionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WeeklyQuizzesTableReferences(
                                db,
                                table,
                                p0,
                              ).questionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'weekly_quiz_id',
                          typedResults: items,
                        ),
                      if (dayRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          WeeklyQuiz,
                          $WeeklyQuizzesTable,
                          DayRecord,
                          $DayRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$WeeklyQuizzesTableReferences
                              ._dayRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WeeklyQuizzesTableReferences(
                                db,
                                table,
                                p0,
                              ).dayRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'weekly_quiz_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$WeeklyQuizzesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeeklyQuizzesTable,
      WeeklyQuiz,
      $$WeeklyQuizzesTableFilterComposer,
      $$WeeklyQuizzesTableOrderingComposer,
      $$WeeklyQuizzesTableAnnotationComposer,
      $$WeeklyQuizzesTableCreateCompanionBuilder,
      $$WeeklyQuizzesTableUpdateCompanionBuilder,
      (WeeklyQuiz, $$WeeklyQuizzesTableReferences),
      WeeklyQuiz,
      PrefetchHooks Function({
        bool programId,
        bool questionsRefs,
        bool dayRecordsRefs,
      })
    >;
typedef $$QuestionsTableCreateCompanionBuilder = QuestionsCompanion Function({
  Value<int> id,
  Value<int?> chunkId,
  Value<int?> weeklyQuizId,
  required String questionText,
  required String optionsJson,
  required int correctIndex,
  required String explanation,
  required int sortOrder,
});
typedef $$QuestionsTableUpdateCompanionBuilder = QuestionsCompanion Function({
  Value<int> id,
  Value<int?> chunkId,
  Value<int?> weeklyQuizId,
  Value<String> questionText,
  Value<String> optionsJson,
  Value<int> correctIndex,
  Value<String> explanation,
  Value<int> sortOrder,
});

final class $$QuestionsTableReferences
    extends BaseReferences<_$AppDatabase, $QuestionsTable, Question> {
  $$QuestionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChunksTable _chunkIdTable(_$AppDatabase db) =>
      db.chunks.createAlias('questions__chunk_id__chunks__id');

  $$ChunksTableProcessedTableManager? get chunkId {
    final $_column = $_itemColumn<int>('chunk_id');
    if ($_column == null) return null;
    final manager = $$ChunksTableTableManager(
      $_db,
      $_db.chunks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_chunkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $WeeklyQuizzesTable _weeklyQuizIdTable(_$AppDatabase db) => db
      .weeklyQuizzes
      .createAlias('questions__weekly_quiz_id__weekly_quizzes__id');

  $$WeeklyQuizzesTableProcessedTableManager? get weeklyQuizId {
    final $_column = $_itemColumn<int>('weekly_quiz_id');
    if ($_column == null) return null;
    final manager = $$WeeklyQuizzesTableTableManager(
      $_db,
      $_db.weeklyQuizzes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_weeklyQuizIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$QuestionsTableFilterComposer
    extends Composer<_$AppDatabase, $QuestionsTable> {
  $$QuestionsTableFilterComposer({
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

  ColumnFilters<String> get questionText => $composableBuilder(
    column: $table.questionText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get correctIndex => $composableBuilder(
    column: $table.correctIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$ChunksTableFilterComposer get chunkId {
    final $$ChunksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chunkId,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableFilterComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WeeklyQuizzesTableFilterComposer get weeklyQuizId {
    final $$WeeklyQuizzesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.weeklyQuizId,
      referencedTable: $db.weeklyQuizzes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeeklyQuizzesTableFilterComposer(
            $db: $db,
            $table: $db.weeklyQuizzes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuestionsTableOrderingComposer
    extends Composer<_$AppDatabase, $QuestionsTable> {
  $$QuestionsTableOrderingComposer({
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

  ColumnOrderings<String> get questionText => $composableBuilder(
    column: $table.questionText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get correctIndex => $composableBuilder(
    column: $table.correctIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChunksTableOrderingComposer get chunkId {
    final $$ChunksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chunkId,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableOrderingComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WeeklyQuizzesTableOrderingComposer get weeklyQuizId {
    final $$WeeklyQuizzesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.weeklyQuizId,
      referencedTable: $db.weeklyQuizzes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeeklyQuizzesTableOrderingComposer(
            $db: $db,
            $table: $db.weeklyQuizzes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuestionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $QuestionsTable> {
  $$QuestionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get questionText => $composableBuilder(
    column: $table.questionText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get correctIndex => $composableBuilder(
    column: $table.correctIndex,
    builder: (column) => column,
  );

  GeneratedColumn<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$ChunksTableAnnotationComposer get chunkId {
    final $$ChunksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chunkId,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableAnnotationComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WeeklyQuizzesTableAnnotationComposer get weeklyQuizId {
    final $$WeeklyQuizzesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.weeklyQuizId,
      referencedTable: $db.weeklyQuizzes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeeklyQuizzesTableAnnotationComposer(
            $db: $db,
            $table: $db.weeklyQuizzes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuestionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuestionsTable,
          Question,
          $$QuestionsTableFilterComposer,
          $$QuestionsTableOrderingComposer,
          $$QuestionsTableAnnotationComposer,
          $$QuestionsTableCreateCompanionBuilder,
          $$QuestionsTableUpdateCompanionBuilder,
          (Question, $$QuestionsTableReferences),
          Question,
          PrefetchHooks Function({bool chunkId, bool weeklyQuizId})
        > {
  $$QuestionsTableTableManager(_$AppDatabase db, $QuestionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuestionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuestionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuestionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> chunkId = const Value.absent(),
                Value<int?> weeklyQuizId = const Value.absent(),
                Value<String> questionText = const Value.absent(),
                Value<String> optionsJson = const Value.absent(),
                Value<int> correctIndex = const Value.absent(),
                Value<String> explanation = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => QuestionsCompanion(
                id: id,
                chunkId: chunkId,
                weeklyQuizId: weeklyQuizId,
                questionText: questionText,
                optionsJson: optionsJson,
                correctIndex: correctIndex,
                explanation: explanation,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> chunkId = const Value.absent(),
                Value<int?> weeklyQuizId = const Value.absent(),
                required String questionText,
                required String optionsJson,
                required int correctIndex,
                required String explanation,
                required int sortOrder,
              }) => QuestionsCompanion.insert(
                id: id,
                chunkId: chunkId,
                weeklyQuizId: weeklyQuizId,
                questionText: questionText,
                optionsJson: optionsJson,
                correctIndex: correctIndex,
                explanation: explanation,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$QuestionsTable, Question>(table),
                  $$QuestionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({chunkId = false, weeklyQuizId = false}) {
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
                    if (chunkId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.chunkId,
                        referencedTable: $$QuestionsTableReferences
                            ._chunkIdTable(db),
                        referencedColumn: $$QuestionsTableReferences
                            ._chunkIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (weeklyQuizId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.weeklyQuizId,
                        referencedTable: $$QuestionsTableReferences
                            ._weeklyQuizIdTable(db),
                        referencedColumn: $$QuestionsTableReferences
                            ._weeklyQuizIdTable(db)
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

typedef $$QuestionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuestionsTable,
      Question,
      $$QuestionsTableFilterComposer,
      $$QuestionsTableOrderingComposer,
      $$QuestionsTableAnnotationComposer,
      $$QuestionsTableCreateCompanionBuilder,
      $$QuestionsTableUpdateCompanionBuilder,
      (Question, $$QuestionsTableReferences),
      Question,
      PrefetchHooks Function({bool chunkId, bool weeklyQuizId})
    >;
typedef $$DayRecordsTableCreateCompanionBuilder = DayRecordsCompanion Function({
  Value<int> id,
  required int programId,
  required String dateYmd,
  Value<int?> assignedChunkId,
  Value<int?> weeklyQuizId,
  Value<int> playbackPositionSec,
  Value<DateTime?> listenedAt,
  Value<DateTime?> quizAnsweredAt,
  Value<String?> answersJson,
  Value<int?> score,
  Value<int?> totalQuestions,
});
typedef $$DayRecordsTableUpdateCompanionBuilder = DayRecordsCompanion Function({
  Value<int> id,
  Value<int> programId,
  Value<String> dateYmd,
  Value<int?> assignedChunkId,
  Value<int?> weeklyQuizId,
  Value<int> playbackPositionSec,
  Value<DateTime?> listenedAt,
  Value<DateTime?> quizAnsweredAt,
  Value<String?> answersJson,
  Value<int?> score,
  Value<int?> totalQuestions,
});

final class $$DayRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $DayRecordsTable, DayRecord> {
  $$DayRecordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProgramsTable _programIdTable(_$AppDatabase db) =>
      db.programs.createAlias('day_records__program_id__programs__id');

  $$ProgramsTableProcessedTableManager get programId {
    final $_column = $_itemColumn<int>('program_id')!;

    final manager = $$ProgramsTableTableManager(
      $_db,
      $_db.programs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ChunksTable _assignedChunkIdTable(_$AppDatabase db) =>
      db.chunks.createAlias('day_records__assigned_chunk_id__chunks__id');

  $$ChunksTableProcessedTableManager? get assignedChunkId {
    final $_column = $_itemColumn<int>('assigned_chunk_id');
    if ($_column == null) return null;
    final manager = $$ChunksTableTableManager(
      $_db,
      $_db.chunks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_assignedChunkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $WeeklyQuizzesTable _weeklyQuizIdTable(_$AppDatabase db) => db
      .weeklyQuizzes
      .createAlias('day_records__weekly_quiz_id__weekly_quizzes__id');

  $$WeeklyQuizzesTableProcessedTableManager? get weeklyQuizId {
    final $_column = $_itemColumn<int>('weekly_quiz_id');
    if ($_column == null) return null;
    final manager = $$WeeklyQuizzesTableTableManager(
      $_db,
      $_db.weeklyQuizzes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_weeklyQuizIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DayRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $DayRecordsTable> {
  $$DayRecordsTableFilterComposer({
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

  ColumnFilters<String> get dateYmd => $composableBuilder(
    column: $table.dateYmd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get playbackPositionSec => $composableBuilder(
    column: $table.playbackPositionSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get listenedAt => $composableBuilder(
    column: $table.listenedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get quizAnsweredAt => $composableBuilder(
    column: $table.quizAnsweredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get answersJson => $composableBuilder(
    column: $table.answersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalQuestions => $composableBuilder(
    column: $table.totalQuestions,
    builder: (column) => ColumnFilters(column),
  );

  $$ProgramsTableFilterComposer get programId {
    final $$ProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableFilterComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ChunksTableFilterComposer get assignedChunkId {
    final $$ChunksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assignedChunkId,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableFilterComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WeeklyQuizzesTableFilterComposer get weeklyQuizId {
    final $$WeeklyQuizzesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.weeklyQuizId,
      referencedTable: $db.weeklyQuizzes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeeklyQuizzesTableFilterComposer(
            $db: $db,
            $table: $db.weeklyQuizzes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DayRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $DayRecordsTable> {
  $$DayRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get dateYmd => $composableBuilder(
    column: $table.dateYmd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get playbackPositionSec => $composableBuilder(
    column: $table.playbackPositionSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get listenedAt => $composableBuilder(
    column: $table.listenedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get quizAnsweredAt => $composableBuilder(
    column: $table.quizAnsweredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answersJson => $composableBuilder(
    column: $table.answersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalQuestions => $composableBuilder(
    column: $table.totalQuestions,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProgramsTableOrderingComposer get programId {
    final $$ProgramsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableOrderingComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ChunksTableOrderingComposer get assignedChunkId {
    final $$ChunksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assignedChunkId,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableOrderingComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WeeklyQuizzesTableOrderingComposer get weeklyQuizId {
    final $$WeeklyQuizzesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.weeklyQuizId,
      referencedTable: $db.weeklyQuizzes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeeklyQuizzesTableOrderingComposer(
            $db: $db,
            $table: $db.weeklyQuizzes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DayRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DayRecordsTable> {
  $$DayRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateYmd =>
      $composableBuilder(column: $table.dateYmd, builder: (column) => column);

  GeneratedColumn<int> get playbackPositionSec => $composableBuilder(
    column: $table.playbackPositionSec,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get listenedAt => $composableBuilder(
    column: $table.listenedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get quizAnsweredAt => $composableBuilder(
    column: $table.quizAnsweredAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get answersJson => $composableBuilder(
    column: $table.answersJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<int> get totalQuestions => $composableBuilder(
    column: $table.totalQuestions,
    builder: (column) => column,
  );

  $$ProgramsTableAnnotationComposer get programId {
    final $$ProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ChunksTableAnnotationComposer get assignedChunkId {
    final $$ChunksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assignedChunkId,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableAnnotationComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WeeklyQuizzesTableAnnotationComposer get weeklyQuizId {
    final $$WeeklyQuizzesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.weeklyQuizId,
      referencedTable: $db.weeklyQuizzes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeeklyQuizzesTableAnnotationComposer(
            $db: $db,
            $table: $db.weeklyQuizzes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DayRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DayRecordsTable,
          DayRecord,
          $$DayRecordsTableFilterComposer,
          $$DayRecordsTableOrderingComposer,
          $$DayRecordsTableAnnotationComposer,
          $$DayRecordsTableCreateCompanionBuilder,
          $$DayRecordsTableUpdateCompanionBuilder,
          (DayRecord, $$DayRecordsTableReferences),
          DayRecord,
          PrefetchHooks Function({
            bool programId,
            bool assignedChunkId,
            bool weeklyQuizId,
          })
        > {
  $$DayRecordsTableTableManager(_$AppDatabase db, $DayRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DayRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DayRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DayRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> programId = const Value.absent(),
                Value<String> dateYmd = const Value.absent(),
                Value<int?> assignedChunkId = const Value.absent(),
                Value<int?> weeklyQuizId = const Value.absent(),
                Value<int> playbackPositionSec = const Value.absent(),
                Value<DateTime?> listenedAt = const Value.absent(),
                Value<DateTime?> quizAnsweredAt = const Value.absent(),
                Value<String?> answersJson = const Value.absent(),
                Value<int?> score = const Value.absent(),
                Value<int?> totalQuestions = const Value.absent(),
              }) => DayRecordsCompanion(
                id: id,
                programId: programId,
                dateYmd: dateYmd,
                assignedChunkId: assignedChunkId,
                weeklyQuizId: weeklyQuizId,
                playbackPositionSec: playbackPositionSec,
                listenedAt: listenedAt,
                quizAnsweredAt: quizAnsweredAt,
                answersJson: answersJson,
                score: score,
                totalQuestions: totalQuestions,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int programId,
                required String dateYmd,
                Value<int?> assignedChunkId = const Value.absent(),
                Value<int?> weeklyQuizId = const Value.absent(),
                Value<int> playbackPositionSec = const Value.absent(),
                Value<DateTime?> listenedAt = const Value.absent(),
                Value<DateTime?> quizAnsweredAt = const Value.absent(),
                Value<String?> answersJson = const Value.absent(),
                Value<int?> score = const Value.absent(),
                Value<int?> totalQuestions = const Value.absent(),
              }) => DayRecordsCompanion.insert(
                id: id,
                programId: programId,
                dateYmd: dateYmd,
                assignedChunkId: assignedChunkId,
                weeklyQuizId: weeklyQuizId,
                playbackPositionSec: playbackPositionSec,
                listenedAt: listenedAt,
                quizAnsweredAt: quizAnsweredAt,
                answersJson: answersJson,
                score: score,
                totalQuestions: totalQuestions,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DayRecordsTable, DayRecord>(table),
                  $$DayRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                programId = false,
                assignedChunkId = false,
                weeklyQuizId = false,
              }) {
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
                        if (programId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.programId,
                            referencedTable: $$DayRecordsTableReferences
                                ._programIdTable(db),
                            referencedColumn: $$DayRecordsTableReferences
                                ._programIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (assignedChunkId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.assignedChunkId,
                            referencedTable: $$DayRecordsTableReferences
                                ._assignedChunkIdTable(db),
                            referencedColumn: $$DayRecordsTableReferences
                                ._assignedChunkIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (weeklyQuizId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.weeklyQuizId,
                            referencedTable: $$DayRecordsTableReferences
                                ._weeklyQuizIdTable(db),
                            referencedColumn: $$DayRecordsTableReferences
                                ._weeklyQuizIdTable(db)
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

typedef $$DayRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DayRecordsTable,
      DayRecord,
      $$DayRecordsTableFilterComposer,
      $$DayRecordsTableOrderingComposer,
      $$DayRecordsTableAnnotationComposer,
      $$DayRecordsTableCreateCompanionBuilder,
      $$DayRecordsTableUpdateCompanionBuilder,
      (DayRecord, $$DayRecordsTableReferences),
      DayRecord,
      PrefetchHooks Function({
        bool programId,
        bool assignedChunkId,
        bool weeklyQuizId,
      })
    >;
typedef $$IngestionJobsTableCreateCompanionBuilder =
    IngestionJobsCompanion Function({
      Value<int> id,
      required int programId,
      Value<int?> sourceId,
      Value<String?> weeklyQuizDate,
      required String jobType,
      Value<String> status,
      Value<int> attempts,
      Value<DateTime?> nextRetryAt,
      Value<String?> lastError,
      required DateTime updatedAt,
    });
typedef $$IngestionJobsTableUpdateCompanionBuilder =
    IngestionJobsCompanion Function({
      Value<int> id,
      Value<int> programId,
      Value<int?> sourceId,
      Value<String?> weeklyQuizDate,
      Value<String> jobType,
      Value<String> status,
      Value<int> attempts,
      Value<DateTime?> nextRetryAt,
      Value<String?> lastError,
      Value<DateTime> updatedAt,
    });

final class $$IngestionJobsTableReferences
    extends BaseReferences<_$AppDatabase, $IngestionJobsTable, IngestionJob> {
  $$IngestionJobsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProgramsTable _programIdTable(_$AppDatabase db) =>
      db.programs.createAlias('ingestion_jobs__program_id__programs__id');

  $$ProgramsTableProcessedTableManager get programId {
    final $_column = $_itemColumn<int>('program_id')!;

    final manager = $$ProgramsTableTableManager(
      $_db,
      $_db.programs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SourcesTable _sourceIdTable(_$AppDatabase db) =>
      db.sources.createAlias('ingestion_jobs__source_id__sources__id');

  $$SourcesTableProcessedTableManager? get sourceId {
    final $_column = $_itemColumn<int>('source_id');
    if ($_column == null) return null;
    final manager = $$SourcesTableTableManager(
      $_db,
      $_db.sources,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$IngestionJobsTableFilterComposer
    extends Composer<_$AppDatabase, $IngestionJobsTable> {
  $$IngestionJobsTableFilterComposer({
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

  ColumnFilters<String> get weeklyQuizDate => $composableBuilder(
    column: $table.weeklyQuizDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jobType => $composableBuilder(
    column: $table.jobType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProgramsTableFilterComposer get programId {
    final $$ProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableFilterComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SourcesTableFilterComposer get sourceId {
    final $$SourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourcesTableFilterComposer(
            $db: $db,
            $table: $db.sources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IngestionJobsTableOrderingComposer
    extends Composer<_$AppDatabase, $IngestionJobsTable> {
  $$IngestionJobsTableOrderingComposer({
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

  ColumnOrderings<String> get weeklyQuizDate => $composableBuilder(
    column: $table.weeklyQuizDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jobType => $composableBuilder(
    column: $table.jobType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProgramsTableOrderingComposer get programId {
    final $$ProgramsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableOrderingComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SourcesTableOrderingComposer get sourceId {
    final $$SourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourcesTableOrderingComposer(
            $db: $db,
            $table: $db.sources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IngestionJobsTableAnnotationComposer
    extends Composer<_$AppDatabase, $IngestionJobsTable> {
  $$IngestionJobsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get weeklyQuizDate => $composableBuilder(
    column: $table.weeklyQuizDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get jobType =>
      $composableBuilder(column: $table.jobType, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProgramsTableAnnotationComposer get programId {
    final $$ProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SourcesTableAnnotationComposer get sourceId {
    final $$SourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.sources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IngestionJobsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IngestionJobsTable,
          IngestionJob,
          $$IngestionJobsTableFilterComposer,
          $$IngestionJobsTableOrderingComposer,
          $$IngestionJobsTableAnnotationComposer,
          $$IngestionJobsTableCreateCompanionBuilder,
          $$IngestionJobsTableUpdateCompanionBuilder,
          (IngestionJob, $$IngestionJobsTableReferences),
          IngestionJob,
          PrefetchHooks Function({bool programId, bool sourceId})
        > {
  $$IngestionJobsTableTableManager(_$AppDatabase db, $IngestionJobsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IngestionJobsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IngestionJobsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IngestionJobsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> programId = const Value.absent(),
                Value<int?> sourceId = const Value.absent(),
                Value<String?> weeklyQuizDate = const Value.absent(),
                Value<String> jobType = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<DateTime?> nextRetryAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => IngestionJobsCompanion(
                id: id,
                programId: programId,
                sourceId: sourceId,
                weeklyQuizDate: weeklyQuizDate,
                jobType: jobType,
                status: status,
                attempts: attempts,
                nextRetryAt: nextRetryAt,
                lastError: lastError,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int programId,
                Value<int?> sourceId = const Value.absent(),
                Value<String?> weeklyQuizDate = const Value.absent(),
                required String jobType,
                Value<String> status = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<DateTime?> nextRetryAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                required DateTime updatedAt,
              }) => IngestionJobsCompanion.insert(
                id: id,
                programId: programId,
                sourceId: sourceId,
                weeklyQuizDate: weeklyQuizDate,
                jobType: jobType,
                status: status,
                attempts: attempts,
                nextRetryAt: nextRetryAt,
                lastError: lastError,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$IngestionJobsTable, IngestionJob>(table),
                  $$IngestionJobsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({programId = false, sourceId = false}) {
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
                    if (programId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.programId,
                        referencedTable: $$IngestionJobsTableReferences
                            ._programIdTable(db),
                        referencedColumn: $$IngestionJobsTableReferences
                            ._programIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (sourceId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sourceId,
                        referencedTable: $$IngestionJobsTableReferences
                            ._sourceIdTable(db),
                        referencedColumn: $$IngestionJobsTableReferences
                            ._sourceIdTable(db)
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

typedef $$IngestionJobsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IngestionJobsTable,
      IngestionJob,
      $$IngestionJobsTableFilterComposer,
      $$IngestionJobsTableOrderingComposer,
      $$IngestionJobsTableAnnotationComposer,
      $$IngestionJobsTableCreateCompanionBuilder,
      $$IngestionJobsTableUpdateCompanionBuilder,
      (IngestionJob, $$IngestionJobsTableReferences),
      IngestionJob,
      PrefetchHooks Function({bool programId, bool sourceId})
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<bool> onboardingCompleted,
      Value<String> themeMode,
      Value<int?> activeProgramId,
      Value<int> dailyVideoSecondsUsed,
      Value<String?> dailyVideoSecondsDate,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<bool> onboardingCompleted,
      Value<String> themeMode,
      Value<int?> activeProgramId,
      Value<int> dailyVideoSecondsUsed,
      Value<String?> dailyVideoSecondsDate,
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
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get activeProgramId => $composableBuilder(
    column: $table.activeProgramId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyVideoSecondsUsed => $composableBuilder(
    column: $table.dailyVideoSecondsUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dailyVideoSecondsDate => $composableBuilder(
    column: $table.dailyVideoSecondsDate,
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
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get activeProgramId => $composableBuilder(
    column: $table.activeProgramId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyVideoSecondsUsed => $composableBuilder(
    column: $table.dailyVideoSecondsUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dailyVideoSecondsDate => $composableBuilder(
    column: $table.dailyVideoSecondsDate,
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
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<int> get activeProgramId => $composableBuilder(
    column: $table.activeProgramId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyVideoSecondsUsed => $composableBuilder(
    column: $table.dailyVideoSecondsUsed,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dailyVideoSecondsDate => $composableBuilder(
    column: $table.dailyVideoSecondsDate,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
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
                Value<int> id = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<int?> activeProgramId = const Value.absent(),
                Value<int> dailyVideoSecondsUsed = const Value.absent(),
                Value<String?> dailyVideoSecondsDate = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                onboardingCompleted: onboardingCompleted,
                themeMode: themeMode,
                activeProgramId: activeProgramId,
                dailyVideoSecondsUsed: dailyVideoSecondsUsed,
                dailyVideoSecondsDate: dailyVideoSecondsDate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<int?> activeProgramId = const Value.absent(),
                Value<int> dailyVideoSecondsUsed = const Value.absent(),
                Value<String?> dailyVideoSecondsDate = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                onboardingCompleted: onboardingCompleted,
                themeMode: themeMode,
                activeProgramId: activeProgramId,
                dailyVideoSecondsUsed: dailyVideoSecondsUsed,
                dailyVideoSecondsDate: dailyVideoSecondsDate,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSetting>(table),
                  BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>(
                    db,
                    table,
                    e,
                  ),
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
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$ProgramDocumentsTableCreateCompanionBuilder =
    ProgramDocumentsCompanion Function({
      Value<int> id,
      required int programId,
      required String docRole,
      required String origin,
      Value<String?> remoteFileId,
      Value<String?> remoteFolderId,
      required String title,
      required String localPath,
      Value<int> pageCount,
      Value<String?> outlineJson,
      Value<String?> firstPageExcerpt,
      Value<String> downloadStatus,
      Value<int> sortOrder,
      required DateTime createdAt,
    });
typedef $$ProgramDocumentsTableUpdateCompanionBuilder =
    ProgramDocumentsCompanion Function({
      Value<int> id,
      Value<int> programId,
      Value<String> docRole,
      Value<String> origin,
      Value<String?> remoteFileId,
      Value<String?> remoteFolderId,
      Value<String> title,
      Value<String> localPath,
      Value<int> pageCount,
      Value<String?> outlineJson,
      Value<String?> firstPageExcerpt,
      Value<String> downloadStatus,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
    });

final class $$ProgramDocumentsTableReferences
    extends
        BaseReferences<_$AppDatabase, $ProgramDocumentsTable, ProgramDocument> {
  $$ProgramDocumentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProgramsTable _programIdTable(_$AppDatabase db) =>
      db.programs.createAlias('program_documents__program_id__programs__id');

  $$ProgramsTableProcessedTableManager get programId {
    final $_column = $_itemColumn<int>('program_id')!;

    final manager = $$ProgramsTableTableManager(
      $_db,
      $_db.programs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ChunkDocumentLinksTable, List<ChunkDocumentLink>>
  _chunkDocumentLinksRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.chunkDocumentLinks,
        aliasName: 'program_documents__id__chunk_document_links__document_id',
      );

  $$ChunkDocumentLinksTableProcessedTableManager get chunkDocumentLinksRefs {
    final manager = $$ChunkDocumentLinksTableTableManager(
      $_db,
      $_db.chunkDocumentLinks,
    ).filter((f) => f.documentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _chunkDocumentLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProgramDocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $ProgramDocumentsTable> {
  $$ProgramDocumentsTableFilterComposer({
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

  ColumnFilters<String> get docRole => $composableBuilder(
    column: $table.docRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteFileId => $composableBuilder(
    column: $table.remoteFileId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteFolderId => $composableBuilder(
    column: $table.remoteFolderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pageCount => $composableBuilder(
    column: $table.pageCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outlineJson => $composableBuilder(
    column: $table.outlineJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstPageExcerpt => $composableBuilder(
    column: $table.firstPageExcerpt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get downloadStatus => $composableBuilder(
    column: $table.downloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProgramsTableFilterComposer get programId {
    final $$ProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableFilterComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> chunkDocumentLinksRefs(
    Expression<bool> Function($$ChunkDocumentLinksTableFilterComposer f) f,
  ) {
    final $$ChunkDocumentLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chunkDocumentLinks,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunkDocumentLinksTableFilterComposer(
            $db: $db,
            $table: $db.chunkDocumentLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProgramDocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgramDocumentsTable> {
  $$ProgramDocumentsTableOrderingComposer({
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

  ColumnOrderings<String> get docRole => $composableBuilder(
    column: $table.docRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteFileId => $composableBuilder(
    column: $table.remoteFileId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteFolderId => $composableBuilder(
    column: $table.remoteFolderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pageCount => $composableBuilder(
    column: $table.pageCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outlineJson => $composableBuilder(
    column: $table.outlineJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstPageExcerpt => $composableBuilder(
    column: $table.firstPageExcerpt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get downloadStatus => $composableBuilder(
    column: $table.downloadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProgramsTableOrderingComposer get programId {
    final $$ProgramsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableOrderingComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramDocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgramDocumentsTable> {
  $$ProgramDocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get docRole =>
      $composableBuilder(column: $table.docRole, builder: (column) => column);

  GeneratedColumn<String> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);

  GeneratedColumn<String> get remoteFileId => $composableBuilder(
    column: $table.remoteFileId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remoteFolderId => $composableBuilder(
    column: $table.remoteFolderId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<int> get pageCount =>
      $composableBuilder(column: $table.pageCount, builder: (column) => column);

  GeneratedColumn<String> get outlineJson => $composableBuilder(
    column: $table.outlineJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get firstPageExcerpt => $composableBuilder(
    column: $table.firstPageExcerpt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get downloadStatus => $composableBuilder(
    column: $table.downloadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProgramsTableAnnotationComposer get programId {
    final $$ProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> chunkDocumentLinksRefs<T extends Object>(
    Expression<T> Function($$ChunkDocumentLinksTableAnnotationComposer a) f,
  ) {
    final $$ChunkDocumentLinksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.chunkDocumentLinks,
          getReferencedColumn: (t) => t.documentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ChunkDocumentLinksTableAnnotationComposer(
                $db: $db,
                $table: $db.chunkDocumentLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProgramDocumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgramDocumentsTable,
          ProgramDocument,
          $$ProgramDocumentsTableFilterComposer,
          $$ProgramDocumentsTableOrderingComposer,
          $$ProgramDocumentsTableAnnotationComposer,
          $$ProgramDocumentsTableCreateCompanionBuilder,
          $$ProgramDocumentsTableUpdateCompanionBuilder,
          (ProgramDocument, $$ProgramDocumentsTableReferences),
          ProgramDocument,
          PrefetchHooks Function({bool programId, bool chunkDocumentLinksRefs})
        > {
  $$ProgramDocumentsTableTableManager(
    _$AppDatabase db,
    $ProgramDocumentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgramDocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgramDocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgramDocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> programId = const Value.absent(),
                Value<String> docRole = const Value.absent(),
                Value<String> origin = const Value.absent(),
                Value<String?> remoteFileId = const Value.absent(),
                Value<String?> remoteFolderId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> localPath = const Value.absent(),
                Value<int> pageCount = const Value.absent(),
                Value<String?> outlineJson = const Value.absent(),
                Value<String?> firstPageExcerpt = const Value.absent(),
                Value<String> downloadStatus = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ProgramDocumentsCompanion(
                id: id,
                programId: programId,
                docRole: docRole,
                origin: origin,
                remoteFileId: remoteFileId,
                remoteFolderId: remoteFolderId,
                title: title,
                localPath: localPath,
                pageCount: pageCount,
                outlineJson: outlineJson,
                firstPageExcerpt: firstPageExcerpt,
                downloadStatus: downloadStatus,
                sortOrder: sortOrder,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int programId,
                required String docRole,
                required String origin,
                Value<String?> remoteFileId = const Value.absent(),
                Value<String?> remoteFolderId = const Value.absent(),
                required String title,
                required String localPath,
                Value<int> pageCount = const Value.absent(),
                Value<String?> outlineJson = const Value.absent(),
                Value<String?> firstPageExcerpt = const Value.absent(),
                Value<String> downloadStatus = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required DateTime createdAt,
              }) => ProgramDocumentsCompanion.insert(
                id: id,
                programId: programId,
                docRole: docRole,
                origin: origin,
                remoteFileId: remoteFileId,
                remoteFolderId: remoteFolderId,
                title: title,
                localPath: localPath,
                pageCount: pageCount,
                outlineJson: outlineJson,
                firstPageExcerpt: firstPageExcerpt,
                downloadStatus: downloadStatus,
                sortOrder: sortOrder,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProgramDocumentsTable, ProgramDocument>(table),
                  $$ProgramDocumentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({programId = false, chunkDocumentLinksRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (chunkDocumentLinksRefs) db.chunkDocumentLinks,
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
                        if (programId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.programId,
                            referencedTable: $$ProgramDocumentsTableReferences
                                ._programIdTable(db),
                            referencedColumn: $$ProgramDocumentsTableReferences
                                ._programIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (chunkDocumentLinksRefs)
                        await $_getPrefetchedDataByColumns<
                          ProgramDocument,
                          $ProgramDocumentsTable,
                          ChunkDocumentLink,
                          $ChunkDocumentLinksTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProgramDocumentsTableReferences
                              ._chunkDocumentLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgramDocumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).chunkDocumentLinksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'document_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProgramDocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgramDocumentsTable,
      ProgramDocument,
      $$ProgramDocumentsTableFilterComposer,
      $$ProgramDocumentsTableOrderingComposer,
      $$ProgramDocumentsTableAnnotationComposer,
      $$ProgramDocumentsTableCreateCompanionBuilder,
      $$ProgramDocumentsTableUpdateCompanionBuilder,
      (ProgramDocument, $$ProgramDocumentsTableReferences),
      ProgramDocument,
      PrefetchHooks Function({bool programId, bool chunkDocumentLinksRefs})
    >;
typedef $$ChunkDocumentLinksTableCreateCompanionBuilder =
    ChunkDocumentLinksCompanion Function({
      Value<int> id,
      required int chunkId,
      required int documentId,
      Value<int?> startPage,
      Value<int?> endPage,
      Value<String> matchMethod,
      Value<double?> confidence,
      required DateTime updatedAt,
    });
typedef $$ChunkDocumentLinksTableUpdateCompanionBuilder =
    ChunkDocumentLinksCompanion Function({
      Value<int> id,
      Value<int> chunkId,
      Value<int> documentId,
      Value<int?> startPage,
      Value<int?> endPage,
      Value<String> matchMethod,
      Value<double?> confidence,
      Value<DateTime> updatedAt,
    });

final class $$ChunkDocumentLinksTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ChunkDocumentLinksTable,
          ChunkDocumentLink
        > {
  $$ChunkDocumentLinksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ChunksTable _chunkIdTable(_$AppDatabase db) =>
      db.chunks.createAlias('chunk_document_links__chunk_id__chunks__id');

  $$ChunksTableProcessedTableManager get chunkId {
    final $_column = $_itemColumn<int>('chunk_id')!;

    final manager = $$ChunksTableTableManager(
      $_db,
      $_db.chunks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_chunkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProgramDocumentsTable _documentIdTable(_$AppDatabase db) => db
      .programDocuments
      .createAlias('chunk_document_links__document_id__program_documents__id');

  $$ProgramDocumentsTableProcessedTableManager get documentId {
    final $_column = $_itemColumn<int>('document_id')!;

    final manager = $$ProgramDocumentsTableTableManager(
      $_db,
      $_db.programDocuments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ChunkDocumentLinksTableFilterComposer
    extends Composer<_$AppDatabase, $ChunkDocumentLinksTable> {
  $$ChunkDocumentLinksTableFilterComposer({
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

  ColumnFilters<int> get startPage => $composableBuilder(
    column: $table.startPage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endPage => $composableBuilder(
    column: $table.endPage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get matchMethod => $composableBuilder(
    column: $table.matchMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ChunksTableFilterComposer get chunkId {
    final $$ChunksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chunkId,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableFilterComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProgramDocumentsTableFilterComposer get documentId {
    final $$ProgramDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.programDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.programDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChunkDocumentLinksTableOrderingComposer
    extends Composer<_$AppDatabase, $ChunkDocumentLinksTable> {
  $$ChunkDocumentLinksTableOrderingComposer({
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

  ColumnOrderings<int> get startPage => $composableBuilder(
    column: $table.startPage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endPage => $composableBuilder(
    column: $table.endPage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get matchMethod => $composableBuilder(
    column: $table.matchMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChunksTableOrderingComposer get chunkId {
    final $$ChunksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chunkId,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableOrderingComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProgramDocumentsTableOrderingComposer get documentId {
    final $$ProgramDocumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.programDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramDocumentsTableOrderingComposer(
            $db: $db,
            $table: $db.programDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChunkDocumentLinksTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChunkDocumentLinksTable> {
  $$ChunkDocumentLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get startPage =>
      $composableBuilder(column: $table.startPage, builder: (column) => column);

  GeneratedColumn<int> get endPage =>
      $composableBuilder(column: $table.endPage, builder: (column) => column);

  GeneratedColumn<String> get matchMethod => $composableBuilder(
    column: $table.matchMethod,
    builder: (column) => column,
  );

  GeneratedColumn<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ChunksTableAnnotationComposer get chunkId {
    final $$ChunksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chunkId,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableAnnotationComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProgramDocumentsTableAnnotationComposer get documentId {
    final $$ProgramDocumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.programDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramDocumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.programDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChunkDocumentLinksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChunkDocumentLinksTable,
          ChunkDocumentLink,
          $$ChunkDocumentLinksTableFilterComposer,
          $$ChunkDocumentLinksTableOrderingComposer,
          $$ChunkDocumentLinksTableAnnotationComposer,
          $$ChunkDocumentLinksTableCreateCompanionBuilder,
          $$ChunkDocumentLinksTableUpdateCompanionBuilder,
          (ChunkDocumentLink, $$ChunkDocumentLinksTableReferences),
          ChunkDocumentLink,
          PrefetchHooks Function({bool chunkId, bool documentId})
        > {
  $$ChunkDocumentLinksTableTableManager(
    _$AppDatabase db,
    $ChunkDocumentLinksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChunkDocumentLinksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChunkDocumentLinksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChunkDocumentLinksTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> chunkId = const Value.absent(),
                Value<int> documentId = const Value.absent(),
                Value<int?> startPage = const Value.absent(),
                Value<int?> endPage = const Value.absent(),
                Value<String> matchMethod = const Value.absent(),
                Value<double?> confidence = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ChunkDocumentLinksCompanion(
                id: id,
                chunkId: chunkId,
                documentId: documentId,
                startPage: startPage,
                endPage: endPage,
                matchMethod: matchMethod,
                confidence: confidence,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int chunkId,
                required int documentId,
                Value<int?> startPage = const Value.absent(),
                Value<int?> endPage = const Value.absent(),
                Value<String> matchMethod = const Value.absent(),
                Value<double?> confidence = const Value.absent(),
                required DateTime updatedAt,
              }) => ChunkDocumentLinksCompanion.insert(
                id: id,
                chunkId: chunkId,
                documentId: documentId,
                startPage: startPage,
                endPage: endPage,
                matchMethod: matchMethod,
                confidence: confidence,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChunkDocumentLinksTable, ChunkDocumentLink>(
                    table,
                  ),
                  $$ChunkDocumentLinksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({chunkId = false, documentId = false}) {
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
                    if (chunkId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.chunkId,
                        referencedTable: $$ChunkDocumentLinksTableReferences
                            ._chunkIdTable(db),
                        referencedColumn: $$ChunkDocumentLinksTableReferences
                            ._chunkIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (documentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.documentId,
                        referencedTable: $$ChunkDocumentLinksTableReferences
                            ._documentIdTable(db),
                        referencedColumn: $$ChunkDocumentLinksTableReferences
                            ._documentIdTable(db)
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

typedef $$ChunkDocumentLinksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChunkDocumentLinksTable,
      ChunkDocumentLink,
      $$ChunkDocumentLinksTableFilterComposer,
      $$ChunkDocumentLinksTableOrderingComposer,
      $$ChunkDocumentLinksTableAnnotationComposer,
      $$ChunkDocumentLinksTableCreateCompanionBuilder,
      $$ChunkDocumentLinksTableUpdateCompanionBuilder,
      (ChunkDocumentLink, $$ChunkDocumentLinksTableReferences),
      ChunkDocumentLink,
      PrefetchHooks Function({bool chunkId, bool documentId})
    >;
typedef $$LessonNotesTableCreateCompanionBuilder =
    LessonNotesCompanion Function({
      Value<int> id,
      required int chunkId,
      required int programId,
      Value<String?> quillDeltaJson,
      Value<String?> strokesJson,
      Value<String?> plainTextPreview,
      required DateTime updatedAt,
    });
typedef $$LessonNotesTableUpdateCompanionBuilder =
    LessonNotesCompanion Function({
      Value<int> id,
      Value<int> chunkId,
      Value<int> programId,
      Value<String?> quillDeltaJson,
      Value<String?> strokesJson,
      Value<String?> plainTextPreview,
      Value<DateTime> updatedAt,
    });

final class $$LessonNotesTableReferences
    extends BaseReferences<_$AppDatabase, $LessonNotesTable, LessonNote> {
  $$LessonNotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChunksTable _chunkIdTable(_$AppDatabase db) =>
      db.chunks.createAlias('lesson_notes__chunk_id__chunks__id');

  $$ChunksTableProcessedTableManager get chunkId {
    final $_column = $_itemColumn<int>('chunk_id')!;

    final manager = $$ChunksTableTableManager(
      $_db,
      $_db.chunks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_chunkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProgramsTable _programIdTable(_$AppDatabase db) =>
      db.programs.createAlias('lesson_notes__program_id__programs__id');

  $$ProgramsTableProcessedTableManager get programId {
    final $_column = $_itemColumn<int>('program_id')!;

    final manager = $$ProgramsTableTableManager(
      $_db,
      $_db.programs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LessonNotesTableFilterComposer
    extends Composer<_$AppDatabase, $LessonNotesTable> {
  $$LessonNotesTableFilterComposer({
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

  ColumnFilters<String> get quillDeltaJson => $composableBuilder(
    column: $table.quillDeltaJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get strokesJson => $composableBuilder(
    column: $table.strokesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plainTextPreview => $composableBuilder(
    column: $table.plainTextPreview,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ChunksTableFilterComposer get chunkId {
    final $$ChunksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chunkId,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableFilterComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProgramsTableFilterComposer get programId {
    final $$ProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableFilterComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LessonNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $LessonNotesTable> {
  $$LessonNotesTableOrderingComposer({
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

  ColumnOrderings<String> get quillDeltaJson => $composableBuilder(
    column: $table.quillDeltaJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get strokesJson => $composableBuilder(
    column: $table.strokesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plainTextPreview => $composableBuilder(
    column: $table.plainTextPreview,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChunksTableOrderingComposer get chunkId {
    final $$ChunksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chunkId,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableOrderingComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProgramsTableOrderingComposer get programId {
    final $$ProgramsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableOrderingComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LessonNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LessonNotesTable> {
  $$LessonNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get quillDeltaJson => $composableBuilder(
    column: $table.quillDeltaJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get strokesJson => $composableBuilder(
    column: $table.strokesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get plainTextPreview => $composableBuilder(
    column: $table.plainTextPreview,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ChunksTableAnnotationComposer get chunkId {
    final $$ChunksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chunkId,
      referencedTable: $db.chunks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChunksTableAnnotationComposer(
            $db: $db,
            $table: $db.chunks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProgramsTableAnnotationComposer get programId {
    final $$ProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LessonNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LessonNotesTable,
          LessonNote,
          $$LessonNotesTableFilterComposer,
          $$LessonNotesTableOrderingComposer,
          $$LessonNotesTableAnnotationComposer,
          $$LessonNotesTableCreateCompanionBuilder,
          $$LessonNotesTableUpdateCompanionBuilder,
          (LessonNote, $$LessonNotesTableReferences),
          LessonNote,
          PrefetchHooks Function({bool chunkId, bool programId})
        > {
  $$LessonNotesTableTableManager(_$AppDatabase db, $LessonNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LessonNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LessonNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LessonNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> chunkId = const Value.absent(),
                Value<int> programId = const Value.absent(),
                Value<String?> quillDeltaJson = const Value.absent(),
                Value<String?> strokesJson = const Value.absent(),
                Value<String?> plainTextPreview = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => LessonNotesCompanion(
                id: id,
                chunkId: chunkId,
                programId: programId,
                quillDeltaJson: quillDeltaJson,
                strokesJson: strokesJson,
                plainTextPreview: plainTextPreview,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int chunkId,
                required int programId,
                Value<String?> quillDeltaJson = const Value.absent(),
                Value<String?> strokesJson = const Value.absent(),
                Value<String?> plainTextPreview = const Value.absent(),
                required DateTime updatedAt,
              }) => LessonNotesCompanion.insert(
                id: id,
                chunkId: chunkId,
                programId: programId,
                quillDeltaJson: quillDeltaJson,
                strokesJson: strokesJson,
                plainTextPreview: plainTextPreview,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LessonNotesTable, LessonNote>(table),
                  $$LessonNotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({chunkId = false, programId = false}) {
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
                    if (chunkId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.chunkId,
                        referencedTable: $$LessonNotesTableReferences
                            ._chunkIdTable(db),
                        referencedColumn: $$LessonNotesTableReferences
                            ._chunkIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (programId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.programId,
                        referencedTable: $$LessonNotesTableReferences
                            ._programIdTable(db),
                        referencedColumn: $$LessonNotesTableReferences
                            ._programIdTable(db)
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

typedef $$LessonNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LessonNotesTable,
      LessonNote,
      $$LessonNotesTableFilterComposer,
      $$LessonNotesTableOrderingComposer,
      $$LessonNotesTableAnnotationComposer,
      $$LessonNotesTableCreateCompanionBuilder,
      $$LessonNotesTableUpdateCompanionBuilder,
      (LessonNote, $$LessonNotesTableReferences),
      LessonNote,
      PrefetchHooks Function({bool chunkId, bool programId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProgramsTableTableManager get programs =>
      $$ProgramsTableTableManager(_db, _db.programs);
  $$ProgramConfigVersionsTableTableManager get programConfigVersions =>
      $$ProgramConfigVersionsTableTableManager(_db, _db.programConfigVersions);
  $$ProgramActivationPeriodsTableTableManager get programActivationPeriods =>
      $$ProgramActivationPeriodsTableTableManager(
        _db,
        _db.programActivationPeriods,
      );
  $$SourcesTableTableManager get sources =>
      $$SourcesTableTableManager(_db, _db.sources);
  $$ChunksTableTableManager get chunks =>
      $$ChunksTableTableManager(_db, _db.chunks);
  $$WeeklyQuizzesTableTableManager get weeklyQuizzes =>
      $$WeeklyQuizzesTableTableManager(_db, _db.weeklyQuizzes);
  $$QuestionsTableTableManager get questions =>
      $$QuestionsTableTableManager(_db, _db.questions);
  $$DayRecordsTableTableManager get dayRecords =>
      $$DayRecordsTableTableManager(_db, _db.dayRecords);
  $$IngestionJobsTableTableManager get ingestionJobs =>
      $$IngestionJobsTableTableManager(_db, _db.ingestionJobs);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$ProgramDocumentsTableTableManager get programDocuments =>
      $$ProgramDocumentsTableTableManager(_db, _db.programDocuments);
  $$ChunkDocumentLinksTableTableManager get chunkDocumentLinks =>
      $$ChunkDocumentLinksTableTableManager(_db, _db.chunkDocumentLinks);
  $$LessonNotesTableTableManager get lessonNotes =>
      $$LessonNotesTableTableManager(_db, _db.lessonNotes);
}
