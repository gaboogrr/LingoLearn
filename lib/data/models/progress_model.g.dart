// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetProgressModelCollection on Isar {
  IsarCollection<ProgressModel> get progressModels => this.collection();
}

const ProgressModelSchema = CollectionSchema(
  name: r'ProgressModel',
  id: 4905906747576427883,
  properties: {
    r'bestScore': PropertySchema(
      id: 0,
      name: r'bestScore',
      type: IsarType.long,
    ),
    r'completionRate': PropertySchema(
      id: 1,
      name: r'completionRate',
      type: IsarType.double,
    ),
    r'gameType': PropertySchema(
      id: 2,
      name: r'gameType',
      type: IsarType.string,
      enumMap: _ProgressModelgameTypeEnumValueMap,
    ),
    r'lastPlayedAt': PropertySchema(
      id: 3,
      name: r'lastPlayedAt',
      type: IsarType.dateTime,
    ),
    r'timesPlayed': PropertySchema(
      id: 4,
      name: r'timesPlayed',
      type: IsarType.long,
    ),
    r'totalCorrectAnswers': PropertySchema(
      id: 5,
      name: r'totalCorrectAnswers',
      type: IsarType.long,
    ),
    r'totalWrongAnswers': PropertySchema(
      id: 6,
      name: r'totalWrongAnswers',
      type: IsarType.long,
    ),
    r'userId': PropertySchema(
      id: 7,
      name: r'userId',
      type: IsarType.long,
    )
  },
  estimateSize: _progressModelEstimateSize,
  serialize: _progressModelSerialize,
  deserialize: _progressModelDeserialize,
  deserializeProp: _progressModelDeserializeProp,
  idName: r'id',
  indexes: {
    r'userId': IndexSchema(
      id: -2005826577402374815,
      name: r'userId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'userId',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _progressModelGetId,
  getLinks: _progressModelGetLinks,
  attach: _progressModelAttach,
  version: '3.1.0+1',
);

int _progressModelEstimateSize(
  ProgressModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.gameType.name.length * 3;
  return bytesCount;
}

void _progressModelSerialize(
  ProgressModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.bestScore);
  writer.writeDouble(offsets[1], object.completionRate);
  writer.writeString(offsets[2], object.gameType.name);
  writer.writeDateTime(offsets[3], object.lastPlayedAt);
  writer.writeLong(offsets[4], object.timesPlayed);
  writer.writeLong(offsets[5], object.totalCorrectAnswers);
  writer.writeLong(offsets[6], object.totalWrongAnswers);
  writer.writeLong(offsets[7], object.userId);
}

ProgressModel _progressModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ProgressModel();
  object.bestScore = reader.readLong(offsets[0]);
  object.completionRate = reader.readDouble(offsets[1]);
  object.gameType =
      _ProgressModelgameTypeValueEnumMap[reader.readStringOrNull(offsets[2])] ??
          GameType.bodyPartsCards;
  object.id = id;
  object.lastPlayedAt = reader.readDateTimeOrNull(offsets[3]);
  object.timesPlayed = reader.readLong(offsets[4]);
  object.totalCorrectAnswers = reader.readLong(offsets[5]);
  object.totalWrongAnswers = reader.readLong(offsets[6]);
  object.userId = reader.readLong(offsets[7]);
  return object;
}

P _progressModelDeserializeProp<P>(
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
      return (_ProgressModelgameTypeValueEnumMap[
              reader.readStringOrNull(offset)] ??
          GameType.bodyPartsCards) as P;
    case 3:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _ProgressModelgameTypeEnumValueMap = {
  r'bodyPartsCards': r'bodyPartsCards',
  r'irregularVerbsMemory': r'irregularVerbsMemory',
  r'wordSearch': r'wordSearch',
};
const _ProgressModelgameTypeValueEnumMap = {
  r'bodyPartsCards': GameType.bodyPartsCards,
  r'irregularVerbsMemory': GameType.irregularVerbsMemory,
  r'wordSearch': GameType.wordSearch,
};

Id _progressModelGetId(ProgressModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _progressModelGetLinks(ProgressModel object) {
  return [];
}

void _progressModelAttach(
    IsarCollection<dynamic> col, Id id, ProgressModel object) {
  object.id = id;
}

extension ProgressModelQueryWhereSort
    on QueryBuilder<ProgressModel, ProgressModel, QWhere> {
  QueryBuilder<ProgressModel, ProgressModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterWhere> anyUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'userId'),
      );
    });
  }
}

