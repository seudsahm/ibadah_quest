// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'streak_entity.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetStreakEntityCollection on Isar {
  IsarCollection<StreakEntity> get streakEntitys => this.collection();
}

const StreakEntitySchema = CollectionSchema(
  name: r'StreakEntity',
  id: 815451123336840549,
  properties: {
    r'brokenDate': PropertySchema(
      id: 0,
      name: r'brokenDate',
      type: IsarType.dateTime,
    ),
    r'canRecover': PropertySchema(
      id: 1,
      name: r'canRecover',
      type: IsarType.bool,
    ),
    r'createdAt': PropertySchema(
      id: 2,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'currentStreak': PropertySchema(
      id: 3,
      name: r'currentStreak',
      type: IsarType.long,
    ),
    r'hasRecovered': PropertySchema(
      id: 4,
      name: r'hasRecovered',
      type: IsarType.bool,
    ),
    r'isBroken': PropertySchema(
      id: 5,
      name: r'isBroken',
      type: IsarType.bool,
    ),
    r'lastActivityDate': PropertySchema(
      id: 6,
      name: r'lastActivityDate',
      type: IsarType.dateTime,
    ),
    r'longestStreak': PropertySchema(
      id: 7,
      name: r'longestStreak',
      type: IsarType.long,
    ),
    r'streakStartDate': PropertySchema(
      id: 8,
      name: r'streakStartDate',
      type: IsarType.dateTime,
    ),
    r'tawbaQuestId': PropertySchema(
      id: 9,
      name: r'tawbaQuestId',
      type: IsarType.long,
    ),
    r'type': PropertySchema(
      id: 10,
      name: r'type',
      type: IsarType.byte,
      enumMap: _StreakEntitytypeEnumValueMap,
    ),
    r'updatedAt': PropertySchema(
      id: 11,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'userId': PropertySchema(
      id: 12,
      name: r'userId',
      type: IsarType.long,
    )
  },
  estimateSize: _streakEntityEstimateSize,
  serialize: _streakEntitySerialize,
  deserialize: _streakEntityDeserialize,
  deserializeProp: _streakEntityDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _streakEntityGetId,
  getLinks: _streakEntityGetLinks,
  attach: _streakEntityAttach,
  version: '3.1.0+1',
);

int _streakEntityEstimateSize(
  StreakEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _streakEntitySerialize(
  StreakEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.brokenDate);
  writer.writeBool(offsets[1], object.canRecover);
  writer.writeDateTime(offsets[2], object.createdAt);
  writer.writeLong(offsets[3], object.currentStreak);
  writer.writeBool(offsets[4], object.hasRecovered);
  writer.writeBool(offsets[5], object.isBroken);
  writer.writeDateTime(offsets[6], object.lastActivityDate);
  writer.writeLong(offsets[7], object.longestStreak);
  writer.writeDateTime(offsets[8], object.streakStartDate);
  writer.writeLong(offsets[9], object.tawbaQuestId);
  writer.writeByte(offsets[10], object.type.index);
  writer.writeDateTime(offsets[11], object.updatedAt);
  writer.writeLong(offsets[12], object.userId);
}

StreakEntity _streakEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = StreakEntity();
  object.brokenDate = reader.readDateTimeOrNull(offsets[0]);
  object.canRecover = reader.readBool(offsets[1]);
  object.createdAt = reader.readDateTime(offsets[2]);
  object.currentStreak = reader.readLong(offsets[3]);
  object.hasRecovered = reader.readBool(offsets[4]);
  object.id = id;
  object.isBroken = reader.readBool(offsets[5]);
  object.lastActivityDate = reader.readDateTimeOrNull(offsets[6]);
  object.longestStreak = reader.readLong(offsets[7]);
  object.streakStartDate = reader.readDateTimeOrNull(offsets[8]);
  object.tawbaQuestId = reader.readLongOrNull(offsets[9]);
  object.type =
      _StreakEntitytypeValueEnumMap[reader.readByteOrNull(offsets[10])] ??
          StreakType.quran;
  object.updatedAt = reader.readDateTime(offsets[11]);
  object.userId = reader.readLong(offsets[12]);
  return object;
}

P _streakEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    case 2:
      return (reader.readDateTime(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readBool(offset)) as P;
    case 5:
      return (reader.readBool(offset)) as P;
    case 6:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 7:
      return (reader.readLong(offset)) as P;
    case 8:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 9:
      return (reader.readLongOrNull(offset)) as P;
    case 10:
      return (_StreakEntitytypeValueEnumMap[reader.readByteOrNull(offset)] ??
          StreakType.quran) as P;
    case 11:
      return (reader.readDateTime(offset)) as P;
    case 12:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _StreakEntitytypeEnumValueMap = {
  'quran': 0,
  'quest': 1,
  'adhkar': 2,
  'tasbeeh': 3,
  'prayer': 4,
  'learning': 5,
};
const _StreakEntitytypeValueEnumMap = {
  0: StreakType.quran,
  1: StreakType.quest,
  2: StreakType.adhkar,
  3: StreakType.tasbeeh,
  4: StreakType.prayer,
  5: StreakType.learning,
};

Id _streakEntityGetId(StreakEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _streakEntityGetLinks(StreakEntity object) {
  return [];
}

void _streakEntityAttach(
    IsarCollection<dynamic> col, Id id, StreakEntity object) {
  object.id = id;
}

extension StreakEntityQueryWhereSort
    on QueryBuilder<StreakEntity, StreakEntity, QWhere> {
  QueryBuilder<StreakEntity, StreakEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension StreakEntityQueryWhere
    on QueryBuilder<StreakEntity, StreakEntity, QWhereClause> {
  QueryBuilder<StreakEntity, StreakEntity, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterWhereClause> idBetween(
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

extension StreakEntityQueryFilter
    on QueryBuilder<StreakEntity, StreakEntity, QFilterCondition> {
  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      brokenDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'brokenDate',
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      brokenDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'brokenDate',
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      brokenDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'brokenDate',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      brokenDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'brokenDate',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      brokenDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'brokenDate',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      brokenDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'brokenDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      canRecoverEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'canRecover',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      currentStreakEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'currentStreak',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      hasRecoveredEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'hasRecovered',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition> idBetween(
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      isBrokenEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isBroken',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      lastActivityDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastActivityDate',
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      lastActivityDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastActivityDate',
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      lastActivityDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastActivityDate',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      lastActivityDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastActivityDate',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      lastActivityDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastActivityDate',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      lastActivityDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastActivityDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      longestStreakEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'longestStreak',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      longestStreakGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'longestStreak',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      longestStreakLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'longestStreak',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      longestStreakBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'longestStreak',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      streakStartDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'streakStartDate',
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      streakStartDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'streakStartDate',
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      streakStartDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'streakStartDate',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      streakStartDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'streakStartDate',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      streakStartDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'streakStartDate',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      streakStartDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'streakStartDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      tawbaQuestIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'tawbaQuestId',
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      tawbaQuestIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'tawbaQuestId',
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      tawbaQuestIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tawbaQuestId',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      tawbaQuestIdGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'tawbaQuestId',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      tawbaQuestIdLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'tawbaQuestId',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      tawbaQuestIdBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'tawbaQuestId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition> typeEqualTo(
      StreakType value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'type',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      typeGreaterThan(
    StreakType value, {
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition> typeLessThan(
    StreakType value, {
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition> typeBetween(
    StreakType lower,
    StreakType upper, {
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      updatedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      updatedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
      updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'updatedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition> userIdEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'userId',
        value: value,
      ));
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition>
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

  QueryBuilder<StreakEntity, StreakEntity, QAfterFilterCondition> userIdBetween(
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

extension StreakEntityQueryObject
    on QueryBuilder<StreakEntity, StreakEntity, QFilterCondition> {}

extension StreakEntityQueryLinks
    on QueryBuilder<StreakEntity, StreakEntity, QFilterCondition> {}

extension StreakEntityQuerySortBy
    on QueryBuilder<StreakEntity, StreakEntity, QSortBy> {
  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByBrokenDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'brokenDate', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      sortByBrokenDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'brokenDate', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByCanRecover() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'canRecover', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      sortByCanRecoverDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'canRecover', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByCurrentStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentStreak', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      sortByCurrentStreakDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentStreak', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByHasRecovered() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hasRecovered', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      sortByHasRecoveredDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hasRecovered', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByIsBroken() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isBroken', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByIsBrokenDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isBroken', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      sortByLastActivityDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActivityDate', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      sortByLastActivityDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActivityDate', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByLongestStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longestStreak', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      sortByLongestStreakDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longestStreak', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      sortByStreakStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'streakStartDate', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      sortByStreakStartDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'streakStartDate', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByTawbaQuestId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tawbaQuestId', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      sortByTawbaQuestIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tawbaQuestId', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> sortByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }
}

extension StreakEntityQuerySortThenBy
    on QueryBuilder<StreakEntity, StreakEntity, QSortThenBy> {
  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByBrokenDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'brokenDate', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      thenByBrokenDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'brokenDate', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByCanRecover() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'canRecover', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      thenByCanRecoverDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'canRecover', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByCurrentStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentStreak', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      thenByCurrentStreakDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentStreak', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByHasRecovered() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hasRecovered', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      thenByHasRecoveredDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hasRecovered', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByIsBroken() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isBroken', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByIsBrokenDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isBroken', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      thenByLastActivityDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActivityDate', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      thenByLastActivityDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActivityDate', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByLongestStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longestStreak', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      thenByLongestStreakDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longestStreak', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      thenByStreakStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'streakStartDate', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      thenByStreakStartDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'streakStartDate', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByTawbaQuestId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tawbaQuestId', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy>
      thenByTawbaQuestIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tawbaQuestId', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QAfterSortBy> thenByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }
}

extension StreakEntityQueryWhereDistinct
    on QueryBuilder<StreakEntity, StreakEntity, QDistinct> {
  QueryBuilder<StreakEntity, StreakEntity, QDistinct> distinctByBrokenDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'brokenDate');
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QDistinct> distinctByCanRecover() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'canRecover');
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QDistinct>
      distinctByCurrentStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currentStreak');
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QDistinct> distinctByHasRecovered() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hasRecovered');
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QDistinct> distinctByIsBroken() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isBroken');
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QDistinct>
      distinctByLastActivityDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastActivityDate');
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QDistinct>
      distinctByLongestStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'longestStreak');
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QDistinct>
      distinctByStreakStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'streakStartDate');
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QDistinct> distinctByTawbaQuestId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tawbaQuestId');
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QDistinct> distinctByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'type');
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<StreakEntity, StreakEntity, QDistinct> distinctByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'userId');
    });
  }
}

extension StreakEntityQueryProperty
    on QueryBuilder<StreakEntity, StreakEntity, QQueryProperty> {
  QueryBuilder<StreakEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<StreakEntity, DateTime?, QQueryOperations> brokenDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'brokenDate');
    });
  }

  QueryBuilder<StreakEntity, bool, QQueryOperations> canRecoverProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'canRecover');
    });
  }

  QueryBuilder<StreakEntity, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<StreakEntity, int, QQueryOperations> currentStreakProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currentStreak');
    });
  }

  QueryBuilder<StreakEntity, bool, QQueryOperations> hasRecoveredProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hasRecovered');
    });
  }

  QueryBuilder<StreakEntity, bool, QQueryOperations> isBrokenProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isBroken');
    });
  }

  QueryBuilder<StreakEntity, DateTime?, QQueryOperations>
      lastActivityDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastActivityDate');
    });
  }

  QueryBuilder<StreakEntity, int, QQueryOperations> longestStreakProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'longestStreak');
    });
  }

  QueryBuilder<StreakEntity, DateTime?, QQueryOperations>
      streakStartDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'streakStartDate');
    });
  }

  QueryBuilder<StreakEntity, int?, QQueryOperations> tawbaQuestIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tawbaQuestId');
    });
  }

  QueryBuilder<StreakEntity, StreakType, QQueryOperations> typeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'type');
    });
  }

  QueryBuilder<StreakEntity, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<StreakEntity, int, QQueryOperations> userIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'userId');
    });
  }
}
