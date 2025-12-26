// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'taraweeh_log_entity.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetTaraweehLogEntityCollection on Isar {
  IsarCollection<TaraweehLogEntity> get taraweehLogEntitys => this.collection();
}

const TaraweehLogEntitySchema = CollectionSchema(
  name: r'TaraweehLogEntity',
  id: 7558092383891214604,
  properties: {
    r'completedWitr': PropertySchema(
      id: 0,
      name: r'completedWitr',
      type: IsarType.bool,
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'date': PropertySchema(
      id: 2,
      name: r'date',
      type: IsarType.dateTime,
    ),
    r'durationMinutes': PropertySchema(
      id: 3,
      name: r'durationMinutes',
      type: IsarType.long,
    ),
    r'notes': PropertySchema(
      id: 4,
      name: r'notes',
      type: IsarType.string,
    ),
    r'prayedAtMosque': PropertySchema(
      id: 5,
      name: r'prayedAtMosque',
      type: IsarType.bool,
    ),
    r'rakaatCompleted': PropertySchema(
      id: 6,
      name: r'rakaatCompleted',
      type: IsarType.long,
    ),
    r'userId': PropertySchema(
      id: 7,
      name: r'userId',
      type: IsarType.long,
    )
  },
  estimateSize: _taraweehLogEntityEstimateSize,
  serialize: _taraweehLogEntitySerialize,
  deserialize: _taraweehLogEntityDeserialize,
  deserializeProp: _taraweehLogEntityDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _taraweehLogEntityGetId,
  getLinks: _taraweehLogEntityGetLinks,
  attach: _taraweehLogEntityAttach,
  version: '3.1.0+1',
);

int _taraweehLogEntityEstimateSize(
  TaraweehLogEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.notes;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _taraweehLogEntitySerialize(
  TaraweehLogEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.completedWitr);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeDateTime(offsets[2], object.date);
  writer.writeLong(offsets[3], object.durationMinutes);
  writer.writeString(offsets[4], object.notes);
  writer.writeBool(offsets[5], object.prayedAtMosque);
  writer.writeLong(offsets[6], object.rakaatCompleted);
  writer.writeLong(offsets[7], object.userId);
}

TaraweehLogEntity _taraweehLogEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = TaraweehLogEntity();
  object.completedWitr = reader.readBool(offsets[0]);
  object.createdAt = reader.readDateTimeOrNull(offsets[1]);
  object.date = reader.readDateTime(offsets[2]);
  object.durationMinutes = reader.readLong(offsets[3]);
  object.id = id;
  object.notes = reader.readStringOrNull(offsets[4]);
  object.prayedAtMosque = reader.readBool(offsets[5]);
  object.rakaatCompleted = reader.readLong(offsets[6]);
  object.userId = reader.readLong(offsets[7]);
  return object;
}

P _taraweehLogEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readBool(offset)) as P;
    case 1:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 2:
      return (reader.readDateTime(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readBool(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _taraweehLogEntityGetId(TaraweehLogEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _taraweehLogEntityGetLinks(
    TaraweehLogEntity object) {
  return [];
}

void _taraweehLogEntityAttach(
    IsarCollection<dynamic> col, Id id, TaraweehLogEntity object) {
  object.id = id;
}

extension TaraweehLogEntityQueryWhereSort
    on QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QWhere> {
  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension TaraweehLogEntityQueryWhere
    on QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QWhereClause> {
  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterWhereClause>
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

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterWhereClause>
      idBetween(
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

extension TaraweehLogEntityQueryFilter
    on QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QFilterCondition> {
  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      completedWitrEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'completedWitr',
        value: value,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      createdAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'createdAt',
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      createdAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'createdAt',
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      createdAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      createdAtGreaterThan(
    DateTime? value, {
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

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      createdAtLessThan(
    DateTime? value, {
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

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      createdAtBetween(
    DateTime? lower,
    DateTime? upper, {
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

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      dateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      dateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      dateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      dateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'date',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      durationMinutesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'durationMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      durationMinutesGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'durationMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      durationMinutesLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'durationMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      durationMinutesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'durationMinutes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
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

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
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

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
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

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      notesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'notes',
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      notesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'notes',
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      notesEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      notesGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      notesLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      notesBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'notes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      notesStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      notesEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      notesContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      notesMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'notes',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      notesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notes',
        value: '',
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      notesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'notes',
        value: '',
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      prayedAtMosqueEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'prayedAtMosque',
        value: value,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      rakaatCompletedEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'rakaatCompleted',
        value: value,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      rakaatCompletedGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'rakaatCompleted',
        value: value,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      rakaatCompletedLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'rakaatCompleted',
        value: value,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      rakaatCompletedBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'rakaatCompleted',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
      userIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'userId',
        value: value,
      ));
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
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

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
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

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterFilterCondition>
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

extension TaraweehLogEntityQueryObject
    on QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QFilterCondition> {}

extension TaraweehLogEntityQueryLinks
    on QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QFilterCondition> {}

extension TaraweehLogEntityQuerySortBy
    on QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QSortBy> {
  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByCompletedWitr() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedWitr', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByCompletedWitrDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedWitr', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByDurationMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationMinutes', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByDurationMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationMinutes', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByPrayedAtMosque() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'prayedAtMosque', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByPrayedAtMosqueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'prayedAtMosque', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByRakaatCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rakaatCompleted', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByRakaatCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rakaatCompleted', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      sortByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }
}

extension TaraweehLogEntityQuerySortThenBy
    on QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QSortThenBy> {
  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByCompletedWitr() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedWitr', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByCompletedWitrDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedWitr', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByDurationMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationMinutes', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByDurationMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationMinutes', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByPrayedAtMosque() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'prayedAtMosque', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByPrayedAtMosqueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'prayedAtMosque', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByRakaatCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rakaatCompleted', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByRakaatCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rakaatCompleted', Sort.desc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QAfterSortBy>
      thenByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }
}

extension TaraweehLogEntityQueryWhereDistinct
    on QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QDistinct> {
  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QDistinct>
      distinctByCompletedWitr() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'completedWitr');
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QDistinct>
      distinctByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'date');
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QDistinct>
      distinctByDurationMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'durationMinutes');
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QDistinct> distinctByNotes(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notes', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QDistinct>
      distinctByPrayedAtMosque() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'prayedAtMosque');
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QDistinct>
      distinctByRakaatCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rakaatCompleted');
    });
  }

  QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QDistinct>
      distinctByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'userId');
    });
  }
}

extension TaraweehLogEntityQueryProperty
    on QueryBuilder<TaraweehLogEntity, TaraweehLogEntity, QQueryProperty> {
  QueryBuilder<TaraweehLogEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<TaraweehLogEntity, bool, QQueryOperations>
      completedWitrProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'completedWitr');
    });
  }

  QueryBuilder<TaraweehLogEntity, DateTime?, QQueryOperations>
      createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<TaraweehLogEntity, DateTime, QQueryOperations> dateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'date');
    });
  }

  QueryBuilder<TaraweehLogEntity, int, QQueryOperations>
      durationMinutesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'durationMinutes');
    });
  }

  QueryBuilder<TaraweehLogEntity, String?, QQueryOperations> notesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notes');
    });
  }

  QueryBuilder<TaraweehLogEntity, bool, QQueryOperations>
      prayedAtMosqueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'prayedAtMosque');
    });
  }

  QueryBuilder<TaraweehLogEntity, int, QQueryOperations>
      rakaatCompletedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rakaatCompleted');
    });
  }

  QueryBuilder<TaraweehLogEntity, int, QQueryOperations> userIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'userId');
    });
  }
}
