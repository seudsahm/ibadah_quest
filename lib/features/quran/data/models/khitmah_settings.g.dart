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
    r'currentPagesRead': PropertySchema(
      id: 0,
      name: r'currentPagesRead',
      type: IsarType.long,
    ),
    r'startDate': PropertySchema(
      id: 1,
      name: r'startDate',
      type: IsarType.dateTime,
    ),
    r'targetCompletions': PropertySchema(
      id: 2,
      name: r'targetCompletions',
      type: IsarType.long,
    ),
    r'totalPages': PropertySchema(
      id: 3,
      name: r'totalPages',
      type: IsarType.long,
    ),
    r'userId': PropertySchema(
      id: 4,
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
  writer.writeLong(offsets[0], object.currentPagesRead);
  writer.writeDateTime(offsets[1], object.startDate);
  writer.writeLong(offsets[2], object.targetCompletions);
  writer.writeLong(offsets[3], object.totalPages);
  writer.writeLong(offsets[4], object.userId);
}

KhitmahSettings _khitmahSettingsDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = KhitmahSettings();
  object.currentPagesRead = reader.readLong(offsets[0]);
  object.id = id;
  object.startDate = reader.readDateTimeOrNull(offsets[1]);
  object.targetCompletions = reader.readLong(offsets[2]);
  object.userId = reader.readLong(offsets[4]);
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
      return (reader.readDateTimeOrNull(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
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
      startDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'startDate',
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      startDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'startDate',
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      startDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startDate',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      startDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'startDate',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      startDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'startDate',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      startDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'startDate',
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
      totalPagesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalPages',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      totalPagesGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalPages',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      totalPagesLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalPages',
        value: value,
      ));
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterFilterCondition>
      totalPagesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalPages',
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
      sortByStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startDate', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByStartDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startDate', Sort.desc);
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
      sortByTotalPages() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalPages', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      sortByTotalPagesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalPages', Sort.desc);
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
      thenByStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startDate', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByStartDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startDate', Sort.desc);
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
      thenByTotalPages() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalPages', Sort.asc);
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QAfterSortBy>
      thenByTotalPagesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalPages', Sort.desc);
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
      distinctByCurrentPagesRead() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currentPagesRead');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startDate');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByTargetCompletions() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetCompletions');
    });
  }

  QueryBuilder<KhitmahSettings, KhitmahSettings, QDistinct>
      distinctByTotalPages() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalPages');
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
      currentPagesReadProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currentPagesRead');
    });
  }

  QueryBuilder<KhitmahSettings, DateTime?, QQueryOperations>
      startDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startDate');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations>
      targetCompletionsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetCompletions');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations> totalPagesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalPages');
    });
  }

  QueryBuilder<KhitmahSettings, int, QQueryOperations> userIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'userId');
    });
  }
}
