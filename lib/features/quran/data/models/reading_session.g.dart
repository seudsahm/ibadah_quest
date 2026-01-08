// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reading_session.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetReadingSessionCollection on Isar {
  IsarCollection<ReadingSession> get readingSessions => this.collection();
}

const ReadingSessionSchema = CollectionSchema(
  name: r'ReadingSession',
  id: -2237521196892654814,
  properties: {
    r'ayahsReadCount': PropertySchema(
      id: 0,
      name: r'ayahsReadCount',
      type: IsarType.long,
    ),
    r'endAyah': PropertySchema(
      id: 1,
      name: r'endAyah',
      type: IsarType.long,
    ),
    r'endSurah': PropertySchema(
      id: 2,
      name: r'endSurah',
      type: IsarType.long,
    ),
    r'endTime': PropertySchema(
      id: 3,
      name: r'endTime',
      type: IsarType.dateTime,
    ),
    r'isCompleted': PropertySchema(
      id: 4,
      name: r'isCompleted',
      type: IsarType.bool,
    ),
    r'startAyah': PropertySchema(
      id: 5,
      name: r'startAyah',
      type: IsarType.long,
    ),
    r'startSurah': PropertySchema(
      id: 6,
      name: r'startSurah',
      type: IsarType.long,
    ),
    r'startTime': PropertySchema(
      id: 7,
      name: r'startTime',
      type: IsarType.dateTime,
    ),
    r'userId': PropertySchema(
      id: 8,
      name: r'userId',
      type: IsarType.long,
    ),
    r'xpEarned': PropertySchema(
      id: 9,
      name: r'xpEarned',
      type: IsarType.long,
    )
  },
  estimateSize: _readingSessionEstimateSize,
  serialize: _readingSessionSerialize,
  deserialize: _readingSessionDeserialize,
  deserializeProp: _readingSessionDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _readingSessionGetId,
  getLinks: _readingSessionGetLinks,
  attach: _readingSessionAttach,
  version: '3.1.0+1',
);

int _readingSessionEstimateSize(
  ReadingSession object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _readingSessionSerialize(
  ReadingSession object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.ayahsReadCount);
  writer.writeLong(offsets[1], object.endAyah);
  writer.writeLong(offsets[2], object.endSurah);
  writer.writeDateTime(offsets[3], object.endTime);
  writer.writeBool(offsets[4], object.isCompleted);
  writer.writeLong(offsets[5], object.startAyah);
  writer.writeLong(offsets[6], object.startSurah);
  writer.writeDateTime(offsets[7], object.startTime);
  writer.writeLong(offsets[8], object.userId);
  writer.writeLong(offsets[9], object.xpEarned);
}

ReadingSession _readingSessionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ReadingSession();
  object.ayahsReadCount = reader.readLong(offsets[0]);
  object.endAyah = reader.readLong(offsets[1]);
  object.endSurah = reader.readLong(offsets[2]);
  object.endTime = reader.readDateTimeOrNull(offsets[3]);
  object.id = id;
  object.isCompleted = reader.readBool(offsets[4]);
  object.startAyah = reader.readLong(offsets[5]);
  object.startSurah = reader.readLong(offsets[6]);
  object.startTime = reader.readDateTime(offsets[7]);
  object.userId = reader.readLong(offsets[8]);
  object.xpEarned = reader.readLong(offsets[9]);
  return object;
}

