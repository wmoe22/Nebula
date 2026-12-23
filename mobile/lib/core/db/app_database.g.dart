// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CachedUnitsTable extends CachedUnits
    with TableInfo<$CachedUnitsTable, CachedUnit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedUnitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<String> level = GeneratedColumn<String>(
    'level',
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
  static const VerificationMeta _titleJaMeta = const VerificationMeta(
    'titleJa',
  );
  @override
  late final GeneratedColumn<String> titleJa = GeneratedColumn<String>(
    'title_ja',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMyMeta = const VerificationMeta(
    'titleMy',
  );
  @override
  late final GeneratedColumn<String> titleMy = GeneratedColumn<String>(
    'title_my',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _downloadedAtMeta = const VerificationMeta(
    'downloadedAt',
  );
  @override
  late final GeneratedColumn<DateTime> downloadedAt = GeneratedColumn<DateTime>(
    'downloaded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    level,
    sortOrder,
    titleJa,
    titleMy,
    version,
    downloadedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_units';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedUnit> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('title_ja')) {
      context.handle(
        _titleJaMeta,
        titleJa.isAcceptableOrUnknown(data['title_ja']!, _titleJaMeta),
      );
    } else if (isInserting) {
      context.missing(_titleJaMeta);
    }
    if (data.containsKey('title_my')) {
      context.handle(
        _titleMyMeta,
        titleMy.isAcceptableOrUnknown(data['title_my']!, _titleMyMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMyMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('downloaded_at')) {
      context.handle(
        _downloadedAtMeta,
        downloadedAt.isAcceptableOrUnknown(
          data['downloaded_at']!,
          _downloadedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_downloadedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedUnit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedUnit(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      titleJa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_ja'],
      )!,
      titleMy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_my'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      downloadedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}downloaded_at'],
      )!,
    );
  }

  @override
  $CachedUnitsTable createAlias(String alias) {
    return $CachedUnitsTable(attachedDatabase, alias);
  }
}

class CachedUnit extends DataClass implements Insertable<CachedUnit> {
  final String id;
  final String level;
  final int sortOrder;
  final String titleJa;
  final String titleMy;
  final int version;
  final DateTime downloadedAt;
  const CachedUnit({
    required this.id,
    required this.level,
    required this.sortOrder,
    required this.titleJa,
    required this.titleMy,
    required this.version,
    required this.downloadedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['level'] = Variable<String>(level);
    map['sort_order'] = Variable<int>(sortOrder);
    map['title_ja'] = Variable<String>(titleJa);
    map['title_my'] = Variable<String>(titleMy);
    map['version'] = Variable<int>(version);
    map['downloaded_at'] = Variable<DateTime>(downloadedAt);
    return map;
  }

  CachedUnitsCompanion toCompanion(bool nullToAbsent) {
    return CachedUnitsCompanion(
      id: Value(id),
      level: Value(level),
      sortOrder: Value(sortOrder),
      titleJa: Value(titleJa),
      titleMy: Value(titleMy),
      version: Value(version),
      downloadedAt: Value(downloadedAt),
    );
  }

  factory CachedUnit.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedUnit(
      id: serializer.fromJson<String>(json['id']),
      level: serializer.fromJson<String>(json['level']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      titleJa: serializer.fromJson<String>(json['titleJa']),
      titleMy: serializer.fromJson<String>(json['titleMy']),
      version: serializer.fromJson<int>(json['version']),
      downloadedAt: serializer.fromJson<DateTime>(json['downloadedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'level': serializer.toJson<String>(level),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'titleJa': serializer.toJson<String>(titleJa),
      'titleMy': serializer.toJson<String>(titleMy),
      'version': serializer.toJson<int>(version),
      'downloadedAt': serializer.toJson<DateTime>(downloadedAt),
    };
  }

  CachedUnit copyWith({
    String? id,
    String? level,
    int? sortOrder,
    String? titleJa,
    String? titleMy,
    int? version,
    DateTime? downloadedAt,
  }) => CachedUnit(
    id: id ?? this.id,
    level: level ?? this.level,
    sortOrder: sortOrder ?? this.sortOrder,
    titleJa: titleJa ?? this.titleJa,
    titleMy: titleMy ?? this.titleMy,
    version: version ?? this.version,
    downloadedAt: downloadedAt ?? this.downloadedAt,
  );
  CachedUnit copyWithCompanion(CachedUnitsCompanion data) {
    return CachedUnit(
      id: data.id.present ? data.id.value : this.id,
      level: data.level.present ? data.level.value : this.level,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      titleJa: data.titleJa.present ? data.titleJa.value : this.titleJa,
      titleMy: data.titleMy.present ? data.titleMy.value : this.titleMy,
      version: data.version.present ? data.version.value : this.version,
      downloadedAt: data.downloadedAt.present
          ? data.downloadedAt.value
          : this.downloadedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedUnit(')
          ..write('id: $id, ')
          ..write('level: $level, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('titleJa: $titleJa, ')
          ..write('titleMy: $titleMy, ')
          ..write('version: $version, ')
          ..write('downloadedAt: $downloadedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    level,
    sortOrder,
    titleJa,
    titleMy,
    version,
    downloadedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedUnit &&
          other.id == this.id &&
          other.level == this.level &&
          other.sortOrder == this.sortOrder &&
          other.titleJa == this.titleJa &&
          other.titleMy == this.titleMy &&
          other.version == this.version &&
          other.downloadedAt == this.downloadedAt);
}

class CachedUnitsCompanion extends UpdateCompanion<CachedUnit> {
  final Value<String> id;
  final Value<String> level;
  final Value<int> sortOrder;
  final Value<String> titleJa;
  final Value<String> titleMy;
  final Value<int> version;
  final Value<DateTime> downloadedAt;
  final Value<int> rowid;
  const CachedUnitsCompanion({
    this.id = const Value.absent(),
    this.level = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.titleJa = const Value.absent(),
    this.titleMy = const Value.absent(),
    this.version = const Value.absent(),
    this.downloadedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedUnitsCompanion.insert({
    required String id,
    required String level,
    required int sortOrder,
    required String titleJa,
    required String titleMy,
    required int version,
    required DateTime downloadedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       level = Value(level),
       sortOrder = Value(sortOrder),
       titleJa = Value(titleJa),
       titleMy = Value(titleMy),
       version = Value(version),
       downloadedAt = Value(downloadedAt);
  static Insertable<CachedUnit> custom({
    Expression<String>? id,
    Expression<String>? level,
    Expression<int>? sortOrder,
    Expression<String>? titleJa,
    Expression<String>? titleMy,
    Expression<int>? version,
    Expression<DateTime>? downloadedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (level != null) 'level': level,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (titleJa != null) 'title_ja': titleJa,
      if (titleMy != null) 'title_my': titleMy,
      if (version != null) 'version': version,
      if (downloadedAt != null) 'downloaded_at': downloadedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedUnitsCompanion copyWith({
    Value<String>? id,
    Value<String>? level,
    Value<int>? sortOrder,
    Value<String>? titleJa,
    Value<String>? titleMy,
    Value<int>? version,
    Value<DateTime>? downloadedAt,
    Value<int>? rowid,
  }) {
    return CachedUnitsCompanion(
      id: id ?? this.id,
      level: level ?? this.level,
      sortOrder: sortOrder ?? this.sortOrder,
      titleJa: titleJa ?? this.titleJa,
      titleMy: titleMy ?? this.titleMy,
      version: version ?? this.version,
      downloadedAt: downloadedAt ?? this.downloadedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (level.present) {
      map['level'] = Variable<String>(level.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (titleJa.present) {
      map['title_ja'] = Variable<String>(titleJa.value);
    }
    if (titleMy.present) {
      map['title_my'] = Variable<String>(titleMy.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (downloadedAt.present) {
      map['downloaded_at'] = Variable<DateTime>(downloadedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedUnitsCompanion(')
          ..write('id: $id, ')
          ..write('level: $level, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('titleJa: $titleJa, ')
          ..write('titleMy: $titleMy, ')
          ..write('version: $version, ')
          ..write('downloadedAt: $downloadedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedLessonsTable extends CachedLessons
    with TableInfo<$CachedLessonsTable, CachedLesson> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedLessonsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitIdMeta = const VerificationMeta('unitId');
  @override
  late final GeneratedColumn<String> unitId = GeneratedColumn<String>(
    'unit_id',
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
  static const VerificationMeta _titleJaMeta = const VerificationMeta(
    'titleJa',
  );
  @override
  late final GeneratedColumn<String> titleJa = GeneratedColumn<String>(
    'title_ja',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMyMeta = const VerificationMeta(
    'titleMy',
  );
  @override
  late final GeneratedColumn<String> titleMy = GeneratedColumn<String>(
    'title_my',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _studyCardsJsonMeta = const VerificationMeta(
    'studyCardsJson',
  );
  @override
  late final GeneratedColumn<String> studyCardsJson = GeneratedColumn<String>(
    'study_cards_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    unitId,
    sortOrder,
    titleJa,
    titleMy,
    studyCardsJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_lessons';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedLesson> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('unit_id')) {
      context.handle(
        _unitIdMeta,
        unitId.isAcceptableOrUnknown(data['unit_id']!, _unitIdMeta),
      );
    } else if (isInserting) {
      context.missing(_unitIdMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('title_ja')) {
      context.handle(
        _titleJaMeta,
        titleJa.isAcceptableOrUnknown(data['title_ja']!, _titleJaMeta),
      );
    } else if (isInserting) {
      context.missing(_titleJaMeta);
    }
    if (data.containsKey('title_my')) {
      context.handle(
        _titleMyMeta,
        titleMy.isAcceptableOrUnknown(data['title_my']!, _titleMyMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMyMeta);
    }
    if (data.containsKey('study_cards_json')) {
      context.handle(
        _studyCardsJsonMeta,
        studyCardsJson.isAcceptableOrUnknown(
          data['study_cards_json']!,
          _studyCardsJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedLesson map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedLesson(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      unitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_id'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      titleJa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_ja'],
      )!,
      titleMy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_my'],
      )!,
      studyCardsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}study_cards_json'],
      )!,
    );
  }

  @override
  $CachedLessonsTable createAlias(String alias) {
    return $CachedLessonsTable(attachedDatabase, alias);
  }
}

class CachedLesson extends DataClass implements Insertable<CachedLesson> {
  final String id;
  final String unitId;
  final int sortOrder;
  final String titleJa;
  final String titleMy;
  final String studyCardsJson;
  const CachedLesson({
    required this.id,
    required this.unitId,
    required this.sortOrder,
    required this.titleJa,
    required this.titleMy,
    required this.studyCardsJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['unit_id'] = Variable<String>(unitId);
    map['sort_order'] = Variable<int>(sortOrder);
    map['title_ja'] = Variable<String>(titleJa);
    map['title_my'] = Variable<String>(titleMy);
    map['study_cards_json'] = Variable<String>(studyCardsJson);
    return map;
  }

  CachedLessonsCompanion toCompanion(bool nullToAbsent) {
    return CachedLessonsCompanion(
      id: Value(id),
      unitId: Value(unitId),
      sortOrder: Value(sortOrder),
      titleJa: Value(titleJa),
      titleMy: Value(titleMy),
      studyCardsJson: Value(studyCardsJson),
    );
  }

  factory CachedLesson.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedLesson(
      id: serializer.fromJson<String>(json['id']),
      unitId: serializer.fromJson<String>(json['unitId']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      titleJa: serializer.fromJson<String>(json['titleJa']),
      titleMy: serializer.fromJson<String>(json['titleMy']),
      studyCardsJson: serializer.fromJson<String>(json['studyCardsJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'unitId': serializer.toJson<String>(unitId),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'titleJa': serializer.toJson<String>(titleJa),
      'titleMy': serializer.toJson<String>(titleMy),
      'studyCardsJson': serializer.toJson<String>(studyCardsJson),
    };
  }

  CachedLesson copyWith({
    String? id,
    String? unitId,
    int? sortOrder,
    String? titleJa,
    String? titleMy,
    String? studyCardsJson,
  }) => CachedLesson(
    id: id ?? this.id,
    unitId: unitId ?? this.unitId,
    sortOrder: sortOrder ?? this.sortOrder,
    titleJa: titleJa ?? this.titleJa,
    titleMy: titleMy ?? this.titleMy,
    studyCardsJson: studyCardsJson ?? this.studyCardsJson,
  );
  CachedLesson copyWithCompanion(CachedLessonsCompanion data) {
    return CachedLesson(
      id: data.id.present ? data.id.value : this.id,
      unitId: data.unitId.present ? data.unitId.value : this.unitId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      titleJa: data.titleJa.present ? data.titleJa.value : this.titleJa,
      titleMy: data.titleMy.present ? data.titleMy.value : this.titleMy,
      studyCardsJson: data.studyCardsJson.present
          ? data.studyCardsJson.value
          : this.studyCardsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedLesson(')
          ..write('id: $id, ')
          ..write('unitId: $unitId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('titleJa: $titleJa, ')
          ..write('titleMy: $titleMy, ')
          ..write('studyCardsJson: $studyCardsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, unitId, sortOrder, titleJa, titleMy, studyCardsJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedLesson &&
          other.id == this.id &&
          other.unitId == this.unitId &&
          other.sortOrder == this.sortOrder &&
          other.titleJa == this.titleJa &&
          other.titleMy == this.titleMy &&
          other.studyCardsJson == this.studyCardsJson);
}

class CachedLessonsCompanion extends UpdateCompanion<CachedLesson> {
  final Value<String> id;
  final Value<String> unitId;
  final Value<int> sortOrder;
  final Value<String> titleJa;
  final Value<String> titleMy;
  final Value<String> studyCardsJson;
  final Value<int> rowid;
  const CachedLessonsCompanion({
    this.id = const Value.absent(),
    this.unitId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.titleJa = const Value.absent(),
    this.titleMy = const Value.absent(),
    this.studyCardsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedLessonsCompanion.insert({
    required String id,
    required String unitId,
    required int sortOrder,
    required String titleJa,
    required String titleMy,
    this.studyCardsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       unitId = Value(unitId),
       sortOrder = Value(sortOrder),
       titleJa = Value(titleJa),
       titleMy = Value(titleMy);
  static Insertable<CachedLesson> custom({
    Expression<String>? id,
    Expression<String>? unitId,
    Expression<int>? sortOrder,
    Expression<String>? titleJa,
    Expression<String>? titleMy,
    Expression<String>? studyCardsJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (unitId != null) 'unit_id': unitId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (titleJa != null) 'title_ja': titleJa,
      if (titleMy != null) 'title_my': titleMy,
      if (studyCardsJson != null) 'study_cards_json': studyCardsJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedLessonsCompanion copyWith({
    Value<String>? id,
    Value<String>? unitId,
    Value<int>? sortOrder,
    Value<String>? titleJa,
    Value<String>? titleMy,
    Value<String>? studyCardsJson,
    Value<int>? rowid,
  }) {
    return CachedLessonsCompanion(
      id: id ?? this.id,
      unitId: unitId ?? this.unitId,
      sortOrder: sortOrder ?? this.sortOrder,
      titleJa: titleJa ?? this.titleJa,
      titleMy: titleMy ?? this.titleMy,
      studyCardsJson: studyCardsJson ?? this.studyCardsJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (unitId.present) {
      map['unit_id'] = Variable<String>(unitId.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (titleJa.present) {
      map['title_ja'] = Variable<String>(titleJa.value);
    }
    if (titleMy.present) {
      map['title_my'] = Variable<String>(titleMy.value);
    }
    if (studyCardsJson.present) {
      map['study_cards_json'] = Variable<String>(studyCardsJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedLessonsCompanion(')
          ..write('id: $id, ')
          ..write('unitId: $unitId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('titleJa: $titleJa, ')
          ..write('titleMy: $titleMy, ')
          ..write('studyCardsJson: $studyCardsJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedQuestionsTable extends CachedQuestions
    with TableInfo<$CachedQuestionsTable, CachedQuestion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedQuestionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lessonIdMeta = const VerificationMeta(
    'lessonId',
  );
  @override
  late final GeneratedColumn<String> lessonId = GeneratedColumn<String>(
    'lesson_id',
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _skillMeta = const VerificationMeta('skill');
  @override
  late final GeneratedColumn<String> skill = GeneratedColumn<String>(
    'skill',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grammarTagMeta = const VerificationMeta(
    'grammarTag',
  );
  @override
  late final GeneratedColumn<String> grammarTag = GeneratedColumn<String>(
    'grammar_tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conceptIdMeta = const VerificationMeta(
    'conceptId',
  );
  @override
  late final GeneratedColumn<String> conceptId = GeneratedColumn<String>(
    'concept_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _promptJaMeta = const VerificationMeta(
    'promptJa',
  );
  @override
  late final GeneratedColumn<String> promptJa = GeneratedColumn<String>(
    'prompt_ja',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _promptMyMeta = const VerificationMeta(
    'promptMy',
  );
  @override
  late final GeneratedColumn<String> promptMy = GeneratedColumn<String>(
    'prompt_my',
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
  static const VerificationMeta _correctAnswerMeta = const VerificationMeta(
    'correctAnswer',
  );
  @override
  late final GeneratedColumn<String> correctAnswer = GeneratedColumn<String>(
    'correct_answer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _explanationMyMeta = const VerificationMeta(
    'explanationMy',
  );
  @override
  late final GeneratedColumn<String> explanationMy = GeneratedColumn<String>(
    'explanation_my',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _explanationEnMeta = const VerificationMeta(
    'explanationEn',
  );
  @override
  late final GeneratedColumn<String> explanationEn = GeneratedColumn<String>(
    'explanation_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _audioUrlMeta = const VerificationMeta(
    'audioUrl',
  );
  @override
  late final GeneratedColumn<String> audioUrl = GeneratedColumn<String>(
    'audio_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localAudioPathMeta = const VerificationMeta(
    'localAudioPath',
  );
  @override
  late final GeneratedColumn<String> localAudioPath = GeneratedColumn<String>(
    'local_audio_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    lessonId,
    sortOrder,
    type,
    skill,
    grammarTag,
    conceptId,
    promptJa,
    promptMy,
    optionsJson,
    correctAnswer,
    explanationMy,
    explanationEn,
    audioUrl,
    localAudioPath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_questions';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedQuestion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('lesson_id')) {
      context.handle(
        _lessonIdMeta,
        lessonId.isAcceptableOrUnknown(data['lesson_id']!, _lessonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lessonIdMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('skill')) {
      context.handle(
        _skillMeta,
        skill.isAcceptableOrUnknown(data['skill']!, _skillMeta),
      );
    } else if (isInserting) {
      context.missing(_skillMeta);
    }
    if (data.containsKey('grammar_tag')) {
      context.handle(
        _grammarTagMeta,
        grammarTag.isAcceptableOrUnknown(data['grammar_tag']!, _grammarTagMeta),
      );
    } else if (isInserting) {
      context.missing(_grammarTagMeta);
    }
    if (data.containsKey('concept_id')) {
      context.handle(
        _conceptIdMeta,
        conceptId.isAcceptableOrUnknown(data['concept_id']!, _conceptIdMeta),
      );
    }
    if (data.containsKey('prompt_ja')) {
      context.handle(
        _promptJaMeta,
        promptJa.isAcceptableOrUnknown(data['prompt_ja']!, _promptJaMeta),
      );
    } else if (isInserting) {
      context.missing(_promptJaMeta);
    }
    if (data.containsKey('prompt_my')) {
      context.handle(
        _promptMyMeta,
        promptMy.isAcceptableOrUnknown(data['prompt_my']!, _promptMyMeta),
      );
    } else if (isInserting) {
      context.missing(_promptMyMeta);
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
    if (data.containsKey('correct_answer')) {
      context.handle(
        _correctAnswerMeta,
        correctAnswer.isAcceptableOrUnknown(
          data['correct_answer']!,
          _correctAnswerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_correctAnswerMeta);
    }
    if (data.containsKey('explanation_my')) {
      context.handle(
        _explanationMyMeta,
        explanationMy.isAcceptableOrUnknown(
          data['explanation_my']!,
          _explanationMyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_explanationMyMeta);
    }
    if (data.containsKey('explanation_en')) {
      context.handle(
        _explanationEnMeta,
        explanationEn.isAcceptableOrUnknown(
          data['explanation_en']!,
          _explanationEnMeta,
        ),
      );
    }
    if (data.containsKey('audio_url')) {
      context.handle(
        _audioUrlMeta,
        audioUrl.isAcceptableOrUnknown(data['audio_url']!, _audioUrlMeta),
      );
    }
    if (data.containsKey('local_audio_path')) {
      context.handle(
        _localAudioPathMeta,
        localAudioPath.isAcceptableOrUnknown(
          data['local_audio_path']!,
          _localAudioPathMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedQuestion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedQuestion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      lessonId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lesson_id'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      skill: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skill'],
      )!,
      grammarTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grammar_tag'],
      )!,
      conceptId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}concept_id'],
      ),
      promptJa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt_ja'],
      )!,
      promptMy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt_my'],
      )!,
      optionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}options_json'],
      )!,
      correctAnswer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}correct_answer'],
      )!,
      explanationMy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}explanation_my'],
      )!,
      explanationEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}explanation_en'],
      ),
      audioUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}audio_url'],
      ),
      localAudioPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_audio_path'],
      ),
    );
  }

  @override
  $CachedQuestionsTable createAlias(String alias) {
    return $CachedQuestionsTable(attachedDatabase, alias);
  }
}

class CachedQuestion extends DataClass implements Insertable<CachedQuestion> {
  final String id;
  final String lessonId;
  final int sortOrder;
  final String type;
  final String skill;
  final String grammarTag;
  final String? conceptId;
  final String promptJa;
  final String promptMy;
  final String optionsJson;
  final String correctAnswer;
  final String explanationMy;
  final String? explanationEn;
  final String? audioUrl;
  final String? localAudioPath;
  const CachedQuestion({
    required this.id,
    required this.lessonId,
    required this.sortOrder,
    required this.type,
    required this.skill,
    required this.grammarTag,
    this.conceptId,
    required this.promptJa,
    required this.promptMy,
    required this.optionsJson,
    required this.correctAnswer,
    required this.explanationMy,
    this.explanationEn,
    this.audioUrl,
    this.localAudioPath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['lesson_id'] = Variable<String>(lessonId);
    map['sort_order'] = Variable<int>(sortOrder);
    map['type'] = Variable<String>(type);
    map['skill'] = Variable<String>(skill);
    map['grammar_tag'] = Variable<String>(grammarTag);
    if (!nullToAbsent || conceptId != null) {
      map['concept_id'] = Variable<String>(conceptId);
    }
    map['prompt_ja'] = Variable<String>(promptJa);
    map['prompt_my'] = Variable<String>(promptMy);
    map['options_json'] = Variable<String>(optionsJson);
    map['correct_answer'] = Variable<String>(correctAnswer);
    map['explanation_my'] = Variable<String>(explanationMy);
    if (!nullToAbsent || explanationEn != null) {
      map['explanation_en'] = Variable<String>(explanationEn);
    }
    if (!nullToAbsent || audioUrl != null) {
      map['audio_url'] = Variable<String>(audioUrl);
    }
    if (!nullToAbsent || localAudioPath != null) {
      map['local_audio_path'] = Variable<String>(localAudioPath);
    }
    return map;
  }

  CachedQuestionsCompanion toCompanion(bool nullToAbsent) {
    return CachedQuestionsCompanion(
      id: Value(id),
      lessonId: Value(lessonId),
      sortOrder: Value(sortOrder),
      type: Value(type),
      skill: Value(skill),
      grammarTag: Value(grammarTag),
      conceptId: conceptId == null && nullToAbsent
          ? const Value.absent()
          : Value(conceptId),
      promptJa: Value(promptJa),
      promptMy: Value(promptMy),
      optionsJson: Value(optionsJson),
      correctAnswer: Value(correctAnswer),
      explanationMy: Value(explanationMy),
      explanationEn: explanationEn == null && nullToAbsent
          ? const Value.absent()
          : Value(explanationEn),
      audioUrl: audioUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(audioUrl),
      localAudioPath: localAudioPath == null && nullToAbsent
          ? const Value.absent()
          : Value(localAudioPath),
    );
  }

  factory CachedQuestion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedQuestion(
      id: serializer.fromJson<String>(json['id']),
      lessonId: serializer.fromJson<String>(json['lessonId']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      type: serializer.fromJson<String>(json['type']),
      skill: serializer.fromJson<String>(json['skill']),
      grammarTag: serializer.fromJson<String>(json['grammarTag']),
      conceptId: serializer.fromJson<String?>(json['conceptId']),
      promptJa: serializer.fromJson<String>(json['promptJa']),
      promptMy: serializer.fromJson<String>(json['promptMy']),
      optionsJson: serializer.fromJson<String>(json['optionsJson']),
      correctAnswer: serializer.fromJson<String>(json['correctAnswer']),
      explanationMy: serializer.fromJson<String>(json['explanationMy']),
      explanationEn: serializer.fromJson<String?>(json['explanationEn']),
      audioUrl: serializer.fromJson<String?>(json['audioUrl']),
      localAudioPath: serializer.fromJson<String?>(json['localAudioPath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'lessonId': serializer.toJson<String>(lessonId),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'type': serializer.toJson<String>(type),
      'skill': serializer.toJson<String>(skill),
      'grammarTag': serializer.toJson<String>(grammarTag),
      'conceptId': serializer.toJson<String?>(conceptId),
      'promptJa': serializer.toJson<String>(promptJa),
      'promptMy': serializer.toJson<String>(promptMy),
      'optionsJson': serializer.toJson<String>(optionsJson),
      'correctAnswer': serializer.toJson<String>(correctAnswer),
      'explanationMy': serializer.toJson<String>(explanationMy),
      'explanationEn': serializer.toJson<String?>(explanationEn),
      'audioUrl': serializer.toJson<String?>(audioUrl),
      'localAudioPath': serializer.toJson<String?>(localAudioPath),
    };
  }

  CachedQuestion copyWith({
    String? id,
    String? lessonId,
    int? sortOrder,
    String? type,
    String? skill,
    String? grammarTag,
    Value<String?> conceptId = const Value.absent(),
    String? promptJa,
    String? promptMy,
    String? optionsJson,
    String? correctAnswer,
    String? explanationMy,
    Value<String?> explanationEn = const Value.absent(),
    Value<String?> audioUrl = const Value.absent(),
    Value<String?> localAudioPath = const Value.absent(),
  }) => CachedQuestion(
    id: id ?? this.id,
    lessonId: lessonId ?? this.lessonId,
    sortOrder: sortOrder ?? this.sortOrder,
    type: type ?? this.type,
    skill: skill ?? this.skill,
    grammarTag: grammarTag ?? this.grammarTag,
    conceptId: conceptId.present ? conceptId.value : this.conceptId,
    promptJa: promptJa ?? this.promptJa,
    promptMy: promptMy ?? this.promptMy,
    optionsJson: optionsJson ?? this.optionsJson,
    correctAnswer: correctAnswer ?? this.correctAnswer,
    explanationMy: explanationMy ?? this.explanationMy,
    explanationEn: explanationEn.present
        ? explanationEn.value
        : this.explanationEn,
    audioUrl: audioUrl.present ? audioUrl.value : this.audioUrl,
    localAudioPath: localAudioPath.present
        ? localAudioPath.value
        : this.localAudioPath,
  );
  CachedQuestion copyWithCompanion(CachedQuestionsCompanion data) {
    return CachedQuestion(
      id: data.id.present ? data.id.value : this.id,
      lessonId: data.lessonId.present ? data.lessonId.value : this.lessonId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      type: data.type.present ? data.type.value : this.type,
      skill: data.skill.present ? data.skill.value : this.skill,
      grammarTag: data.grammarTag.present
          ? data.grammarTag.value
          : this.grammarTag,
      conceptId: data.conceptId.present ? data.conceptId.value : this.conceptId,
      promptJa: data.promptJa.present ? data.promptJa.value : this.promptJa,
      promptMy: data.promptMy.present ? data.promptMy.value : this.promptMy,
      optionsJson: data.optionsJson.present
          ? data.optionsJson.value
          : this.optionsJson,
      correctAnswer: data.correctAnswer.present
          ? data.correctAnswer.value
          : this.correctAnswer,
      explanationMy: data.explanationMy.present
          ? data.explanationMy.value
          : this.explanationMy,
      explanationEn: data.explanationEn.present
          ? data.explanationEn.value
          : this.explanationEn,
      audioUrl: data.audioUrl.present ? data.audioUrl.value : this.audioUrl,
      localAudioPath: data.localAudioPath.present
          ? data.localAudioPath.value
          : this.localAudioPath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedQuestion(')
          ..write('id: $id, ')
          ..write('lessonId: $lessonId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('type: $type, ')
          ..write('skill: $skill, ')
          ..write('grammarTag: $grammarTag, ')
          ..write('conceptId: $conceptId, ')
          ..write('promptJa: $promptJa, ')
          ..write('promptMy: $promptMy, ')
          ..write('optionsJson: $optionsJson, ')
          ..write('correctAnswer: $correctAnswer, ')
          ..write('explanationMy: $explanationMy, ')
          ..write('explanationEn: $explanationEn, ')
          ..write('audioUrl: $audioUrl, ')
          ..write('localAudioPath: $localAudioPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    lessonId,
    sortOrder,
    type,
    skill,
    grammarTag,
    conceptId,
    promptJa,
    promptMy,
    optionsJson,
    correctAnswer,
    explanationMy,
    explanationEn,
    audioUrl,
    localAudioPath,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedQuestion &&
          other.id == this.id &&
          other.lessonId == this.lessonId &&
          other.sortOrder == this.sortOrder &&
          other.type == this.type &&
          other.skill == this.skill &&
          other.grammarTag == this.grammarTag &&
          other.conceptId == this.conceptId &&
          other.promptJa == this.promptJa &&
          other.promptMy == this.promptMy &&
          other.optionsJson == this.optionsJson &&
          other.correctAnswer == this.correctAnswer &&
          other.explanationMy == this.explanationMy &&
          other.explanationEn == this.explanationEn &&
          other.audioUrl == this.audioUrl &&
          other.localAudioPath == this.localAudioPath);
}

class CachedQuestionsCompanion extends UpdateCompanion<CachedQuestion> {
  final Value<String> id;
  final Value<String> lessonId;
  final Value<int> sortOrder;
  final Value<String> type;
  final Value<String> skill;
  final Value<String> grammarTag;
  final Value<String?> conceptId;
  final Value<String> promptJa;
  final Value<String> promptMy;
  final Value<String> optionsJson;
  final Value<String> correctAnswer;
  final Value<String> explanationMy;
  final Value<String?> explanationEn;
  final Value<String?> audioUrl;
  final Value<String?> localAudioPath;
  final Value<int> rowid;
  const CachedQuestionsCompanion({
    this.id = const Value.absent(),
    this.lessonId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.type = const Value.absent(),
    this.skill = const Value.absent(),
    this.grammarTag = const Value.absent(),
    this.conceptId = const Value.absent(),
    this.promptJa = const Value.absent(),
    this.promptMy = const Value.absent(),
    this.optionsJson = const Value.absent(),
    this.correctAnswer = const Value.absent(),
    this.explanationMy = const Value.absent(),
    this.explanationEn = const Value.absent(),
    this.audioUrl = const Value.absent(),
    this.localAudioPath = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedQuestionsCompanion.insert({
    required String id,
    required String lessonId,
    required int sortOrder,
    required String type,
    required String skill,
    required String grammarTag,
    this.conceptId = const Value.absent(),
    required String promptJa,
    required String promptMy,
    required String optionsJson,
    required String correctAnswer,
    required String explanationMy,
    this.explanationEn = const Value.absent(),
    this.audioUrl = const Value.absent(),
    this.localAudioPath = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       lessonId = Value(lessonId),
       sortOrder = Value(sortOrder),
       type = Value(type),
       skill = Value(skill),
       grammarTag = Value(grammarTag),
       promptJa = Value(promptJa),
       promptMy = Value(promptMy),
       optionsJson = Value(optionsJson),
       correctAnswer = Value(correctAnswer),
       explanationMy = Value(explanationMy);
  static Insertable<CachedQuestion> custom({
    Expression<String>? id,
    Expression<String>? lessonId,
    Expression<int>? sortOrder,
    Expression<String>? type,
    Expression<String>? skill,
    Expression<String>? grammarTag,
    Expression<String>? conceptId,
    Expression<String>? promptJa,
    Expression<String>? promptMy,
    Expression<String>? optionsJson,
    Expression<String>? correctAnswer,
    Expression<String>? explanationMy,
    Expression<String>? explanationEn,
    Expression<String>? audioUrl,
    Expression<String>? localAudioPath,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lessonId != null) 'lesson_id': lessonId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (type != null) 'type': type,
      if (skill != null) 'skill': skill,
      if (grammarTag != null) 'grammar_tag': grammarTag,
      if (conceptId != null) 'concept_id': conceptId,
      if (promptJa != null) 'prompt_ja': promptJa,
      if (promptMy != null) 'prompt_my': promptMy,
      if (optionsJson != null) 'options_json': optionsJson,
      if (correctAnswer != null) 'correct_answer': correctAnswer,
      if (explanationMy != null) 'explanation_my': explanationMy,
      if (explanationEn != null) 'explanation_en': explanationEn,
      if (audioUrl != null) 'audio_url': audioUrl,
      if (localAudioPath != null) 'local_audio_path': localAudioPath,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedQuestionsCompanion copyWith({
    Value<String>? id,
    Value<String>? lessonId,
    Value<int>? sortOrder,
    Value<String>? type,
    Value<String>? skill,
    Value<String>? grammarTag,
    Value<String?>? conceptId,
    Value<String>? promptJa,
    Value<String>? promptMy,
    Value<String>? optionsJson,
    Value<String>? correctAnswer,
    Value<String>? explanationMy,
    Value<String?>? explanationEn,
    Value<String?>? audioUrl,
    Value<String?>? localAudioPath,
    Value<int>? rowid,
  }) {
    return CachedQuestionsCompanion(
      id: id ?? this.id,
      lessonId: lessonId ?? this.lessonId,
      sortOrder: sortOrder ?? this.sortOrder,
      type: type ?? this.type,
      skill: skill ?? this.skill,
      grammarTag: grammarTag ?? this.grammarTag,
      conceptId: conceptId ?? this.conceptId,
      promptJa: promptJa ?? this.promptJa,
      promptMy: promptMy ?? this.promptMy,
      optionsJson: optionsJson ?? this.optionsJson,
      correctAnswer: correctAnswer ?? this.correctAnswer,
      explanationMy: explanationMy ?? this.explanationMy,
      explanationEn: explanationEn ?? this.explanationEn,
      audioUrl: audioUrl ?? this.audioUrl,
      localAudioPath: localAudioPath ?? this.localAudioPath,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (lessonId.present) {
      map['lesson_id'] = Variable<String>(lessonId.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (skill.present) {
      map['skill'] = Variable<String>(skill.value);
    }
    if (grammarTag.present) {
      map['grammar_tag'] = Variable<String>(grammarTag.value);
    }
    if (conceptId.present) {
      map['concept_id'] = Variable<String>(conceptId.value);
    }
    if (promptJa.present) {
      map['prompt_ja'] = Variable<String>(promptJa.value);
    }
    if (promptMy.present) {
      map['prompt_my'] = Variable<String>(promptMy.value);
    }
    if (optionsJson.present) {
      map['options_json'] = Variable<String>(optionsJson.value);
    }
    if (correctAnswer.present) {
      map['correct_answer'] = Variable<String>(correctAnswer.value);
    }
    if (explanationMy.present) {
      map['explanation_my'] = Variable<String>(explanationMy.value);
    }
    if (explanationEn.present) {
      map['explanation_en'] = Variable<String>(explanationEn.value);
    }
    if (audioUrl.present) {
      map['audio_url'] = Variable<String>(audioUrl.value);
    }
    if (localAudioPath.present) {
      map['local_audio_path'] = Variable<String>(localAudioPath.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedQuestionsCompanion(')
          ..write('id: $id, ')
          ..write('lessonId: $lessonId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('type: $type, ')
          ..write('skill: $skill, ')
          ..write('grammarTag: $grammarTag, ')
          ..write('conceptId: $conceptId, ')
          ..write('promptJa: $promptJa, ')
          ..write('promptMy: $promptMy, ')
          ..write('optionsJson: $optionsJson, ')
          ..write('correctAnswer: $correctAnswer, ')
          ..write('explanationMy: $explanationMy, ')
          ..write('explanationEn: $explanationEn, ')
          ..write('audioUrl: $audioUrl, ')
          ..write('localAudioPath: $localAudioPath, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalLessonResultsTable extends LocalLessonResults
    with TableInfo<$LocalLessonResultsTable, LocalLessonResult> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalLessonResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lessonIdMeta = const VerificationMeta(
    'lessonId',
  );
  @override
  late final GeneratedColumn<String> lessonId = GeneratedColumn<String>(
    'lesson_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _xpMeta = const VerificationMeta('xp');
  @override
  late final GeneratedColumn<int> xp = GeneratedColumn<int>(
    'xp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accuracyMeta = const VerificationMeta(
    'accuracy',
  );
  @override
  late final GeneratedColumn<double> accuracy = GeneratedColumn<double>(
    'accuracy',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    lessonId,
    xp,
    accuracy,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_lesson_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalLessonResult> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('lesson_id')) {
      context.handle(
        _lessonIdMeta,
        lessonId.isAcceptableOrUnknown(data['lesson_id']!, _lessonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lessonIdMeta);
    }
    if (data.containsKey('xp')) {
      context.handle(_xpMeta, xp.isAcceptableOrUnknown(data['xp']!, _xpMeta));
    } else if (isInserting) {
      context.missing(_xpMeta);
    }
    if (data.containsKey('accuracy')) {
      context.handle(
        _accuracyMeta,
        accuracy.isAcceptableOrUnknown(data['accuracy']!, _accuracyMeta),
      );
    } else if (isInserting) {
      context.missing(_accuracyMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalLessonResult map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalLessonResult(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      lessonId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lesson_id'],
      )!,
      xp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}xp'],
      )!,
      accuracy: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
    );
  }

  @override
  $LocalLessonResultsTable createAlias(String alias) {
    return $LocalLessonResultsTable(attachedDatabase, alias);
  }
}

class LocalLessonResult extends DataClass
    implements Insertable<LocalLessonResult> {
  final String id;
  final String lessonId;
  final int xp;
  final double accuracy;
  final DateTime completedAt;
  const LocalLessonResult({
    required this.id,
    required this.lessonId,
    required this.xp,
    required this.accuracy,
    required this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['lesson_id'] = Variable<String>(lessonId);
    map['xp'] = Variable<int>(xp);
    map['accuracy'] = Variable<double>(accuracy);
    map['completed_at'] = Variable<DateTime>(completedAt);
    return map;
  }

  LocalLessonResultsCompanion toCompanion(bool nullToAbsent) {
    return LocalLessonResultsCompanion(
      id: Value(id),
      lessonId: Value(lessonId),
      xp: Value(xp),
      accuracy: Value(accuracy),
      completedAt: Value(completedAt),
    );
  }

  factory LocalLessonResult.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalLessonResult(
      id: serializer.fromJson<String>(json['id']),
      lessonId: serializer.fromJson<String>(json['lessonId']),
      xp: serializer.fromJson<int>(json['xp']),
      accuracy: serializer.fromJson<double>(json['accuracy']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'lessonId': serializer.toJson<String>(lessonId),
      'xp': serializer.toJson<int>(xp),
      'accuracy': serializer.toJson<double>(accuracy),
      'completedAt': serializer.toJson<DateTime>(completedAt),
    };
  }

  LocalLessonResult copyWith({
    String? id,
    String? lessonId,
    int? xp,
    double? accuracy,
    DateTime? completedAt,
  }) => LocalLessonResult(
    id: id ?? this.id,
    lessonId: lessonId ?? this.lessonId,
    xp: xp ?? this.xp,
    accuracy: accuracy ?? this.accuracy,
    completedAt: completedAt ?? this.completedAt,
  );
  LocalLessonResult copyWithCompanion(LocalLessonResultsCompanion data) {
    return LocalLessonResult(
      id: data.id.present ? data.id.value : this.id,
      lessonId: data.lessonId.present ? data.lessonId.value : this.lessonId,
      xp: data.xp.present ? data.xp.value : this.xp,
      accuracy: data.accuracy.present ? data.accuracy.value : this.accuracy,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalLessonResult(')
          ..write('id: $id, ')
          ..write('lessonId: $lessonId, ')
          ..write('xp: $xp, ')
          ..write('accuracy: $accuracy, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, lessonId, xp, accuracy, completedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalLessonResult &&
          other.id == this.id &&
          other.lessonId == this.lessonId &&
          other.xp == this.xp &&
          other.accuracy == this.accuracy &&
          other.completedAt == this.completedAt);
}

class LocalLessonResultsCompanion extends UpdateCompanion<LocalLessonResult> {
  final Value<String> id;
  final Value<String> lessonId;
  final Value<int> xp;
  final Value<double> accuracy;
  final Value<DateTime> completedAt;
  final Value<int> rowid;
  const LocalLessonResultsCompanion({
    this.id = const Value.absent(),
    this.lessonId = const Value.absent(),
    this.xp = const Value.absent(),
    this.accuracy = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalLessonResultsCompanion.insert({
    required String id,
    required String lessonId,
    required int xp,
    required double accuracy,
    required DateTime completedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       lessonId = Value(lessonId),
       xp = Value(xp),
       accuracy = Value(accuracy),
       completedAt = Value(completedAt);
  static Insertable<LocalLessonResult> custom({
    Expression<String>? id,
    Expression<String>? lessonId,
    Expression<int>? xp,
    Expression<double>? accuracy,
    Expression<DateTime>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lessonId != null) 'lesson_id': lessonId,
      if (xp != null) 'xp': xp,
      if (accuracy != null) 'accuracy': accuracy,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalLessonResultsCompanion copyWith({
    Value<String>? id,
    Value<String>? lessonId,
    Value<int>? xp,
    Value<double>? accuracy,
    Value<DateTime>? completedAt,
    Value<int>? rowid,
  }) {
    return LocalLessonResultsCompanion(
      id: id ?? this.id,
      lessonId: lessonId ?? this.lessonId,
      xp: xp ?? this.xp,
      accuracy: accuracy ?? this.accuracy,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (lessonId.present) {
      map['lesson_id'] = Variable<String>(lessonId.value);
    }
    if (xp.present) {
      map['xp'] = Variable<int>(xp.value);
    }
    if (accuracy.present) {
      map['accuracy'] = Variable<double>(accuracy.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalLessonResultsCompanion(')
          ..write('id: $id, ')
          ..write('lessonId: $lessonId, ')
          ..write('xp: $xp, ')
          ..write('accuracy: $accuracy, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalDailyActivityTable extends LocalDailyActivity
    with TableInfo<$LocalDailyActivityTable, LocalDailyActivityData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalDailyActivityTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _activityDateMeta = const VerificationMeta(
    'activityDate',
  );
  @override
  late final GeneratedColumn<String> activityDate = GeneratedColumn<String>(
    'activity_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _xpMeta = const VerificationMeta('xp');
  @override
  late final GeneratedColumn<int> xp = GeneratedColumn<int>(
    'xp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _minutesMeta = const VerificationMeta(
    'minutes',
  );
  @override
  late final GeneratedColumn<int> minutes = GeneratedColumn<int>(
    'minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [activityDate, xp, minutes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_daily_activity';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalDailyActivityData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('activity_date')) {
      context.handle(
        _activityDateMeta,
        activityDate.isAcceptableOrUnknown(
          data['activity_date']!,
          _activityDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activityDateMeta);
    }
    if (data.containsKey('xp')) {
      context.handle(_xpMeta, xp.isAcceptableOrUnknown(data['xp']!, _xpMeta));
    }
    if (data.containsKey('minutes')) {
      context.handle(
        _minutesMeta,
        minutes.isAcceptableOrUnknown(data['minutes']!, _minutesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {activityDate};
  @override
  LocalDailyActivityData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalDailyActivityData(
      activityDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activity_date'],
      )!,
      xp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}xp'],
      )!,
      minutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutes'],
      )!,
    );
  }

  @override
  $LocalDailyActivityTable createAlias(String alias) {
    return $LocalDailyActivityTable(attachedDatabase, alias);
  }
}

class LocalDailyActivityData extends DataClass
    implements Insertable<LocalDailyActivityData> {
  final String activityDate;
  final int xp;
  final int minutes;
  const LocalDailyActivityData({
    required this.activityDate,
    required this.xp,
    required this.minutes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['activity_date'] = Variable<String>(activityDate);
    map['xp'] = Variable<int>(xp);
    map['minutes'] = Variable<int>(minutes);
    return map;
  }

  LocalDailyActivityCompanion toCompanion(bool nullToAbsent) {
    return LocalDailyActivityCompanion(
      activityDate: Value(activityDate),
      xp: Value(xp),
      minutes: Value(minutes),
    );
  }

  factory LocalDailyActivityData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalDailyActivityData(
      activityDate: serializer.fromJson<String>(json['activityDate']),
      xp: serializer.fromJson<int>(json['xp']),
      minutes: serializer.fromJson<int>(json['minutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'activityDate': serializer.toJson<String>(activityDate),
      'xp': serializer.toJson<int>(xp),
      'minutes': serializer.toJson<int>(minutes),
    };
  }

  LocalDailyActivityData copyWith({
    String? activityDate,
    int? xp,
    int? minutes,
  }) => LocalDailyActivityData(
    activityDate: activityDate ?? this.activityDate,
    xp: xp ?? this.xp,
    minutes: minutes ?? this.minutes,
  );
  LocalDailyActivityData copyWithCompanion(LocalDailyActivityCompanion data) {
    return LocalDailyActivityData(
      activityDate: data.activityDate.present
          ? data.activityDate.value
          : this.activityDate,
      xp: data.xp.present ? data.xp.value : this.xp,
      minutes: data.minutes.present ? data.minutes.value : this.minutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalDailyActivityData(')
          ..write('activityDate: $activityDate, ')
          ..write('xp: $xp, ')
          ..write('minutes: $minutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(activityDate, xp, minutes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalDailyActivityData &&
          other.activityDate == this.activityDate &&
          other.xp == this.xp &&
          other.minutes == this.minutes);
}

class LocalDailyActivityCompanion
    extends UpdateCompanion<LocalDailyActivityData> {
  final Value<String> activityDate;
  final Value<int> xp;
  final Value<int> minutes;
  final Value<int> rowid;
  const LocalDailyActivityCompanion({
    this.activityDate = const Value.absent(),
    this.xp = const Value.absent(),
    this.minutes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalDailyActivityCompanion.insert({
    required String activityDate,
    this.xp = const Value.absent(),
    this.minutes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : activityDate = Value(activityDate);
  static Insertable<LocalDailyActivityData> custom({
    Expression<String>? activityDate,
    Expression<int>? xp,
    Expression<int>? minutes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (activityDate != null) 'activity_date': activityDate,
      if (xp != null) 'xp': xp,
      if (minutes != null) 'minutes': minutes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalDailyActivityCompanion copyWith({
    Value<String>? activityDate,
    Value<int>? xp,
    Value<int>? minutes,
    Value<int>? rowid,
  }) {
    return LocalDailyActivityCompanion(
      activityDate: activityDate ?? this.activityDate,
      xp: xp ?? this.xp,
      minutes: minutes ?? this.minutes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (activityDate.present) {
      map['activity_date'] = Variable<String>(activityDate.value);
    }
    if (xp.present) {
      map['xp'] = Variable<int>(xp.value);
    }
    if (minutes.present) {
      map['minutes'] = Variable<int>(minutes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalDailyActivityCompanion(')
          ..write('activityDate: $activityDate, ')
          ..write('xp: $xp, ')
          ..write('minutes: $minutes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalQuestionAttemptsTable extends LocalQuestionAttempts
    with TableInfo<$LocalQuestionAttemptsTable, LocalQuestionAttempt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalQuestionAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _questionIdMeta = const VerificationMeta(
    'questionId',
  );
  @override
  late final GeneratedColumn<String> questionId = GeneratedColumn<String>(
    'question_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _skillMeta = const VerificationMeta('skill');
  @override
  late final GeneratedColumn<String> skill = GeneratedColumn<String>(
    'skill',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correctMeta = const VerificationMeta(
    'correct',
  );
  @override
  late final GeneratedColumn<bool> correct = GeneratedColumn<bool>(
    'correct',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("correct" IN (0, 1))',
    ),
  );
  static const VerificationMeta _attemptedAtMeta = const VerificationMeta(
    'attemptedAt',
  );
  @override
  late final GeneratedColumn<DateTime> attemptedAt = GeneratedColumn<DateTime>(
    'attempted_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextReviewAtMeta = const VerificationMeta(
    'nextReviewAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextReviewAt = GeneratedColumn<DateTime>(
    'next_review_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reviewStageMeta = const VerificationMeta(
    'reviewStage',
  );
  @override
  late final GeneratedColumn<int> reviewStage = GeneratedColumn<int>(
    'review_stage',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    questionId,
    skill,
    correct,
    attemptedAt,
    nextReviewAt,
    reviewStage,
    synced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_question_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalQuestionAttempt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('question_id')) {
      context.handle(
        _questionIdMeta,
        questionId.isAcceptableOrUnknown(data['question_id']!, _questionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_questionIdMeta);
    }
    if (data.containsKey('skill')) {
      context.handle(
        _skillMeta,
        skill.isAcceptableOrUnknown(data['skill']!, _skillMeta),
      );
    } else if (isInserting) {
      context.missing(_skillMeta);
    }
    if (data.containsKey('correct')) {
      context.handle(
        _correctMeta,
        correct.isAcceptableOrUnknown(data['correct']!, _correctMeta),
      );
    } else if (isInserting) {
      context.missing(_correctMeta);
    }
    if (data.containsKey('attempted_at')) {
      context.handle(
        _attemptedAtMeta,
        attemptedAt.isAcceptableOrUnknown(
          data['attempted_at']!,
          _attemptedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_attemptedAtMeta);
    }
    if (data.containsKey('next_review_at')) {
      context.handle(
        _nextReviewAtMeta,
        nextReviewAt.isAcceptableOrUnknown(
          data['next_review_at']!,
          _nextReviewAtMeta,
        ),
      );
    }
    if (data.containsKey('review_stage')) {
      context.handle(
        _reviewStageMeta,
        reviewStage.isAcceptableOrUnknown(
          data['review_stage']!,
          _reviewStageMeta,
        ),
      );
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalQuestionAttempt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalQuestionAttempt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      questionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}question_id'],
      )!,
      skill: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skill'],
      )!,
      correct: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}correct'],
      )!,
      attemptedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}attempted_at'],
      )!,
      nextReviewAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_review_at'],
      ),
      reviewStage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}review_stage'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
    );
  }

  @override
  $LocalQuestionAttemptsTable createAlias(String alias) {
    return $LocalQuestionAttemptsTable(attachedDatabase, alias);
  }
}

class LocalQuestionAttempt extends DataClass
    implements Insertable<LocalQuestionAttempt> {
  final String id;
  final String questionId;
  final String skill;
  final bool correct;
  final DateTime attemptedAt;
  final DateTime? nextReviewAt;
  final int reviewStage;
  final bool synced;
  const LocalQuestionAttempt({
    required this.id,
    required this.questionId,
    required this.skill,
    required this.correct,
    required this.attemptedAt,
    this.nextReviewAt,
    required this.reviewStage,
    required this.synced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['question_id'] = Variable<String>(questionId);
    map['skill'] = Variable<String>(skill);
    map['correct'] = Variable<bool>(correct);
    map['attempted_at'] = Variable<DateTime>(attemptedAt);
    if (!nullToAbsent || nextReviewAt != null) {
      map['next_review_at'] = Variable<DateTime>(nextReviewAt);
    }
    map['review_stage'] = Variable<int>(reviewStage);
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  LocalQuestionAttemptsCompanion toCompanion(bool nullToAbsent) {
    return LocalQuestionAttemptsCompanion(
      id: Value(id),
      questionId: Value(questionId),
      skill: Value(skill),
      correct: Value(correct),
      attemptedAt: Value(attemptedAt),
      nextReviewAt: nextReviewAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextReviewAt),
      reviewStage: Value(reviewStage),
      synced: Value(synced),
    );
  }

  factory LocalQuestionAttempt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalQuestionAttempt(
      id: serializer.fromJson<String>(json['id']),
      questionId: serializer.fromJson<String>(json['questionId']),
      skill: serializer.fromJson<String>(json['skill']),
      correct: serializer.fromJson<bool>(json['correct']),
      attemptedAt: serializer.fromJson<DateTime>(json['attemptedAt']),
      nextReviewAt: serializer.fromJson<DateTime?>(json['nextReviewAt']),
      reviewStage: serializer.fromJson<int>(json['reviewStage']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'questionId': serializer.toJson<String>(questionId),
      'skill': serializer.toJson<String>(skill),
      'correct': serializer.toJson<bool>(correct),
      'attemptedAt': serializer.toJson<DateTime>(attemptedAt),
      'nextReviewAt': serializer.toJson<DateTime?>(nextReviewAt),
      'reviewStage': serializer.toJson<int>(reviewStage),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  LocalQuestionAttempt copyWith({
    String? id,
    String? questionId,
    String? skill,
    bool? correct,
    DateTime? attemptedAt,
    Value<DateTime?> nextReviewAt = const Value.absent(),
    int? reviewStage,
    bool? synced,
  }) => LocalQuestionAttempt(
    id: id ?? this.id,
    questionId: questionId ?? this.questionId,
    skill: skill ?? this.skill,
    correct: correct ?? this.correct,
    attemptedAt: attemptedAt ?? this.attemptedAt,
    nextReviewAt: nextReviewAt.present ? nextReviewAt.value : this.nextReviewAt,
    reviewStage: reviewStage ?? this.reviewStage,
    synced: synced ?? this.synced,
  );
  LocalQuestionAttempt copyWithCompanion(LocalQuestionAttemptsCompanion data) {
    return LocalQuestionAttempt(
      id: data.id.present ? data.id.value : this.id,
      questionId: data.questionId.present
          ? data.questionId.value
          : this.questionId,
      skill: data.skill.present ? data.skill.value : this.skill,
      correct: data.correct.present ? data.correct.value : this.correct,
      attemptedAt: data.attemptedAt.present
          ? data.attemptedAt.value
          : this.attemptedAt,
      nextReviewAt: data.nextReviewAt.present
          ? data.nextReviewAt.value
          : this.nextReviewAt,
      reviewStage: data.reviewStage.present
          ? data.reviewStage.value
          : this.reviewStage,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalQuestionAttempt(')
          ..write('id: $id, ')
          ..write('questionId: $questionId, ')
          ..write('skill: $skill, ')
          ..write('correct: $correct, ')
          ..write('attemptedAt: $attemptedAt, ')
          ..write('nextReviewAt: $nextReviewAt, ')
          ..write('reviewStage: $reviewStage, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    questionId,
    skill,
    correct,
    attemptedAt,
    nextReviewAt,
    reviewStage,
    synced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalQuestionAttempt &&
          other.id == this.id &&
          other.questionId == this.questionId &&
          other.skill == this.skill &&
          other.correct == this.correct &&
          other.attemptedAt == this.attemptedAt &&
          other.nextReviewAt == this.nextReviewAt &&
          other.reviewStage == this.reviewStage &&
          other.synced == this.synced);
}

class LocalQuestionAttemptsCompanion
    extends UpdateCompanion<LocalQuestionAttempt> {
  final Value<String> id;
  final Value<String> questionId;
  final Value<String> skill;
  final Value<bool> correct;
  final Value<DateTime> attemptedAt;
  final Value<DateTime?> nextReviewAt;
  final Value<int> reviewStage;
  final Value<bool> synced;
  final Value<int> rowid;
  const LocalQuestionAttemptsCompanion({
    this.id = const Value.absent(),
    this.questionId = const Value.absent(),
    this.skill = const Value.absent(),
    this.correct = const Value.absent(),
    this.attemptedAt = const Value.absent(),
    this.nextReviewAt = const Value.absent(),
    this.reviewStage = const Value.absent(),
    this.synced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalQuestionAttemptsCompanion.insert({
    required String id,
    required String questionId,
    required String skill,
    required bool correct,
    required DateTime attemptedAt,
    this.nextReviewAt = const Value.absent(),
    this.reviewStage = const Value.absent(),
    this.synced = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       questionId = Value(questionId),
       skill = Value(skill),
       correct = Value(correct),
       attemptedAt = Value(attemptedAt);
  static Insertable<LocalQuestionAttempt> custom({
    Expression<String>? id,
    Expression<String>? questionId,
    Expression<String>? skill,
    Expression<bool>? correct,
    Expression<DateTime>? attemptedAt,
    Expression<DateTime>? nextReviewAt,
    Expression<int>? reviewStage,
    Expression<bool>? synced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (questionId != null) 'question_id': questionId,
      if (skill != null) 'skill': skill,
      if (correct != null) 'correct': correct,
      if (attemptedAt != null) 'attempted_at': attemptedAt,
      if (nextReviewAt != null) 'next_review_at': nextReviewAt,
      if (reviewStage != null) 'review_stage': reviewStage,
      if (synced != null) 'synced': synced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalQuestionAttemptsCompanion copyWith({
    Value<String>? id,
    Value<String>? questionId,
    Value<String>? skill,
    Value<bool>? correct,
    Value<DateTime>? attemptedAt,
    Value<DateTime?>? nextReviewAt,
    Value<int>? reviewStage,
    Value<bool>? synced,
    Value<int>? rowid,
  }) {
    return LocalQuestionAttemptsCompanion(
      id: id ?? this.id,
      questionId: questionId ?? this.questionId,
      skill: skill ?? this.skill,
      correct: correct ?? this.correct,
      attemptedAt: attemptedAt ?? this.attemptedAt,
      nextReviewAt: nextReviewAt ?? this.nextReviewAt,
      reviewStage: reviewStage ?? this.reviewStage,
      synced: synced ?? this.synced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (questionId.present) {
      map['question_id'] = Variable<String>(questionId.value);
    }
    if (skill.present) {
      map['skill'] = Variable<String>(skill.value);
    }
    if (correct.present) {
      map['correct'] = Variable<bool>(correct.value);
    }
    if (attemptedAt.present) {
      map['attempted_at'] = Variable<DateTime>(attemptedAt.value);
    }
    if (nextReviewAt.present) {
      map['next_review_at'] = Variable<DateTime>(nextReviewAt.value);
    }
    if (reviewStage.present) {
      map['review_stage'] = Variable<int>(reviewStage.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalQuestionAttemptsCompanion(')
          ..write('id: $id, ')
          ..write('questionId: $questionId, ')
          ..write('skill: $skill, ')
          ..write('correct: $correct, ')
          ..write('attemptedAt: $attemptedAt, ')
          ..write('nextReviewAt: $nextReviewAt, ')
          ..write('reviewStage: $reviewStage, ')
          ..write('synced: $synced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CachedUnitsTable cachedUnits = $CachedUnitsTable(this);
  late final $CachedLessonsTable cachedLessons = $CachedLessonsTable(this);
  late final $CachedQuestionsTable cachedQuestions = $CachedQuestionsTable(
    this,
  );
  late final $LocalLessonResultsTable localLessonResults =
      $LocalLessonResultsTable(this);
  late final $LocalDailyActivityTable localDailyActivity =
      $LocalDailyActivityTable(this);
  late final $LocalQuestionAttemptsTable localQuestionAttempts =
      $LocalQuestionAttemptsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    cachedUnits,
    cachedLessons,
    cachedQuestions,
    localLessonResults,
    localDailyActivity,
    localQuestionAttempts,
  ];
}

typedef $$CachedUnitsTableCreateCompanionBuilder =
    CachedUnitsCompanion Function({
      required String id,
      required String level,
      required int sortOrder,
      required String titleJa,
      required String titleMy,
      required int version,
      required DateTime downloadedAt,
      Value<int> rowid,
    });
typedef $$CachedUnitsTableUpdateCompanionBuilder =
    CachedUnitsCompanion Function({
      Value<String> id,
      Value<String> level,
      Value<int> sortOrder,
      Value<String> titleJa,
      Value<String> titleMy,
      Value<int> version,
      Value<DateTime> downloadedAt,
      Value<int> rowid,
    });

class $$CachedUnitsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedUnitsTable> {
  $$CachedUnitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleJa => $composableBuilder(
    column: $table.titleJa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleMy => $composableBuilder(
    column: $table.titleMy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get downloadedAt => $composableBuilder(
    column: $table.downloadedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedUnitsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedUnitsTable> {
  $$CachedUnitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleJa => $composableBuilder(
    column: $table.titleJa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleMy => $composableBuilder(
    column: $table.titleMy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get downloadedAt => $composableBuilder(
    column: $table.downloadedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedUnitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedUnitsTable> {
  $$CachedUnitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get titleJa =>
      $composableBuilder(column: $table.titleJa, builder: (column) => column);

  GeneratedColumn<String> get titleMy =>
      $composableBuilder(column: $table.titleMy, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get downloadedAt => $composableBuilder(
    column: $table.downloadedAt,
    builder: (column) => column,
  );
}

class $$CachedUnitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedUnitsTable,
          CachedUnit,
          $$CachedUnitsTableFilterComposer,
          $$CachedUnitsTableOrderingComposer,
          $$CachedUnitsTableAnnotationComposer,
          $$CachedUnitsTableCreateCompanionBuilder,
          $$CachedUnitsTableUpdateCompanionBuilder,
          (
            CachedUnit,
            BaseReferences<_$AppDatabase, $CachedUnitsTable, CachedUnit>,
          ),
          CachedUnit,
          PrefetchHooks Function()
        > {
  $$CachedUnitsTableTableManager(_$AppDatabase db, $CachedUnitsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedUnitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedUnitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedUnitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> level = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> titleJa = const Value.absent(),
                Value<String> titleMy = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> downloadedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedUnitsCompanion(
                id: id,
                level: level,
                sortOrder: sortOrder,
                titleJa: titleJa,
                titleMy: titleMy,
                version: version,
                downloadedAt: downloadedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String level,
                required int sortOrder,
                required String titleJa,
                required String titleMy,
                required int version,
                required DateTime downloadedAt,
                Value<int> rowid = const Value.absent(),
              }) => CachedUnitsCompanion.insert(
                id: id,
                level: level,
                sortOrder: sortOrder,
                titleJa: titleJa,
                titleMy: titleMy,
                version: version,
                downloadedAt: downloadedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedUnitsTable, CachedUnit>(table),
                  BaseReferences<_$AppDatabase, $CachedUnitsTable, CachedUnit>(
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

typedef $$CachedUnitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedUnitsTable,
      CachedUnit,
      $$CachedUnitsTableFilterComposer,
      $$CachedUnitsTableOrderingComposer,
      $$CachedUnitsTableAnnotationComposer,
      $$CachedUnitsTableCreateCompanionBuilder,
      $$CachedUnitsTableUpdateCompanionBuilder,
      (
        CachedUnit,
        BaseReferences<_$AppDatabase, $CachedUnitsTable, CachedUnit>,
      ),
      CachedUnit,
      PrefetchHooks Function()
    >;
typedef $$CachedLessonsTableCreateCompanionBuilder =
    CachedLessonsCompanion Function({
      required String id,
      required String unitId,
      required int sortOrder,
      required String titleJa,
      required String titleMy,
      Value<String> studyCardsJson,
      Value<int> rowid,
    });
typedef $$CachedLessonsTableUpdateCompanionBuilder =
    CachedLessonsCompanion Function({
      Value<String> id,
      Value<String> unitId,
      Value<int> sortOrder,
      Value<String> titleJa,
      Value<String> titleMy,
      Value<String> studyCardsJson,
      Value<int> rowid,
    });

class $$CachedLessonsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedLessonsTable> {
  $$CachedLessonsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitId => $composableBuilder(
    column: $table.unitId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleJa => $composableBuilder(
    column: $table.titleJa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleMy => $composableBuilder(
    column: $table.titleMy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get studyCardsJson => $composableBuilder(
    column: $table.studyCardsJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedLessonsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedLessonsTable> {
  $$CachedLessonsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitId => $composableBuilder(
    column: $table.unitId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleJa => $composableBuilder(
    column: $table.titleJa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleMy => $composableBuilder(
    column: $table.titleMy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get studyCardsJson => $composableBuilder(
    column: $table.studyCardsJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedLessonsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedLessonsTable> {
  $$CachedLessonsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get unitId =>
      $composableBuilder(column: $table.unitId, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get titleJa =>
      $composableBuilder(column: $table.titleJa, builder: (column) => column);

  GeneratedColumn<String> get titleMy =>
      $composableBuilder(column: $table.titleMy, builder: (column) => column);

  GeneratedColumn<String> get studyCardsJson => $composableBuilder(
    column: $table.studyCardsJson,
    builder: (column) => column,
  );
}

class $$CachedLessonsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedLessonsTable,
          CachedLesson,
          $$CachedLessonsTableFilterComposer,
          $$CachedLessonsTableOrderingComposer,
          $$CachedLessonsTableAnnotationComposer,
          $$CachedLessonsTableCreateCompanionBuilder,
          $$CachedLessonsTableUpdateCompanionBuilder,
          (
            CachedLesson,
            BaseReferences<_$AppDatabase, $CachedLessonsTable, CachedLesson>,
          ),
          CachedLesson,
          PrefetchHooks Function()
        > {
  $$CachedLessonsTableTableManager(_$AppDatabase db, $CachedLessonsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedLessonsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedLessonsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedLessonsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> unitId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> titleJa = const Value.absent(),
                Value<String> titleMy = const Value.absent(),
                Value<String> studyCardsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedLessonsCompanion(
                id: id,
                unitId: unitId,
                sortOrder: sortOrder,
                titleJa: titleJa,
                titleMy: titleMy,
                studyCardsJson: studyCardsJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String unitId,
                required int sortOrder,
                required String titleJa,
                required String titleMy,
                Value<String> studyCardsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedLessonsCompanion.insert(
                id: id,
                unitId: unitId,
                sortOrder: sortOrder,
                titleJa: titleJa,
                titleMy: titleMy,
                studyCardsJson: studyCardsJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedLessonsTable, CachedLesson>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedLessonsTable,
                    CachedLesson
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedLessonsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedLessonsTable,
      CachedLesson,
      $$CachedLessonsTableFilterComposer,
      $$CachedLessonsTableOrderingComposer,
      $$CachedLessonsTableAnnotationComposer,
      $$CachedLessonsTableCreateCompanionBuilder,
      $$CachedLessonsTableUpdateCompanionBuilder,
      (
        CachedLesson,
        BaseReferences<_$AppDatabase, $CachedLessonsTable, CachedLesson>,
      ),
      CachedLesson,
      PrefetchHooks Function()
    >;
typedef $$CachedQuestionsTableCreateCompanionBuilder =
    CachedQuestionsCompanion Function({
      required String id,
      required String lessonId,
      required int sortOrder,
      required String type,
      required String skill,
      required String grammarTag,
      Value<String?> conceptId,
      required String promptJa,
      required String promptMy,
      required String optionsJson,
      required String correctAnswer,
      required String explanationMy,
      Value<String?> explanationEn,
      Value<String?> audioUrl,
      Value<String?> localAudioPath,
      Value<int> rowid,
    });
typedef $$CachedQuestionsTableUpdateCompanionBuilder =
    CachedQuestionsCompanion Function({
      Value<String> id,
      Value<String> lessonId,
      Value<int> sortOrder,
      Value<String> type,
      Value<String> skill,
      Value<String> grammarTag,
      Value<String?> conceptId,
      Value<String> promptJa,
      Value<String> promptMy,
      Value<String> optionsJson,
      Value<String> correctAnswer,
      Value<String> explanationMy,
      Value<String?> explanationEn,
      Value<String?> audioUrl,
      Value<String?> localAudioPath,
      Value<int> rowid,
    });

class $$CachedQuestionsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedQuestionsTable> {
  $$CachedQuestionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lessonId => $composableBuilder(
    column: $table.lessonId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skill => $composableBuilder(
    column: $table.skill,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grammarTag => $composableBuilder(
    column: $table.grammarTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conceptId => $composableBuilder(
    column: $table.conceptId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get promptJa => $composableBuilder(
    column: $table.promptJa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get promptMy => $composableBuilder(
    column: $table.promptMy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get correctAnswer => $composableBuilder(
    column: $table.correctAnswer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explanationMy => $composableBuilder(
    column: $table.explanationMy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explanationEn => $composableBuilder(
    column: $table.explanationEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get audioUrl => $composableBuilder(
    column: $table.audioUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localAudioPath => $composableBuilder(
    column: $table.localAudioPath,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedQuestionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedQuestionsTable> {
  $$CachedQuestionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lessonId => $composableBuilder(
    column: $table.lessonId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skill => $composableBuilder(
    column: $table.skill,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grammarTag => $composableBuilder(
    column: $table.grammarTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conceptId => $composableBuilder(
    column: $table.conceptId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get promptJa => $composableBuilder(
    column: $table.promptJa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get promptMy => $composableBuilder(
    column: $table.promptMy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get correctAnswer => $composableBuilder(
    column: $table.correctAnswer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explanationMy => $composableBuilder(
    column: $table.explanationMy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explanationEn => $composableBuilder(
    column: $table.explanationEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audioUrl => $composableBuilder(
    column: $table.audioUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localAudioPath => $composableBuilder(
    column: $table.localAudioPath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedQuestionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedQuestionsTable> {
  $$CachedQuestionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get lessonId =>
      $composableBuilder(column: $table.lessonId, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get skill =>
      $composableBuilder(column: $table.skill, builder: (column) => column);

  GeneratedColumn<String> get grammarTag => $composableBuilder(
    column: $table.grammarTag,
    builder: (column) => column,
  );

  GeneratedColumn<String> get conceptId =>
      $composableBuilder(column: $table.conceptId, builder: (column) => column);

  GeneratedColumn<String> get promptJa =>
      $composableBuilder(column: $table.promptJa, builder: (column) => column);

  GeneratedColumn<String> get promptMy =>
      $composableBuilder(column: $table.promptMy, builder: (column) => column);

  GeneratedColumn<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get correctAnswer => $composableBuilder(
    column: $table.correctAnswer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get explanationMy => $composableBuilder(
    column: $table.explanationMy,
    builder: (column) => column,
  );

  GeneratedColumn<String> get explanationEn => $composableBuilder(
    column: $table.explanationEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get audioUrl =>
      $composableBuilder(column: $table.audioUrl, builder: (column) => column);

  GeneratedColumn<String> get localAudioPath => $composableBuilder(
    column: $table.localAudioPath,
    builder: (column) => column,
  );
}

class $$CachedQuestionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedQuestionsTable,
          CachedQuestion,
          $$CachedQuestionsTableFilterComposer,
          $$CachedQuestionsTableOrderingComposer,
          $$CachedQuestionsTableAnnotationComposer,
          $$CachedQuestionsTableCreateCompanionBuilder,
          $$CachedQuestionsTableUpdateCompanionBuilder,
          (
            CachedQuestion,
            BaseReferences<
              _$AppDatabase,
              $CachedQuestionsTable,
              CachedQuestion
            >,
          ),
          CachedQuestion,
          PrefetchHooks Function()
        > {
  $$CachedQuestionsTableTableManager(
    _$AppDatabase db,
    $CachedQuestionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedQuestionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedQuestionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedQuestionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> lessonId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> skill = const Value.absent(),
                Value<String> grammarTag = const Value.absent(),
                Value<String?> conceptId = const Value.absent(),
                Value<String> promptJa = const Value.absent(),
                Value<String> promptMy = const Value.absent(),
                Value<String> optionsJson = const Value.absent(),
                Value<String> correctAnswer = const Value.absent(),
                Value<String> explanationMy = const Value.absent(),
                Value<String?> explanationEn = const Value.absent(),
                Value<String?> audioUrl = const Value.absent(),
                Value<String?> localAudioPath = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedQuestionsCompanion(
                id: id,
                lessonId: lessonId,
                sortOrder: sortOrder,
                type: type,
                skill: skill,
                grammarTag: grammarTag,
                conceptId: conceptId,
                promptJa: promptJa,
                promptMy: promptMy,
                optionsJson: optionsJson,
                correctAnswer: correctAnswer,
                explanationMy: explanationMy,
                explanationEn: explanationEn,
                audioUrl: audioUrl,
                localAudioPath: localAudioPath,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String lessonId,
                required int sortOrder,
                required String type,
                required String skill,
                required String grammarTag,
                Value<String?> conceptId = const Value.absent(),
                required String promptJa,
                required String promptMy,
                required String optionsJson,
                required String correctAnswer,
                required String explanationMy,
                Value<String?> explanationEn = const Value.absent(),
                Value<String?> audioUrl = const Value.absent(),
                Value<String?> localAudioPath = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedQuestionsCompanion.insert(
                id: id,
                lessonId: lessonId,
                sortOrder: sortOrder,
                type: type,
                skill: skill,
                grammarTag: grammarTag,
                conceptId: conceptId,
                promptJa: promptJa,
                promptMy: promptMy,
                optionsJson: optionsJson,
                correctAnswer: correctAnswer,
                explanationMy: explanationMy,
                explanationEn: explanationEn,
                audioUrl: audioUrl,
                localAudioPath: localAudioPath,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedQuestionsTable, CachedQuestion>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedQuestionsTable,
                    CachedQuestion
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedQuestionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedQuestionsTable,
      CachedQuestion,
      $$CachedQuestionsTableFilterComposer,
      $$CachedQuestionsTableOrderingComposer,
      $$CachedQuestionsTableAnnotationComposer,
      $$CachedQuestionsTableCreateCompanionBuilder,
      $$CachedQuestionsTableUpdateCompanionBuilder,
      (
        CachedQuestion,
        BaseReferences<_$AppDatabase, $CachedQuestionsTable, CachedQuestion>,
      ),
      CachedQuestion,
      PrefetchHooks Function()
    >;
typedef $$LocalLessonResultsTableCreateCompanionBuilder =
    LocalLessonResultsCompanion Function({
      required String id,
      required String lessonId,
      required int xp,
      required double accuracy,
      required DateTime completedAt,
      Value<int> rowid,
    });
typedef $$LocalLessonResultsTableUpdateCompanionBuilder =
    LocalLessonResultsCompanion Function({
      Value<String> id,
      Value<String> lessonId,
      Value<int> xp,
      Value<double> accuracy,
      Value<DateTime> completedAt,
      Value<int> rowid,
    });

class $$LocalLessonResultsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalLessonResultsTable> {
  $$LocalLessonResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lessonId => $composableBuilder(
    column: $table.lessonId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get xp => $composableBuilder(
    column: $table.xp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalLessonResultsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalLessonResultsTable> {
  $$LocalLessonResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lessonId => $composableBuilder(
    column: $table.lessonId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get xp => $composableBuilder(
    column: $table.xp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalLessonResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalLessonResultsTable> {
  $$LocalLessonResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get lessonId =>
      $composableBuilder(column: $table.lessonId, builder: (column) => column);

  GeneratedColumn<int> get xp =>
      $composableBuilder(column: $table.xp, builder: (column) => column);

  GeneratedColumn<double> get accuracy =>
      $composableBuilder(column: $table.accuracy, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$LocalLessonResultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalLessonResultsTable,
          LocalLessonResult,
          $$LocalLessonResultsTableFilterComposer,
          $$LocalLessonResultsTableOrderingComposer,
          $$LocalLessonResultsTableAnnotationComposer,
          $$LocalLessonResultsTableCreateCompanionBuilder,
          $$LocalLessonResultsTableUpdateCompanionBuilder,
          (
            LocalLessonResult,
            BaseReferences<
              _$AppDatabase,
              $LocalLessonResultsTable,
              LocalLessonResult
            >,
          ),
          LocalLessonResult,
          PrefetchHooks Function()
        > {
  $$LocalLessonResultsTableTableManager(
    _$AppDatabase db,
    $LocalLessonResultsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalLessonResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalLessonResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalLessonResultsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> lessonId = const Value.absent(),
                Value<int> xp = const Value.absent(),
                Value<double> accuracy = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalLessonResultsCompanion(
                id: id,
                lessonId: lessonId,
                xp: xp,
                accuracy: accuracy,
                completedAt: completedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String lessonId,
                required int xp,
                required double accuracy,
                required DateTime completedAt,
                Value<int> rowid = const Value.absent(),
              }) => LocalLessonResultsCompanion.insert(
                id: id,
                lessonId: lessonId,
                xp: xp,
                accuracy: accuracy,
                completedAt: completedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalLessonResultsTable, LocalLessonResult>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalLessonResultsTable,
                    LocalLessonResult
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalLessonResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalLessonResultsTable,
      LocalLessonResult,
      $$LocalLessonResultsTableFilterComposer,
      $$LocalLessonResultsTableOrderingComposer,
      $$LocalLessonResultsTableAnnotationComposer,
      $$LocalLessonResultsTableCreateCompanionBuilder,
      $$LocalLessonResultsTableUpdateCompanionBuilder,
      (
        LocalLessonResult,
        BaseReferences<
          _$AppDatabase,
          $LocalLessonResultsTable,
          LocalLessonResult
        >,
      ),
      LocalLessonResult,
      PrefetchHooks Function()
    >;
typedef $$LocalDailyActivityTableCreateCompanionBuilder =
    LocalDailyActivityCompanion Function({
      required String activityDate,
      Value<int> xp,
      Value<int> minutes,
      Value<int> rowid,
    });
typedef $$LocalDailyActivityTableUpdateCompanionBuilder =
    LocalDailyActivityCompanion Function({
      Value<String> activityDate,
      Value<int> xp,
      Value<int> minutes,
      Value<int> rowid,
    });

class $$LocalDailyActivityTableFilterComposer
    extends Composer<_$AppDatabase, $LocalDailyActivityTable> {
  $$LocalDailyActivityTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get activityDate => $composableBuilder(
    column: $table.activityDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get xp => $composableBuilder(
    column: $table.xp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalDailyActivityTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalDailyActivityTable> {
  $$LocalDailyActivityTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get activityDate => $composableBuilder(
    column: $table.activityDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get xp => $composableBuilder(
    column: $table.xp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalDailyActivityTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalDailyActivityTable> {
  $$LocalDailyActivityTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get activityDate => $composableBuilder(
    column: $table.activityDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get xp =>
      $composableBuilder(column: $table.xp, builder: (column) => column);

  GeneratedColumn<int> get minutes =>
      $composableBuilder(column: $table.minutes, builder: (column) => column);
}

class $$LocalDailyActivityTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalDailyActivityTable,
          LocalDailyActivityData,
          $$LocalDailyActivityTableFilterComposer,
          $$LocalDailyActivityTableOrderingComposer,
          $$LocalDailyActivityTableAnnotationComposer,
          $$LocalDailyActivityTableCreateCompanionBuilder,
          $$LocalDailyActivityTableUpdateCompanionBuilder,
          (
            LocalDailyActivityData,
            BaseReferences<
              _$AppDatabase,
              $LocalDailyActivityTable,
              LocalDailyActivityData
            >,
          ),
          LocalDailyActivityData,
          PrefetchHooks Function()
        > {
  $$LocalDailyActivityTableTableManager(
    _$AppDatabase db,
    $LocalDailyActivityTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalDailyActivityTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalDailyActivityTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalDailyActivityTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> activityDate = const Value.absent(),
                Value<int> xp = const Value.absent(),
                Value<int> minutes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalDailyActivityCompanion(
                activityDate: activityDate,
                xp: xp,
                minutes: minutes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String activityDate,
                Value<int> xp = const Value.absent(),
                Value<int> minutes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalDailyActivityCompanion.insert(
                activityDate: activityDate,
                xp: xp,
                minutes: minutes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalDailyActivityTable, LocalDailyActivityData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalDailyActivityTable,
                    LocalDailyActivityData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalDailyActivityTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalDailyActivityTable,
      LocalDailyActivityData,
      $$LocalDailyActivityTableFilterComposer,
      $$LocalDailyActivityTableOrderingComposer,
      $$LocalDailyActivityTableAnnotationComposer,
      $$LocalDailyActivityTableCreateCompanionBuilder,
      $$LocalDailyActivityTableUpdateCompanionBuilder,
      (
        LocalDailyActivityData,
        BaseReferences<
          _$AppDatabase,
          $LocalDailyActivityTable,
          LocalDailyActivityData
        >,
      ),
      LocalDailyActivityData,
      PrefetchHooks Function()
    >;
typedef $$LocalQuestionAttemptsTableCreateCompanionBuilder =
    LocalQuestionAttemptsCompanion Function({
      required String id,
      required String questionId,
      required String skill,
      required bool correct,
      required DateTime attemptedAt,
      Value<DateTime?> nextReviewAt,
      Value<int> reviewStage,
      Value<bool> synced,
      Value<int> rowid,
    });
typedef $$LocalQuestionAttemptsTableUpdateCompanionBuilder =
    LocalQuestionAttemptsCompanion Function({
      Value<String> id,
      Value<String> questionId,
      Value<String> skill,
      Value<bool> correct,
      Value<DateTime> attemptedAt,
      Value<DateTime?> nextReviewAt,
      Value<int> reviewStage,
      Value<bool> synced,
      Value<int> rowid,
    });

class $$LocalQuestionAttemptsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalQuestionAttemptsTable> {
  $$LocalQuestionAttemptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skill => $composableBuilder(
    column: $table.skill,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get correct => $composableBuilder(
    column: $table.correct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get attemptedAt => $composableBuilder(
    column: $table.attemptedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reviewStage => $composableBuilder(
    column: $table.reviewStage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalQuestionAttemptsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalQuestionAttemptsTable> {
  $$LocalQuestionAttemptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skill => $composableBuilder(
    column: $table.skill,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get correct => $composableBuilder(
    column: $table.correct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get attemptedAt => $composableBuilder(
    column: $table.attemptedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reviewStage => $composableBuilder(
    column: $table.reviewStage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalQuestionAttemptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalQuestionAttemptsTable> {
  $$LocalQuestionAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get skill =>
      $composableBuilder(column: $table.skill, builder: (column) => column);

  GeneratedColumn<bool> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => column);

  GeneratedColumn<DateTime> get attemptedAt => $composableBuilder(
    column: $table.attemptedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reviewStage => $composableBuilder(
    column: $table.reviewStage,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);
}

class $$LocalQuestionAttemptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalQuestionAttemptsTable,
          LocalQuestionAttempt,
          $$LocalQuestionAttemptsTableFilterComposer,
          $$LocalQuestionAttemptsTableOrderingComposer,
          $$LocalQuestionAttemptsTableAnnotationComposer,
          $$LocalQuestionAttemptsTableCreateCompanionBuilder,
          $$LocalQuestionAttemptsTableUpdateCompanionBuilder,
          (
            LocalQuestionAttempt,
            BaseReferences<
              _$AppDatabase,
              $LocalQuestionAttemptsTable,
              LocalQuestionAttempt
            >,
          ),
          LocalQuestionAttempt,
          PrefetchHooks Function()
        > {
  $$LocalQuestionAttemptsTableTableManager(
    _$AppDatabase db,
    $LocalQuestionAttemptsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalQuestionAttemptsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$LocalQuestionAttemptsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalQuestionAttemptsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> questionId = const Value.absent(),
                Value<String> skill = const Value.absent(),
                Value<bool> correct = const Value.absent(),
                Value<DateTime> attemptedAt = const Value.absent(),
                Value<DateTime?> nextReviewAt = const Value.absent(),
                Value<int> reviewStage = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalQuestionAttemptsCompanion(
                id: id,
                questionId: questionId,
                skill: skill,
                correct: correct,
                attemptedAt: attemptedAt,
                nextReviewAt: nextReviewAt,
                reviewStage: reviewStage,
                synced: synced,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String questionId,
                required String skill,
                required bool correct,
                required DateTime attemptedAt,
                Value<DateTime?> nextReviewAt = const Value.absent(),
                Value<int> reviewStage = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalQuestionAttemptsCompanion.insert(
                id: id,
                questionId: questionId,
                skill: skill,
                correct: correct,
                attemptedAt: attemptedAt,
                nextReviewAt: nextReviewAt,
                reviewStage: reviewStage,
                synced: synced,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $LocalQuestionAttemptsTable,
                    LocalQuestionAttempt
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalQuestionAttemptsTable,
                    LocalQuestionAttempt
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalQuestionAttemptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalQuestionAttemptsTable,
      LocalQuestionAttempt,
      $$LocalQuestionAttemptsTableFilterComposer,
      $$LocalQuestionAttemptsTableOrderingComposer,
      $$LocalQuestionAttemptsTableAnnotationComposer,
      $$LocalQuestionAttemptsTableCreateCompanionBuilder,
      $$LocalQuestionAttemptsTableUpdateCompanionBuilder,
      (
        LocalQuestionAttempt,
        BaseReferences<
          _$AppDatabase,
          $LocalQuestionAttemptsTable,
          LocalQuestionAttempt
        >,
      ),
      LocalQuestionAttempt,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CachedUnitsTableTableManager get cachedUnits =>
      $$CachedUnitsTableTableManager(_db, _db.cachedUnits);
  $$CachedLessonsTableTableManager get cachedLessons =>
      $$CachedLessonsTableTableManager(_db, _db.cachedLessons);
  $$CachedQuestionsTableTableManager get cachedQuestions =>
      $$CachedQuestionsTableTableManager(_db, _db.cachedQuestions);
  $$LocalLessonResultsTableTableManager get localLessonResults =>
      $$LocalLessonResultsTableTableManager(_db, _db.localLessonResults);
  $$LocalDailyActivityTableTableManager get localDailyActivity =>
      $$LocalDailyActivityTableTableManager(_db, _db.localDailyActivity);
  $$LocalQuestionAttemptsTableTableManager get localQuestionAttempts =>
      $$LocalQuestionAttemptsTableTableManager(_db, _db.localQuestionAttempts);
}
