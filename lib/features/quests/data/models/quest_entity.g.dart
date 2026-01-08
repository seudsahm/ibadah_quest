// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quest_entity.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetQuestEntityCollection on Isar {
  IsarCollection<QuestEntity> get questEntitys => this.collection();
}

const QuestEntitySchema = CollectionSchema(
  name: r'QuestEntity',
  id: -2666955736824249559,
  properties: {
    r'category': PropertySchema(
      id: 0,
      name: r'category',
      type: IsarType.byte,
      enumMap: _QuestEntitycategoryEnumValueMap,
    ),
    r'coinReward': PropertySchema(
      id: 1,
      name: r'coinReward',
      type: IsarType.long,
    ),
    r'completedAt': PropertySchema(
      id: 2,
      name: r'completedAt',
      type: IsarType.dateTime,
    ),
    r'createdAt': PropertySchema(
      id: 3,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'currentProgress': PropertySchema(
      id: 4,
      name: r'currentProgress',
      type: IsarType.long,
    ),
    r'description': PropertySchema(
      id: 5,
      name: r'description',
      type: IsarType.string,
    ),
    r'endVerse': PropertySchema(
      id: 6,
      name: r'endVerse',
      type: IsarType.long,
    ),
    r'frequency': PropertySchema(
      id: 7,
      name: r'frequency',
      type: IsarType.byte,
      enumMap: _QuestEntityfrequencyEnumValueMap,
    ),
    r'isCompleted': PropertySchema(
      id: 8,
      name: r'isCompleted',
      type: IsarType.bool,
    ),
    r'isOneTime': PropertySchema(
      id: 9,
      name: r'isOneTime',
      type: IsarType.bool,
    ),
    r'minDurationSeconds': PropertySchema(
      id: 10,
      name: r'minDurationSeconds',
      type: IsarType.long,
    ),
    r'seasonId': PropertySchema(
      id: 11,
      name: r'seasonId',
      type: IsarType.string,
    ),
    r'startVerse': PropertySchema(
      id: 12,
      name: r'startVerse',
      type: IsarType.long,
    ),
    r'surahNumber': PropertySchema(
      id: 13,
      name: r'surahNumber',
      type: IsarType.long,
    ),
    r'targetProgress': PropertySchema(
      id: 14,
      name: r'targetProgress',
      type: IsarType.long,
    ),
    r'title': PropertySchema(
      id: 15,
      name: r'title',
      type: IsarType.string,
    ),
    r'topicId': PropertySchema(
      id: 16,
      name: r'topicId',
      type: IsarType.string,
    ),
    r'type': PropertySchema(
      id: 17,
      name: r'type',
      type: IsarType.byte,
      enumMap: _QuestEntitytypeEnumValueMap,
    ),
    r'userId': PropertySchema(
      id: 18,
      name: r'userId',
      type: IsarType.long,
    ),
    r'xpReward': PropertySchema(
      id: 19,
      name: r'xpReward',
      type: IsarType.long,
    )
  },
  estimateSize: _questEntityEstimateSize,
  serialize: _questEntitySerialize,
  deserialize: _questEntityDeserialize,
  deserializeProp: _questEntityDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _questEntityGetId,
  getLinks: _questEntityGetLinks,
  attach: _questEntityAttach,
  version: '3.1.0+1',
);

int _questEntityEstimateSize(
  QuestEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.description;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.seasonId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.title.length * 3;
  {
    final value = object.topicId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _questEntitySerialize(
  QuestEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeByte(offsets[0], object.category.index);
  writer.writeLong(offsets[1], object.coinReward);
  writer.writeDateTime(offsets[2], object.completedAt);
  writer.writeDateTime(offsets[3], object.createdAt);
  writer.writeLong(offsets[4], object.currentProgress);
  writer.writeString(offsets[5], object.description);
  writer.writeLong(offsets[6], object.endVerse);
  writer.writeByte(offsets[7], object.frequency.index);
  writer.writeBool(offsets[8], object.isCompleted);
  writer.writeBool(offsets[9], object.isOneTime);
  writer.writeLong(offsets[10], object.minDurationSeconds);
  writer.writeString(offsets[11], object.seasonId);
  writer.writeLong(offsets[12], object.startVerse);
  writer.writeLong(offsets[13], object.surahNumber);
  writer.writeLong(offsets[14], object.targetProgress);
  writer.writeString(offsets[15], object.title);
  writer.writeString(offsets[16], object.topicId);
  writer.writeByte(offsets[17], object.type.index);
  writer.writeLong(offsets[18], object.userId);
  writer.writeLong(offsets[19], object.xpReward);
}

QuestEntity _questEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = QuestEntity();
  object.category =
      _QuestEntitycategoryValueEnumMap[reader.readByteOrNull(offsets[0])] ??
          QuestCategory.fard;
  object.coinReward = reader.readLong(offsets[1]);
  object.completedAt = reader.readDateTimeOrNull(offsets[2]);
  object.createdAt = reader.readDateTime(offsets[3]);
  object.currentProgress = reader.readLong(offsets[4]);
  object.description = reader.readStringOrNull(offsets[5]);
  object.endVerse = reader.readLongOrNull(offsets[6]);
  object.frequency =
      _QuestEntityfrequencyValueEnumMap[reader.readByteOrNull(offsets[7])] ??
          QuestFrequency.daily;
  object.id = id;
  object.isCompleted = reader.readBool(offsets[8]);
  object.isOneTime = reader.readBool(offsets[9]);
  object.minDurationSeconds = reader.readLongOrNull(offsets[10]);
  object.seasonId = reader.readStringOrNull(offsets[11]);
  object.startVerse = reader.readLongOrNull(offsets[12]);
  object.surahNumber = reader.readLongOrNull(offsets[13]);
  object.targetProgress = reader.readLong(offsets[14]);
  object.title = reader.readString(offsets[15]);
  object.topicId = reader.readStringOrNull(offsets[16]);
  object.type =
      _QuestEntitytypeValueEnumMap[reader.readByteOrNull(offsets[17])] ??
          QuestType.quran;
  object.userId = reader.readLongOrNull(offsets[18]);
  object.xpReward = reader.readLong(offsets[19]);
  return object;
}

P _questEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (_QuestEntitycategoryValueEnumMap[reader.readByteOrNull(offset)] ??
          QuestCategory.fard) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 3:
      return (reader.readDateTime(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (reader.readLongOrNull(offset)) as P;
    case 7:
      return (_QuestEntityfrequencyValueEnumMap[
              reader.readByteOrNull(offset)] ??
          QuestFrequency.daily) as P;
    case 8:
      return (reader.readBool(offset)) as P;
    case 9:
      return (reader.readBool(offset)) as P;
    case 10:
      return (reader.readLongOrNull(offset)) as P;
    case 11:
      return (reader.readStringOrNull(offset)) as P;
    case 12:
      return (reader.readLongOrNull(offset)) as P;
    case 13:
      return (reader.readLongOrNull(offset)) as P;
    case 14:
      return (reader.readLong(offset)) as P;
    case 15:
      return (reader.readString(offset)) as P;
    case 16:
      return (reader.readStringOrNull(offset)) as P;
    case 17:
      return (_QuestEntitytypeValueEnumMap[reader.readByteOrNull(offset)] ??
          QuestType.quran) as P;
    case 18:
      return (reader.readLongOrNull(offset)) as P;
    case 19:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _QuestEntitycategoryEnumValueMap = {
  'fard': 0,
  'sunnah': 1,
  'adhkar': 2,
  'fasting': 3,
  'health': 4,
  'learning': 5,
  'seasonal': 6,
  'general': 7,
};
const _QuestEntitycategoryValueEnumMap = {
  0: QuestCategory.fard,
  1: QuestCategory.sunnah,
  2: QuestCategory.adhkar,
  3: QuestCategory.fasting,
  4: QuestCategory.health,
  5: QuestCategory.learning,
  6: QuestCategory.seasonal,
  7: QuestCategory.general,
};
const _QuestEntityfrequencyEnumValueMap = {
  'daily': 0,
  'weekly': 1,
  'monthly': 2,
  'oneTime': 3,
};
const _QuestEntityfrequencyValueEnumMap = {
  0: QuestFrequency.daily,
  1: QuestFrequency.weekly,
  2: QuestFrequency.monthly,
  3: QuestFrequency.oneTime,
};
const _QuestEntitytypeEnumValueMap = {
  'quran': 0,
  'learning': 1,
  'tasbeeh': 2,
  'prayer': 3,
  'ayahOfDay': 4,
  'hadith': 5,
  'quiz': 6,
  'leaderboard': 7,
  'general': 8,
};
const _QuestEntitytypeValueEnumMap = {
  0: QuestType.quran,
  1: QuestType.learning,
  2: QuestType.tasbeeh,
  3: QuestType.prayer,
  4: QuestType.ayahOfDay,
  5: QuestType.hadith,
  6: QuestType.quiz,
  7: QuestType.leaderboard,
  8: QuestType.general,
};

Id _questEntityGetId(QuestEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _questEntityGetLinks(QuestEntity object) {
  return [];
}

void _questEntityAttach(
    IsarCollection<dynamic> col, Id id, QuestEntity object) {
  object.id = id;
}

extension QuestEntityQueryWhereSort
    on QueryBuilder<QuestEntity, QuestEntity, QWhere> {
  QueryBuilder<QuestEntity, QuestEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension QuestEntityQueryWhere
    on QueryBuilder<QuestEntity, QuestEntity, QWhereClause> {
  QueryBuilder<QuestEntity, QuestEntity, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterWhereClause> idNotEqualTo(
      Id id) {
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

  QueryBuilder<QuestEntity, QuestEntity, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterWhereClause> idBetween(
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

extension QuestEntityQueryFilter
    on QueryBuilder<QuestEntity, QuestEntity, QFilterCondition> {
  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> categoryEqualTo(
      QuestCategory value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'category',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      categoryGreaterThan(
    QuestCategory value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'category',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      categoryLessThan(
    QuestCategory value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'category',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> categoryBetween(
    QuestCategory lower,
    QuestCategory upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'category',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      coinRewardEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'coinReward',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      coinRewardGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'coinReward',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      coinRewardLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'coinReward',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      coinRewardBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'coinReward',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      completedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'completedAt',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      completedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'completedAt',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      completedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'completedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      completedAtGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'completedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      completedAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'completedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      completedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'completedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      currentProgressEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'currentProgress',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      currentProgressGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'currentProgress',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      currentProgressLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'currentProgress',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      currentProgressBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'currentProgress',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      descriptionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'description',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      descriptionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'description',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      descriptionEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      descriptionGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      descriptionLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      descriptionBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'description',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      descriptionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      descriptionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      descriptionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      descriptionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'description',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      descriptionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      descriptionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      endVerseIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'endVerse',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      endVerseIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'endVerse',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> endVerseEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endVerse',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      endVerseGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'endVerse',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      endVerseLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'endVerse',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> endVerseBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'endVerse',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      frequencyEqualTo(QuestFrequency value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'frequency',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      frequencyGreaterThan(
    QuestFrequency value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'frequency',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      frequencyLessThan(
    QuestFrequency value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'frequency',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      frequencyBetween(
    QuestFrequency lower,
    QuestFrequency upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'frequency',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> idBetween(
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

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      isCompletedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isCompleted',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      isOneTimeEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isOneTime',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      minDurationSecondsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'minDurationSeconds',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      minDurationSecondsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'minDurationSeconds',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      minDurationSecondsEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'minDurationSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      minDurationSecondsGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'minDurationSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      minDurationSecondsLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'minDurationSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      minDurationSecondsBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'minDurationSeconds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      seasonIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'seasonId',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      seasonIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'seasonId',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> seasonIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'seasonId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      seasonIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'seasonId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      seasonIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'seasonId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> seasonIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'seasonId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      seasonIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'seasonId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      seasonIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'seasonId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      seasonIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'seasonId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> seasonIdMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'seasonId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      seasonIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'seasonId',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      seasonIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'seasonId',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      startVerseIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'startVerse',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      startVerseIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'startVerse',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      startVerseEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startVerse',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      startVerseGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'startVerse',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      startVerseLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'startVerse',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      startVerseBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'startVerse',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      surahNumberIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'surahNumber',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      surahNumberIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'surahNumber',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      surahNumberEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      surahNumberGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'surahNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      surahNumberLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'surahNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      surahNumberBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'surahNumber',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      targetProgressEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetProgress',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      targetProgressGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'targetProgress',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      targetProgressLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'targetProgress',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      targetProgressBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'targetProgress',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> titleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      titleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> titleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> titleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'title',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> titleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> titleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> titleContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> titleMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'title',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      topicIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'topicId',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      topicIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'topicId',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> topicIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'topicId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      topicIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'topicId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> topicIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'topicId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> topicIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'topicId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      topicIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'topicId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> topicIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'topicId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> topicIdContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'topicId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> topicIdMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'topicId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      topicIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'topicId',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      topicIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'topicId',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> typeEqualTo(
      QuestType value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'type',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> typeGreaterThan(
    QuestType value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'type',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> typeLessThan(
    QuestType value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'type',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> typeBetween(
    QuestType lower,
    QuestType upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'type',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> userIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'userId',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      userIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'userId',
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> userIdEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'userId',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      userIdGreaterThan(
    int? value, {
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

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> userIdLessThan(
    int? value, {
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

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> userIdBetween(
    int? lower,
    int? upper, {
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

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> xpRewardEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'xpReward',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      xpRewardGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'xpReward',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition>
      xpRewardLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'xpReward',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterFilterCondition> xpRewardBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'xpReward',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension QuestEntityQueryObject
    on QueryBuilder<QuestEntity, QuestEntity, QFilterCondition> {}

extension QuestEntityQueryLinks
    on QueryBuilder<QuestEntity, QuestEntity, QFilterCondition> {}

extension QuestEntityQuerySortBy
    on QueryBuilder<QuestEntity, QuestEntity, QSortBy> {
  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByCoinReward() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coinReward', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByCoinRewardDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coinReward', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByCompletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByCurrentProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentProgress', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy>
      sortByCurrentProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentProgress', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByEndVerse() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endVerse', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByEndVerseDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endVerse', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByFrequency() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'frequency', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByFrequencyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'frequency', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByIsCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCompleted', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByIsCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCompleted', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByIsOneTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isOneTime', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByIsOneTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isOneTime', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy>
      sortByMinDurationSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minDurationSeconds', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy>
      sortByMinDurationSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minDurationSeconds', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortBySeasonId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'seasonId', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortBySeasonIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'seasonId', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByStartVerse() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startVerse', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByStartVerseDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startVerse', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortBySurahNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahNumber', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortBySurahNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahNumber', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByTargetProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetProgress', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy>
      sortByTargetProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetProgress', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByTopicId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'topicId', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByTopicIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'topicId', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByXpReward() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpReward', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> sortByXpRewardDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpReward', Sort.desc);
    });
  }
}

extension QuestEntityQuerySortThenBy
    on QueryBuilder<QuestEntity, QuestEntity, QSortThenBy> {
  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByCoinReward() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coinReward', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByCoinRewardDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coinReward', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByCompletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByCurrentProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentProgress', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy>
      thenByCurrentProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentProgress', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByEndVerse() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endVerse', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByEndVerseDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endVerse', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByFrequency() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'frequency', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByFrequencyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'frequency', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByIsCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCompleted', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByIsCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCompleted', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByIsOneTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isOneTime', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByIsOneTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isOneTime', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy>
      thenByMinDurationSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minDurationSeconds', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy>
      thenByMinDurationSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minDurationSeconds', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenBySeasonId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'seasonId', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenBySeasonIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'seasonId', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByStartVerse() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startVerse', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByStartVerseDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startVerse', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenBySurahNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahNumber', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenBySurahNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahNumber', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByTargetProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetProgress', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy>
      thenByTargetProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetProgress', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByTopicId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'topicId', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByTopicIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'topicId', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByXpReward() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpReward', Sort.asc);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QAfterSortBy> thenByXpRewardDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpReward', Sort.desc);
    });
  }
}

extension QuestEntityQueryWhereDistinct
    on QueryBuilder<QuestEntity, QuestEntity, QDistinct> {
  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'category');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByCoinReward() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'coinReward');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'completedAt');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct>
      distinctByCurrentProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currentProgress');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByDescription(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'description', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByEndVerse() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'endVerse');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByFrequency() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'frequency');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByIsCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isCompleted');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByIsOneTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isOneTime');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct>
      distinctByMinDurationSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'minDurationSeconds');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctBySeasonId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'seasonId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByStartVerse() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startVerse');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctBySurahNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'surahNumber');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByTargetProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetProgress');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByTitle(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByTopicId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'topicId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'type');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'userId');
    });
  }

  QueryBuilder<QuestEntity, QuestEntity, QDistinct> distinctByXpReward() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'xpReward');
    });
  }
}

extension QuestEntityQueryProperty
    on QueryBuilder<QuestEntity, QuestEntity, QQueryProperty> {
  QueryBuilder<QuestEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<QuestEntity, QuestCategory, QQueryOperations>
      categoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'category');
    });
  }

  QueryBuilder<QuestEntity, int, QQueryOperations> coinRewardProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'coinReward');
    });
  }

  QueryBuilder<QuestEntity, DateTime?, QQueryOperations> completedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'completedAt');
    });
  }

  QueryBuilder<QuestEntity, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<QuestEntity, int, QQueryOperations> currentProgressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currentProgress');
    });
  }

  QueryBuilder<QuestEntity, String?, QQueryOperations> descriptionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'description');
    });
  }

  QueryBuilder<QuestEntity, int?, QQueryOperations> endVerseProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'endVerse');
    });
  }

  QueryBuilder<QuestEntity, QuestFrequency, QQueryOperations>
      frequencyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'frequency');
    });
  }

  QueryBuilder<QuestEntity, bool, QQueryOperations> isCompletedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isCompleted');
    });
  }

  QueryBuilder<QuestEntity, bool, QQueryOperations> isOneTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isOneTime');
    });
  }

  QueryBuilder<QuestEntity, int?, QQueryOperations>
      minDurationSecondsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'minDurationSeconds');
    });
  }

  QueryBuilder<QuestEntity, String?, QQueryOperations> seasonIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'seasonId');
    });
  }

  QueryBuilder<QuestEntity, int?, QQueryOperations> startVerseProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startVerse');
    });
  }

  QueryBuilder<QuestEntity, int?, QQueryOperations> surahNumberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'surahNumber');
    });
  }

  QueryBuilder<QuestEntity, int, QQueryOperations> targetProgressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetProgress');
    });
  }

  QueryBuilder<QuestEntity, String, QQueryOperations> titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }

  QueryBuilder<QuestEntity, String?, QQueryOperations> topicIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'topicId');
    });
  }

  QueryBuilder<QuestEntity, QuestType, QQueryOperations> typeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'type');
    });
  }

  QueryBuilder<QuestEntity, int?, QQueryOperations> userIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'userId');
    });
  }

  QueryBuilder<QuestEntity, int, QQueryOperations> xpRewardProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'xpReward');
    });
  }
}