P _readingSessionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 4:
      return (reader.readBool(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readDateTime(offset)) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    case 9:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _readingSessionGetId(ReadingSession object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _readingSessionGetLinks(ReadingSession object) {
  return [];
}

void _readingSessionAttach(
    IsarCollection<dynamic> col, Id id, ReadingSession object) {
  object.id = id;
}

extension ReadingSessionQueryWhereSort
    on QueryBuilder<ReadingSession, ReadingSession, QWhere> {
  QueryBuilder<ReadingSession, ReadingSession, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ReadingSessionQueryWhere
    on QueryBuilder<ReadingSession, ReadingSession, QWhereClause> {
  QueryBuilder<ReadingSession, ReadingSession, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<ReadingSession, ReadingSession, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterWhereClause> idBetween(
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

extension ReadingSessionQueryFilter
    on QueryBuilder<ReadingSession, ReadingSession, QFilterCondition> {
  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      ayahsReadCountEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ayahsReadCount',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      ayahsReadCountGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ayahsReadCount',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      ayahsReadCountLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ayahsReadCount',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      ayahsReadCountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ayahsReadCount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      endAyahEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endAyah',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      endAyahGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'endAyah',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      endAyahLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'endAyah',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      endAyahBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'endAyah',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      endSurahEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endSurah',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      endSurahGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'endSurah',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      endSurahLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'endSurah',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      endSurahBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'endSurah',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      endTimeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'endTime',
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      endTimeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'endTime',
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      endTimeEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endTime',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      endTimeGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'endTime',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      endTimeLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'endTime',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      endTimeBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'endTime',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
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

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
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

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition> idBetween(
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

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      isCompletedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isCompleted',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      startAyahEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startAyah',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      startAyahGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'startAyah',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      startAyahLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'startAyah',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      startAyahBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'startAyah',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      startSurahEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startSurah',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      startSurahGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'startSurah',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      startSurahLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'startSurah',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      startSurahBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'startSurah',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      startTimeEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startTime',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      startTimeGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'startTime',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      startTimeLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'startTime',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      startTimeBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'startTime',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      userIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'userId',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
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

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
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

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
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

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      xpEarnedEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'xpEarned',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      xpEarnedGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'xpEarned',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      xpEarnedLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'xpEarned',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterFilterCondition>
      xpEarnedBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'xpEarned',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension ReadingSessionQueryObject
    on QueryBuilder<ReadingSession, ReadingSession, QFilterCondition> {}

extension ReadingSessionQueryLinks
    on QueryBuilder<ReadingSession, ReadingSession, QFilterCondition> {}

extension ReadingSessionQuerySortBy
    on QueryBuilder<ReadingSession, ReadingSession, QSortBy> {
  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      sortByAyahsReadCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayahsReadCount', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      sortByAyahsReadCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayahsReadCount', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> sortByEndAyah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endAyah', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      sortByEndAyahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endAyah', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> sortByEndSurah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endSurah', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      sortByEndSurahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endSurah', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> sortByEndTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      sortByEndTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      sortByIsCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCompleted', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      sortByIsCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCompleted', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> sortByStartAyah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startAyah', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      sortByStartAyahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startAyah', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      sortByStartSurah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startSurah', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      sortByStartSurahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startSurah', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> sortByStartTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      sortByStartTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> sortByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      sortByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> sortByXpEarned() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpEarned', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      sortByXpEarnedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpEarned', Sort.desc);
    });
  }
}

extension ReadingSessionQuerySortThenBy
    on QueryBuilder<ReadingSession, ReadingSession, QSortThenBy> {
  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      thenByAyahsReadCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayahsReadCount', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      thenByAyahsReadCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayahsReadCount', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> thenByEndAyah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endAyah', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      thenByEndAyahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endAyah', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> thenByEndSurah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endSurah', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      thenByEndSurahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endSurah', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> thenByEndTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      thenByEndTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      thenByIsCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCompleted', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      thenByIsCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCompleted', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> thenByStartAyah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startAyah', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      thenByStartAyahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startAyah', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      thenByStartSurah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startSurah', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      thenByStartSurahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startSurah', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> thenByStartTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      thenByStartTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> thenByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      thenByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy> thenByXpEarned() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpEarned', Sort.asc);
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QAfterSortBy>
      thenByXpEarnedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpEarned', Sort.desc);
    });
  }
}

extension ReadingSessionQueryWhereDistinct
    on QueryBuilder<ReadingSession, ReadingSession, QDistinct> {
  QueryBuilder<ReadingSession, ReadingSession, QDistinct>
      distinctByAyahsReadCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ayahsReadCount');
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QDistinct> distinctByEndAyah() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'endAyah');
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QDistinct> distinctByEndSurah() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'endSurah');
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QDistinct> distinctByEndTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'endTime');
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QDistinct>
      distinctByIsCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isCompleted');
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QDistinct>
      distinctByStartAyah() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startAyah');
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QDistinct>
      distinctByStartSurah() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startSurah');
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QDistinct>
      distinctByStartTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startTime');
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QDistinct> distinctByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'userId');
    });
  }

  QueryBuilder<ReadingSession, ReadingSession, QDistinct> distinctByXpEarned() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'xpEarned');
    });
  }
}

extension ReadingSessionQueryProperty
    on QueryBuilder<ReadingSession, ReadingSession, QQueryProperty> {
  QueryBuilder<ReadingSession, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ReadingSession, int, QQueryOperations> ayahsReadCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ayahsReadCount');
    });
  }

  QueryBuilder<ReadingSession, int, QQueryOperations> endAyahProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'endAyah');
    });
  }

  QueryBuilder<ReadingSession, int, QQueryOperations> endSurahProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'endSurah');
    });
  }

  QueryBuilder<ReadingSession, DateTime?, QQueryOperations> endTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'endTime');
    });
  }

  QueryBuilder<ReadingSession, bool, QQueryOperations> isCompletedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isCompleted');
    });
  }

  QueryBuilder<ReadingSession, int, QQueryOperations> startAyahProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startAyah');
    });
  }

  QueryBuilder<ReadingSession, int, QQueryOperations> startSurahProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startSurah');
    });
  }

  QueryBuilder<ReadingSession, DateTime, QQueryOperations> startTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startTime');
    });
  }

  QueryBuilder<ReadingSession, int, QQueryOperations> userIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'userId');
    });
  }

  QueryBuilder<ReadingSession, int, QQueryOperations> xpEarnedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'xpEarned');
    });
  }
}