extension ProgressModelQueryWhere
    on QueryBuilder<ProgressModel, ProgressModel, QWhereClause> {
  QueryBuilder<ProgressModel, ProgressModel, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<ProgressModel, ProgressModel, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterWhereClause> idBetween(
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

  QueryBuilder<ProgressModel, ProgressModel, QAfterWhereClause> userIdEqualTo(
      int userId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'userId',
        value: [userId],
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterWhereClause>
      userIdNotEqualTo(int userId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'userId',
              lower: [],
              upper: [userId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'userId',
              lower: [userId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'userId',
              lower: [userId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'userId',
              lower: [],
              upper: [userId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterWhereClause>
      userIdGreaterThan(
    int userId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'userId',
        lower: [userId],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterWhereClause> userIdLessThan(
    int userId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'userId',
        lower: [],
        upper: [userId],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterWhereClause> userIdBetween(
    int lowerUserId,
    int upperUserId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'userId',
        lower: [lowerUserId],
        includeLower: includeLower,
        upper: [upperUserId],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension ProgressModelQueryFilter
    on QueryBuilder<ProgressModel, ProgressModel, QFilterCondition> {
  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      bestScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bestScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      bestScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bestScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      bestScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bestScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      bestScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bestScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      completionRateEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'completionRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      completionRateGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'completionRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      completionRateLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'completionRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      completionRateBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'completionRate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      gameTypeEqualTo(
    GameType value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'gameType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      gameTypeGreaterThan(
    GameType value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'gameType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      gameTypeLessThan(
    GameType value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'gameType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      gameTypeBetween(
    GameType lower,
    GameType upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'gameType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      gameTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'gameType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      gameTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'gameType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      gameTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'gameType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      gameTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'gameType',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      gameTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'gameType',
        value: '',
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      gameTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'gameType',
        value: '',
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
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

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition> idBetween(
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

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      lastPlayedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastPlayedAt',
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      lastPlayedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastPlayedAt',
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      lastPlayedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastPlayedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      lastPlayedAtGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastPlayedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      lastPlayedAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastPlayedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      lastPlayedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastPlayedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      timesPlayedEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'timesPlayed',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      timesPlayedGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'timesPlayed',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      timesPlayedLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'timesPlayed',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      timesPlayedBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'timesPlayed',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      totalCorrectAnswersEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalCorrectAnswers',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      totalCorrectAnswersGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalCorrectAnswers',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      totalCorrectAnswersLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalCorrectAnswers',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      totalCorrectAnswersBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalCorrectAnswers',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      totalWrongAnswersEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalWrongAnswers',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      totalWrongAnswersGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalWrongAnswers',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      totalWrongAnswersLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalWrongAnswers',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      totalWrongAnswersBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalWrongAnswers',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
      userIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'userId',
        value: value,
      ));
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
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

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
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

  QueryBuilder<ProgressModel, ProgressModel, QAfterFilterCondition>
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

extension ProgressModelQueryObject
    on QueryBuilder<ProgressModel, ProgressModel, QFilterCondition> {}

extension ProgressModelQueryLinks
    on QueryBuilder<ProgressModel, ProgressModel, QFilterCondition> {}

extension ProgressModelQuerySortBy
    on QueryBuilder<ProgressModel, ProgressModel, QSortBy> {
  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy> sortByBestScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bestScore', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      sortByBestScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bestScore', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      sortByCompletionRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionRate', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      sortByCompletionRateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionRate', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy> sortByGameType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gameType', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      sortByGameTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gameType', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      sortByLastPlayedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastPlayedAt', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      sortByLastPlayedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastPlayedAt', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy> sortByTimesPlayed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timesPlayed', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      sortByTimesPlayedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timesPlayed', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      sortByTotalCorrectAnswers() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalCorrectAnswers', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      sortByTotalCorrectAnswersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalCorrectAnswers', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      sortByTotalWrongAnswers() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalWrongAnswers', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      sortByTotalWrongAnswersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalWrongAnswers', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy> sortByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy> sortByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }
}

extension ProgressModelQuerySortThenBy
    on QueryBuilder<ProgressModel, ProgressModel, QSortThenBy> {
  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy> thenByBestScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bestScore', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      thenByBestScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bestScore', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      thenByCompletionRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionRate', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      thenByCompletionRateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionRate', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy> thenByGameType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gameType', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      thenByGameTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gameType', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      thenByLastPlayedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastPlayedAt', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      thenByLastPlayedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastPlayedAt', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy> thenByTimesPlayed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timesPlayed', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      thenByTimesPlayedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timesPlayed', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      thenByTotalCorrectAnswers() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalCorrectAnswers', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      thenByTotalCorrectAnswersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalCorrectAnswers', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      thenByTotalWrongAnswers() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalWrongAnswers', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy>
      thenByTotalWrongAnswersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalWrongAnswers', Sort.desc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy> thenByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QAfterSortBy> thenByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }
}

extension ProgressModelQueryWhereDistinct
    on QueryBuilder<ProgressModel, ProgressModel, QDistinct> {
  QueryBuilder<ProgressModel, ProgressModel, QDistinct> distinctByBestScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bestScore');
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QDistinct>
      distinctByCompletionRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'completionRate');
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QDistinct> distinctByGameType(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'gameType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QDistinct>
      distinctByLastPlayedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastPlayedAt');
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QDistinct>
      distinctByTimesPlayed() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'timesPlayed');
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QDistinct>
      distinctByTotalCorrectAnswers() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalCorrectAnswers');
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QDistinct>
      distinctByTotalWrongAnswers() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalWrongAnswers');
    });
  }

  QueryBuilder<ProgressModel, ProgressModel, QDistinct> distinctByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'userId');
    });
  }
}

extension ProgressModelQueryProperty
    on QueryBuilder<ProgressModel, ProgressModel, QQueryProperty> {
  QueryBuilder<ProgressModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ProgressModel, int, QQueryOperations> bestScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bestScore');
    });
  }

  QueryBuilder<ProgressModel, double, QQueryOperations>
      completionRateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'completionRate');
    });
  }

  QueryBuilder<ProgressModel, GameType, QQueryOperations> gameTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'gameType');
    });
  }

  QueryBuilder<ProgressModel, DateTime?, QQueryOperations>
      lastPlayedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastPlayedAt');
    });
  }

  QueryBuilder<ProgressModel, int, QQueryOperations> timesPlayedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'timesPlayed');
    });
  }

  QueryBuilder<ProgressModel, int, QQueryOperations>
      totalCorrectAnswersProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalCorrectAnswers');
    });
  }

  QueryBuilder<ProgressModel, int, QQueryOperations>
      totalWrongAnswersProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalWrongAnswers');
    });
  }

  QueryBuilder<ProgressModel, int, QQueryOperations> userIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'userId');
    });
  }
}
