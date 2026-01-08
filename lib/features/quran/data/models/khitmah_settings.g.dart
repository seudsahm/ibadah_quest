// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'khitmah_settings.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetKhitmahSettingsCollection on Isar {
  IsarCollection<KhitmahSettings> get khitmahSettings => this.collection();
}

const KhitmahSettingsSchema = CollectionSchema(
  name: r'KhitmahSettings',
  id: 6469107046090027532,
  properties: {
    r'calculatedDailyAyahs': PropertySchema(
      id: 0,
      name: r'calculatedDailyAyahs',
      type: IsarType.long,
    ),
    r'completionProgress': PropertySchema(
      id: 1,
      name: r'completionProgress',
      type: IsarType.double,
    ),
    r'currentPagesRead': PropertySchema(
      id: 2,
      name: r'currentPagesRead',
      type: IsarType.long,
    ),
    r'currentStreak': PropertySchema(
      id: 3,
      name: r'currentStreak',
      type: IsarType.long,
    ),
    r'dailyAyahsRead': PropertySchema(
      id: 4,
      name: r'dailyAyahsRead',
      type: IsarType.long,
    ),
    r'dailyGoalAyahs': PropertySchema(
      id: 5,
      name: r'dailyGoalAyahs',
      type: IsarType.long,
    ),
    r'lastReadAyah': PropertySchema(
      id: 6,
      name: r'lastReadAyah',
      type: IsarType.long,
    ),
    r'lastReadDate': PropertySchema(
      id: 7,
      name: r'lastReadDate',
      type: IsarType.dateTime,
    ),
    r'lastReadSurah': PropertySchema(
      id: 8,
      name: r'lastReadSurah',
      type: IsarType.long,
    ),
    r'pagesPerDay': PropertySchema(
      id: 9,
      name: r'pagesPerDay',
      type: IsarType.long,
    ),
    r'pagesPerPrayer': PropertySchema(
      id: 10,
      name: r'pagesPerPrayer',
      type: IsarType.long,
    ),
    r'remainingAyahs': PropertySchema(
      id: 11,
      name: r'remainingAyahs',
      type: IsarType.long,
    ),
    r'remainingDays': PropertySchema(
      id: 12,
      name: r'remainingDays',
      type: IsarType.long,
    ),
    r'targetCompletionDate': PropertySchema(
      id: 13,
      name: r'targetCompletionDate',
      type: IsarType.dateTime,
    ),
    r'targetCompletions': PropertySchema(
      id: 14,
      name: r'targetCompletions',
      type: IsarType.long,
    ),
    r'totalAyahsRead': PropertySchema(
      id: 15,
      name: r'totalAyahsRead',
      type: IsarType.long,
    ),
    r'userId': PropertySchema(
      id: 16,
      name: r'userId',
      type: IsarType.long,
    )
  },
  estimateSize: _khitmahSettingsEstimateSize,
  serialize: _khitmahSettingsSerialize,
  deserialize: _khitmahSettingsDeserialize,
  deserializeProp: _khitmahSettingsDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _khitmahSettingsGetId,
  getLinks: _khitmahSettingsGetLinks,
  attach: _khitmahSettingsAttach,
  version: '3.1.0+1',
);

int _khitmahSettingsEstimateSize(
  KhitmahSettings object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _khitmahSettingsSerialize(
  KhitmahSettings object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.calculatedDailyAyahs);
  writer.writeDouble(offsets[1], object.completionProgress);
  writer.writeLong(offsets[2], object.currentPagesRead);
  writer.writeLong(offsets[3], object.currentStreak);
  writer.writeLong(offsets[4], object.dailyAyahsRead);
  writer.writeLong(offsets[5], object.dailyGoalAyahs);
  writer.writeLong(offsets[6], object.lastReadAyah);
  writer.writeDateTime(offsets[7], object.lastReadDate);
  writer.writeLong(offsets[8], object.lastReadSurah);
  writer.writeLong(offsets[9], object.pagesPerDay);
  writer.writeLong(offsets[10], object.pagesPerPrayer);
  writer.writeLong(offsets[11], object.remainingAyahs);
  writer.writeLong(offsets[12], object.remainingDays);
  writer.writeDateTime(offsets[13], object.targetCompletionDate);
  writer.writeLong(offsets[14], object.targetCompletions);
  writer.writeLong(offsets[15], object.totalAyahsRead);
  writer.writeLong(offsets[16], object.userId);
}

