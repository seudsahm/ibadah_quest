// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quran_database.dart';

// ignore_for_file: type=lint
class $SurahsTable extends Surahs with TableInfo<$SurahsTable, Surah> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SurahsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameArMeta = const VerificationMeta('nameAr');
  @override
  late final GeneratedColumn<String> nameAr = GeneratedColumn<String>(
      'name_ar', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
      'name_en', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _englishTranslationMeta =
      const VerificationMeta('englishTranslation');
  @override
  late final GeneratedColumn<String> englishTranslation =
      GeneratedColumn<String>('english_translation', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<int> number = GeneratedColumn<int>(
      'number', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _ayahCountMeta =
      const VerificationMeta('ayahCount');
  @override
  late final GeneratedColumn<int> ayahCount = GeneratedColumn<int>(
      'ayah_count', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _revelationTypeMeta =
      const VerificationMeta('revelationType');
  @override
  late final GeneratedColumn<String> revelationType = GeneratedColumn<String>(
      'revelation_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _pageStartMeta =
      const VerificationMeta('pageStart');
  @override
  late final GeneratedColumn<int> pageStart = GeneratedColumn<int>(
      'page_start', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        nameAr,
        nameEn,
        englishTranslation,
        number,
        ayahCount,
        revelationType,
        pageStart
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'surahs';
  @override
  VerificationContext validateIntegrity(Insertable<Surah> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name_ar')) {
      context.handle(_nameArMeta,
          nameAr.isAcceptableOrUnknown(data['name_ar']!, _nameArMeta));
    } else if (isInserting) {
      context.missing(_nameArMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(_nameEnMeta,
          nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta));
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('english_translation')) {
      context.handle(
          _englishTranslationMeta,
          englishTranslation.isAcceptableOrUnknown(
              data['english_translation']!, _englishTranslationMeta));
    }
    if (data.containsKey('number')) {
      context.handle(_numberMeta,
          number.isAcceptableOrUnknown(data['number']!, _numberMeta));
    } else if (isInserting) {
      context.missing(_numberMeta);
    }
    if (data.containsKey('ayah_count')) {
      context.handle(_ayahCountMeta,
          ayahCount.isAcceptableOrUnknown(data['ayah_count']!, _ayahCountMeta));
    } else if (isInserting) {
      context.missing(_ayahCountMeta);
    }
    if (data.containsKey('revelation_type')) {
      context.handle(
          _revelationTypeMeta,
          revelationType.isAcceptableOrUnknown(
              data['revelation_type']!, _revelationTypeMeta));
    } else if (isInserting) {
      context.missing(_revelationTypeMeta);
    }
    if (data.containsKey('page_start')) {
      context.handle(_pageStartMeta,
          pageStart.isAcceptableOrUnknown(data['page_start']!, _pageStartMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Surah map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Surah(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nameAr: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name_ar'])!,
      nameEn: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name_en'])!,
      englishTranslation: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}english_translation']),
      number: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}number'])!,
      ayahCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ayah_count'])!,
      revelationType: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}revelation_type'])!,
      pageStart: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}page_start']),
    );
  }

  @override
  $SurahsTable createAlias(String alias) {
    return $SurahsTable(attachedDatabase, alias);
  }
}

class Surah extends DataClass implements Insertable<Surah> {
  final int id;
  final String nameAr;
  final String nameEn;
  final String? englishTranslation;
  final int number;
  final int ayahCount;
  final String revelationType;
  final int? pageStart;
  const Surah(
      {required this.id,
      required this.nameAr,
      required this.nameEn,
      this.englishTranslation,
      required this.number,
      required this.ayahCount,
      required this.revelationType,
      this.pageStart});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name_ar'] = Variable<String>(nameAr);
    map['name_en'] = Variable<String>(nameEn);
    if (!nullToAbsent || englishTranslation != null) {
      map['english_translation'] = Variable<String>(englishTranslation);
    }
    map['number'] = Variable<int>(number);
    map['ayah_count'] = Variable<int>(ayahCount);
    map['revelation_type'] = Variable<String>(revelationType);
    if (!nullToAbsent || pageStart != null) {
      map['page_start'] = Variable<int>(pageStart);
    }
    return map;
  }

  SurahsCompanion toCompanion(bool nullToAbsent) {
    return SurahsCompanion(
      id: Value(id),
      nameAr: Value(nameAr),
      nameEn: Value(nameEn),
      englishTranslation: englishTranslation == null && nullToAbsent
          ? const Value.absent()
          : Value(englishTranslation),
      number: Value(number),
      ayahCount: Value(ayahCount),
      revelationType: Value(revelationType),
      pageStart: pageStart == null && nullToAbsent
          ? const Value.absent()
          : Value(pageStart),
    );
  }

  factory Surah.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Surah(
      id: serializer.fromJson<int>(json['id']),
      nameAr: serializer.fromJson<String>(json['nameAr']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      englishTranslation:
          serializer.fromJson<String?>(json['englishTranslation']),
      number: serializer.fromJson<int>(json['number']),
      ayahCount: serializer.fromJson<int>(json['ayahCount']),
      revelationType: serializer.fromJson<String>(json['revelationType']),
      pageStart: serializer.fromJson<int?>(json['pageStart']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nameAr': serializer.toJson<String>(nameAr),
      'nameEn': serializer.toJson<String>(nameEn),
      'englishTranslation': serializer.toJson<String?>(englishTranslation),
      'number': serializer.toJson<int>(number),
      'ayahCount': serializer.toJson<int>(ayahCount),
      'revelationType': serializer.toJson<String>(revelationType),
      'pageStart': serializer.toJson<int?>(pageStart),
    };
  }

  Surah copyWith(
          {int? id,
          String? nameAr,
          String? nameEn,
          Value<String?> englishTranslation = const Value.absent(),
          int? number,
          int? ayahCount,
          String? revelationType,
          Value<int?> pageStart = const Value.absent()}) =>
      Surah(
        id: id ?? this.id,
        nameAr: nameAr ?? this.nameAr,
        nameEn: nameEn ?? this.nameEn,
        englishTranslation: englishTranslation.present
            ? englishTranslation.value
            : this.englishTranslation,
        number: number ?? this.number,
        ayahCount: ayahCount ?? this.ayahCount,
        revelationType: revelationType ?? this.revelationType,
        pageStart: pageStart.present ? pageStart.value : this.pageStart,
      );
  @override
  String toString() {
    return (StringBuffer('Surah(')
          ..write('id: $id, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('englishTranslation: $englishTranslation, ')
          ..write('number: $number, ')
          ..write('ayahCount: $ayahCount, ')
          ..write('revelationType: $revelationType, ')
          ..write('pageStart: $pageStart')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nameAr, nameEn, englishTranslation,
      number, ayahCount, revelationType, pageStart);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Surah &&
          other.id == this.id &&
          other.nameAr == this.nameAr &&
          other.nameEn == this.nameEn &&
          other.englishTranslation == this.englishTranslation &&
          other.number == this.number &&
          other.ayahCount == this.ayahCount &&
          other.revelationType == this.revelationType &&
          other.pageStart == this.pageStart);
}

class SurahsCompanion extends UpdateCompanion<Surah> {
  final Value<int> id;
  final Value<String> nameAr;
  final Value<String> nameEn;
  final Value<String?> englishTranslation;
  final Value<int> number;
  final Value<int> ayahCount;
  final Value<String> revelationType;
  final Value<int?> pageStart;
  const SurahsCompanion({
    this.id = const Value.absent(),
    this.nameAr = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.englishTranslation = const Value.absent(),
    this.number = const Value.absent(),
    this.ayahCount = const Value.absent(),
    this.revelationType = const Value.absent(),
    this.pageStart = const Value.absent(),
  });
  SurahsCompanion.insert({
    this.id = const Value.absent(),
    required String nameAr,
    required String nameEn,
    this.englishTranslation = const Value.absent(),
    required int number,
    required int ayahCount,
    required String revelationType,
    this.pageStart = const Value.absent(),
  })  : nameAr = Value(nameAr),
        nameEn = Value(nameEn),
        number = Value(number),
        ayahCount = Value(ayahCount),
        revelationType = Value(revelationType);
  static Insertable<Surah> custom({
    Expression<int>? id,
    Expression<String>? nameAr,
    Expression<String>? nameEn,
    Expression<String>? englishTranslation,
    Expression<int>? number,
    Expression<int>? ayahCount,
    Expression<String>? revelationType,
    Expression<int>? pageStart,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameAr != null) 'name_ar': nameAr,
      if (nameEn != null) 'name_en': nameEn,
      if (englishTranslation != null) 'english_translation': englishTranslation,
      if (number != null) 'number': number,
      if (ayahCount != null) 'ayah_count': ayahCount,
      if (revelationType != null) 'revelation_type': revelationType,
      if (pageStart != null) 'page_start': pageStart,
    });
  }

  SurahsCompanion copyWith(
      {Value<int>? id,
      Value<String>? nameAr,
      Value<String>? nameEn,
      Value<String?>? englishTranslation,
      Value<int>? number,
      Value<int>? ayahCount,
      Value<String>? revelationType,
      Value<int?>? pageStart}) {
    return SurahsCompanion(
      id: id ?? this.id,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      englishTranslation: englishTranslation ?? this.englishTranslation,
      number: number ?? this.number,
      ayahCount: ayahCount ?? this.ayahCount,
      revelationType: revelationType ?? this.revelationType,
      pageStart: pageStart ?? this.pageStart,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nameAr.present) {
      map['name_ar'] = Variable<String>(nameAr.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (englishTranslation.present) {
      map['english_translation'] = Variable<String>(englishTranslation.value);
    }
    if (number.present) {
      map['number'] = Variable<int>(number.value);
    }
    if (ayahCount.present) {
      map['ayah_count'] = Variable<int>(ayahCount.value);
    }
    if (revelationType.present) {
      map['revelation_type'] = Variable<String>(revelationType.value);
    }
    if (pageStart.present) {
      map['page_start'] = Variable<int>(pageStart.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SurahsCompanion(')
          ..write('id: $id, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('englishTranslation: $englishTranslation, ')
          ..write('number: $number, ')
          ..write('ayahCount: $ayahCount, ')
          ..write('revelationType: $revelationType, ')
          ..write('pageStart: $pageStart')
          ..write(')'))
        .toString();
  }
}

class $AyahsTable extends Ayahs with TableInfo<$AyahsTable, Ayah> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AyahsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<int> number = GeneratedColumn<int>(
      'number', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _textContentMeta =
      const VerificationMeta('textContent');
  @override
  late final GeneratedColumn<String> textContent = GeneratedColumn<String>(
      'text', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _numberInSurahMeta =
      const VerificationMeta('numberInSurah');
  @override
  late final GeneratedColumn<int> numberInSurah = GeneratedColumn<int>(
      'number_in_surah', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _pageMeta = const VerificationMeta('page');
  @override
  late final GeneratedColumn<int> page = GeneratedColumn<int>(
      'page', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _surahIdMeta =
      const VerificationMeta('surahId');
  @override
  late final GeneratedColumn<int> surahId = GeneratedColumn<int>(
      'surah_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES surahs (id)'));
  static const VerificationMeta _hizbIdMeta = const VerificationMeta('hizbId');
  @override
  late final GeneratedColumn<int> hizbId = GeneratedColumn<int>(
      'hizb_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _juzIdMeta = const VerificationMeta('juzId');
  @override
  late final GeneratedColumn<int> juzId = GeneratedColumn<int>(
      'juz_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _sajdaMeta = const VerificationMeta('sajda');
  @override
  late final GeneratedColumn<bool> sajda = GeneratedColumn<bool>(
      'sajda', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("sajda" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        number,
        textContent,
        numberInSurah,
        page,
        surahId,
        hizbId,
        juzId,
        sajda,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ayahs';
  @override
  VerificationContext validateIntegrity(Insertable<Ayah> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('number')) {
      context.handle(_numberMeta,
          number.isAcceptableOrUnknown(data['number']!, _numberMeta));
    } else if (isInserting) {
      context.missing(_numberMeta);
    }
    if (data.containsKey('text')) {
      context.handle(_textContentMeta,
          textContent.isAcceptableOrUnknown(data['text']!, _textContentMeta));
    } else if (isInserting) {
      context.missing(_textContentMeta);
    }
    if (data.containsKey('number_in_surah')) {
      context.handle(
          _numberInSurahMeta,
          numberInSurah.isAcceptableOrUnknown(
              data['number_in_surah']!, _numberInSurahMeta));
    } else if (isInserting) {
      context.missing(_numberInSurahMeta);
    }
    if (data.containsKey('page')) {
      context.handle(
          _pageMeta, page.isAcceptableOrUnknown(data['page']!, _pageMeta));
    } else if (isInserting) {
      context.missing(_pageMeta);
    }
    if (data.containsKey('surah_id')) {
      context.handle(_surahIdMeta,
          surahId.isAcceptableOrUnknown(data['surah_id']!, _surahIdMeta));
    } else if (isInserting) {
      context.missing(_surahIdMeta);
    }
    if (data.containsKey('hizb_id')) {
      context.handle(_hizbIdMeta,
          hizbId.isAcceptableOrUnknown(data['hizb_id']!, _hizbIdMeta));
    } else if (isInserting) {
      context.missing(_hizbIdMeta);
    }
    if (data.containsKey('juz_id')) {
      context.handle(
          _juzIdMeta, juzId.isAcceptableOrUnknown(data['juz_id']!, _juzIdMeta));
    } else if (isInserting) {
      context.missing(_juzIdMeta);
    }
    if (data.containsKey('sajda')) {
      context.handle(
          _sajdaMeta, sajda.isAcceptableOrUnknown(data['sajda']!, _sajdaMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Ayah map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Ayah(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      number: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}number'])!,
      textContent: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}text'])!,
      numberInSurah: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}number_in_surah'])!,
      page: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}page'])!,
      surahId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}surah_id'])!,
      hizbId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}hizb_id'])!,
      juzId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}juz_id'])!,
      sajda: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}sajda'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at']),
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  $AyahsTable createAlias(String alias) {
    return $AyahsTable(attachedDatabase, alias);
  }
}

class Ayah extends DataClass implements Insertable<Ayah> {
  final int id;
  final int number;
  final String textContent;
  final int numberInSurah;
  final int page;
  final int surahId;
  final int hizbId;
  final int juzId;
  final bool sajda;
  final String? createdAt;
  final String? updatedAt;
  const Ayah(
      {required this.id,
      required this.number,
      required this.textContent,
      required this.numberInSurah,
      required this.page,
      required this.surahId,
      required this.hizbId,
      required this.juzId,
      required this.sajda,
      this.createdAt,
      this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['number'] = Variable<int>(number);
    map['text'] = Variable<String>(textContent);
    map['number_in_surah'] = Variable<int>(numberInSurah);
    map['page'] = Variable<int>(page);
    map['surah_id'] = Variable<int>(surahId);
    map['hizb_id'] = Variable<int>(hizbId);
    map['juz_id'] = Variable<int>(juzId);
    map['sajda'] = Variable<bool>(sajda);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    return map;
  }

  AyahsCompanion toCompanion(bool nullToAbsent) {
    return AyahsCompanion(
      id: Value(id),
      number: Value(number),
      textContent: Value(textContent),
      numberInSurah: Value(numberInSurah),
      page: Value(page),
      surahId: Value(surahId),
      hizbId: Value(hizbId),
      juzId: Value(juzId),
      sajda: Value(sajda),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory Ayah.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Ayah(
      id: serializer.fromJson<int>(json['id']),
      number: serializer.fromJson<int>(json['number']),
      textContent: serializer.fromJson<String>(json['textContent']),
      numberInSurah: serializer.fromJson<int>(json['numberInSurah']),
      page: serializer.fromJson<int>(json['page']),
      surahId: serializer.fromJson<int>(json['surahId']),
      hizbId: serializer.fromJson<int>(json['hizbId']),
      juzId: serializer.fromJson<int>(json['juzId']),
      sajda: serializer.fromJson<bool>(json['sajda']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'number': serializer.toJson<int>(number),
      'textContent': serializer.toJson<String>(textContent),
      'numberInSurah': serializer.toJson<int>(numberInSurah),
      'page': serializer.toJson<int>(page),
      'surahId': serializer.toJson<int>(surahId),
      'hizbId': serializer.toJson<int>(hizbId),
      'juzId': serializer.toJson<int>(juzId),
      'sajda': serializer.toJson<bool>(sajda),
      'createdAt': serializer.toJson<String?>(createdAt),
      'updatedAt': serializer.toJson<String?>(updatedAt),
    };
  }

  Ayah copyWith(
          {int? id,
          int? number,
          String? textContent,
          int? numberInSurah,
          int? page,
          int? surahId,
          int? hizbId,
          int? juzId,
          bool? sajda,
          Value<String?> createdAt = const Value.absent(),
          Value<String?> updatedAt = const Value.absent()}) =>
      Ayah(
        id: id ?? this.id,
        number: number ?? this.number,
        textContent: textContent ?? this.textContent,
        numberInSurah: numberInSurah ?? this.numberInSurah,
        page: page ?? this.page,
        surahId: surahId ?? this.surahId,
        hizbId: hizbId ?? this.hizbId,
        juzId: juzId ?? this.juzId,
        sajda: sajda ?? this.sajda,
        createdAt: createdAt.present ? createdAt.value : this.createdAt,
        updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
      );
  @override
  String toString() {
    return (StringBuffer('Ayah(')
          ..write('id: $id, ')
          ..write('number: $number, ')
          ..write('textContent: $textContent, ')
          ..write('numberInSurah: $numberInSurah, ')
          ..write('page: $page, ')
          ..write('surahId: $surahId, ')
          ..write('hizbId: $hizbId, ')
          ..write('juzId: $juzId, ')
          ..write('sajda: $sajda, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, number, textContent, numberInSurah, page,
      surahId, hizbId, juzId, sajda, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Ayah &&
          other.id == this.id &&
          other.number == this.number &&
          other.textContent == this.textContent &&
          other.numberInSurah == this.numberInSurah &&
          other.page == this.page &&
          other.surahId == this.surahId &&
          other.hizbId == this.hizbId &&
          other.juzId == this.juzId &&
          other.sajda == this.sajda &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AyahsCompanion extends UpdateCompanion<Ayah> {
  final Value<int> id;
  final Value<int> number;
  final Value<String> textContent;
  final Value<int> numberInSurah;
  final Value<int> page;
  final Value<int> surahId;
  final Value<int> hizbId;
  final Value<int> juzId;
  final Value<bool> sajda;
  final Value<String?> createdAt;
  final Value<String?> updatedAt;
  const AyahsCompanion({
    this.id = const Value.absent(),
    this.number = const Value.absent(),
    this.textContent = const Value.absent(),
    this.numberInSurah = const Value.absent(),
    this.page = const Value.absent(),
    this.surahId = const Value.absent(),
    this.hizbId = const Value.absent(),
    this.juzId = const Value.absent(),
    this.sajda = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  AyahsCompanion.insert({
    this.id = const Value.absent(),
    required int number,
    required String textContent,
    required int numberInSurah,
    required int page,
    required int surahId,
    required int hizbId,
    required int juzId,
    this.sajda = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : number = Value(number),
        textContent = Value(textContent),
        numberInSurah = Value(numberInSurah),
        page = Value(page),
        surahId = Value(surahId),
        hizbId = Value(hizbId),
        juzId = Value(juzId);
  static Insertable<Ayah> custom({
    Expression<int>? id,
    Expression<int>? number,
    Expression<String>? textContent,
    Expression<int>? numberInSurah,
    Expression<int>? page,
    Expression<int>? surahId,
    Expression<int>? hizbId,
    Expression<int>? juzId,
    Expression<bool>? sajda,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (number != null) 'number': number,
      if (textContent != null) 'text': textContent,
      if (numberInSurah != null) 'number_in_surah': numberInSurah,
      if (page != null) 'page': page,
      if (surahId != null) 'surah_id': surahId,
      if (hizbId != null) 'hizb_id': hizbId,
      if (juzId != null) 'juz_id': juzId,
      if (sajda != null) 'sajda': sajda,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  AyahsCompanion copyWith(
      {Value<int>? id,
      Value<int>? number,
      Value<String>? textContent,
      Value<int>? numberInSurah,
      Value<int>? page,
      Value<int>? surahId,
      Value<int>? hizbId,
      Value<int>? juzId,
      Value<bool>? sajda,
      Value<String?>? createdAt,
      Value<String?>? updatedAt}) {
    return AyahsCompanion(
      id: id ?? this.id,
      number: number ?? this.number,
      textContent: textContent ?? this.textContent,
      numberInSurah: numberInSurah ?? this.numberInSurah,
      page: page ?? this.page,
      surahId: surahId ?? this.surahId,
      hizbId: hizbId ?? this.hizbId,
      juzId: juzId ?? this.juzId,
      sajda: sajda ?? this.sajda,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (number.present) {
      map['number'] = Variable<int>(number.value);
    }
    if (textContent.present) {
      map['text'] = Variable<String>(textContent.value);
    }
    if (numberInSurah.present) {
      map['number_in_surah'] = Variable<int>(numberInSurah.value);
    }
    if (page.present) {
      map['page'] = Variable<int>(page.value);
    }
    if (surahId.present) {
      map['surah_id'] = Variable<int>(surahId.value);
    }
    if (hizbId.present) {
      map['hizb_id'] = Variable<int>(hizbId.value);
    }
    if (juzId.present) {
      map['juz_id'] = Variable<int>(juzId.value);
    }
    if (sajda.present) {
      map['sajda'] = Variable<bool>(sajda.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AyahsCompanion(')
          ..write('id: $id, ')
          ..write('number: $number, ')
          ..write('textContent: $textContent, ')
          ..write('numberInSurah: $numberInSurah, ')
          ..write('page: $page, ')
          ..write('surahId: $surahId, ')
          ..write('hizbId: $hizbId, ')
          ..write('juzId: $juzId, ')
          ..write('sajda: $sajda, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $EditionsTable extends Editions with TableInfo<$EditionsTable, Edition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EditionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _identifierMeta =
      const VerificationMeta('identifier');
  @override
  late final GeneratedColumn<String> identifier = GeneratedColumn<String>(
      'identifier', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _languageMeta =
      const VerificationMeta('language');
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
      'language', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _englishNameMeta =
      const VerificationMeta('englishName');
  @override
  late final GeneratedColumn<String> englishName = GeneratedColumn<String>(
      'english_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _formatMeta = const VerificationMeta('format');
  @override
  late final GeneratedColumn<String> format = GeneratedColumn<String>(
      'format', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        identifier,
        language,
        name,
        englishName,
        format,
        type,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'editions';
  @override
  VerificationContext validateIntegrity(Insertable<Edition> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('identifier')) {
      context.handle(
          _identifierMeta,
          identifier.isAcceptableOrUnknown(
              data['identifier']!, _identifierMeta));
    } else if (isInserting) {
      context.missing(_identifierMeta);
    }
    if (data.containsKey('language')) {
      context.handle(_languageMeta,
          language.isAcceptableOrUnknown(data['language']!, _languageMeta));
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('english_name')) {
      context.handle(
          _englishNameMeta,
          englishName.isAcceptableOrUnknown(
              data['english_name']!, _englishNameMeta));
    } else if (isInserting) {
      context.missing(_englishNameMeta);
    }
    if (data.containsKey('format')) {
      context.handle(_formatMeta,
          format.isAcceptableOrUnknown(data['format']!, _formatMeta));
    } else if (isInserting) {
      context.missing(_formatMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Edition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Edition(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      identifier: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}identifier'])!,
      language: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}language'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      englishName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}english_name'])!,
      format: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}format'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at']),
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  $EditionsTable createAlias(String alias) {
    return $EditionsTable(attachedDatabase, alias);
  }
}

class Edition extends DataClass implements Insertable<Edition> {
  final int id;
  final String identifier;
  final String language;
  final String name;
  final String englishName;
  final String format;
  final String type;
  final String? createdAt;
  final String? updatedAt;
  const Edition(
      {required this.id,
      required this.identifier,
      required this.language,
      required this.name,
      required this.englishName,
      required this.format,
      required this.type,
      this.createdAt,
      this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['identifier'] = Variable<String>(identifier);
    map['language'] = Variable<String>(language);
    map['name'] = Variable<String>(name);
    map['english_name'] = Variable<String>(englishName);
    map['format'] = Variable<String>(format);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    return map;
  }

  EditionsCompanion toCompanion(bool nullToAbsent) {
    return EditionsCompanion(
      id: Value(id),
      identifier: Value(identifier),
      language: Value(language),
      name: Value(name),
      englishName: Value(englishName),
      format: Value(format),
      type: Value(type),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory Edition.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Edition(
      id: serializer.fromJson<int>(json['id']),
      identifier: serializer.fromJson<String>(json['identifier']),
      language: serializer.fromJson<String>(json['language']),
      name: serializer.fromJson<String>(json['name']),
      englishName: serializer.fromJson<String>(json['englishName']),
      format: serializer.fromJson<String>(json['format']),
      type: serializer.fromJson<String>(json['type']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'identifier': serializer.toJson<String>(identifier),
      'language': serializer.toJson<String>(language),
      'name': serializer.toJson<String>(name),
      'englishName': serializer.toJson<String>(englishName),
      'format': serializer.toJson<String>(format),
      'type': serializer.toJson<String>(type),
      'createdAt': serializer.toJson<String?>(createdAt),
      'updatedAt': serializer.toJson<String?>(updatedAt),
    };
  }

  Edition copyWith(
          {int? id,
          String? identifier,
          String? language,
          String? name,
          String? englishName,
          String? format,
          String? type,
          Value<String?> createdAt = const Value.absent(),
          Value<String?> updatedAt = const Value.absent()}) =>
      Edition(
        id: id ?? this.id,
        identifier: identifier ?? this.identifier,
        language: language ?? this.language,
        name: name ?? this.name,
        englishName: englishName ?? this.englishName,
        format: format ?? this.format,
        type: type ?? this.type,
        createdAt: createdAt.present ? createdAt.value : this.createdAt,
        updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
      );
  @override
  String toString() {
    return (StringBuffer('Edition(')
          ..write('id: $id, ')
          ..write('identifier: $identifier, ')
          ..write('language: $language, ')
          ..write('name: $name, ')
          ..write('englishName: $englishName, ')
          ..write('format: $format, ')
          ..write('type: $type, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, identifier, language, name, englishName,
      format, type, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Edition &&
          other.id == this.id &&
          other.identifier == this.identifier &&
          other.language == this.language &&
          other.name == this.name &&
          other.englishName == this.englishName &&
          other.format == this.format &&
          other.type == this.type &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class EditionsCompanion extends UpdateCompanion<Edition> {
  final Value<int> id;
  final Value<String> identifier;
  final Value<String> language;
  final Value<String> name;
  final Value<String> englishName;
  final Value<String> format;
  final Value<String> type;
  final Value<String?> createdAt;
  final Value<String?> updatedAt;
  const EditionsCompanion({
    this.id = const Value.absent(),
    this.identifier = const Value.absent(),
    this.language = const Value.absent(),
    this.name = const Value.absent(),
    this.englishName = const Value.absent(),
    this.format = const Value.absent(),
    this.type = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  EditionsCompanion.insert({
    this.id = const Value.absent(),
    required String identifier,
    required String language,
    required String name,
    required String englishName,
    required String format,
    required String type,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : identifier = Value(identifier),
        language = Value(language),
        name = Value(name),
        englishName = Value(englishName),
        format = Value(format),
        type = Value(type);
  static Insertable<Edition> custom({
    Expression<int>? id,
    Expression<String>? identifier,
    Expression<String>? language,
    Expression<String>? name,
    Expression<String>? englishName,
    Expression<String>? format,
    Expression<String>? type,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (identifier != null) 'identifier': identifier,
      if (language != null) 'language': language,
      if (name != null) 'name': name,
      if (englishName != null) 'english_name': englishName,
      if (format != null) 'format': format,
      if (type != null) 'type': type,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  EditionsCompanion copyWith(
      {Value<int>? id,
      Value<String>? identifier,
      Value<String>? language,
      Value<String>? name,
      Value<String>? englishName,
      Value<String>? format,
      Value<String>? type,
      Value<String?>? createdAt,
      Value<String?>? updatedAt}) {
    return EditionsCompanion(
      id: id ?? this.id,
      identifier: identifier ?? this.identifier,
      language: language ?? this.language,
      name: name ?? this.name,
      englishName: englishName ?? this.englishName,
      format: format ?? this.format,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (identifier.present) {
      map['identifier'] = Variable<String>(identifier.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (englishName.present) {
      map['english_name'] = Variable<String>(englishName.value);
    }
    if (format.present) {
      map['format'] = Variable<String>(format.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EditionsCompanion(')
          ..write('id: $id, ')
          ..write('identifier: $identifier, ')
          ..write('language: $language, ')
          ..write('name: $name, ')
          ..write('englishName: $englishName, ')
          ..write('format: $format, ')
          ..write('type: $type, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $AyahEditionsTable extends AyahEditions
    with TableInfo<$AyahEditionsTable, AyahEdition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AyahEditionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _ayahIdMeta = const VerificationMeta('ayahId');
  @override
  late final GeneratedColumn<int> ayahId = GeneratedColumn<int>(
      'ayah_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES ayahs (id)'));
  static const VerificationMeta _editionIdMeta =
      const VerificationMeta('editionId');
  @override
  late final GeneratedColumn<int> editionId = GeneratedColumn<int>(
      'edition_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES editions (id)'));
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
      'data', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isAudioMeta =
      const VerificationMeta('isAudio');
  @override
  late final GeneratedColumn<bool> isAudio = GeneratedColumn<bool>(
      'is_audio', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_audio" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, ayahId, editionId, data, isAudio, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ayah_edition';
  @override
  VerificationContext validateIntegrity(Insertable<AyahEdition> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ayah_id')) {
      context.handle(_ayahIdMeta,
          ayahId.isAcceptableOrUnknown(data['ayah_id']!, _ayahIdMeta));
    } else if (isInserting) {
      context.missing(_ayahIdMeta);
    }
    if (data.containsKey('edition_id')) {
      context.handle(_editionIdMeta,
          editionId.isAcceptableOrUnknown(data['edition_id']!, _editionIdMeta));
    } else if (isInserting) {
      context.missing(_editionIdMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
          _dataMeta, this.data.isAcceptableOrUnknown(data['data']!, _dataMeta));
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    if (data.containsKey('is_audio')) {
      context.handle(_isAudioMeta,
          isAudio.isAcceptableOrUnknown(data['is_audio']!, _isAudioMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AyahEdition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AyahEdition(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      ayahId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ayah_id'])!,
      editionId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}edition_id'])!,
      data: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data'])!,
      isAudio: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_audio'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at']),
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  $AyahEditionsTable createAlias(String alias) {
    return $AyahEditionsTable(attachedDatabase, alias);
  }
}

class AyahEdition extends DataClass implements Insertable<AyahEdition> {
  final int id;
  final int ayahId;
  final int editionId;
  final String data;
  final bool isAudio;
  final String? createdAt;
  final String? updatedAt;
  const AyahEdition(
      {required this.id,
      required this.ayahId,
      required this.editionId,
      required this.data,
      required this.isAudio,
      this.createdAt,
      this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['ayah_id'] = Variable<int>(ayahId);
    map['edition_id'] = Variable<int>(editionId);
    map['data'] = Variable<String>(data);
    map['is_audio'] = Variable<bool>(isAudio);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    return map;
  }

  AyahEditionsCompanion toCompanion(bool nullToAbsent) {
    return AyahEditionsCompanion(
      id: Value(id),
      ayahId: Value(ayahId),
      editionId: Value(editionId),
      data: Value(data),
      isAudio: Value(isAudio),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory AyahEdition.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AyahEdition(
      id: serializer.fromJson<int>(json['id']),
      ayahId: serializer.fromJson<int>(json['ayahId']),
      editionId: serializer.fromJson<int>(json['editionId']),
      data: serializer.fromJson<String>(json['data']),
      isAudio: serializer.fromJson<bool>(json['isAudio']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ayahId': serializer.toJson<int>(ayahId),
      'editionId': serializer.toJson<int>(editionId),
      'data': serializer.toJson<String>(data),
      'isAudio': serializer.toJson<bool>(isAudio),
      'createdAt': serializer.toJson<String?>(createdAt),
      'updatedAt': serializer.toJson<String?>(updatedAt),
    };
  }

  AyahEdition copyWith(
          {int? id,
          int? ayahId,
          int? editionId,
          String? data,
          bool? isAudio,
          Value<String?> createdAt = const Value.absent(),
          Value<String?> updatedAt = const Value.absent()}) =>
      AyahEdition(
        id: id ?? this.id,
        ayahId: ayahId ?? this.ayahId,
        editionId: editionId ?? this.editionId,
        data: data ?? this.data,
        isAudio: isAudio ?? this.isAudio,
        createdAt: createdAt.present ? createdAt.value : this.createdAt,
        updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
      );
  @override
  String toString() {
    return (StringBuffer('AyahEdition(')
          ..write('id: $id, ')
          ..write('ayahId: $ayahId, ')
          ..write('editionId: $editionId, ')
          ..write('data: $data, ')
          ..write('isAudio: $isAudio, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, ayahId, editionId, data, isAudio, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AyahEdition &&
          other.id == this.id &&
          other.ayahId == this.ayahId &&
          other.editionId == this.editionId &&
          other.data == this.data &&
          other.isAudio == this.isAudio &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AyahEditionsCompanion extends UpdateCompanion<AyahEdition> {
  final Value<int> id;
  final Value<int> ayahId;
  final Value<int> editionId;
  final Value<String> data;
  final Value<bool> isAudio;
  final Value<String?> createdAt;
  final Value<String?> updatedAt;
  const AyahEditionsCompanion({
    this.id = const Value.absent(),
    this.ayahId = const Value.absent(),
    this.editionId = const Value.absent(),
    this.data = const Value.absent(),
    this.isAudio = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  AyahEditionsCompanion.insert({
    this.id = const Value.absent(),
    required int ayahId,
    required int editionId,
    required String data,
    this.isAudio = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : ayahId = Value(ayahId),
        editionId = Value(editionId),
        data = Value(data);
  static Insertable<AyahEdition> custom({
    Expression<int>? id,
    Expression<int>? ayahId,
    Expression<int>? editionId,
    Expression<String>? data,
    Expression<bool>? isAudio,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ayahId != null) 'ayah_id': ayahId,
      if (editionId != null) 'edition_id': editionId,
      if (data != null) 'data': data,
      if (isAudio != null) 'is_audio': isAudio,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  AyahEditionsCompanion copyWith(
      {Value<int>? id,
      Value<int>? ayahId,
      Value<int>? editionId,
      Value<String>? data,
      Value<bool>? isAudio,
      Value<String?>? createdAt,
      Value<String?>? updatedAt}) {
    return AyahEditionsCompanion(
      id: id ?? this.id,
      ayahId: ayahId ?? this.ayahId,
      editionId: editionId ?? this.editionId,
      data: data ?? this.data,
      isAudio: isAudio ?? this.isAudio,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ayahId.present) {
      map['ayah_id'] = Variable<int>(ayahId.value);
    }
    if (editionId.present) {
      map['edition_id'] = Variable<int>(editionId.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (isAudio.present) {
      map['is_audio'] = Variable<bool>(isAudio.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AyahEditionsCompanion(')
          ..write('id: $id, ')
          ..write('ayahId: $ayahId, ')
          ..write('editionId: $editionId, ')
          ..write('data: $data, ')
          ..write('isAudio: $isAudio, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$QuranDatabase extends GeneratedDatabase {
  _$QuranDatabase(QueryExecutor e) : super(e);
  late final $SurahsTable surahs = $SurahsTable(this);
  late final $AyahsTable ayahs = $AyahsTable(this);
  late final $EditionsTable editions = $EditionsTable(this);
  late final $AyahEditionsTable ayahEditions = $AyahEditionsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [surahs, ayahs, editions, ayahEditions];
}
