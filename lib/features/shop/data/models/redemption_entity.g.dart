// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'redemption_entity.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetRedemptionEntityCollection on Isar {
  IsarCollection<RedemptionEntity> get redemptionEntitys => this.collection();
}

const RedemptionEntitySchema = CollectionSchema(
  name: r'RedemptionEntity',
  id: -8379342276715465653,
  properties: {
    r'actionDate': PropertySchema(
      id: 0,
      name: r'actionDate',
      type: IsarType.dateTime,
    ),
    r'childId': PropertySchema(
      id: 1,
      name: r'childId',
      type: IsarType.string,
    ),
    r'childName': PropertySchema(
      id: 2,
      name: r'childName',
      type: IsarType.string,
    ),
    r'costSnapshot': PropertySchema(
      id: 3,
      name: r'costSnapshot',
      type: IsarType.long,
    ),
    r'familyId': PropertySchema(
      id: 4,
      name: r'familyId',
      type: IsarType.string,
    ),
    r'requestDate': PropertySchema(
      id: 5,
      name: r'requestDate',
      type: IsarType.dateTime,
    ),
    r'rewardId': PropertySchema(
      id: 6,
      name: r'rewardId',
      type: IsarType.long,
    ),
    r'rewardTitle': PropertySchema(
      id: 7,
      name: r'rewardTitle',
      type: IsarType.string,
    ),
    r'status': PropertySchema(
      id: 8,
      name: r'status',
      type: IsarType.string,
      enumMap: _RedemptionEntitystatusEnumValueMap,
    ),
    r'updatedAt': PropertySchema(
      id: 9,
      name: r'updatedAt',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _redemptionEntityEstimateSize,
  serialize: _redemptionEntitySerialize,
  deserialize: _redemptionEntityDeserialize,
  deserializeProp: _redemptionEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'familyId': IndexSchema(
      id: 928332670682933091,
      name: r'familyId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'familyId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'childId': IndexSchema(
      id: -5533418659857701897,
      name: r'childId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'childId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _redemptionEntityGetId,
  getLinks: _redemptionEntityGetLinks,
  attach: _redemptionEntityAttach,
  version: '3.1.0+1',
);

int _redemptionEntityEstimateSize(
  RedemptionEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.childId.length * 3;
  bytesCount += 3 + object.childName.length * 3;
  bytesCount += 3 + object.familyId.length * 3;
  bytesCount += 3 + object.rewardTitle.length * 3;
  bytesCount += 3 + object.status.name.length * 3;
  return bytesCount;
}

void _redemptionEntitySerialize(
  RedemptionEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.actionDate);
  writer.writeString(offsets[1], object.childId);
  writer.writeString(offsets[2], object.childName);
  writer.writeLong(offsets[3], object.costSnapshot);
  writer.writeString(offsets[4], object.familyId);
  writer.writeDateTime(offsets[5], object.requestDate);
  writer.writeLong(offsets[6], object.rewardId);
  writer.writeString(offsets[7], object.rewardTitle);
  writer.writeString(offsets[8], object.status.name);
  writer.writeDateTime(offsets[9], object.updatedAt);
}

RedemptionEntity _redemptionEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = RedemptionEntity();
  object.actionDate = reader.readDateTimeOrNull(offsets[0]);
  object.childId = reader.readString(offsets[1]);
  object.childName = reader.readString(offsets[2]);
  object.costSnapshot = reader.readLong(offsets[3]);
  object.familyId = reader.readString(offsets[4]);
  object.id = id;
  object.requestDate = reader.readDateTime(offsets[5]);
  object.rewardId = reader.readLong(offsets[6]);
  object.rewardTitle = reader.readString(offsets[7]);
  object.status = _RedemptionEntitystatusValueEnumMap[
          reader.readStringOrNull(offsets[8])] ??
      RedemptionStatus.pending;
  object.updatedAt = reader.readDateTimeOrNull(offsets[9]);
  return object;
}

P _redemptionEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readDateTime(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (_RedemptionEntitystatusValueEnumMap[
              reader.readStringOrNull(offset)] ??
          RedemptionStatus.pending) as P;
    case 9:
      return (reader.readDateTimeOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _RedemptionEntitystatusEnumValueMap = {
  r'pending': r'pending',
  r'approved': r'approved',
  r'rejected': r'rejected',
};
const _RedemptionEntitystatusValueEnumMap = {
  r'pending': RedemptionStatus.pending,
  r'approved': RedemptionStatus.approved,
  r'rejected': RedemptionStatus.rejected,
};

Id _redemptionEntityGetId(RedemptionEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _redemptionEntityGetLinks(RedemptionEntity object) {
  return [];
}

void _redemptionEntityAttach(
    IsarCollection<dynamic> col, Id id, RedemptionEntity object) {
  object.id = id;
}

extension RedemptionEntityQueryWhereSort
    on QueryBuilder<RedemptionEntity, RedemptionEntity, QWhere> {
  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension RedemptionEntityQueryWhere
    on QueryBuilder<RedemptionEntity, RedemptionEntity, QWhereClause> {
  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterWhereClause>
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

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterWhereClause> idBetween(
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

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterWhereClause>
      familyIdEqualTo(String familyId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'familyId',
        value: [familyId],
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterWhereClause>
      familyIdNotEqualTo(String familyId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'familyId',
              lower: [],
              upper: [familyId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'familyId',
              lower: [familyId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'familyId',
              lower: [familyId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'familyId',
              lower: [],
              upper: [familyId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterWhereClause>
      childIdEqualTo(String childId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'childId',
        value: [childId],
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterWhereClause>
      childIdNotEqualTo(String childId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'childId',
              lower: [],
              upper: [childId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'childId',
              lower: [childId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'childId',
              lower: [childId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'childId',
              lower: [],
              upper: [childId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension RedemptionEntityQueryFilter
    on QueryBuilder<RedemptionEntity, RedemptionEntity, QFilterCondition> {
  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      actionDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'actionDate',
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      actionDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'actionDate',
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      actionDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'actionDate',
        value: value,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      actionDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'actionDate',
        value: value,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      actionDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'actionDate',
        value: value,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      actionDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'actionDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'childId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'childId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'childId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'childId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'childId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'childId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'childId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'childId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'childId',
        value: '',
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'childId',
        value: '',
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'childName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'childName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'childName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'childName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'childName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'childName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'childName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'childName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'childName',
        value: '',
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      childNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'childName',
        value: '',
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      costSnapshotEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'costSnapshot',
        value: value,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      costSnapshotGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'costSnapshot',
        value: value,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      costSnapshotLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'costSnapshot',
        value: value,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      costSnapshotBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'costSnapshot',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      familyIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'familyId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      familyIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'familyId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      familyIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'familyId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      familyIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'familyId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      familyIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'familyId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      familyIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'familyId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      familyIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'familyId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      familyIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'familyId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      familyIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'familyId',
        value: '',
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      familyIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'familyId',
        value: '',
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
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

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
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

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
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

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      requestDateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'requestDate',
        value: value,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      requestDateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'requestDate',
        value: value,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      requestDateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'requestDate',
        value: value,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      requestDateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'requestDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      rewardIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'rewardId',
        value: value,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      rewardIdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'rewardId',
        value: value,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      rewardIdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'rewardId',
        value: value,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      rewardIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'rewardId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      rewardTitleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'rewardTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      rewardTitleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'rewardTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      rewardTitleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'rewardTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      rewardTitleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'rewardTitle',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      rewardTitleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'rewardTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      rewardTitleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'rewardTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      rewardTitleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'rewardTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      rewardTitleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'rewardTitle',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      rewardTitleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'rewardTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      rewardTitleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'rewardTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      statusEqualTo(
    RedemptionStatus value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      statusGreaterThan(
    RedemptionStatus value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      statusLessThan(
    RedemptionStatus value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      statusBetween(
    RedemptionStatus lower,
    RedemptionStatus upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'status',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      statusStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      statusEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      statusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      statusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'status',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: '',
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'status',
        value: '',
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      updatedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'updatedAt',
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      updatedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'updatedAt',
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      updatedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      updatedAtGreaterThan(
    DateTime? value, {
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

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      updatedAtLessThan(
    DateTime? value, {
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

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterFilterCondition>
      updatedAtBetween(
    DateTime? lower,
    DateTime? upper, {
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
}

extension RedemptionEntityQueryObject
    on QueryBuilder<RedemptionEntity, RedemptionEntity, QFilterCondition> {}

extension RedemptionEntityQueryLinks
    on QueryBuilder<RedemptionEntity, RedemptionEntity, QFilterCondition> {}

extension RedemptionEntityQuerySortBy
    on QueryBuilder<RedemptionEntity, RedemptionEntity, QSortBy> {
  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByActionDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionDate', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByActionDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionDate', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByChildId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childId', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByChildIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childId', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByChildName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childName', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByChildNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childName', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByCostSnapshot() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'costSnapshot', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByCostSnapshotDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'costSnapshot', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByFamilyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'familyId', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByFamilyIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'familyId', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByRequestDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requestDate', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByRequestDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requestDate', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByRewardId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardId', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByRewardIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardId', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByRewardTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardTitle', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByRewardTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardTitle', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension RedemptionEntityQuerySortThenBy
    on QueryBuilder<RedemptionEntity, RedemptionEntity, QSortThenBy> {
  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByActionDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionDate', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByActionDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionDate', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByChildId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childId', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByChildIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childId', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByChildName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childName', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByChildNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childName', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByCostSnapshot() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'costSnapshot', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByCostSnapshotDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'costSnapshot', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByFamilyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'familyId', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByFamilyIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'familyId', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByRequestDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requestDate', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByRequestDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requestDate', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByRewardId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardId', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByRewardIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardId', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByRewardTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardTitle', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByRewardTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardTitle', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QAfterSortBy>
      thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension RedemptionEntityQueryWhereDistinct
    on QueryBuilder<RedemptionEntity, RedemptionEntity, QDistinct> {
  QueryBuilder<RedemptionEntity, RedemptionEntity, QDistinct>
      distinctByActionDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actionDate');
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QDistinct> distinctByChildId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'childId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QDistinct>
      distinctByChildName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'childName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QDistinct>
      distinctByCostSnapshot() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'costSnapshot');
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QDistinct>
      distinctByFamilyId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'familyId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QDistinct>
      distinctByRequestDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'requestDate');
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QDistinct>
      distinctByRewardId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rewardId');
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QDistinct>
      distinctByRewardTitle({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rewardTitle', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QDistinct> distinctByStatus(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionEntity, QDistinct>
      distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension RedemptionEntityQueryProperty
    on QueryBuilder<RedemptionEntity, RedemptionEntity, QQueryProperty> {
  QueryBuilder<RedemptionEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<RedemptionEntity, DateTime?, QQueryOperations>
      actionDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actionDate');
    });
  }

  QueryBuilder<RedemptionEntity, String, QQueryOperations> childIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'childId');
    });
  }

  QueryBuilder<RedemptionEntity, String, QQueryOperations> childNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'childName');
    });
  }

  QueryBuilder<RedemptionEntity, int, QQueryOperations> costSnapshotProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'costSnapshot');
    });
  }

  QueryBuilder<RedemptionEntity, String, QQueryOperations> familyIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'familyId');
    });
  }

  QueryBuilder<RedemptionEntity, DateTime, QQueryOperations>
      requestDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'requestDate');
    });
  }

  QueryBuilder<RedemptionEntity, int, QQueryOperations> rewardIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rewardId');
    });
  }

  QueryBuilder<RedemptionEntity, String, QQueryOperations>
      rewardTitleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rewardTitle');
    });
  }

  QueryBuilder<RedemptionEntity, RedemptionStatus, QQueryOperations>
      statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<RedemptionEntity, DateTime?, QQueryOperations>
      updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}