KhitmahSettings _khitmahSettingsDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = KhitmahSettings();
  object.currentPagesRead = reader.readLong(offsets[2]);
  object.currentStreak = reader.readLong(offsets[3]);
  object.dailyAyahsRead = reader.readLong(offsets[4]);
  object.dailyGoalAyahs = reader.readLong(offsets[5]);
  object.id = id;
  object.lastReadAyah = reader.readLong(offsets[6]);
  object.lastReadDate = reader.readDateTimeOrNull(offsets[7]);
  object.lastReadSurah = reader.readLong(offsets[8]);
  object.pagesPerDay = reader.readLong(offsets[9]);
  object.pagesPerPrayer = reader.readLong(offsets[10]);
  object.targetCompletionDate = reader.readDateTimeOrNull(offsets[13]);
  object.targetCompletions = reader.readLong(offsets[14]);
  object.userId = reader.readLong(offsets[16]);
  return object;
}

P _khitmahSettingsDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readDouble(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    case 9:
      return (reader.readLong(offset)) as P;
    case 10:
      return (reader.readLong(offset)) as P;
    case 11:
      return (reader.readLong(offset)) as P;
    case 12:
      return (reader.readLong(offset)) as P;
    case 13:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 14:
      return (reader.readLong(offset)) as P;
    case 15:
      return (reader.readLong(offset)) as P;
    case 16:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _khitmahSettingsGetId(KhitmahSettings object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _khitmahSettingsGetLinks(KhitmahSettings object) {
  return [];
}

void _khitmahSettingsAttach(
    IsarCollection<dynamic> col, Id id, KhitmahSettings object) {
  object.id = id;
}

extension KhitmahSettingsQueryWhereSort
    on QueryBuilder<KhitmahSettings, KhitmahSettings, QWhere> {
  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension KhitmahSettingsQueryWhere
    on QueryBuilder<KhitmahSettings, KhitmahSettings, QWhereClause> {
  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension KhitmahSettingsQueryFilter
    on QueryBuilder<KhitmahSettings, KhitmahSettings, QFilterCondition> {
  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      calculatedDailyAyahsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'calculatedDailyAyahs',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      calculatedDailyAyahsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'calculatedDailyAyahs',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      calculatedDailyAyahsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'calculatedDailyAyahs',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      calculatedDailyAyahsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'calculatedDailyAyahs',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      completionProgressEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'completionProgress',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      completionProgressGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'completionProgress',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      completionProgressLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'completionProgress',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      completionProgressBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'completionProgress',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      currentPagesReadEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'currentPagesRead',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      currentPagesReadGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'currentPagesRead',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      currentPagesReadLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'currentPagesRead',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      currentPagesReadBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'currentPagesRead',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      currentStreakEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'currentStreak',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      currentStreakGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'currentStreak',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      currentStreakLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'currentStreak',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      currentStreakBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'currentStreak',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      dailyAyahsReadEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dailyAyahsRead',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      dailyAyahsReadGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dailyAyahsRead',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      dailyAyahsReadLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dailyAyahsRead',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      dailyAyahsReadBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dailyAyahsRead',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      dailyGoalAyahsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dailyGoalAyahs',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      dailyGoalAyahsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dailyGoalAyahs',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      dailyGoalAyahsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dailyGoalAyahs',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      dailyGoalAyahsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dailyGoalAyahs',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      lastReadAyahEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastReadAyah',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      lastReadAyahGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastReadAyah',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      lastReadAyahLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastReadAyah',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      lastReadAyahBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastReadAyah',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      lastReadDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastReadDate',
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      lastReadDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastReadDate',
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      lastReadDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastReadDate',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      lastReadDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastReadDate',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      lastReadDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastReadDate',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      lastReadDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastReadDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      lastReadSurahEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastReadSurah',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      lastReadSurahGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastReadSurah',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      lastReadSurahLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastReadSurah',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      lastReadSurahBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastReadSurah',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      pagesPerDayEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pagesPerDay',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      pagesPerDayGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pagesPerDay',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      pagesPerDayLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pagesPerDay',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      pagesPerDayBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pagesPerDay',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      pagesPerPrayerEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pagesPerPrayer',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      pagesPerPrayerGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pagesPerPrayer',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      pagesPerPrayerLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pagesPerPrayer',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      pagesPerPrayerBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pagesPerPrayer',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      remainingAyahsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'remainingAyahs',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      remainingAyahsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'remainingAyahs',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      remainingAyahsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'remainingAyahs',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      remainingAyahsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'remainingAyahs',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      remainingDaysEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'remainingDays',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      remainingDaysGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'remainingDays',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      remainingDaysLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'remainingDays',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      remainingDaysBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'remainingDays',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      targetCompletionDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'targetCompletionDate',
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      targetCompletionDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'targetCompletionDate',
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      targetCompletionDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetCompletionDate',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      targetCompletionDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'targetCompletionDate',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      targetCompletionDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'targetCompletionDate',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      targetCompletionDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'targetCompletionDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      targetCompletionsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetCompletions',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      targetCompletionsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'targetCompletions',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      targetCompletionsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'targetCompletions',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      targetCompletionsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'targetCompletions',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      totalAyahsReadEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalAyahsRead',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      totalAyahsReadGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalAyahsRead',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      totalAyahsReadLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalAyahsRead',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      totalAyahsReadBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalAyahsRead',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      userIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'userId',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      userIdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'userId',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      userIdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'userId',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      userIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'userId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension KhitmahSettingsQueryObject
    on QueryBuilder<KhitmahSettings, KhitmahSettings, QFilterCondition> {}

extension KhitmahSettingsQueryLinks
    on QueryBuilder<KhitmahSettings, KhitmahSettings, QFilterCondition> {}

extension KhitmahSettingsQuerySortBy
    on QueryBuilder<KhitmahSettings, KhitmahSettings, QSortBy> {
  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByCalculatedDailyAyahs() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calculatedDailyAyahs', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByCalculatedDailyAyahsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calculatedDailyAyahs', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByCompletionProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionProgress', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByCompletionProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionProgress', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByCurrentPagesRead() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentPagesRead', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByCurrentPagesReadDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentPagesRead', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByCurrentStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentStreak', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByCurrentStreakDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentStreak', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByDailyAyahsRead() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyAyahsRead', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByDailyAyahsReadDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyAyahsRead', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByDailyGoalAyahs() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyGoalAyahs', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByDailyGoalAyahsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyGoalAyahs', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByLastReadAyah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadAyah', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByLastReadAyahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadAyah', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByLastReadDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadDate', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByLastReadDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadDate', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByLastReadSurah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadSurah', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByLastReadSurahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadSurah', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByPagesPerDay() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pagesPerDay', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByPagesPerDayDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pagesPerDay', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByPagesPerPrayer() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pagesPerPrayer', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByPagesPerPrayerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pagesPerPrayer', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByRemainingAyahs() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingAyahs', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByRemainingAyahsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingAyahs', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByRemainingDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingDays', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByRemainingDaysDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingDays', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByTargetCompletionDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCompletionDate', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByTargetCompletionDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCompletionDate', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByTargetCompletions() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCompletions', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByTargetCompletionsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCompletions', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByTotalAyahsRead() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalAyahsRead', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByTotalAyahsReadDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalAyahsRead', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy> sortByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }
}

extension KhitmahSettingsQuerySortThenBy
    on QueryBuilder<KhitmahSettings, KhitmahSettings, QSortThenBy> {
  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByCalculatedDailyAyahs() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calculatedDailyAyahs', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByCalculatedDailyAyahsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calculatedDailyAyahs', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByCompletionProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionProgress', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByCompletionProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionProgress', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByCurrentPagesRead() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentPagesRead', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByCurrentPagesReadDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentPagesRead', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByCurrentStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentStreak', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByCurrentStreakDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentStreak', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByDailyAyahsRead() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyAyahsRead', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByDailyAyahsReadDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyAyahsRead', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByDailyGoalAyahs() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyGoalAyahs', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByDailyGoalAyahsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyGoalAyahs', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByLastReadAyah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadAyah', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByLastReadAyahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadAyah', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByLastReadDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadDate', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByLastReadDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadDate', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByLastReadSurah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadSurah', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByLastReadSurahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadSurah', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByPagesPerDay() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pagesPerDay', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByPagesPerDayDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pagesPerDay', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByPagesPerPrayer() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pagesPerPrayer', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByPagesPerPrayerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pagesPerPrayer', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByRemainingAyahs() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingAyahs', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByRemainingAyahsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingAyahs', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByRemainingDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingDays', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByRemainingDaysDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingDays', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByTargetCompletionDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCompletionDate', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByTargetCompletionDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCompletionDate', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByTargetCompletions() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCompletions', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByTargetCompletionsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCompletions', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByTotalAyahsRead() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalAyahsRead', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByTotalAyahsReadDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalAyahsRead', Sort.desc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy> thenByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }
}

extension KhitmahSettingsQueryWhereDistinct
    on QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct> {
  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByCalculatedDailyAyahs() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'calculatedDailyAyahs');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByCompletionProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'completionProgress');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByCurrentPagesRead() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currentPagesRead');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByCurrentStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currentStreak');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByDailyAyahsRead() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dailyAyahsRead');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByDailyGoalAyahs() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dailyGoalAyahs');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByLastReadAyah() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastReadAyah');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByLastReadDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastReadDate');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByLastReadSurah() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastReadSurah');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByPagesPerDay() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pagesPerDay');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByPagesPerPrayer() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pagesPerPrayer');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByRemainingAyahs() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'remainingAyahs');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByRemainingDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'remainingDays');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByTargetCompletionDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetCompletionDate');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByTargetCompletions() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetCompletions');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByTotalAyahsRead() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalAyahsRead');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct> distinctByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'userId');
    });
  }
}

extension KhitmahSettingsQueryProperty
    on QueryBuilder<KhitmahSettings, KhitmahSettings, QQueryProperty> {
  QueryBuilder<KhitmahSettings, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations>
      calculatedDailyAyahsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'calculatedDailyAyahs');
    });
  }

  QueryBuilder<KhitmahSettings, double, QQueryOperations>
      completionProgressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'completionProgress');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations>
      currentPagesReadProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currentPagesRead');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations> currentStreakProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currentStreak');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations>
      dailyAyahsReadProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dailyAyahsRead');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations>
      dailyGoalAyahsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dailyGoalAyahs');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations> lastReadAyahProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastReadAyah');
    });
  }

  QueryBuilder<KhitmahSettings, DateTime?, QQueryOperations>
      lastReadDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastReadDate');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations> lastReadSurahProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastReadSurah');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations> pagesPerDayProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pagesPerDay');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations>
      pagesPerPrayerProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pagesPerPrayer');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations>
      remainingAyahsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'remainingAyahs');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations> remainingDaysProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'remainingDays');
    });
  }

  QueryBuilder<KhitmahSettings, DateTime?, QQueryOperations>
      targetCompletionDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetCompletionDate');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations>
      targetCompletionsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetCompletions');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations>
      totalAyahsReadProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalAyahsRead');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations> userIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'userId');
    });
  }
}
