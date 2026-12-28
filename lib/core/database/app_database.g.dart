// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ExchangesTable extends Exchanges
    with TableInfo<$ExchangesTable, Exchange> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExchangesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timezoneMeta = const VerificationMeta(
    'timezone',
  );
  @override
  late final GeneratedColumn<String> timezone = GeneratedColumn<String>(
    'timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Asia/Kolkata'),
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('INR'),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    name,
    timezone,
    currency,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exchanges';
  @override
  VerificationContext validateIntegrity(
    Insertable<Exchange> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('timezone')) {
      context.handle(
        _timezoneMeta,
        timezone.isAcceptableOrUnknown(data['timezone']!, _timezoneMeta),
      );
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Exchange map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Exchange(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      timezone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $ExchangesTable createAlias(String alias) {
    return $ExchangesTable(attachedDatabase, alias);
  }
}

class Exchange extends DataClass implements Insertable<Exchange> {
  final int id;
  final String code;
  final String name;
  final String timezone;
  final String currency;
  final int createdAtUtc;
  const Exchange({
    required this.id,
    required this.code,
    required this.name,
    required this.timezone,
    required this.currency,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    map['timezone'] = Variable<String>(timezone);
    map['currency'] = Variable<String>(currency);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    return map;
  }

  ExchangesCompanion toCompanion(bool nullToAbsent) {
    return ExchangesCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
      timezone: Value(timezone),
      currency: Value(currency),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory Exchange.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Exchange(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      timezone: serializer.fromJson<String>(json['timezone']),
      currency: serializer.fromJson<String>(json['currency']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'timezone': serializer.toJson<String>(timezone),
      'currency': serializer.toJson<String>(currency),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
    };
  }

  Exchange copyWith({
    int? id,
    String? code,
    String? name,
    String? timezone,
    String? currency,
    int? createdAtUtc,
  }) => Exchange(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
    timezone: timezone ?? this.timezone,
    currency: currency ?? this.currency,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  Exchange copyWithCompanion(ExchangesCompanion data) {
    return Exchange(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      timezone: data.timezone.present ? data.timezone.value : this.timezone,
      currency: data.currency.present ? data.currency.value : this.currency,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Exchange(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('timezone: $timezone, ')
          ..write('currency: $currency, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, code, name, timezone, currency, createdAtUtc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Exchange &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.timezone == this.timezone &&
          other.currency == this.currency &&
          other.createdAtUtc == this.createdAtUtc);
}

class ExchangesCompanion extends UpdateCompanion<Exchange> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> name;
  final Value<String> timezone;
  final Value<String> currency;
  final Value<int> createdAtUtc;
  const ExchangesCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.timezone = const Value.absent(),
    this.currency = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
  });
  ExchangesCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String name,
    this.timezone = const Value.absent(),
    this.currency = const Value.absent(),
    required int createdAtUtc,
  }) : code = Value(code),
       name = Value(name),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<Exchange> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? timezone,
    Expression<String>? currency,
    Expression<int>? createdAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (timezone != null) 'timezone': timezone,
      if (currency != null) 'currency': currency,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
    });
  }

  ExchangesCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? name,
    Value<String>? timezone,
    Value<String>? currency,
    Value<int>? createdAtUtc,
  }) {
    return ExchangesCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      timezone: timezone ?? this.timezone,
      currency: currency ?? this.currency,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (timezone.present) {
      map['timezone'] = Variable<String>(timezone.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExchangesCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('timezone: $timezone, ')
          ..write('currency: $currency, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }
}

class $InstrumentsTable extends Instruments
    with TableInfo<$InstrumentsTable, Instrument> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstrumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _symbolMeta = const VerificationMeta('symbol');
  @override
  late final GeneratedColumn<String> symbol = GeneratedColumn<String>(
    'symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exchangeCodeMeta = const VerificationMeta(
    'exchangeCode',
  );
  @override
  late final GeneratedColumn<String> exchangeCode = GeneratedColumn<String>(
    'exchange_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instrumentTypeMeta = const VerificationMeta(
    'instrumentType',
  );
  @override
  late final GeneratedColumn<String> instrumentType = GeneratedColumn<String>(
    'instrument_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _underlyingSymbolMeta = const VerificationMeta(
    'underlyingSymbol',
  );
  @override
  late final GeneratedColumn<String> underlyingSymbol = GeneratedColumn<String>(
    'underlying_symbol',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lotSizeMeta = const VerificationMeta(
    'lotSize',
  );
  @override
  late final GeneratedColumn<int> lotSize = GeneratedColumn<int>(
    'lot_size',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tickSizeMeta = const VerificationMeta(
    'tickSize',
  );
  @override
  late final GeneratedColumn<double> tickSize = GeneratedColumn<double>(
    'tick_size',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _expiryUtcMeta = const VerificationMeta(
    'expiryUtc',
  );
  @override
  late final GeneratedColumn<int> expiryUtc = GeneratedColumn<int>(
    'expiry_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _strikeMeta = const VerificationMeta('strike');
  @override
  late final GeneratedColumn<double> strike = GeneratedColumn<double>(
    'strike',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _optionTypeMeta = const VerificationMeta(
    'optionType',
  );
  @override
  late final GeneratedColumn<String> optionType = GeneratedColumn<String>(
    'option_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isWatchlistedMeta = const VerificationMeta(
    'isWatchlisted',
  );
  @override
  late final GeneratedColumn<bool> isWatchlisted = GeneratedColumn<bool>(
    'is_watchlisted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_watchlisted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _importedAtUtcMeta = const VerificationMeta(
    'importedAtUtc',
  );
  @override
  late final GeneratedColumn<int> importedAtUtc = GeneratedColumn<int>(
    'imported_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    symbol,
    exchangeCode,
    instrumentType,
    underlyingSymbol,
    lotSize,
    tickSize,
    expiryUtc,
    strike,
    optionType,
    isWatchlisted,
    importedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'instruments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Instrument> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('symbol')) {
      context.handle(
        _symbolMeta,
        symbol.isAcceptableOrUnknown(data['symbol']!, _symbolMeta),
      );
    } else if (isInserting) {
      context.missing(_symbolMeta);
    }
    if (data.containsKey('exchange_code')) {
      context.handle(
        _exchangeCodeMeta,
        exchangeCode.isAcceptableOrUnknown(
          data['exchange_code']!,
          _exchangeCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exchangeCodeMeta);
    }
    if (data.containsKey('instrument_type')) {
      context.handle(
        _instrumentTypeMeta,
        instrumentType.isAcceptableOrUnknown(
          data['instrument_type']!,
          _instrumentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentTypeMeta);
    }
    if (data.containsKey('underlying_symbol')) {
      context.handle(
        _underlyingSymbolMeta,
        underlyingSymbol.isAcceptableOrUnknown(
          data['underlying_symbol']!,
          _underlyingSymbolMeta,
        ),
      );
    }
    if (data.containsKey('lot_size')) {
      context.handle(
        _lotSizeMeta,
        lotSize.isAcceptableOrUnknown(data['lot_size']!, _lotSizeMeta),
      );
    }
    if (data.containsKey('tick_size')) {
      context.handle(
        _tickSizeMeta,
        tickSize.isAcceptableOrUnknown(data['tick_size']!, _tickSizeMeta),
      );
    }
    if (data.containsKey('expiry_utc')) {
      context.handle(
        _expiryUtcMeta,
        expiryUtc.isAcceptableOrUnknown(data['expiry_utc']!, _expiryUtcMeta),
      );
    }
    if (data.containsKey('strike')) {
      context.handle(
        _strikeMeta,
        strike.isAcceptableOrUnknown(data['strike']!, _strikeMeta),
      );
    }
    if (data.containsKey('option_type')) {
      context.handle(
        _optionTypeMeta,
        optionType.isAcceptableOrUnknown(data['option_type']!, _optionTypeMeta),
      );
    }
    if (data.containsKey('is_watchlisted')) {
      context.handle(
        _isWatchlistedMeta,
        isWatchlisted.isAcceptableOrUnknown(
          data['is_watchlisted']!,
          _isWatchlistedMeta,
        ),
      );
    }
    if (data.containsKey('imported_at_utc')) {
      context.handle(
        _importedAtUtcMeta,
        importedAtUtc.isAcceptableOrUnknown(
          data['imported_at_utc']!,
          _importedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {symbol, exchangeCode, instrumentType, expiryUtc, strike, optionType},
  ];
  @override
  Instrument map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Instrument(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      symbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symbol'],
      )!,
      exchangeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exchange_code'],
      )!,
      instrumentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_type'],
      )!,
      underlyingSymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}underlying_symbol'],
      ),
      lotSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lot_size'],
      ),
      tickSize: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tick_size'],
      ),
      expiryUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expiry_utc'],
      ),
      strike: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}strike'],
      ),
      optionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}option_type'],
      ),
      isWatchlisted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_watchlisted'],
      )!,
      importedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_at_utc'],
      )!,
    );
  }

  @override
  $InstrumentsTable createAlias(String alias) {
    return $InstrumentsTable(attachedDatabase, alias);
  }
}

class Instrument extends DataClass implements Insertable<Instrument> {
  final int id;
  final String symbol;
  final String exchangeCode;
  final String instrumentType;
  final String? underlyingSymbol;
  final int? lotSize;
  final double? tickSize;
  final int? expiryUtc;
  final double? strike;
  final String? optionType;
  final bool isWatchlisted;
  final int importedAtUtc;
  const Instrument({
    required this.id,
    required this.symbol,
    required this.exchangeCode,
    required this.instrumentType,
    this.underlyingSymbol,
    this.lotSize,
    this.tickSize,
    this.expiryUtc,
    this.strike,
    this.optionType,
    required this.isWatchlisted,
    required this.importedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['symbol'] = Variable<String>(symbol);
    map['exchange_code'] = Variable<String>(exchangeCode);
    map['instrument_type'] = Variable<String>(instrumentType);
    if (!nullToAbsent || underlyingSymbol != null) {
      map['underlying_symbol'] = Variable<String>(underlyingSymbol);
    }
    if (!nullToAbsent || lotSize != null) {
      map['lot_size'] = Variable<int>(lotSize);
    }
    if (!nullToAbsent || tickSize != null) {
      map['tick_size'] = Variable<double>(tickSize);
    }
    if (!nullToAbsent || expiryUtc != null) {
      map['expiry_utc'] = Variable<int>(expiryUtc);
    }
    if (!nullToAbsent || strike != null) {
      map['strike'] = Variable<double>(strike);
    }
    if (!nullToAbsent || optionType != null) {
      map['option_type'] = Variable<String>(optionType);
    }
    map['is_watchlisted'] = Variable<bool>(isWatchlisted);
    map['imported_at_utc'] = Variable<int>(importedAtUtc);
    return map;
  }

  InstrumentsCompanion toCompanion(bool nullToAbsent) {
    return InstrumentsCompanion(
      id: Value(id),
      symbol: Value(symbol),
      exchangeCode: Value(exchangeCode),
      instrumentType: Value(instrumentType),
      underlyingSymbol: underlyingSymbol == null && nullToAbsent
          ? const Value.absent()
          : Value(underlyingSymbol),
      lotSize: lotSize == null && nullToAbsent
          ? const Value.absent()
          : Value(lotSize),
      tickSize: tickSize == null && nullToAbsent
          ? const Value.absent()
          : Value(tickSize),
      expiryUtc: expiryUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(expiryUtc),
      strike: strike == null && nullToAbsent
          ? const Value.absent()
          : Value(strike),
      optionType: optionType == null && nullToAbsent
          ? const Value.absent()
          : Value(optionType),
      isWatchlisted: Value(isWatchlisted),
      importedAtUtc: Value(importedAtUtc),
    );
  }

  factory Instrument.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Instrument(
      id: serializer.fromJson<int>(json['id']),
      symbol: serializer.fromJson<String>(json['symbol']),
      exchangeCode: serializer.fromJson<String>(json['exchangeCode']),
      instrumentType: serializer.fromJson<String>(json['instrumentType']),
      underlyingSymbol: serializer.fromJson<String?>(json['underlyingSymbol']),
      lotSize: serializer.fromJson<int?>(json['lotSize']),
      tickSize: serializer.fromJson<double?>(json['tickSize']),
      expiryUtc: serializer.fromJson<int?>(json['expiryUtc']),
      strike: serializer.fromJson<double?>(json['strike']),
      optionType: serializer.fromJson<String?>(json['optionType']),
      isWatchlisted: serializer.fromJson<bool>(json['isWatchlisted']),
      importedAtUtc: serializer.fromJson<int>(json['importedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'symbol': serializer.toJson<String>(symbol),
      'exchangeCode': serializer.toJson<String>(exchangeCode),
      'instrumentType': serializer.toJson<String>(instrumentType),
      'underlyingSymbol': serializer.toJson<String?>(underlyingSymbol),
      'lotSize': serializer.toJson<int?>(lotSize),
      'tickSize': serializer.toJson<double?>(tickSize),
      'expiryUtc': serializer.toJson<int?>(expiryUtc),
      'strike': serializer.toJson<double?>(strike),
      'optionType': serializer.toJson<String?>(optionType),
      'isWatchlisted': serializer.toJson<bool>(isWatchlisted),
      'importedAtUtc': serializer.toJson<int>(importedAtUtc),
    };
  }

  Instrument copyWith({
    int? id,
    String? symbol,
    String? exchangeCode,
    String? instrumentType,
    Value<String?> underlyingSymbol = const Value.absent(),
    Value<int?> lotSize = const Value.absent(),
    Value<double?> tickSize = const Value.absent(),
    Value<int?> expiryUtc = const Value.absent(),
    Value<double?> strike = const Value.absent(),
    Value<String?> optionType = const Value.absent(),
    bool? isWatchlisted,
    int? importedAtUtc,
  }) => Instrument(
    id: id ?? this.id,
    symbol: symbol ?? this.symbol,
    exchangeCode: exchangeCode ?? this.exchangeCode,
    instrumentType: instrumentType ?? this.instrumentType,
    underlyingSymbol: underlyingSymbol.present
        ? underlyingSymbol.value
        : this.underlyingSymbol,
    lotSize: lotSize.present ? lotSize.value : this.lotSize,
    tickSize: tickSize.present ? tickSize.value : this.tickSize,
    expiryUtc: expiryUtc.present ? expiryUtc.value : this.expiryUtc,
    strike: strike.present ? strike.value : this.strike,
    optionType: optionType.present ? optionType.value : this.optionType,
    isWatchlisted: isWatchlisted ?? this.isWatchlisted,
    importedAtUtc: importedAtUtc ?? this.importedAtUtc,
  );
  Instrument copyWithCompanion(InstrumentsCompanion data) {
    return Instrument(
      id: data.id.present ? data.id.value : this.id,
      symbol: data.symbol.present ? data.symbol.value : this.symbol,
      exchangeCode: data.exchangeCode.present
          ? data.exchangeCode.value
          : this.exchangeCode,
      instrumentType: data.instrumentType.present
          ? data.instrumentType.value
          : this.instrumentType,
      underlyingSymbol: data.underlyingSymbol.present
          ? data.underlyingSymbol.value
          : this.underlyingSymbol,
      lotSize: data.lotSize.present ? data.lotSize.value : this.lotSize,
      tickSize: data.tickSize.present ? data.tickSize.value : this.tickSize,
      expiryUtc: data.expiryUtc.present ? data.expiryUtc.value : this.expiryUtc,
      strike: data.strike.present ? data.strike.value : this.strike,
      optionType: data.optionType.present
          ? data.optionType.value
          : this.optionType,
      isWatchlisted: data.isWatchlisted.present
          ? data.isWatchlisted.value
          : this.isWatchlisted,
      importedAtUtc: data.importedAtUtc.present
          ? data.importedAtUtc.value
          : this.importedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Instrument(')
          ..write('id: $id, ')
          ..write('symbol: $symbol, ')
          ..write('exchangeCode: $exchangeCode, ')
          ..write('instrumentType: $instrumentType, ')
          ..write('underlyingSymbol: $underlyingSymbol, ')
          ..write('lotSize: $lotSize, ')
          ..write('tickSize: $tickSize, ')
          ..write('expiryUtc: $expiryUtc, ')
          ..write('strike: $strike, ')
          ..write('optionType: $optionType, ')
          ..write('isWatchlisted: $isWatchlisted, ')
          ..write('importedAtUtc: $importedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    symbol,
    exchangeCode,
    instrumentType,
    underlyingSymbol,
    lotSize,
    tickSize,
    expiryUtc,
    strike,
    optionType,
    isWatchlisted,
    importedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Instrument &&
          other.id == this.id &&
          other.symbol == this.symbol &&
          other.exchangeCode == this.exchangeCode &&
          other.instrumentType == this.instrumentType &&
          other.underlyingSymbol == this.underlyingSymbol &&
          other.lotSize == this.lotSize &&
          other.tickSize == this.tickSize &&
          other.expiryUtc == this.expiryUtc &&
          other.strike == this.strike &&
          other.optionType == this.optionType &&
          other.isWatchlisted == this.isWatchlisted &&
          other.importedAtUtc == this.importedAtUtc);
}

class InstrumentsCompanion extends UpdateCompanion<Instrument> {
  final Value<int> id;
  final Value<String> symbol;
  final Value<String> exchangeCode;
  final Value<String> instrumentType;
  final Value<String?> underlyingSymbol;
  final Value<int?> lotSize;
  final Value<double?> tickSize;
  final Value<int?> expiryUtc;
  final Value<double?> strike;
  final Value<String?> optionType;
  final Value<bool> isWatchlisted;
  final Value<int> importedAtUtc;
  const InstrumentsCompanion({
    this.id = const Value.absent(),
    this.symbol = const Value.absent(),
    this.exchangeCode = const Value.absent(),
    this.instrumentType = const Value.absent(),
    this.underlyingSymbol = const Value.absent(),
    this.lotSize = const Value.absent(),
    this.tickSize = const Value.absent(),
    this.expiryUtc = const Value.absent(),
    this.strike = const Value.absent(),
    this.optionType = const Value.absent(),
    this.isWatchlisted = const Value.absent(),
    this.importedAtUtc = const Value.absent(),
  });
  InstrumentsCompanion.insert({
    this.id = const Value.absent(),
    required String symbol,
    required String exchangeCode,
    required String instrumentType,
    this.underlyingSymbol = const Value.absent(),
    this.lotSize = const Value.absent(),
    this.tickSize = const Value.absent(),
    this.expiryUtc = const Value.absent(),
    this.strike = const Value.absent(),
    this.optionType = const Value.absent(),
    this.isWatchlisted = const Value.absent(),
    required int importedAtUtc,
  }) : symbol = Value(symbol),
       exchangeCode = Value(exchangeCode),
       instrumentType = Value(instrumentType),
       importedAtUtc = Value(importedAtUtc);
  static Insertable<Instrument> custom({
    Expression<int>? id,
    Expression<String>? symbol,
    Expression<String>? exchangeCode,
    Expression<String>? instrumentType,
    Expression<String>? underlyingSymbol,
    Expression<int>? lotSize,
    Expression<double>? tickSize,
    Expression<int>? expiryUtc,
    Expression<double>? strike,
    Expression<String>? optionType,
    Expression<bool>? isWatchlisted,
    Expression<int>? importedAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (symbol != null) 'symbol': symbol,
      if (exchangeCode != null) 'exchange_code': exchangeCode,
      if (instrumentType != null) 'instrument_type': instrumentType,
      if (underlyingSymbol != null) 'underlying_symbol': underlyingSymbol,
      if (lotSize != null) 'lot_size': lotSize,
      if (tickSize != null) 'tick_size': tickSize,
      if (expiryUtc != null) 'expiry_utc': expiryUtc,
      if (strike != null) 'strike': strike,
      if (optionType != null) 'option_type': optionType,
      if (isWatchlisted != null) 'is_watchlisted': isWatchlisted,
      if (importedAtUtc != null) 'imported_at_utc': importedAtUtc,
    });
  }

  InstrumentsCompanion copyWith({
    Value<int>? id,
    Value<String>? symbol,
    Value<String>? exchangeCode,
    Value<String>? instrumentType,
    Value<String?>? underlyingSymbol,
    Value<int?>? lotSize,
    Value<double?>? tickSize,
    Value<int?>? expiryUtc,
    Value<double?>? strike,
    Value<String?>? optionType,
    Value<bool>? isWatchlisted,
    Value<int>? importedAtUtc,
  }) {
    return InstrumentsCompanion(
      id: id ?? this.id,
      symbol: symbol ?? this.symbol,
      exchangeCode: exchangeCode ?? this.exchangeCode,
      instrumentType: instrumentType ?? this.instrumentType,
      underlyingSymbol: underlyingSymbol ?? this.underlyingSymbol,
      lotSize: lotSize ?? this.lotSize,
      tickSize: tickSize ?? this.tickSize,
      expiryUtc: expiryUtc ?? this.expiryUtc,
      strike: strike ?? this.strike,
      optionType: optionType ?? this.optionType,
      isWatchlisted: isWatchlisted ?? this.isWatchlisted,
      importedAtUtc: importedAtUtc ?? this.importedAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (symbol.present) {
      map['symbol'] = Variable<String>(symbol.value);
    }
    if (exchangeCode.present) {
      map['exchange_code'] = Variable<String>(exchangeCode.value);
    }
    if (instrumentType.present) {
      map['instrument_type'] = Variable<String>(instrumentType.value);
    }
    if (underlyingSymbol.present) {
      map['underlying_symbol'] = Variable<String>(underlyingSymbol.value);
    }
    if (lotSize.present) {
      map['lot_size'] = Variable<int>(lotSize.value);
    }
    if (tickSize.present) {
      map['tick_size'] = Variable<double>(tickSize.value);
    }
    if (expiryUtc.present) {
      map['expiry_utc'] = Variable<int>(expiryUtc.value);
    }
    if (strike.present) {
      map['strike'] = Variable<double>(strike.value);
    }
    if (optionType.present) {
      map['option_type'] = Variable<String>(optionType.value);
    }
    if (isWatchlisted.present) {
      map['is_watchlisted'] = Variable<bool>(isWatchlisted.value);
    }
    if (importedAtUtc.present) {
      map['imported_at_utc'] = Variable<int>(importedAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstrumentsCompanion(')
          ..write('id: $id, ')
          ..write('symbol: $symbol, ')
          ..write('exchangeCode: $exchangeCode, ')
          ..write('instrumentType: $instrumentType, ')
          ..write('underlyingSymbol: $underlyingSymbol, ')
          ..write('lotSize: $lotSize, ')
          ..write('tickSize: $tickSize, ')
          ..write('expiryUtc: $expiryUtc, ')
          ..write('strike: $strike, ')
          ..write('optionType: $optionType, ')
          ..write('isWatchlisted: $isWatchlisted, ')
          ..write('importedAtUtc: $importedAtUtc')
          ..write(')'))
        .toString();
  }
}

class $HistoricalCandlesTable extends HistoricalCandles
    with TableInfo<$HistoricalCandlesTable, HistoricalCandle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HistoricalCandlesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _instrumentIdMeta = const VerificationMeta(
    'instrumentId',
  );
  @override
  late final GeneratedColumn<int> instrumentId = GeneratedColumn<int>(
    'instrument_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES instruments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _timeframeMeta = const VerificationMeta(
    'timeframe',
  );
  @override
  late final GeneratedColumn<String> timeframe = GeneratedColumn<String>(
    'timeframe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTimestampUtcMeta =
      const VerificationMeta('sourceTimestampUtc');
  @override
  late final GeneratedColumn<int> sourceTimestampUtc = GeneratedColumn<int>(
    'source_timestamp_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTimezoneMeta = const VerificationMeta(
    'sourceTimezone',
  );
  @override
  late final GeneratedColumn<String> sourceTimezone = GeneratedColumn<String>(
    'source_timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedAtUtcMeta = const VerificationMeta(
    'importedAtUtc',
  );
  @override
  late final GeneratedColumn<int> importedAtUtc = GeneratedColumn<int>(
    'imported_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importBatchIdMeta = const VerificationMeta(
    'importBatchId',
  );
  @override
  late final GeneratedColumn<int> importBatchId = GeneratedColumn<int>(
    'import_batch_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _providerIdMeta = const VerificationMeta(
    'providerId',
  );
  @override
  late final GeneratedColumn<String> providerId = GeneratedColumn<String>(
    'provider_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openMeta = const VerificationMeta('open');
  @override
  late final GeneratedColumn<double> open = GeneratedColumn<double>(
    'open',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _highMeta = const VerificationMeta('high');
  @override
  late final GeneratedColumn<double> high = GeneratedColumn<double>(
    'high',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lowMeta = const VerificationMeta('low');
  @override
  late final GeneratedColumn<double> low = GeneratedColumn<double>(
    'low',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _closeMeta = const VerificationMeta('close');
  @override
  late final GeneratedColumn<double> close = GeneratedColumn<double>(
    'close',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _volumeMeta = const VerificationMeta('volume');
  @override
  late final GeneratedColumn<double> volume = GeneratedColumn<double>(
    'volume',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _openInterestMeta = const VerificationMeta(
    'openInterest',
  );
  @override
  late final GeneratedColumn<double> openInterest = GeneratedColumn<double>(
    'open_interest',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    instrumentId,
    timeframe,
    sourceTimestampUtc,
    sourceTimezone,
    importedAtUtc,
    importBatchId,
    providerId,
    open,
    high,
    low,
    close,
    volume,
    openInterest,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'historical_candles';
  @override
  VerificationContext validateIntegrity(
    Insertable<HistoricalCandle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('instrument_id')) {
      context.handle(
        _instrumentIdMeta,
        instrumentId.isAcceptableOrUnknown(
          data['instrument_id']!,
          _instrumentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentIdMeta);
    }
    if (data.containsKey('timeframe')) {
      context.handle(
        _timeframeMeta,
        timeframe.isAcceptableOrUnknown(data['timeframe']!, _timeframeMeta),
      );
    } else if (isInserting) {
      context.missing(_timeframeMeta);
    }
    if (data.containsKey('source_timestamp_utc')) {
      context.handle(
        _sourceTimestampUtcMeta,
        sourceTimestampUtc.isAcceptableOrUnknown(
          data['source_timestamp_utc']!,
          _sourceTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceTimestampUtcMeta);
    }
    if (data.containsKey('source_timezone')) {
      context.handle(
        _sourceTimezoneMeta,
        sourceTimezone.isAcceptableOrUnknown(
          data['source_timezone']!,
          _sourceTimezoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceTimezoneMeta);
    }
    if (data.containsKey('imported_at_utc')) {
      context.handle(
        _importedAtUtcMeta,
        importedAtUtc.isAcceptableOrUnknown(
          data['imported_at_utc']!,
          _importedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedAtUtcMeta);
    }
    if (data.containsKey('import_batch_id')) {
      context.handle(
        _importBatchIdMeta,
        importBatchId.isAcceptableOrUnknown(
          data['import_batch_id']!,
          _importBatchIdMeta,
        ),
      );
    }
    if (data.containsKey('provider_id')) {
      context.handle(
        _providerIdMeta,
        providerId.isAcceptableOrUnknown(data['provider_id']!, _providerIdMeta),
      );
    }
    if (data.containsKey('open')) {
      context.handle(
        _openMeta,
        open.isAcceptableOrUnknown(data['open']!, _openMeta),
      );
    } else if (isInserting) {
      context.missing(_openMeta);
    }
    if (data.containsKey('high')) {
      context.handle(
        _highMeta,
        high.isAcceptableOrUnknown(data['high']!, _highMeta),
      );
    } else if (isInserting) {
      context.missing(_highMeta);
    }
    if (data.containsKey('low')) {
      context.handle(
        _lowMeta,
        low.isAcceptableOrUnknown(data['low']!, _lowMeta),
      );
    } else if (isInserting) {
      context.missing(_lowMeta);
    }
    if (data.containsKey('close')) {
      context.handle(
        _closeMeta,
        close.isAcceptableOrUnknown(data['close']!, _closeMeta),
      );
    } else if (isInserting) {
      context.missing(_closeMeta);
    }
    if (data.containsKey('volume')) {
      context.handle(
        _volumeMeta,
        volume.isAcceptableOrUnknown(data['volume']!, _volumeMeta),
      );
    } else if (isInserting) {
      context.missing(_volumeMeta);
    }
    if (data.containsKey('open_interest')) {
      context.handle(
        _openInterestMeta,
        openInterest.isAcceptableOrUnknown(
          data['open_interest']!,
          _openInterestMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {instrumentId, timeframe, sourceTimestampUtc},
  ];
  @override
  HistoricalCandle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HistoricalCandle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      instrumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}instrument_id'],
      )!,
      timeframe: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timeframe'],
      )!,
      sourceTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_timestamp_utc'],
      )!,
      sourceTimezone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_timezone'],
      )!,
      importedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_at_utc'],
      )!,
      importBatchId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}import_batch_id'],
      ),
      providerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider_id'],
      ),
      open: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}open'],
      )!,
      high: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}high'],
      )!,
      low: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}low'],
      )!,
      close: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}close'],
      )!,
      volume: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume'],
      )!,
      openInterest: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}open_interest'],
      ),
    );
  }

  @override
  $HistoricalCandlesTable createAlias(String alias) {
    return $HistoricalCandlesTable(attachedDatabase, alias);
  }
}

class HistoricalCandle extends DataClass
    implements Insertable<HistoricalCandle> {
  final int id;
  final int instrumentId;
  final String timeframe;
  final int sourceTimestampUtc;
  final String sourceTimezone;
  final int importedAtUtc;
  final int? importBatchId;
  final String? providerId;
  final double open;
  final double high;
  final double low;
  final double close;
  final double volume;
  final double? openInterest;
  const HistoricalCandle({
    required this.id,
    required this.instrumentId,
    required this.timeframe,
    required this.sourceTimestampUtc,
    required this.sourceTimezone,
    required this.importedAtUtc,
    this.importBatchId,
    this.providerId,
    required this.open,
    required this.high,
    required this.low,
    required this.close,
    required this.volume,
    this.openInterest,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['instrument_id'] = Variable<int>(instrumentId);
    map['timeframe'] = Variable<String>(timeframe);
    map['source_timestamp_utc'] = Variable<int>(sourceTimestampUtc);
    map['source_timezone'] = Variable<String>(sourceTimezone);
    map['imported_at_utc'] = Variable<int>(importedAtUtc);
    if (!nullToAbsent || importBatchId != null) {
      map['import_batch_id'] = Variable<int>(importBatchId);
    }
    if (!nullToAbsent || providerId != null) {
      map['provider_id'] = Variable<String>(providerId);
    }
    map['open'] = Variable<double>(open);
    map['high'] = Variable<double>(high);
    map['low'] = Variable<double>(low);
    map['close'] = Variable<double>(close);
    map['volume'] = Variable<double>(volume);
    if (!nullToAbsent || openInterest != null) {
      map['open_interest'] = Variable<double>(openInterest);
    }
    return map;
  }

  HistoricalCandlesCompanion toCompanion(bool nullToAbsent) {
    return HistoricalCandlesCompanion(
      id: Value(id),
      instrumentId: Value(instrumentId),
      timeframe: Value(timeframe),
      sourceTimestampUtc: Value(sourceTimestampUtc),
      sourceTimezone: Value(sourceTimezone),
      importedAtUtc: Value(importedAtUtc),
      importBatchId: importBatchId == null && nullToAbsent
          ? const Value.absent()
          : Value(importBatchId),
      providerId: providerId == null && nullToAbsent
          ? const Value.absent()
          : Value(providerId),
      open: Value(open),
      high: Value(high),
      low: Value(low),
      close: Value(close),
      volume: Value(volume),
      openInterest: openInterest == null && nullToAbsent
          ? const Value.absent()
          : Value(openInterest),
    );
  }

  factory HistoricalCandle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HistoricalCandle(
      id: serializer.fromJson<int>(json['id']),
      instrumentId: serializer.fromJson<int>(json['instrumentId']),
      timeframe: serializer.fromJson<String>(json['timeframe']),
      sourceTimestampUtc: serializer.fromJson<int>(json['sourceTimestampUtc']),
      sourceTimezone: serializer.fromJson<String>(json['sourceTimezone']),
      importedAtUtc: serializer.fromJson<int>(json['importedAtUtc']),
      importBatchId: serializer.fromJson<int?>(json['importBatchId']),
      providerId: serializer.fromJson<String?>(json['providerId']),
      open: serializer.fromJson<double>(json['open']),
      high: serializer.fromJson<double>(json['high']),
      low: serializer.fromJson<double>(json['low']),
      close: serializer.fromJson<double>(json['close']),
      volume: serializer.fromJson<double>(json['volume']),
      openInterest: serializer.fromJson<double?>(json['openInterest']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'instrumentId': serializer.toJson<int>(instrumentId),
      'timeframe': serializer.toJson<String>(timeframe),
      'sourceTimestampUtc': serializer.toJson<int>(sourceTimestampUtc),
      'sourceTimezone': serializer.toJson<String>(sourceTimezone),
      'importedAtUtc': serializer.toJson<int>(importedAtUtc),
      'importBatchId': serializer.toJson<int?>(importBatchId),
      'providerId': serializer.toJson<String?>(providerId),
      'open': serializer.toJson<double>(open),
      'high': serializer.toJson<double>(high),
      'low': serializer.toJson<double>(low),
      'close': serializer.toJson<double>(close),
      'volume': serializer.toJson<double>(volume),
      'openInterest': serializer.toJson<double?>(openInterest),
    };
  }

  HistoricalCandle copyWith({
    int? id,
    int? instrumentId,
    String? timeframe,
    int? sourceTimestampUtc,
    String? sourceTimezone,
    int? importedAtUtc,
    Value<int?> importBatchId = const Value.absent(),
    Value<String?> providerId = const Value.absent(),
    double? open,
    double? high,
    double? low,
    double? close,
    double? volume,
    Value<double?> openInterest = const Value.absent(),
  }) => HistoricalCandle(
    id: id ?? this.id,
    instrumentId: instrumentId ?? this.instrumentId,
    timeframe: timeframe ?? this.timeframe,
    sourceTimestampUtc: sourceTimestampUtc ?? this.sourceTimestampUtc,
    sourceTimezone: sourceTimezone ?? this.sourceTimezone,
    importedAtUtc: importedAtUtc ?? this.importedAtUtc,
    importBatchId: importBatchId.present
        ? importBatchId.value
        : this.importBatchId,
    providerId: providerId.present ? providerId.value : this.providerId,
    open: open ?? this.open,
    high: high ?? this.high,
    low: low ?? this.low,
    close: close ?? this.close,
    volume: volume ?? this.volume,
    openInterest: openInterest.present ? openInterest.value : this.openInterest,
  );
  HistoricalCandle copyWithCompanion(HistoricalCandlesCompanion data) {
    return HistoricalCandle(
      id: data.id.present ? data.id.value : this.id,
      instrumentId: data.instrumentId.present
          ? data.instrumentId.value
          : this.instrumentId,
      timeframe: data.timeframe.present ? data.timeframe.value : this.timeframe,
      sourceTimestampUtc: data.sourceTimestampUtc.present
          ? data.sourceTimestampUtc.value
          : this.sourceTimestampUtc,
      sourceTimezone: data.sourceTimezone.present
          ? data.sourceTimezone.value
          : this.sourceTimezone,
      importedAtUtc: data.importedAtUtc.present
          ? data.importedAtUtc.value
          : this.importedAtUtc,
      importBatchId: data.importBatchId.present
          ? data.importBatchId.value
          : this.importBatchId,
      providerId: data.providerId.present
          ? data.providerId.value
          : this.providerId,
      open: data.open.present ? data.open.value : this.open,
      high: data.high.present ? data.high.value : this.high,
      low: data.low.present ? data.low.value : this.low,
      close: data.close.present ? data.close.value : this.close,
      volume: data.volume.present ? data.volume.value : this.volume,
      openInterest: data.openInterest.present
          ? data.openInterest.value
          : this.openInterest,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HistoricalCandle(')
          ..write('id: $id, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('timeframe: $timeframe, ')
          ..write('sourceTimestampUtc: $sourceTimestampUtc, ')
          ..write('sourceTimezone: $sourceTimezone, ')
          ..write('importedAtUtc: $importedAtUtc, ')
          ..write('importBatchId: $importBatchId, ')
          ..write('providerId: $providerId, ')
          ..write('open: $open, ')
          ..write('high: $high, ')
          ..write('low: $low, ')
          ..write('close: $close, ')
          ..write('volume: $volume, ')
          ..write('openInterest: $openInterest')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    instrumentId,
    timeframe,
    sourceTimestampUtc,
    sourceTimezone,
    importedAtUtc,
    importBatchId,
    providerId,
    open,
    high,
    low,
    close,
    volume,
    openInterest,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HistoricalCandle &&
          other.id == this.id &&
          other.instrumentId == this.instrumentId &&
          other.timeframe == this.timeframe &&
          other.sourceTimestampUtc == this.sourceTimestampUtc &&
          other.sourceTimezone == this.sourceTimezone &&
          other.importedAtUtc == this.importedAtUtc &&
          other.importBatchId == this.importBatchId &&
          other.providerId == this.providerId &&
          other.open == this.open &&
          other.high == this.high &&
          other.low == this.low &&
          other.close == this.close &&
          other.volume == this.volume &&
          other.openInterest == this.openInterest);
}

class HistoricalCandlesCompanion extends UpdateCompanion<HistoricalCandle> {
  final Value<int> id;
  final Value<int> instrumentId;
  final Value<String> timeframe;
  final Value<int> sourceTimestampUtc;
  final Value<String> sourceTimezone;
  final Value<int> importedAtUtc;
  final Value<int?> importBatchId;
  final Value<String?> providerId;
  final Value<double> open;
  final Value<double> high;
  final Value<double> low;
  final Value<double> close;
  final Value<double> volume;
  final Value<double?> openInterest;
  const HistoricalCandlesCompanion({
    this.id = const Value.absent(),
    this.instrumentId = const Value.absent(),
    this.timeframe = const Value.absent(),
    this.sourceTimestampUtc = const Value.absent(),
    this.sourceTimezone = const Value.absent(),
    this.importedAtUtc = const Value.absent(),
    this.importBatchId = const Value.absent(),
    this.providerId = const Value.absent(),
    this.open = const Value.absent(),
    this.high = const Value.absent(),
    this.low = const Value.absent(),
    this.close = const Value.absent(),
    this.volume = const Value.absent(),
    this.openInterest = const Value.absent(),
  });
  HistoricalCandlesCompanion.insert({
    this.id = const Value.absent(),
    required int instrumentId,
    required String timeframe,
    required int sourceTimestampUtc,
    required String sourceTimezone,
    required int importedAtUtc,
    this.importBatchId = const Value.absent(),
    this.providerId = const Value.absent(),
    required double open,
    required double high,
    required double low,
    required double close,
    required double volume,
    this.openInterest = const Value.absent(),
  }) : instrumentId = Value(instrumentId),
       timeframe = Value(timeframe),
       sourceTimestampUtc = Value(sourceTimestampUtc),
       sourceTimezone = Value(sourceTimezone),
       importedAtUtc = Value(importedAtUtc),
       open = Value(open),
       high = Value(high),
       low = Value(low),
       close = Value(close),
       volume = Value(volume);
  static Insertable<HistoricalCandle> custom({
    Expression<int>? id,
    Expression<int>? instrumentId,
    Expression<String>? timeframe,
    Expression<int>? sourceTimestampUtc,
    Expression<String>? sourceTimezone,
    Expression<int>? importedAtUtc,
    Expression<int>? importBatchId,
    Expression<String>? providerId,
    Expression<double>? open,
    Expression<double>? high,
    Expression<double>? low,
    Expression<double>? close,
    Expression<double>? volume,
    Expression<double>? openInterest,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (instrumentId != null) 'instrument_id': instrumentId,
      if (timeframe != null) 'timeframe': timeframe,
      if (sourceTimestampUtc != null)
        'source_timestamp_utc': sourceTimestampUtc,
      if (sourceTimezone != null) 'source_timezone': sourceTimezone,
      if (importedAtUtc != null) 'imported_at_utc': importedAtUtc,
      if (importBatchId != null) 'import_batch_id': importBatchId,
      if (providerId != null) 'provider_id': providerId,
      if (open != null) 'open': open,
      if (high != null) 'high': high,
      if (low != null) 'low': low,
      if (close != null) 'close': close,
      if (volume != null) 'volume': volume,
      if (openInterest != null) 'open_interest': openInterest,
    });
  }

  HistoricalCandlesCompanion copyWith({
    Value<int>? id,
    Value<int>? instrumentId,
    Value<String>? timeframe,
    Value<int>? sourceTimestampUtc,
    Value<String>? sourceTimezone,
    Value<int>? importedAtUtc,
    Value<int?>? importBatchId,
    Value<String?>? providerId,
    Value<double>? open,
    Value<double>? high,
    Value<double>? low,
    Value<double>? close,
    Value<double>? volume,
    Value<double?>? openInterest,
  }) {
    return HistoricalCandlesCompanion(
      id: id ?? this.id,
      instrumentId: instrumentId ?? this.instrumentId,
      timeframe: timeframe ?? this.timeframe,
      sourceTimestampUtc: sourceTimestampUtc ?? this.sourceTimestampUtc,
      sourceTimezone: sourceTimezone ?? this.sourceTimezone,
      importedAtUtc: importedAtUtc ?? this.importedAtUtc,
      importBatchId: importBatchId ?? this.importBatchId,
      providerId: providerId ?? this.providerId,
      open: open ?? this.open,
      high: high ?? this.high,
      low: low ?? this.low,
      close: close ?? this.close,
      volume: volume ?? this.volume,
      openInterest: openInterest ?? this.openInterest,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (instrumentId.present) {
      map['instrument_id'] = Variable<int>(instrumentId.value);
    }
    if (timeframe.present) {
      map['timeframe'] = Variable<String>(timeframe.value);
    }
    if (sourceTimestampUtc.present) {
      map['source_timestamp_utc'] = Variable<int>(sourceTimestampUtc.value);
    }
    if (sourceTimezone.present) {
      map['source_timezone'] = Variable<String>(sourceTimezone.value);
    }
    if (importedAtUtc.present) {
      map['imported_at_utc'] = Variable<int>(importedAtUtc.value);
    }
    if (importBatchId.present) {
      map['import_batch_id'] = Variable<int>(importBatchId.value);
    }
    if (providerId.present) {
      map['provider_id'] = Variable<String>(providerId.value);
    }
    if (open.present) {
      map['open'] = Variable<double>(open.value);
    }
    if (high.present) {
      map['high'] = Variable<double>(high.value);
    }
    if (low.present) {
      map['low'] = Variable<double>(low.value);
    }
    if (close.present) {
      map['close'] = Variable<double>(close.value);
    }
    if (volume.present) {
      map['volume'] = Variable<double>(volume.value);
    }
    if (openInterest.present) {
      map['open_interest'] = Variable<double>(openInterest.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HistoricalCandlesCompanion(')
          ..write('id: $id, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('timeframe: $timeframe, ')
          ..write('sourceTimestampUtc: $sourceTimestampUtc, ')
          ..write('sourceTimezone: $sourceTimezone, ')
          ..write('importedAtUtc: $importedAtUtc, ')
          ..write('importBatchId: $importBatchId, ')
          ..write('providerId: $providerId, ')
          ..write('open: $open, ')
          ..write('high: $high, ')
          ..write('low: $low, ')
          ..write('close: $close, ')
          ..write('volume: $volume, ')
          ..write('openInterest: $openInterest')
          ..write(')'))
        .toString();
  }
}

class $ImportedMarketSnapshotsTable extends ImportedMarketSnapshots
    with TableInfo<$ImportedMarketSnapshotsTable, ImportedMarketSnapshot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImportedMarketSnapshotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _instrumentIdMeta = const VerificationMeta(
    'instrumentId',
  );
  @override
  late final GeneratedColumn<int> instrumentId = GeneratedColumn<int>(
    'instrument_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES instruments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sourceTimestampUtcMeta =
      const VerificationMeta('sourceTimestampUtc');
  @override
  late final GeneratedColumn<int> sourceTimestampUtc = GeneratedColumn<int>(
    'source_timestamp_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTimezoneMeta = const VerificationMeta(
    'sourceTimezone',
  );
  @override
  late final GeneratedColumn<String> sourceTimezone = GeneratedColumn<String>(
    'source_timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedAtUtcMeta = const VerificationMeta(
    'importedAtUtc',
  );
  @override
  late final GeneratedColumn<int> importedAtUtc = GeneratedColumn<int>(
    'imported_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importBatchIdMeta = const VerificationMeta(
    'importBatchId',
  );
  @override
  late final GeneratedColumn<int> importBatchId = GeneratedColumn<int>(
    'import_batch_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _providerIdMeta = const VerificationMeta(
    'providerId',
  );
  @override
  late final GeneratedColumn<String> providerId = GeneratedColumn<String>(
    'provider_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastPriceMeta = const VerificationMeta(
    'lastPrice',
  );
  @override
  late final GeneratedColumn<double> lastPrice = GeneratedColumn<double>(
    'last_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _previousCloseMeta = const VerificationMeta(
    'previousClose',
  );
  @override
  late final GeneratedColumn<double> previousClose = GeneratedColumn<double>(
    'previous_close',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dayOpenMeta = const VerificationMeta(
    'dayOpen',
  );
  @override
  late final GeneratedColumn<double> dayOpen = GeneratedColumn<double>(
    'day_open',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dayHighMeta = const VerificationMeta(
    'dayHigh',
  );
  @override
  late final GeneratedColumn<double> dayHigh = GeneratedColumn<double>(
    'day_high',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dayLowMeta = const VerificationMeta('dayLow');
  @override
  late final GeneratedColumn<double> dayLow = GeneratedColumn<double>(
    'day_low',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _volumeMeta = const VerificationMeta('volume');
  @override
  late final GeneratedColumn<double> volume = GeneratedColumn<double>(
    'volume',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _turnoverMeta = const VerificationMeta(
    'turnover',
  );
  @override
  late final GeneratedColumn<double> turnover = GeneratedColumn<double>(
    'turnover',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openInterestMeta = const VerificationMeta(
    'openInterest',
  );
  @override
  late final GeneratedColumn<double> openInterest = GeneratedColumn<double>(
    'open_interest',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bidPriceMeta = const VerificationMeta(
    'bidPrice',
  );
  @override
  late final GeneratedColumn<double> bidPrice = GeneratedColumn<double>(
    'bid_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _askPriceMeta = const VerificationMeta(
    'askPrice',
  );
  @override
  late final GeneratedColumn<double> askPrice = GeneratedColumn<double>(
    'ask_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bidQtyMeta = const VerificationMeta('bidQty');
  @override
  late final GeneratedColumn<double> bidQty = GeneratedColumn<double>(
    'bid_qty',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _askQtyMeta = const VerificationMeta('askQty');
  @override
  late final GeneratedColumn<double> askQty = GeneratedColumn<double>(
    'ask_qty',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bestFiveDepthJsonMeta = const VerificationMeta(
    'bestFiveDepthJson',
  );
  @override
  late final GeneratedColumn<String> bestFiveDepthJson =
      GeneratedColumn<String>(
        'best_five_depth_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    instrumentId,
    sourceTimestampUtc,
    sourceTimezone,
    importedAtUtc,
    importBatchId,
    providerId,
    lastPrice,
    previousClose,
    dayOpen,
    dayHigh,
    dayLow,
    volume,
    turnover,
    openInterest,
    bidPrice,
    askPrice,
    bidQty,
    askQty,
    bestFiveDepthJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'imported_market_snapshots';
  @override
  VerificationContext validateIntegrity(
    Insertable<ImportedMarketSnapshot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('instrument_id')) {
      context.handle(
        _instrumentIdMeta,
        instrumentId.isAcceptableOrUnknown(
          data['instrument_id']!,
          _instrumentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentIdMeta);
    }
    if (data.containsKey('source_timestamp_utc')) {
      context.handle(
        _sourceTimestampUtcMeta,
        sourceTimestampUtc.isAcceptableOrUnknown(
          data['source_timestamp_utc']!,
          _sourceTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceTimestampUtcMeta);
    }
    if (data.containsKey('source_timezone')) {
      context.handle(
        _sourceTimezoneMeta,
        sourceTimezone.isAcceptableOrUnknown(
          data['source_timezone']!,
          _sourceTimezoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceTimezoneMeta);
    }
    if (data.containsKey('imported_at_utc')) {
      context.handle(
        _importedAtUtcMeta,
        importedAtUtc.isAcceptableOrUnknown(
          data['imported_at_utc']!,
          _importedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedAtUtcMeta);
    }
    if (data.containsKey('import_batch_id')) {
      context.handle(
        _importBatchIdMeta,
        importBatchId.isAcceptableOrUnknown(
          data['import_batch_id']!,
          _importBatchIdMeta,
        ),
      );
    }
    if (data.containsKey('provider_id')) {
      context.handle(
        _providerIdMeta,
        providerId.isAcceptableOrUnknown(data['provider_id']!, _providerIdMeta),
      );
    }
    if (data.containsKey('last_price')) {
      context.handle(
        _lastPriceMeta,
        lastPrice.isAcceptableOrUnknown(data['last_price']!, _lastPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_lastPriceMeta);
    }
    if (data.containsKey('previous_close')) {
      context.handle(
        _previousCloseMeta,
        previousClose.isAcceptableOrUnknown(
          data['previous_close']!,
          _previousCloseMeta,
        ),
      );
    }
    if (data.containsKey('day_open')) {
      context.handle(
        _dayOpenMeta,
        dayOpen.isAcceptableOrUnknown(data['day_open']!, _dayOpenMeta),
      );
    }
    if (data.containsKey('day_high')) {
      context.handle(
        _dayHighMeta,
        dayHigh.isAcceptableOrUnknown(data['day_high']!, _dayHighMeta),
      );
    }
    if (data.containsKey('day_low')) {
      context.handle(
        _dayLowMeta,
        dayLow.isAcceptableOrUnknown(data['day_low']!, _dayLowMeta),
      );
    }
    if (data.containsKey('volume')) {
      context.handle(
        _volumeMeta,
        volume.isAcceptableOrUnknown(data['volume']!, _volumeMeta),
      );
    }
    if (data.containsKey('turnover')) {
      context.handle(
        _turnoverMeta,
        turnover.isAcceptableOrUnknown(data['turnover']!, _turnoverMeta),
      );
    }
    if (data.containsKey('open_interest')) {
      context.handle(
        _openInterestMeta,
        openInterest.isAcceptableOrUnknown(
          data['open_interest']!,
          _openInterestMeta,
        ),
      );
    }
    if (data.containsKey('bid_price')) {
      context.handle(
        _bidPriceMeta,
        bidPrice.isAcceptableOrUnknown(data['bid_price']!, _bidPriceMeta),
      );
    }
    if (data.containsKey('ask_price')) {
      context.handle(
        _askPriceMeta,
        askPrice.isAcceptableOrUnknown(data['ask_price']!, _askPriceMeta),
      );
    }
    if (data.containsKey('bid_qty')) {
      context.handle(
        _bidQtyMeta,
        bidQty.isAcceptableOrUnknown(data['bid_qty']!, _bidQtyMeta),
      );
    }
    if (data.containsKey('ask_qty')) {
      context.handle(
        _askQtyMeta,
        askQty.isAcceptableOrUnknown(data['ask_qty']!, _askQtyMeta),
      );
    }
    if (data.containsKey('best_five_depth_json')) {
      context.handle(
        _bestFiveDepthJsonMeta,
        bestFiveDepthJson.isAcceptableOrUnknown(
          data['best_five_depth_json']!,
          _bestFiveDepthJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ImportedMarketSnapshot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ImportedMarketSnapshot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      instrumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}instrument_id'],
      )!,
      sourceTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_timestamp_utc'],
      )!,
      sourceTimezone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_timezone'],
      )!,
      importedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_at_utc'],
      )!,
      importBatchId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}import_batch_id'],
      ),
      providerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider_id'],
      ),
      lastPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}last_price'],
      )!,
      previousClose: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}previous_close'],
      ),
      dayOpen: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}day_open'],
      ),
      dayHigh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}day_high'],
      ),
      dayLow: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}day_low'],
      ),
      volume: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume'],
      ),
      turnover: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}turnover'],
      ),
      openInterest: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}open_interest'],
      ),
      bidPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bid_price'],
      ),
      askPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ask_price'],
      ),
      bidQty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bid_qty'],
      ),
      askQty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ask_qty'],
      ),
      bestFiveDepthJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}best_five_depth_json'],
      ),
    );
  }

  @override
  $ImportedMarketSnapshotsTable createAlias(String alias) {
    return $ImportedMarketSnapshotsTable(attachedDatabase, alias);
  }
}

class ImportedMarketSnapshot extends DataClass
    implements Insertable<ImportedMarketSnapshot> {
  final int id;
  final int instrumentId;
  final int sourceTimestampUtc;
  final String sourceTimezone;
  final int importedAtUtc;
  final int? importBatchId;
  final String? providerId;
  final double lastPrice;
  final double? previousClose;
  final double? dayOpen;
  final double? dayHigh;
  final double? dayLow;
  final double? volume;
  final double? turnover;
  final double? openInterest;
  final double? bidPrice;
  final double? askPrice;
  final double? bidQty;
  final double? askQty;
  final String? bestFiveDepthJson;
  const ImportedMarketSnapshot({
    required this.id,
    required this.instrumentId,
    required this.sourceTimestampUtc,
    required this.sourceTimezone,
    required this.importedAtUtc,
    this.importBatchId,
    this.providerId,
    required this.lastPrice,
    this.previousClose,
    this.dayOpen,
    this.dayHigh,
    this.dayLow,
    this.volume,
    this.turnover,
    this.openInterest,
    this.bidPrice,
    this.askPrice,
    this.bidQty,
    this.askQty,
    this.bestFiveDepthJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['instrument_id'] = Variable<int>(instrumentId);
    map['source_timestamp_utc'] = Variable<int>(sourceTimestampUtc);
    map['source_timezone'] = Variable<String>(sourceTimezone);
    map['imported_at_utc'] = Variable<int>(importedAtUtc);
    if (!nullToAbsent || importBatchId != null) {
      map['import_batch_id'] = Variable<int>(importBatchId);
    }
    if (!nullToAbsent || providerId != null) {
      map['provider_id'] = Variable<String>(providerId);
    }
    map['last_price'] = Variable<double>(lastPrice);
    if (!nullToAbsent || previousClose != null) {
      map['previous_close'] = Variable<double>(previousClose);
    }
    if (!nullToAbsent || dayOpen != null) {
      map['day_open'] = Variable<double>(dayOpen);
    }
    if (!nullToAbsent || dayHigh != null) {
      map['day_high'] = Variable<double>(dayHigh);
    }
    if (!nullToAbsent || dayLow != null) {
      map['day_low'] = Variable<double>(dayLow);
    }
    if (!nullToAbsent || volume != null) {
      map['volume'] = Variable<double>(volume);
    }
    if (!nullToAbsent || turnover != null) {
      map['turnover'] = Variable<double>(turnover);
    }
    if (!nullToAbsent || openInterest != null) {
      map['open_interest'] = Variable<double>(openInterest);
    }
    if (!nullToAbsent || bidPrice != null) {
      map['bid_price'] = Variable<double>(bidPrice);
    }
    if (!nullToAbsent || askPrice != null) {
      map['ask_price'] = Variable<double>(askPrice);
    }
    if (!nullToAbsent || bidQty != null) {
      map['bid_qty'] = Variable<double>(bidQty);
    }
    if (!nullToAbsent || askQty != null) {
      map['ask_qty'] = Variable<double>(askQty);
    }
    if (!nullToAbsent || bestFiveDepthJson != null) {
      map['best_five_depth_json'] = Variable<String>(bestFiveDepthJson);
    }
    return map;
  }

  ImportedMarketSnapshotsCompanion toCompanion(bool nullToAbsent) {
    return ImportedMarketSnapshotsCompanion(
      id: Value(id),
      instrumentId: Value(instrumentId),
      sourceTimestampUtc: Value(sourceTimestampUtc),
      sourceTimezone: Value(sourceTimezone),
      importedAtUtc: Value(importedAtUtc),
      importBatchId: importBatchId == null && nullToAbsent
          ? const Value.absent()
          : Value(importBatchId),
      providerId: providerId == null && nullToAbsent
          ? const Value.absent()
          : Value(providerId),
      lastPrice: Value(lastPrice),
      previousClose: previousClose == null && nullToAbsent
          ? const Value.absent()
          : Value(previousClose),
      dayOpen: dayOpen == null && nullToAbsent
          ? const Value.absent()
          : Value(dayOpen),
      dayHigh: dayHigh == null && nullToAbsent
          ? const Value.absent()
          : Value(dayHigh),
      dayLow: dayLow == null && nullToAbsent
          ? const Value.absent()
          : Value(dayLow),
      volume: volume == null && nullToAbsent
          ? const Value.absent()
          : Value(volume),
      turnover: turnover == null && nullToAbsent
          ? const Value.absent()
          : Value(turnover),
      openInterest: openInterest == null && nullToAbsent
          ? const Value.absent()
          : Value(openInterest),
      bidPrice: bidPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(bidPrice),
      askPrice: askPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(askPrice),
      bidQty: bidQty == null && nullToAbsent
          ? const Value.absent()
          : Value(bidQty),
      askQty: askQty == null && nullToAbsent
          ? const Value.absent()
          : Value(askQty),
      bestFiveDepthJson: bestFiveDepthJson == null && nullToAbsent
          ? const Value.absent()
          : Value(bestFiveDepthJson),
    );
  }

  factory ImportedMarketSnapshot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ImportedMarketSnapshot(
      id: serializer.fromJson<int>(json['id']),
      instrumentId: serializer.fromJson<int>(json['instrumentId']),
      sourceTimestampUtc: serializer.fromJson<int>(json['sourceTimestampUtc']),
      sourceTimezone: serializer.fromJson<String>(json['sourceTimezone']),
      importedAtUtc: serializer.fromJson<int>(json['importedAtUtc']),
      importBatchId: serializer.fromJson<int?>(json['importBatchId']),
      providerId: serializer.fromJson<String?>(json['providerId']),
      lastPrice: serializer.fromJson<double>(json['lastPrice']),
      previousClose: serializer.fromJson<double?>(json['previousClose']),
      dayOpen: serializer.fromJson<double?>(json['dayOpen']),
      dayHigh: serializer.fromJson<double?>(json['dayHigh']),
      dayLow: serializer.fromJson<double?>(json['dayLow']),
      volume: serializer.fromJson<double?>(json['volume']),
      turnover: serializer.fromJson<double?>(json['turnover']),
      openInterest: serializer.fromJson<double?>(json['openInterest']),
      bidPrice: serializer.fromJson<double?>(json['bidPrice']),
      askPrice: serializer.fromJson<double?>(json['askPrice']),
      bidQty: serializer.fromJson<double?>(json['bidQty']),
      askQty: serializer.fromJson<double?>(json['askQty']),
      bestFiveDepthJson: serializer.fromJson<String?>(
        json['bestFiveDepthJson'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'instrumentId': serializer.toJson<int>(instrumentId),
      'sourceTimestampUtc': serializer.toJson<int>(sourceTimestampUtc),
      'sourceTimezone': serializer.toJson<String>(sourceTimezone),
      'importedAtUtc': serializer.toJson<int>(importedAtUtc),
      'importBatchId': serializer.toJson<int?>(importBatchId),
      'providerId': serializer.toJson<String?>(providerId),
      'lastPrice': serializer.toJson<double>(lastPrice),
      'previousClose': serializer.toJson<double?>(previousClose),
      'dayOpen': serializer.toJson<double?>(dayOpen),
      'dayHigh': serializer.toJson<double?>(dayHigh),
      'dayLow': serializer.toJson<double?>(dayLow),
      'volume': serializer.toJson<double?>(volume),
      'turnover': serializer.toJson<double?>(turnover),
      'openInterest': serializer.toJson<double?>(openInterest),
      'bidPrice': serializer.toJson<double?>(bidPrice),
      'askPrice': serializer.toJson<double?>(askPrice),
      'bidQty': serializer.toJson<double?>(bidQty),
      'askQty': serializer.toJson<double?>(askQty),
      'bestFiveDepthJson': serializer.toJson<String?>(bestFiveDepthJson),
    };
  }

  ImportedMarketSnapshot copyWith({
    int? id,
    int? instrumentId,
    int? sourceTimestampUtc,
    String? sourceTimezone,
    int? importedAtUtc,
    Value<int?> importBatchId = const Value.absent(),
    Value<String?> providerId = const Value.absent(),
    double? lastPrice,
    Value<double?> previousClose = const Value.absent(),
    Value<double?> dayOpen = const Value.absent(),
    Value<double?> dayHigh = const Value.absent(),
    Value<double?> dayLow = const Value.absent(),
    Value<double?> volume = const Value.absent(),
    Value<double?> turnover = const Value.absent(),
    Value<double?> openInterest = const Value.absent(),
    Value<double?> bidPrice = const Value.absent(),
    Value<double?> askPrice = const Value.absent(),
    Value<double?> bidQty = const Value.absent(),
    Value<double?> askQty = const Value.absent(),
    Value<String?> bestFiveDepthJson = const Value.absent(),
  }) => ImportedMarketSnapshot(
    id: id ?? this.id,
    instrumentId: instrumentId ?? this.instrumentId,
    sourceTimestampUtc: sourceTimestampUtc ?? this.sourceTimestampUtc,
    sourceTimezone: sourceTimezone ?? this.sourceTimezone,
    importedAtUtc: importedAtUtc ?? this.importedAtUtc,
    importBatchId: importBatchId.present
        ? importBatchId.value
        : this.importBatchId,
    providerId: providerId.present ? providerId.value : this.providerId,
    lastPrice: lastPrice ?? this.lastPrice,
    previousClose: previousClose.present
        ? previousClose.value
        : this.previousClose,
    dayOpen: dayOpen.present ? dayOpen.value : this.dayOpen,
    dayHigh: dayHigh.present ? dayHigh.value : this.dayHigh,
    dayLow: dayLow.present ? dayLow.value : this.dayLow,
    volume: volume.present ? volume.value : this.volume,
    turnover: turnover.present ? turnover.value : this.turnover,
    openInterest: openInterest.present ? openInterest.value : this.openInterest,
    bidPrice: bidPrice.present ? bidPrice.value : this.bidPrice,
    askPrice: askPrice.present ? askPrice.value : this.askPrice,
    bidQty: bidQty.present ? bidQty.value : this.bidQty,
    askQty: askQty.present ? askQty.value : this.askQty,
    bestFiveDepthJson: bestFiveDepthJson.present
        ? bestFiveDepthJson.value
        : this.bestFiveDepthJson,
  );
  ImportedMarketSnapshot copyWithCompanion(
    ImportedMarketSnapshotsCompanion data,
  ) {
    return ImportedMarketSnapshot(
      id: data.id.present ? data.id.value : this.id,
      instrumentId: data.instrumentId.present
          ? data.instrumentId.value
          : this.instrumentId,
      sourceTimestampUtc: data.sourceTimestampUtc.present
          ? data.sourceTimestampUtc.value
          : this.sourceTimestampUtc,
      sourceTimezone: data.sourceTimezone.present
          ? data.sourceTimezone.value
          : this.sourceTimezone,
      importedAtUtc: data.importedAtUtc.present
          ? data.importedAtUtc.value
          : this.importedAtUtc,
      importBatchId: data.importBatchId.present
          ? data.importBatchId.value
          : this.importBatchId,
      providerId: data.providerId.present
          ? data.providerId.value
          : this.providerId,
      lastPrice: data.lastPrice.present ? data.lastPrice.value : this.lastPrice,
      previousClose: data.previousClose.present
          ? data.previousClose.value
          : this.previousClose,
      dayOpen: data.dayOpen.present ? data.dayOpen.value : this.dayOpen,
      dayHigh: data.dayHigh.present ? data.dayHigh.value : this.dayHigh,
      dayLow: data.dayLow.present ? data.dayLow.value : this.dayLow,
      volume: data.volume.present ? data.volume.value : this.volume,
      turnover: data.turnover.present ? data.turnover.value : this.turnover,
      openInterest: data.openInterest.present
          ? data.openInterest.value
          : this.openInterest,
      bidPrice: data.bidPrice.present ? data.bidPrice.value : this.bidPrice,
      askPrice: data.askPrice.present ? data.askPrice.value : this.askPrice,
      bidQty: data.bidQty.present ? data.bidQty.value : this.bidQty,
      askQty: data.askQty.present ? data.askQty.value : this.askQty,
      bestFiveDepthJson: data.bestFiveDepthJson.present
          ? data.bestFiveDepthJson.value
          : this.bestFiveDepthJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ImportedMarketSnapshot(')
          ..write('id: $id, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('sourceTimestampUtc: $sourceTimestampUtc, ')
          ..write('sourceTimezone: $sourceTimezone, ')
          ..write('importedAtUtc: $importedAtUtc, ')
          ..write('importBatchId: $importBatchId, ')
          ..write('providerId: $providerId, ')
          ..write('lastPrice: $lastPrice, ')
          ..write('previousClose: $previousClose, ')
          ..write('dayOpen: $dayOpen, ')
          ..write('dayHigh: $dayHigh, ')
          ..write('dayLow: $dayLow, ')
          ..write('volume: $volume, ')
          ..write('turnover: $turnover, ')
          ..write('openInterest: $openInterest, ')
          ..write('bidPrice: $bidPrice, ')
          ..write('askPrice: $askPrice, ')
          ..write('bidQty: $bidQty, ')
          ..write('askQty: $askQty, ')
          ..write('bestFiveDepthJson: $bestFiveDepthJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    instrumentId,
    sourceTimestampUtc,
    sourceTimezone,
    importedAtUtc,
    importBatchId,
    providerId,
    lastPrice,
    previousClose,
    dayOpen,
    dayHigh,
    dayLow,
    volume,
    turnover,
    openInterest,
    bidPrice,
    askPrice,
    bidQty,
    askQty,
    bestFiveDepthJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImportedMarketSnapshot &&
          other.id == this.id &&
          other.instrumentId == this.instrumentId &&
          other.sourceTimestampUtc == this.sourceTimestampUtc &&
          other.sourceTimezone == this.sourceTimezone &&
          other.importedAtUtc == this.importedAtUtc &&
          other.importBatchId == this.importBatchId &&
          other.providerId == this.providerId &&
          other.lastPrice == this.lastPrice &&
          other.previousClose == this.previousClose &&
          other.dayOpen == this.dayOpen &&
          other.dayHigh == this.dayHigh &&
          other.dayLow == this.dayLow &&
          other.volume == this.volume &&
          other.turnover == this.turnover &&
          other.openInterest == this.openInterest &&
          other.bidPrice == this.bidPrice &&
          other.askPrice == this.askPrice &&
          other.bidQty == this.bidQty &&
          other.askQty == this.askQty &&
          other.bestFiveDepthJson == this.bestFiveDepthJson);
}

class ImportedMarketSnapshotsCompanion
    extends UpdateCompanion<ImportedMarketSnapshot> {
  final Value<int> id;
  final Value<int> instrumentId;
  final Value<int> sourceTimestampUtc;
  final Value<String> sourceTimezone;
  final Value<int> importedAtUtc;
  final Value<int?> importBatchId;
  final Value<String?> providerId;
  final Value<double> lastPrice;
  final Value<double?> previousClose;
  final Value<double?> dayOpen;
  final Value<double?> dayHigh;
  final Value<double?> dayLow;
  final Value<double?> volume;
  final Value<double?> turnover;
  final Value<double?> openInterest;
  final Value<double?> bidPrice;
  final Value<double?> askPrice;
  final Value<double?> bidQty;
  final Value<double?> askQty;
  final Value<String?> bestFiveDepthJson;
  const ImportedMarketSnapshotsCompanion({
    this.id = const Value.absent(),
    this.instrumentId = const Value.absent(),
    this.sourceTimestampUtc = const Value.absent(),
    this.sourceTimezone = const Value.absent(),
    this.importedAtUtc = const Value.absent(),
    this.importBatchId = const Value.absent(),
    this.providerId = const Value.absent(),
    this.lastPrice = const Value.absent(),
    this.previousClose = const Value.absent(),
    this.dayOpen = const Value.absent(),
    this.dayHigh = const Value.absent(),
    this.dayLow = const Value.absent(),
    this.volume = const Value.absent(),
    this.turnover = const Value.absent(),
    this.openInterest = const Value.absent(),
    this.bidPrice = const Value.absent(),
    this.askPrice = const Value.absent(),
    this.bidQty = const Value.absent(),
    this.askQty = const Value.absent(),
    this.bestFiveDepthJson = const Value.absent(),
  });
  ImportedMarketSnapshotsCompanion.insert({
    this.id = const Value.absent(),
    required int instrumentId,
    required int sourceTimestampUtc,
    required String sourceTimezone,
    required int importedAtUtc,
    this.importBatchId = const Value.absent(),
    this.providerId = const Value.absent(),
    required double lastPrice,
    this.previousClose = const Value.absent(),
    this.dayOpen = const Value.absent(),
    this.dayHigh = const Value.absent(),
    this.dayLow = const Value.absent(),
    this.volume = const Value.absent(),
    this.turnover = const Value.absent(),
    this.openInterest = const Value.absent(),
    this.bidPrice = const Value.absent(),
    this.askPrice = const Value.absent(),
    this.bidQty = const Value.absent(),
    this.askQty = const Value.absent(),
    this.bestFiveDepthJson = const Value.absent(),
  }) : instrumentId = Value(instrumentId),
       sourceTimestampUtc = Value(sourceTimestampUtc),
       sourceTimezone = Value(sourceTimezone),
       importedAtUtc = Value(importedAtUtc),
       lastPrice = Value(lastPrice);
  static Insertable<ImportedMarketSnapshot> custom({
    Expression<int>? id,
    Expression<int>? instrumentId,
    Expression<int>? sourceTimestampUtc,
    Expression<String>? sourceTimezone,
    Expression<int>? importedAtUtc,
    Expression<int>? importBatchId,
    Expression<String>? providerId,
    Expression<double>? lastPrice,
    Expression<double>? previousClose,
    Expression<double>? dayOpen,
    Expression<double>? dayHigh,
    Expression<double>? dayLow,
    Expression<double>? volume,
    Expression<double>? turnover,
    Expression<double>? openInterest,
    Expression<double>? bidPrice,
    Expression<double>? askPrice,
    Expression<double>? bidQty,
    Expression<double>? askQty,
    Expression<String>? bestFiveDepthJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (instrumentId != null) 'instrument_id': instrumentId,
      if (sourceTimestampUtc != null)
        'source_timestamp_utc': sourceTimestampUtc,
      if (sourceTimezone != null) 'source_timezone': sourceTimezone,
      if (importedAtUtc != null) 'imported_at_utc': importedAtUtc,
      if (importBatchId != null) 'import_batch_id': importBatchId,
      if (providerId != null) 'provider_id': providerId,
      if (lastPrice != null) 'last_price': lastPrice,
      if (previousClose != null) 'previous_close': previousClose,
      if (dayOpen != null) 'day_open': dayOpen,
      if (dayHigh != null) 'day_high': dayHigh,
      if (dayLow != null) 'day_low': dayLow,
      if (volume != null) 'volume': volume,
      if (turnover != null) 'turnover': turnover,
      if (openInterest != null) 'open_interest': openInterest,
      if (bidPrice != null) 'bid_price': bidPrice,
      if (askPrice != null) 'ask_price': askPrice,
      if (bidQty != null) 'bid_qty': bidQty,
      if (askQty != null) 'ask_qty': askQty,
      if (bestFiveDepthJson != null) 'best_five_depth_json': bestFiveDepthJson,
    });
  }

  ImportedMarketSnapshotsCompanion copyWith({
    Value<int>? id,
    Value<int>? instrumentId,
    Value<int>? sourceTimestampUtc,
    Value<String>? sourceTimezone,
    Value<int>? importedAtUtc,
    Value<int?>? importBatchId,
    Value<String?>? providerId,
    Value<double>? lastPrice,
    Value<double?>? previousClose,
    Value<double?>? dayOpen,
    Value<double?>? dayHigh,
    Value<double?>? dayLow,
    Value<double?>? volume,
    Value<double?>? turnover,
    Value<double?>? openInterest,
    Value<double?>? bidPrice,
    Value<double?>? askPrice,
    Value<double?>? bidQty,
    Value<double?>? askQty,
    Value<String?>? bestFiveDepthJson,
  }) {
    return ImportedMarketSnapshotsCompanion(
      id: id ?? this.id,
      instrumentId: instrumentId ?? this.instrumentId,
      sourceTimestampUtc: sourceTimestampUtc ?? this.sourceTimestampUtc,
      sourceTimezone: sourceTimezone ?? this.sourceTimezone,
      importedAtUtc: importedAtUtc ?? this.importedAtUtc,
      importBatchId: importBatchId ?? this.importBatchId,
      providerId: providerId ?? this.providerId,
      lastPrice: lastPrice ?? this.lastPrice,
      previousClose: previousClose ?? this.previousClose,
      dayOpen: dayOpen ?? this.dayOpen,
      dayHigh: dayHigh ?? this.dayHigh,
      dayLow: dayLow ?? this.dayLow,
      volume: volume ?? this.volume,
      turnover: turnover ?? this.turnover,
      openInterest: openInterest ?? this.openInterest,
      bidPrice: bidPrice ?? this.bidPrice,
      askPrice: askPrice ?? this.askPrice,
      bidQty: bidQty ?? this.bidQty,
      askQty: askQty ?? this.askQty,
      bestFiveDepthJson: bestFiveDepthJson ?? this.bestFiveDepthJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (instrumentId.present) {
      map['instrument_id'] = Variable<int>(instrumentId.value);
    }
    if (sourceTimestampUtc.present) {
      map['source_timestamp_utc'] = Variable<int>(sourceTimestampUtc.value);
    }
    if (sourceTimezone.present) {
      map['source_timezone'] = Variable<String>(sourceTimezone.value);
    }
    if (importedAtUtc.present) {
      map['imported_at_utc'] = Variable<int>(importedAtUtc.value);
    }
    if (importBatchId.present) {
      map['import_batch_id'] = Variable<int>(importBatchId.value);
    }
    if (providerId.present) {
      map['provider_id'] = Variable<String>(providerId.value);
    }
    if (lastPrice.present) {
      map['last_price'] = Variable<double>(lastPrice.value);
    }
    if (previousClose.present) {
      map['previous_close'] = Variable<double>(previousClose.value);
    }
    if (dayOpen.present) {
      map['day_open'] = Variable<double>(dayOpen.value);
    }
    if (dayHigh.present) {
      map['day_high'] = Variable<double>(dayHigh.value);
    }
    if (dayLow.present) {
      map['day_low'] = Variable<double>(dayLow.value);
    }
    if (volume.present) {
      map['volume'] = Variable<double>(volume.value);
    }
    if (turnover.present) {
      map['turnover'] = Variable<double>(turnover.value);
    }
    if (openInterest.present) {
      map['open_interest'] = Variable<double>(openInterest.value);
    }
    if (bidPrice.present) {
      map['bid_price'] = Variable<double>(bidPrice.value);
    }
    if (askPrice.present) {
      map['ask_price'] = Variable<double>(askPrice.value);
    }
    if (bidQty.present) {
      map['bid_qty'] = Variable<double>(bidQty.value);
    }
    if (askQty.present) {
      map['ask_qty'] = Variable<double>(askQty.value);
    }
    if (bestFiveDepthJson.present) {
      map['best_five_depth_json'] = Variable<String>(bestFiveDepthJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImportedMarketSnapshotsCompanion(')
          ..write('id: $id, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('sourceTimestampUtc: $sourceTimestampUtc, ')
          ..write('sourceTimezone: $sourceTimezone, ')
          ..write('importedAtUtc: $importedAtUtc, ')
          ..write('importBatchId: $importBatchId, ')
          ..write('providerId: $providerId, ')
          ..write('lastPrice: $lastPrice, ')
          ..write('previousClose: $previousClose, ')
          ..write('dayOpen: $dayOpen, ')
          ..write('dayHigh: $dayHigh, ')
          ..write('dayLow: $dayLow, ')
          ..write('volume: $volume, ')
          ..write('turnover: $turnover, ')
          ..write('openInterest: $openInterest, ')
          ..write('bidPrice: $bidPrice, ')
          ..write('askPrice: $askPrice, ')
          ..write('bidQty: $bidQty, ')
          ..write('askQty: $askQty, ')
          ..write('bestFiveDepthJson: $bestFiveDepthJson')
          ..write(')'))
        .toString();
  }
}

class $OptionsChainSnapshotsTable extends OptionsChainSnapshots
    with TableInfo<$OptionsChainSnapshotsTable, OptionsChainSnapshot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OptionsChainSnapshotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _underlyingSymbolMeta = const VerificationMeta(
    'underlyingSymbol',
  );
  @override
  late final GeneratedColumn<String> underlyingSymbol = GeneratedColumn<String>(
    'underlying_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exchangeCodeMeta = const VerificationMeta(
    'exchangeCode',
  );
  @override
  late final GeneratedColumn<String> exchangeCode = GeneratedColumn<String>(
    'exchange_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiryUtcMeta = const VerificationMeta(
    'expiryUtc',
  );
  @override
  late final GeneratedColumn<int> expiryUtc = GeneratedColumn<int>(
    'expiry_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTimestampUtcMeta =
      const VerificationMeta('sourceTimestampUtc');
  @override
  late final GeneratedColumn<int> sourceTimestampUtc = GeneratedColumn<int>(
    'source_timestamp_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTimezoneMeta = const VerificationMeta(
    'sourceTimezone',
  );
  @override
  late final GeneratedColumn<String> sourceTimezone = GeneratedColumn<String>(
    'source_timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedAtUtcMeta = const VerificationMeta(
    'importedAtUtc',
  );
  @override
  late final GeneratedColumn<int> importedAtUtc = GeneratedColumn<int>(
    'imported_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importBatchIdMeta = const VerificationMeta(
    'importBatchId',
  );
  @override
  late final GeneratedColumn<int> importBatchId = GeneratedColumn<int>(
    'import_batch_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _providerIdMeta = const VerificationMeta(
    'providerId',
  );
  @override
  late final GeneratedColumn<String> providerId = GeneratedColumn<String>(
    'provider_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _underlyingSpotMeta = const VerificationMeta(
    'underlyingSpot',
  );
  @override
  late final GeneratedColumn<double> underlyingSpot = GeneratedColumn<double>(
    'underlying_spot',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _riskFreeRateMeta = const VerificationMeta(
    'riskFreeRate',
  );
  @override
  late final GeneratedColumn<double> riskFreeRate = GeneratedColumn<double>(
    'risk_free_rate',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dividendYieldMeta = const VerificationMeta(
    'dividendYield',
  );
  @override
  late final GeneratedColumn<double> dividendYield = GeneratedColumn<double>(
    'dividend_yield',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    underlyingSymbol,
    exchangeCode,
    expiryUtc,
    sourceTimestampUtc,
    sourceTimezone,
    importedAtUtc,
    importBatchId,
    providerId,
    underlyingSpot,
    riskFreeRate,
    dividendYield,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'options_chain_snapshots';
  @override
  VerificationContext validateIntegrity(
    Insertable<OptionsChainSnapshot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('underlying_symbol')) {
      context.handle(
        _underlyingSymbolMeta,
        underlyingSymbol.isAcceptableOrUnknown(
          data['underlying_symbol']!,
          _underlyingSymbolMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_underlyingSymbolMeta);
    }
    if (data.containsKey('exchange_code')) {
      context.handle(
        _exchangeCodeMeta,
        exchangeCode.isAcceptableOrUnknown(
          data['exchange_code']!,
          _exchangeCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exchangeCodeMeta);
    }
    if (data.containsKey('expiry_utc')) {
      context.handle(
        _expiryUtcMeta,
        expiryUtc.isAcceptableOrUnknown(data['expiry_utc']!, _expiryUtcMeta),
      );
    } else if (isInserting) {
      context.missing(_expiryUtcMeta);
    }
    if (data.containsKey('source_timestamp_utc')) {
      context.handle(
        _sourceTimestampUtcMeta,
        sourceTimestampUtc.isAcceptableOrUnknown(
          data['source_timestamp_utc']!,
          _sourceTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceTimestampUtcMeta);
    }
    if (data.containsKey('source_timezone')) {
      context.handle(
        _sourceTimezoneMeta,
        sourceTimezone.isAcceptableOrUnknown(
          data['source_timezone']!,
          _sourceTimezoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceTimezoneMeta);
    }
    if (data.containsKey('imported_at_utc')) {
      context.handle(
        _importedAtUtcMeta,
        importedAtUtc.isAcceptableOrUnknown(
          data['imported_at_utc']!,
          _importedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedAtUtcMeta);
    }
    if (data.containsKey('import_batch_id')) {
      context.handle(
        _importBatchIdMeta,
        importBatchId.isAcceptableOrUnknown(
          data['import_batch_id']!,
          _importBatchIdMeta,
        ),
      );
    }
    if (data.containsKey('provider_id')) {
      context.handle(
        _providerIdMeta,
        providerId.isAcceptableOrUnknown(data['provider_id']!, _providerIdMeta),
      );
    }
    if (data.containsKey('underlying_spot')) {
      context.handle(
        _underlyingSpotMeta,
        underlyingSpot.isAcceptableOrUnknown(
          data['underlying_spot']!,
          _underlyingSpotMeta,
        ),
      );
    }
    if (data.containsKey('risk_free_rate')) {
      context.handle(
        _riskFreeRateMeta,
        riskFreeRate.isAcceptableOrUnknown(
          data['risk_free_rate']!,
          _riskFreeRateMeta,
        ),
      );
    }
    if (data.containsKey('dividend_yield')) {
      context.handle(
        _dividendYieldMeta,
        dividendYield.isAcceptableOrUnknown(
          data['dividend_yield']!,
          _dividendYieldMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {underlyingSymbol, exchangeCode, expiryUtc, sourceTimestampUtc},
  ];
  @override
  OptionsChainSnapshot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OptionsChainSnapshot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      underlyingSymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}underlying_symbol'],
      )!,
      exchangeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exchange_code'],
      )!,
      expiryUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expiry_utc'],
      )!,
      sourceTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_timestamp_utc'],
      )!,
      sourceTimezone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_timezone'],
      )!,
      importedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_at_utc'],
      )!,
      importBatchId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}import_batch_id'],
      ),
      providerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider_id'],
      ),
      underlyingSpot: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}underlying_spot'],
      ),
      riskFreeRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}risk_free_rate'],
      ),
      dividendYield: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dividend_yield'],
      ),
    );
  }

  @override
  $OptionsChainSnapshotsTable createAlias(String alias) {
    return $OptionsChainSnapshotsTable(attachedDatabase, alias);
  }
}

class OptionsChainSnapshot extends DataClass
    implements Insertable<OptionsChainSnapshot> {
  final int id;
  final String underlyingSymbol;
  final String exchangeCode;
  final int expiryUtc;
  final int sourceTimestampUtc;
  final String sourceTimezone;
  final int importedAtUtc;
  final int? importBatchId;
  final String? providerId;
  final double? underlyingSpot;
  final double? riskFreeRate;
  final double? dividendYield;
  const OptionsChainSnapshot({
    required this.id,
    required this.underlyingSymbol,
    required this.exchangeCode,
    required this.expiryUtc,
    required this.sourceTimestampUtc,
    required this.sourceTimezone,
    required this.importedAtUtc,
    this.importBatchId,
    this.providerId,
    this.underlyingSpot,
    this.riskFreeRate,
    this.dividendYield,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['underlying_symbol'] = Variable<String>(underlyingSymbol);
    map['exchange_code'] = Variable<String>(exchangeCode);
    map['expiry_utc'] = Variable<int>(expiryUtc);
    map['source_timestamp_utc'] = Variable<int>(sourceTimestampUtc);
    map['source_timezone'] = Variable<String>(sourceTimezone);
    map['imported_at_utc'] = Variable<int>(importedAtUtc);
    if (!nullToAbsent || importBatchId != null) {
      map['import_batch_id'] = Variable<int>(importBatchId);
    }
    if (!nullToAbsent || providerId != null) {
      map['provider_id'] = Variable<String>(providerId);
    }
    if (!nullToAbsent || underlyingSpot != null) {
      map['underlying_spot'] = Variable<double>(underlyingSpot);
    }
    if (!nullToAbsent || riskFreeRate != null) {
      map['risk_free_rate'] = Variable<double>(riskFreeRate);
    }
    if (!nullToAbsent || dividendYield != null) {
      map['dividend_yield'] = Variable<double>(dividendYield);
    }
    return map;
  }

  OptionsChainSnapshotsCompanion toCompanion(bool nullToAbsent) {
    return OptionsChainSnapshotsCompanion(
      id: Value(id),
      underlyingSymbol: Value(underlyingSymbol),
      exchangeCode: Value(exchangeCode),
      expiryUtc: Value(expiryUtc),
      sourceTimestampUtc: Value(sourceTimestampUtc),
      sourceTimezone: Value(sourceTimezone),
      importedAtUtc: Value(importedAtUtc),
      importBatchId: importBatchId == null && nullToAbsent
          ? const Value.absent()
          : Value(importBatchId),
      providerId: providerId == null && nullToAbsent
          ? const Value.absent()
          : Value(providerId),
      underlyingSpot: underlyingSpot == null && nullToAbsent
          ? const Value.absent()
          : Value(underlyingSpot),
      riskFreeRate: riskFreeRate == null && nullToAbsent
          ? const Value.absent()
          : Value(riskFreeRate),
      dividendYield: dividendYield == null && nullToAbsent
          ? const Value.absent()
          : Value(dividendYield),
    );
  }

  factory OptionsChainSnapshot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OptionsChainSnapshot(
      id: serializer.fromJson<int>(json['id']),
      underlyingSymbol: serializer.fromJson<String>(json['underlyingSymbol']),
      exchangeCode: serializer.fromJson<String>(json['exchangeCode']),
      expiryUtc: serializer.fromJson<int>(json['expiryUtc']),
      sourceTimestampUtc: serializer.fromJson<int>(json['sourceTimestampUtc']),
      sourceTimezone: serializer.fromJson<String>(json['sourceTimezone']),
      importedAtUtc: serializer.fromJson<int>(json['importedAtUtc']),
      importBatchId: serializer.fromJson<int?>(json['importBatchId']),
      providerId: serializer.fromJson<String?>(json['providerId']),
      underlyingSpot: serializer.fromJson<double?>(json['underlyingSpot']),
      riskFreeRate: serializer.fromJson<double?>(json['riskFreeRate']),
      dividendYield: serializer.fromJson<double?>(json['dividendYield']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'underlyingSymbol': serializer.toJson<String>(underlyingSymbol),
      'exchangeCode': serializer.toJson<String>(exchangeCode),
      'expiryUtc': serializer.toJson<int>(expiryUtc),
      'sourceTimestampUtc': serializer.toJson<int>(sourceTimestampUtc),
      'sourceTimezone': serializer.toJson<String>(sourceTimezone),
      'importedAtUtc': serializer.toJson<int>(importedAtUtc),
      'importBatchId': serializer.toJson<int?>(importBatchId),
      'providerId': serializer.toJson<String?>(providerId),
      'underlyingSpot': serializer.toJson<double?>(underlyingSpot),
      'riskFreeRate': serializer.toJson<double?>(riskFreeRate),
      'dividendYield': serializer.toJson<double?>(dividendYield),
    };
  }

  OptionsChainSnapshot copyWith({
    int? id,
    String? underlyingSymbol,
    String? exchangeCode,
    int? expiryUtc,
    int? sourceTimestampUtc,
    String? sourceTimezone,
    int? importedAtUtc,
    Value<int?> importBatchId = const Value.absent(),
    Value<String?> providerId = const Value.absent(),
    Value<double?> underlyingSpot = const Value.absent(),
    Value<double?> riskFreeRate = const Value.absent(),
    Value<double?> dividendYield = const Value.absent(),
  }) => OptionsChainSnapshot(
    id: id ?? this.id,
    underlyingSymbol: underlyingSymbol ?? this.underlyingSymbol,
    exchangeCode: exchangeCode ?? this.exchangeCode,
    expiryUtc: expiryUtc ?? this.expiryUtc,
    sourceTimestampUtc: sourceTimestampUtc ?? this.sourceTimestampUtc,
    sourceTimezone: sourceTimezone ?? this.sourceTimezone,
    importedAtUtc: importedAtUtc ?? this.importedAtUtc,
    importBatchId: importBatchId.present
        ? importBatchId.value
        : this.importBatchId,
    providerId: providerId.present ? providerId.value : this.providerId,
    underlyingSpot: underlyingSpot.present
        ? underlyingSpot.value
        : this.underlyingSpot,
    riskFreeRate: riskFreeRate.present ? riskFreeRate.value : this.riskFreeRate,
    dividendYield: dividendYield.present
        ? dividendYield.value
        : this.dividendYield,
  );
  OptionsChainSnapshot copyWithCompanion(OptionsChainSnapshotsCompanion data) {
    return OptionsChainSnapshot(
      id: data.id.present ? data.id.value : this.id,
      underlyingSymbol: data.underlyingSymbol.present
          ? data.underlyingSymbol.value
          : this.underlyingSymbol,
      exchangeCode: data.exchangeCode.present
          ? data.exchangeCode.value
          : this.exchangeCode,
      expiryUtc: data.expiryUtc.present ? data.expiryUtc.value : this.expiryUtc,
      sourceTimestampUtc: data.sourceTimestampUtc.present
          ? data.sourceTimestampUtc.value
          : this.sourceTimestampUtc,
      sourceTimezone: data.sourceTimezone.present
          ? data.sourceTimezone.value
          : this.sourceTimezone,
      importedAtUtc: data.importedAtUtc.present
          ? data.importedAtUtc.value
          : this.importedAtUtc,
      importBatchId: data.importBatchId.present
          ? data.importBatchId.value
          : this.importBatchId,
      providerId: data.providerId.present
          ? data.providerId.value
          : this.providerId,
      underlyingSpot: data.underlyingSpot.present
          ? data.underlyingSpot.value
          : this.underlyingSpot,
      riskFreeRate: data.riskFreeRate.present
          ? data.riskFreeRate.value
          : this.riskFreeRate,
      dividendYield: data.dividendYield.present
          ? data.dividendYield.value
          : this.dividendYield,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OptionsChainSnapshot(')
          ..write('id: $id, ')
          ..write('underlyingSymbol: $underlyingSymbol, ')
          ..write('exchangeCode: $exchangeCode, ')
          ..write('expiryUtc: $expiryUtc, ')
          ..write('sourceTimestampUtc: $sourceTimestampUtc, ')
          ..write('sourceTimezone: $sourceTimezone, ')
          ..write('importedAtUtc: $importedAtUtc, ')
          ..write('importBatchId: $importBatchId, ')
          ..write('providerId: $providerId, ')
          ..write('underlyingSpot: $underlyingSpot, ')
          ..write('riskFreeRate: $riskFreeRate, ')
          ..write('dividendYield: $dividendYield')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    underlyingSymbol,
    exchangeCode,
    expiryUtc,
    sourceTimestampUtc,
    sourceTimezone,
    importedAtUtc,
    importBatchId,
    providerId,
    underlyingSpot,
    riskFreeRate,
    dividendYield,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OptionsChainSnapshot &&
          other.id == this.id &&
          other.underlyingSymbol == this.underlyingSymbol &&
          other.exchangeCode == this.exchangeCode &&
          other.expiryUtc == this.expiryUtc &&
          other.sourceTimestampUtc == this.sourceTimestampUtc &&
          other.sourceTimezone == this.sourceTimezone &&
          other.importedAtUtc == this.importedAtUtc &&
          other.importBatchId == this.importBatchId &&
          other.providerId == this.providerId &&
          other.underlyingSpot == this.underlyingSpot &&
          other.riskFreeRate == this.riskFreeRate &&
          other.dividendYield == this.dividendYield);
}

class OptionsChainSnapshotsCompanion
    extends UpdateCompanion<OptionsChainSnapshot> {
  final Value<int> id;
  final Value<String> underlyingSymbol;
  final Value<String> exchangeCode;
  final Value<int> expiryUtc;
  final Value<int> sourceTimestampUtc;
  final Value<String> sourceTimezone;
  final Value<int> importedAtUtc;
  final Value<int?> importBatchId;
  final Value<String?> providerId;
  final Value<double?> underlyingSpot;
  final Value<double?> riskFreeRate;
  final Value<double?> dividendYield;
  const OptionsChainSnapshotsCompanion({
    this.id = const Value.absent(),
    this.underlyingSymbol = const Value.absent(),
    this.exchangeCode = const Value.absent(),
    this.expiryUtc = const Value.absent(),
    this.sourceTimestampUtc = const Value.absent(),
    this.sourceTimezone = const Value.absent(),
    this.importedAtUtc = const Value.absent(),
    this.importBatchId = const Value.absent(),
    this.providerId = const Value.absent(),
    this.underlyingSpot = const Value.absent(),
    this.riskFreeRate = const Value.absent(),
    this.dividendYield = const Value.absent(),
  });
  OptionsChainSnapshotsCompanion.insert({
    this.id = const Value.absent(),
    required String underlyingSymbol,
    required String exchangeCode,
    required int expiryUtc,
    required int sourceTimestampUtc,
    required String sourceTimezone,
    required int importedAtUtc,
    this.importBatchId = const Value.absent(),
    this.providerId = const Value.absent(),
    this.underlyingSpot = const Value.absent(),
    this.riskFreeRate = const Value.absent(),
    this.dividendYield = const Value.absent(),
  }) : underlyingSymbol = Value(underlyingSymbol),
       exchangeCode = Value(exchangeCode),
       expiryUtc = Value(expiryUtc),
       sourceTimestampUtc = Value(sourceTimestampUtc),
       sourceTimezone = Value(sourceTimezone),
       importedAtUtc = Value(importedAtUtc);
  static Insertable<OptionsChainSnapshot> custom({
    Expression<int>? id,
    Expression<String>? underlyingSymbol,
    Expression<String>? exchangeCode,
    Expression<int>? expiryUtc,
    Expression<int>? sourceTimestampUtc,
    Expression<String>? sourceTimezone,
    Expression<int>? importedAtUtc,
    Expression<int>? importBatchId,
    Expression<String>? providerId,
    Expression<double>? underlyingSpot,
    Expression<double>? riskFreeRate,
    Expression<double>? dividendYield,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (underlyingSymbol != null) 'underlying_symbol': underlyingSymbol,
      if (exchangeCode != null) 'exchange_code': exchangeCode,
      if (expiryUtc != null) 'expiry_utc': expiryUtc,
      if (sourceTimestampUtc != null)
        'source_timestamp_utc': sourceTimestampUtc,
      if (sourceTimezone != null) 'source_timezone': sourceTimezone,
      if (importedAtUtc != null) 'imported_at_utc': importedAtUtc,
      if (importBatchId != null) 'import_batch_id': importBatchId,
      if (providerId != null) 'provider_id': providerId,
      if (underlyingSpot != null) 'underlying_spot': underlyingSpot,
      if (riskFreeRate != null) 'risk_free_rate': riskFreeRate,
      if (dividendYield != null) 'dividend_yield': dividendYield,
    });
  }

  OptionsChainSnapshotsCompanion copyWith({
    Value<int>? id,
    Value<String>? underlyingSymbol,
    Value<String>? exchangeCode,
    Value<int>? expiryUtc,
    Value<int>? sourceTimestampUtc,
    Value<String>? sourceTimezone,
    Value<int>? importedAtUtc,
    Value<int?>? importBatchId,
    Value<String?>? providerId,
    Value<double?>? underlyingSpot,
    Value<double?>? riskFreeRate,
    Value<double?>? dividendYield,
  }) {
    return OptionsChainSnapshotsCompanion(
      id: id ?? this.id,
      underlyingSymbol: underlyingSymbol ?? this.underlyingSymbol,
      exchangeCode: exchangeCode ?? this.exchangeCode,
      expiryUtc: expiryUtc ?? this.expiryUtc,
      sourceTimestampUtc: sourceTimestampUtc ?? this.sourceTimestampUtc,
      sourceTimezone: sourceTimezone ?? this.sourceTimezone,
      importedAtUtc: importedAtUtc ?? this.importedAtUtc,
      importBatchId: importBatchId ?? this.importBatchId,
      providerId: providerId ?? this.providerId,
      underlyingSpot: underlyingSpot ?? this.underlyingSpot,
      riskFreeRate: riskFreeRate ?? this.riskFreeRate,
      dividendYield: dividendYield ?? this.dividendYield,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (underlyingSymbol.present) {
      map['underlying_symbol'] = Variable<String>(underlyingSymbol.value);
    }
    if (exchangeCode.present) {
      map['exchange_code'] = Variable<String>(exchangeCode.value);
    }
    if (expiryUtc.present) {
      map['expiry_utc'] = Variable<int>(expiryUtc.value);
    }
    if (sourceTimestampUtc.present) {
      map['source_timestamp_utc'] = Variable<int>(sourceTimestampUtc.value);
    }
    if (sourceTimezone.present) {
      map['source_timezone'] = Variable<String>(sourceTimezone.value);
    }
    if (importedAtUtc.present) {
      map['imported_at_utc'] = Variable<int>(importedAtUtc.value);
    }
    if (importBatchId.present) {
      map['import_batch_id'] = Variable<int>(importBatchId.value);
    }
    if (providerId.present) {
      map['provider_id'] = Variable<String>(providerId.value);
    }
    if (underlyingSpot.present) {
      map['underlying_spot'] = Variable<double>(underlyingSpot.value);
    }
    if (riskFreeRate.present) {
      map['risk_free_rate'] = Variable<double>(riskFreeRate.value);
    }
    if (dividendYield.present) {
      map['dividend_yield'] = Variable<double>(dividendYield.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OptionsChainSnapshotsCompanion(')
          ..write('id: $id, ')
          ..write('underlyingSymbol: $underlyingSymbol, ')
          ..write('exchangeCode: $exchangeCode, ')
          ..write('expiryUtc: $expiryUtc, ')
          ..write('sourceTimestampUtc: $sourceTimestampUtc, ')
          ..write('sourceTimezone: $sourceTimezone, ')
          ..write('importedAtUtc: $importedAtUtc, ')
          ..write('importBatchId: $importBatchId, ')
          ..write('providerId: $providerId, ')
          ..write('underlyingSpot: $underlyingSpot, ')
          ..write('riskFreeRate: $riskFreeRate, ')
          ..write('dividendYield: $dividendYield')
          ..write(')'))
        .toString();
  }
}

class $OptionsContractsTable extends OptionsContracts
    with TableInfo<$OptionsContractsTable, OptionsContract> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OptionsContractsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _snapshotIdMeta = const VerificationMeta(
    'snapshotId',
  );
  @override
  late final GeneratedColumn<int> snapshotId = GeneratedColumn<int>(
    'snapshot_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES options_chain_snapshots (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _strikeMeta = const VerificationMeta('strike');
  @override
  late final GeneratedColumn<double> strike = GeneratedColumn<double>(
    'strike',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _optionTypeMeta = const VerificationMeta(
    'optionType',
  );
  @override
  late final GeneratedColumn<String> optionType = GeneratedColumn<String>(
    'option_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastPriceMeta = const VerificationMeta(
    'lastPrice',
  );
  @override
  late final GeneratedColumn<double> lastPrice = GeneratedColumn<double>(
    'last_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openInterestMeta = const VerificationMeta(
    'openInterest',
  );
  @override
  late final GeneratedColumn<double> openInterest = GeneratedColumn<double>(
    'open_interest',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _changeInOiMeta = const VerificationMeta(
    'changeInOi',
  );
  @override
  late final GeneratedColumn<double> changeInOi = GeneratedColumn<double>(
    'change_in_oi',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _volumeMeta = const VerificationMeta('volume');
  @override
  late final GeneratedColumn<double> volume = GeneratedColumn<double>(
    'volume',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _impliedVolatilityMeta = const VerificationMeta(
    'impliedVolatility',
  );
  @override
  late final GeneratedColumn<double> impliedVolatility =
      GeneratedColumn<double>(
        'implied_volatility',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _bidMeta = const VerificationMeta('bid');
  @override
  late final GeneratedColumn<double> bid = GeneratedColumn<double>(
    'bid',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _askMeta = const VerificationMeta('ask');
  @override
  late final GeneratedColumn<double> ask = GeneratedColumn<double>(
    'ask',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bidQtyMeta = const VerificationMeta('bidQty');
  @override
  late final GeneratedColumn<double> bidQty = GeneratedColumn<double>(
    'bid_qty',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _askQtyMeta = const VerificationMeta('askQty');
  @override
  late final GeneratedColumn<double> askQty = GeneratedColumn<double>(
    'ask_qty',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deltaMeta = const VerificationMeta('delta');
  @override
  late final GeneratedColumn<double> delta = GeneratedColumn<double>(
    'delta',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gammaMeta = const VerificationMeta('gamma');
  @override
  late final GeneratedColumn<double> gamma = GeneratedColumn<double>(
    'gamma',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _thetaMeta = const VerificationMeta('theta');
  @override
  late final GeneratedColumn<double> theta = GeneratedColumn<double>(
    'theta',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vegaMeta = const VerificationMeta('vega');
  @override
  late final GeneratedColumn<double> vega = GeneratedColumn<double>(
    'vega',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rhoMeta = const VerificationMeta('rho');
  @override
  late final GeneratedColumn<double> rho = GeneratedColumn<double>(
    'rho',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    snapshotId,
    strike,
    optionType,
    lastPrice,
    openInterest,
    changeInOi,
    volume,
    impliedVolatility,
    bid,
    ask,
    bidQty,
    askQty,
    delta,
    gamma,
    theta,
    vega,
    rho,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'options_contracts';
  @override
  VerificationContext validateIntegrity(
    Insertable<OptionsContract> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('snapshot_id')) {
      context.handle(
        _snapshotIdMeta,
        snapshotId.isAcceptableOrUnknown(data['snapshot_id']!, _snapshotIdMeta),
      );
    } else if (isInserting) {
      context.missing(_snapshotIdMeta);
    }
    if (data.containsKey('strike')) {
      context.handle(
        _strikeMeta,
        strike.isAcceptableOrUnknown(data['strike']!, _strikeMeta),
      );
    } else if (isInserting) {
      context.missing(_strikeMeta);
    }
    if (data.containsKey('option_type')) {
      context.handle(
        _optionTypeMeta,
        optionType.isAcceptableOrUnknown(data['option_type']!, _optionTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_optionTypeMeta);
    }
    if (data.containsKey('last_price')) {
      context.handle(
        _lastPriceMeta,
        lastPrice.isAcceptableOrUnknown(data['last_price']!, _lastPriceMeta),
      );
    }
    if (data.containsKey('open_interest')) {
      context.handle(
        _openInterestMeta,
        openInterest.isAcceptableOrUnknown(
          data['open_interest']!,
          _openInterestMeta,
        ),
      );
    }
    if (data.containsKey('change_in_oi')) {
      context.handle(
        _changeInOiMeta,
        changeInOi.isAcceptableOrUnknown(
          data['change_in_oi']!,
          _changeInOiMeta,
        ),
      );
    }
    if (data.containsKey('volume')) {
      context.handle(
        _volumeMeta,
        volume.isAcceptableOrUnknown(data['volume']!, _volumeMeta),
      );
    }
    if (data.containsKey('implied_volatility')) {
      context.handle(
        _impliedVolatilityMeta,
        impliedVolatility.isAcceptableOrUnknown(
          data['implied_volatility']!,
          _impliedVolatilityMeta,
        ),
      );
    }
    if (data.containsKey('bid')) {
      context.handle(
        _bidMeta,
        bid.isAcceptableOrUnknown(data['bid']!, _bidMeta),
      );
    }
    if (data.containsKey('ask')) {
      context.handle(
        _askMeta,
        ask.isAcceptableOrUnknown(data['ask']!, _askMeta),
      );
    }
    if (data.containsKey('bid_qty')) {
      context.handle(
        _bidQtyMeta,
        bidQty.isAcceptableOrUnknown(data['bid_qty']!, _bidQtyMeta),
      );
    }
    if (data.containsKey('ask_qty')) {
      context.handle(
        _askQtyMeta,
        askQty.isAcceptableOrUnknown(data['ask_qty']!, _askQtyMeta),
      );
    }
    if (data.containsKey('delta')) {
      context.handle(
        _deltaMeta,
        delta.isAcceptableOrUnknown(data['delta']!, _deltaMeta),
      );
    }
    if (data.containsKey('gamma')) {
      context.handle(
        _gammaMeta,
        gamma.isAcceptableOrUnknown(data['gamma']!, _gammaMeta),
      );
    }
    if (data.containsKey('theta')) {
      context.handle(
        _thetaMeta,
        theta.isAcceptableOrUnknown(data['theta']!, _thetaMeta),
      );
    }
    if (data.containsKey('vega')) {
      context.handle(
        _vegaMeta,
        vega.isAcceptableOrUnknown(data['vega']!, _vegaMeta),
      );
    }
    if (data.containsKey('rho')) {
      context.handle(
        _rhoMeta,
        rho.isAcceptableOrUnknown(data['rho']!, _rhoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {snapshotId, strike, optionType},
  ];
  @override
  OptionsContract map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OptionsContract(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      snapshotId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}snapshot_id'],
      )!,
      strike: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}strike'],
      )!,
      optionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}option_type'],
      )!,
      lastPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}last_price'],
      ),
      openInterest: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}open_interest'],
      ),
      changeInOi: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}change_in_oi'],
      ),
      volume: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume'],
      ),
      impliedVolatility: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}implied_volatility'],
      ),
      bid: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bid'],
      ),
      ask: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ask'],
      ),
      bidQty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bid_qty'],
      ),
      askQty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ask_qty'],
      ),
      delta: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}delta'],
      ),
      gamma: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gamma'],
      ),
      theta: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}theta'],
      ),
      vega: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vega'],
      ),
      rho: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rho'],
      ),
    );
  }

  @override
  $OptionsContractsTable createAlias(String alias) {
    return $OptionsContractsTable(attachedDatabase, alias);
  }
}

class OptionsContract extends DataClass implements Insertable<OptionsContract> {
  final int id;
  final int snapshotId;
  final double strike;
  final String optionType;
  final double? lastPrice;
  final double? openInterest;
  final double? changeInOi;
  final double? volume;
  final double? impliedVolatility;
  final double? bid;
  final double? ask;
  final double? bidQty;
  final double? askQty;
  final double? delta;
  final double? gamma;
  final double? theta;
  final double? vega;
  final double? rho;
  const OptionsContract({
    required this.id,
    required this.snapshotId,
    required this.strike,
    required this.optionType,
    this.lastPrice,
    this.openInterest,
    this.changeInOi,
    this.volume,
    this.impliedVolatility,
    this.bid,
    this.ask,
    this.bidQty,
    this.askQty,
    this.delta,
    this.gamma,
    this.theta,
    this.vega,
    this.rho,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['snapshot_id'] = Variable<int>(snapshotId);
    map['strike'] = Variable<double>(strike);
    map['option_type'] = Variable<String>(optionType);
    if (!nullToAbsent || lastPrice != null) {
      map['last_price'] = Variable<double>(lastPrice);
    }
    if (!nullToAbsent || openInterest != null) {
      map['open_interest'] = Variable<double>(openInterest);
    }
    if (!nullToAbsent || changeInOi != null) {
      map['change_in_oi'] = Variable<double>(changeInOi);
    }
    if (!nullToAbsent || volume != null) {
      map['volume'] = Variable<double>(volume);
    }
    if (!nullToAbsent || impliedVolatility != null) {
      map['implied_volatility'] = Variable<double>(impliedVolatility);
    }
    if (!nullToAbsent || bid != null) {
      map['bid'] = Variable<double>(bid);
    }
    if (!nullToAbsent || ask != null) {
      map['ask'] = Variable<double>(ask);
    }
    if (!nullToAbsent || bidQty != null) {
      map['bid_qty'] = Variable<double>(bidQty);
    }
    if (!nullToAbsent || askQty != null) {
      map['ask_qty'] = Variable<double>(askQty);
    }
    if (!nullToAbsent || delta != null) {
      map['delta'] = Variable<double>(delta);
    }
    if (!nullToAbsent || gamma != null) {
      map['gamma'] = Variable<double>(gamma);
    }
    if (!nullToAbsent || theta != null) {
      map['theta'] = Variable<double>(theta);
    }
    if (!nullToAbsent || vega != null) {
      map['vega'] = Variable<double>(vega);
    }
    if (!nullToAbsent || rho != null) {
      map['rho'] = Variable<double>(rho);
    }
    return map;
  }

  OptionsContractsCompanion toCompanion(bool nullToAbsent) {
    return OptionsContractsCompanion(
      id: Value(id),
      snapshotId: Value(snapshotId),
      strike: Value(strike),
      optionType: Value(optionType),
      lastPrice: lastPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPrice),
      openInterest: openInterest == null && nullToAbsent
          ? const Value.absent()
          : Value(openInterest),
      changeInOi: changeInOi == null && nullToAbsent
          ? const Value.absent()
          : Value(changeInOi),
      volume: volume == null && nullToAbsent
          ? const Value.absent()
          : Value(volume),
      impliedVolatility: impliedVolatility == null && nullToAbsent
          ? const Value.absent()
          : Value(impliedVolatility),
      bid: bid == null && nullToAbsent ? const Value.absent() : Value(bid),
      ask: ask == null && nullToAbsent ? const Value.absent() : Value(ask),
      bidQty: bidQty == null && nullToAbsent
          ? const Value.absent()
          : Value(bidQty),
      askQty: askQty == null && nullToAbsent
          ? const Value.absent()
          : Value(askQty),
      delta: delta == null && nullToAbsent
          ? const Value.absent()
          : Value(delta),
      gamma: gamma == null && nullToAbsent
          ? const Value.absent()
          : Value(gamma),
      theta: theta == null && nullToAbsent
          ? const Value.absent()
          : Value(theta),
      vega: vega == null && nullToAbsent ? const Value.absent() : Value(vega),
      rho: rho == null && nullToAbsent ? const Value.absent() : Value(rho),
    );
  }

  factory OptionsContract.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OptionsContract(
      id: serializer.fromJson<int>(json['id']),
      snapshotId: serializer.fromJson<int>(json['snapshotId']),
      strike: serializer.fromJson<double>(json['strike']),
      optionType: serializer.fromJson<String>(json['optionType']),
      lastPrice: serializer.fromJson<double?>(json['lastPrice']),
      openInterest: serializer.fromJson<double?>(json['openInterest']),
      changeInOi: serializer.fromJson<double?>(json['changeInOi']),
      volume: serializer.fromJson<double?>(json['volume']),
      impliedVolatility: serializer.fromJson<double?>(
        json['impliedVolatility'],
      ),
      bid: serializer.fromJson<double?>(json['bid']),
      ask: serializer.fromJson<double?>(json['ask']),
      bidQty: serializer.fromJson<double?>(json['bidQty']),
      askQty: serializer.fromJson<double?>(json['askQty']),
      delta: serializer.fromJson<double?>(json['delta']),
      gamma: serializer.fromJson<double?>(json['gamma']),
      theta: serializer.fromJson<double?>(json['theta']),
      vega: serializer.fromJson<double?>(json['vega']),
      rho: serializer.fromJson<double?>(json['rho']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'snapshotId': serializer.toJson<int>(snapshotId),
      'strike': serializer.toJson<double>(strike),
      'optionType': serializer.toJson<String>(optionType),
      'lastPrice': serializer.toJson<double?>(lastPrice),
      'openInterest': serializer.toJson<double?>(openInterest),
      'changeInOi': serializer.toJson<double?>(changeInOi),
      'volume': serializer.toJson<double?>(volume),
      'impliedVolatility': serializer.toJson<double?>(impliedVolatility),
      'bid': serializer.toJson<double?>(bid),
      'ask': serializer.toJson<double?>(ask),
      'bidQty': serializer.toJson<double?>(bidQty),
      'askQty': serializer.toJson<double?>(askQty),
      'delta': serializer.toJson<double?>(delta),
      'gamma': serializer.toJson<double?>(gamma),
      'theta': serializer.toJson<double?>(theta),
      'vega': serializer.toJson<double?>(vega),
      'rho': serializer.toJson<double?>(rho),
    };
  }

  OptionsContract copyWith({
    int? id,
    int? snapshotId,
    double? strike,
    String? optionType,
    Value<double?> lastPrice = const Value.absent(),
    Value<double?> openInterest = const Value.absent(),
    Value<double?> changeInOi = const Value.absent(),
    Value<double?> volume = const Value.absent(),
    Value<double?> impliedVolatility = const Value.absent(),
    Value<double?> bid = const Value.absent(),
    Value<double?> ask = const Value.absent(),
    Value<double?> bidQty = const Value.absent(),
    Value<double?> askQty = const Value.absent(),
    Value<double?> delta = const Value.absent(),
    Value<double?> gamma = const Value.absent(),
    Value<double?> theta = const Value.absent(),
    Value<double?> vega = const Value.absent(),
    Value<double?> rho = const Value.absent(),
  }) => OptionsContract(
    id: id ?? this.id,
    snapshotId: snapshotId ?? this.snapshotId,
    strike: strike ?? this.strike,
    optionType: optionType ?? this.optionType,
    lastPrice: lastPrice.present ? lastPrice.value : this.lastPrice,
    openInterest: openInterest.present ? openInterest.value : this.openInterest,
    changeInOi: changeInOi.present ? changeInOi.value : this.changeInOi,
    volume: volume.present ? volume.value : this.volume,
    impliedVolatility: impliedVolatility.present
        ? impliedVolatility.value
        : this.impliedVolatility,
    bid: bid.present ? bid.value : this.bid,
    ask: ask.present ? ask.value : this.ask,
    bidQty: bidQty.present ? bidQty.value : this.bidQty,
    askQty: askQty.present ? askQty.value : this.askQty,
    delta: delta.present ? delta.value : this.delta,
    gamma: gamma.present ? gamma.value : this.gamma,
    theta: theta.present ? theta.value : this.theta,
    vega: vega.present ? vega.value : this.vega,
    rho: rho.present ? rho.value : this.rho,
  );
  OptionsContract copyWithCompanion(OptionsContractsCompanion data) {
    return OptionsContract(
      id: data.id.present ? data.id.value : this.id,
      snapshotId: data.snapshotId.present
          ? data.snapshotId.value
          : this.snapshotId,
      strike: data.strike.present ? data.strike.value : this.strike,
      optionType: data.optionType.present
          ? data.optionType.value
          : this.optionType,
      lastPrice: data.lastPrice.present ? data.lastPrice.value : this.lastPrice,
      openInterest: data.openInterest.present
          ? data.openInterest.value
          : this.openInterest,
      changeInOi: data.changeInOi.present
          ? data.changeInOi.value
          : this.changeInOi,
      volume: data.volume.present ? data.volume.value : this.volume,
      impliedVolatility: data.impliedVolatility.present
          ? data.impliedVolatility.value
          : this.impliedVolatility,
      bid: data.bid.present ? data.bid.value : this.bid,
      ask: data.ask.present ? data.ask.value : this.ask,
      bidQty: data.bidQty.present ? data.bidQty.value : this.bidQty,
      askQty: data.askQty.present ? data.askQty.value : this.askQty,
      delta: data.delta.present ? data.delta.value : this.delta,
      gamma: data.gamma.present ? data.gamma.value : this.gamma,
      theta: data.theta.present ? data.theta.value : this.theta,
      vega: data.vega.present ? data.vega.value : this.vega,
      rho: data.rho.present ? data.rho.value : this.rho,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OptionsContract(')
          ..write('id: $id, ')
          ..write('snapshotId: $snapshotId, ')
          ..write('strike: $strike, ')
          ..write('optionType: $optionType, ')
          ..write('lastPrice: $lastPrice, ')
          ..write('openInterest: $openInterest, ')
          ..write('changeInOi: $changeInOi, ')
          ..write('volume: $volume, ')
          ..write('impliedVolatility: $impliedVolatility, ')
          ..write('bid: $bid, ')
          ..write('ask: $ask, ')
          ..write('bidQty: $bidQty, ')
          ..write('askQty: $askQty, ')
          ..write('delta: $delta, ')
          ..write('gamma: $gamma, ')
          ..write('theta: $theta, ')
          ..write('vega: $vega, ')
          ..write('rho: $rho')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    snapshotId,
    strike,
    optionType,
    lastPrice,
    openInterest,
    changeInOi,
    volume,
    impliedVolatility,
    bid,
    ask,
    bidQty,
    askQty,
    delta,
    gamma,
    theta,
    vega,
    rho,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OptionsContract &&
          other.id == this.id &&
          other.snapshotId == this.snapshotId &&
          other.strike == this.strike &&
          other.optionType == this.optionType &&
          other.lastPrice == this.lastPrice &&
          other.openInterest == this.openInterest &&
          other.changeInOi == this.changeInOi &&
          other.volume == this.volume &&
          other.impliedVolatility == this.impliedVolatility &&
          other.bid == this.bid &&
          other.ask == this.ask &&
          other.bidQty == this.bidQty &&
          other.askQty == this.askQty &&
          other.delta == this.delta &&
          other.gamma == this.gamma &&
          other.theta == this.theta &&
          other.vega == this.vega &&
          other.rho == this.rho);
}

class OptionsContractsCompanion extends UpdateCompanion<OptionsContract> {
  final Value<int> id;
  final Value<int> snapshotId;
  final Value<double> strike;
  final Value<String> optionType;
  final Value<double?> lastPrice;
  final Value<double?> openInterest;
  final Value<double?> changeInOi;
  final Value<double?> volume;
  final Value<double?> impliedVolatility;
  final Value<double?> bid;
  final Value<double?> ask;
  final Value<double?> bidQty;
  final Value<double?> askQty;
  final Value<double?> delta;
  final Value<double?> gamma;
  final Value<double?> theta;
  final Value<double?> vega;
  final Value<double?> rho;
  const OptionsContractsCompanion({
    this.id = const Value.absent(),
    this.snapshotId = const Value.absent(),
    this.strike = const Value.absent(),
    this.optionType = const Value.absent(),
    this.lastPrice = const Value.absent(),
    this.openInterest = const Value.absent(),
    this.changeInOi = const Value.absent(),
    this.volume = const Value.absent(),
    this.impliedVolatility = const Value.absent(),
    this.bid = const Value.absent(),
    this.ask = const Value.absent(),
    this.bidQty = const Value.absent(),
    this.askQty = const Value.absent(),
    this.delta = const Value.absent(),
    this.gamma = const Value.absent(),
    this.theta = const Value.absent(),
    this.vega = const Value.absent(),
    this.rho = const Value.absent(),
  });
  OptionsContractsCompanion.insert({
    this.id = const Value.absent(),
    required int snapshotId,
    required double strike,
    required String optionType,
    this.lastPrice = const Value.absent(),
    this.openInterest = const Value.absent(),
    this.changeInOi = const Value.absent(),
    this.volume = const Value.absent(),
    this.impliedVolatility = const Value.absent(),
    this.bid = const Value.absent(),
    this.ask = const Value.absent(),
    this.bidQty = const Value.absent(),
    this.askQty = const Value.absent(),
    this.delta = const Value.absent(),
    this.gamma = const Value.absent(),
    this.theta = const Value.absent(),
    this.vega = const Value.absent(),
    this.rho = const Value.absent(),
  }) : snapshotId = Value(snapshotId),
       strike = Value(strike),
       optionType = Value(optionType);
  static Insertable<OptionsContract> custom({
    Expression<int>? id,
    Expression<int>? snapshotId,
    Expression<double>? strike,
    Expression<String>? optionType,
    Expression<double>? lastPrice,
    Expression<double>? openInterest,
    Expression<double>? changeInOi,
    Expression<double>? volume,
    Expression<double>? impliedVolatility,
    Expression<double>? bid,
    Expression<double>? ask,
    Expression<double>? bidQty,
    Expression<double>? askQty,
    Expression<double>? delta,
    Expression<double>? gamma,
    Expression<double>? theta,
    Expression<double>? vega,
    Expression<double>? rho,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (snapshotId != null) 'snapshot_id': snapshotId,
      if (strike != null) 'strike': strike,
      if (optionType != null) 'option_type': optionType,
      if (lastPrice != null) 'last_price': lastPrice,
      if (openInterest != null) 'open_interest': openInterest,
      if (changeInOi != null) 'change_in_oi': changeInOi,
      if (volume != null) 'volume': volume,
      if (impliedVolatility != null) 'implied_volatility': impliedVolatility,
      if (bid != null) 'bid': bid,
      if (ask != null) 'ask': ask,
      if (bidQty != null) 'bid_qty': bidQty,
      if (askQty != null) 'ask_qty': askQty,
      if (delta != null) 'delta': delta,
      if (gamma != null) 'gamma': gamma,
      if (theta != null) 'theta': theta,
      if (vega != null) 'vega': vega,
      if (rho != null) 'rho': rho,
    });
  }

  OptionsContractsCompanion copyWith({
    Value<int>? id,
    Value<int>? snapshotId,
    Value<double>? strike,
    Value<String>? optionType,
    Value<double?>? lastPrice,
    Value<double?>? openInterest,
    Value<double?>? changeInOi,
    Value<double?>? volume,
    Value<double?>? impliedVolatility,
    Value<double?>? bid,
    Value<double?>? ask,
    Value<double?>? bidQty,
    Value<double?>? askQty,
    Value<double?>? delta,
    Value<double?>? gamma,
    Value<double?>? theta,
    Value<double?>? vega,
    Value<double?>? rho,
  }) {
    return OptionsContractsCompanion(
      id: id ?? this.id,
      snapshotId: snapshotId ?? this.snapshotId,
      strike: strike ?? this.strike,
      optionType: optionType ?? this.optionType,
      lastPrice: lastPrice ?? this.lastPrice,
      openInterest: openInterest ?? this.openInterest,
      changeInOi: changeInOi ?? this.changeInOi,
      volume: volume ?? this.volume,
      impliedVolatility: impliedVolatility ?? this.impliedVolatility,
      bid: bid ?? this.bid,
      ask: ask ?? this.ask,
      bidQty: bidQty ?? this.bidQty,
      askQty: askQty ?? this.askQty,
      delta: delta ?? this.delta,
      gamma: gamma ?? this.gamma,
      theta: theta ?? this.theta,
      vega: vega ?? this.vega,
      rho: rho ?? this.rho,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (snapshotId.present) {
      map['snapshot_id'] = Variable<int>(snapshotId.value);
    }
    if (strike.present) {
      map['strike'] = Variable<double>(strike.value);
    }
    if (optionType.present) {
      map['option_type'] = Variable<String>(optionType.value);
    }
    if (lastPrice.present) {
      map['last_price'] = Variable<double>(lastPrice.value);
    }
    if (openInterest.present) {
      map['open_interest'] = Variable<double>(openInterest.value);
    }
    if (changeInOi.present) {
      map['change_in_oi'] = Variable<double>(changeInOi.value);
    }
    if (volume.present) {
      map['volume'] = Variable<double>(volume.value);
    }
    if (impliedVolatility.present) {
      map['implied_volatility'] = Variable<double>(impliedVolatility.value);
    }
    if (bid.present) {
      map['bid'] = Variable<double>(bid.value);
    }
    if (ask.present) {
      map['ask'] = Variable<double>(ask.value);
    }
    if (bidQty.present) {
      map['bid_qty'] = Variable<double>(bidQty.value);
    }
    if (askQty.present) {
      map['ask_qty'] = Variable<double>(askQty.value);
    }
    if (delta.present) {
      map['delta'] = Variable<double>(delta.value);
    }
    if (gamma.present) {
      map['gamma'] = Variable<double>(gamma.value);
    }
    if (theta.present) {
      map['theta'] = Variable<double>(theta.value);
    }
    if (vega.present) {
      map['vega'] = Variable<double>(vega.value);
    }
    if (rho.present) {
      map['rho'] = Variable<double>(rho.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OptionsContractsCompanion(')
          ..write('id: $id, ')
          ..write('snapshotId: $snapshotId, ')
          ..write('strike: $strike, ')
          ..write('optionType: $optionType, ')
          ..write('lastPrice: $lastPrice, ')
          ..write('openInterest: $openInterest, ')
          ..write('changeInOi: $changeInOi, ')
          ..write('volume: $volume, ')
          ..write('impliedVolatility: $impliedVolatility, ')
          ..write('bid: $bid, ')
          ..write('ask: $ask, ')
          ..write('bidQty: $bidQty, ')
          ..write('askQty: $askQty, ')
          ..write('delta: $delta, ')
          ..write('gamma: $gamma, ')
          ..write('theta: $theta, ')
          ..write('vega: $vega, ')
          ..write('rho: $rho')
          ..write(')'))
        .toString();
  }
}

class $CalculatedIndicatorsTable extends CalculatedIndicators
    with TableInfo<$CalculatedIndicatorsTable, CalculatedIndicator> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CalculatedIndicatorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _instrumentIdMeta = const VerificationMeta(
    'instrumentId',
  );
  @override
  late final GeneratedColumn<int> instrumentId = GeneratedColumn<int>(
    'instrument_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES instruments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _timeframeMeta = const VerificationMeta(
    'timeframe',
  );
  @override
  late final GeneratedColumn<String> timeframe = GeneratedColumn<String>(
    'timeframe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _indicatorNameMeta = const VerificationMeta(
    'indicatorName',
  );
  @override
  late final GeneratedColumn<String> indicatorName = GeneratedColumn<String>(
    'indicator_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parametersJsonMeta = const VerificationMeta(
    'parametersJson',
  );
  @override
  late final GeneratedColumn<String> parametersJson = GeneratedColumn<String>(
    'parameters_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTimestampUtcMeta =
      const VerificationMeta('sourceTimestampUtc');
  @override
  late final GeneratedColumn<int> sourceTimestampUtc = GeneratedColumn<int>(
    'source_timestamp_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _secondaryValuesJsonMeta =
      const VerificationMeta('secondaryValuesJson');
  @override
  late final GeneratedColumn<String> secondaryValuesJson =
      GeneratedColumn<String>(
        'secondary_values_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _calculatedAtUtcMeta = const VerificationMeta(
    'calculatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> calculatedAtUtc = GeneratedColumn<int>(
    'calculated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    instrumentId,
    timeframe,
    indicatorName,
    parametersJson,
    sourceTimestampUtc,
    value,
    secondaryValuesJson,
    calculatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'calculated_indicators';
  @override
  VerificationContext validateIntegrity(
    Insertable<CalculatedIndicator> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('instrument_id')) {
      context.handle(
        _instrumentIdMeta,
        instrumentId.isAcceptableOrUnknown(
          data['instrument_id']!,
          _instrumentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentIdMeta);
    }
    if (data.containsKey('timeframe')) {
      context.handle(
        _timeframeMeta,
        timeframe.isAcceptableOrUnknown(data['timeframe']!, _timeframeMeta),
      );
    } else if (isInserting) {
      context.missing(_timeframeMeta);
    }
    if (data.containsKey('indicator_name')) {
      context.handle(
        _indicatorNameMeta,
        indicatorName.isAcceptableOrUnknown(
          data['indicator_name']!,
          _indicatorNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_indicatorNameMeta);
    }
    if (data.containsKey('parameters_json')) {
      context.handle(
        _parametersJsonMeta,
        parametersJson.isAcceptableOrUnknown(
          data['parameters_json']!,
          _parametersJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_parametersJsonMeta);
    }
    if (data.containsKey('source_timestamp_utc')) {
      context.handle(
        _sourceTimestampUtcMeta,
        sourceTimestampUtc.isAcceptableOrUnknown(
          data['source_timestamp_utc']!,
          _sourceTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceTimestampUtcMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    }
    if (data.containsKey('secondary_values_json')) {
      context.handle(
        _secondaryValuesJsonMeta,
        secondaryValuesJson.isAcceptableOrUnknown(
          data['secondary_values_json']!,
          _secondaryValuesJsonMeta,
        ),
      );
    }
    if (data.containsKey('calculated_at_utc')) {
      context.handle(
        _calculatedAtUtcMeta,
        calculatedAtUtc.isAcceptableOrUnknown(
          data['calculated_at_utc']!,
          _calculatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_calculatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CalculatedIndicator map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CalculatedIndicator(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      instrumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}instrument_id'],
      )!,
      timeframe: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timeframe'],
      )!,
      indicatorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}indicator_name'],
      )!,
      parametersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parameters_json'],
      )!,
      sourceTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_timestamp_utc'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      ),
      secondaryValuesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}secondary_values_json'],
      ),
      calculatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}calculated_at_utc'],
      )!,
    );
  }

  @override
  $CalculatedIndicatorsTable createAlias(String alias) {
    return $CalculatedIndicatorsTable(attachedDatabase, alias);
  }
}

class CalculatedIndicator extends DataClass
    implements Insertable<CalculatedIndicator> {
  final int id;
  final int instrumentId;
  final String timeframe;
  final String indicatorName;
  final String parametersJson;
  final int sourceTimestampUtc;
  final double? value;
  final String? secondaryValuesJson;
  final int calculatedAtUtc;
  const CalculatedIndicator({
    required this.id,
    required this.instrumentId,
    required this.timeframe,
    required this.indicatorName,
    required this.parametersJson,
    required this.sourceTimestampUtc,
    this.value,
    this.secondaryValuesJson,
    required this.calculatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['instrument_id'] = Variable<int>(instrumentId);
    map['timeframe'] = Variable<String>(timeframe);
    map['indicator_name'] = Variable<String>(indicatorName);
    map['parameters_json'] = Variable<String>(parametersJson);
    map['source_timestamp_utc'] = Variable<int>(sourceTimestampUtc);
    if (!nullToAbsent || value != null) {
      map['value'] = Variable<double>(value);
    }
    if (!nullToAbsent || secondaryValuesJson != null) {
      map['secondary_values_json'] = Variable<String>(secondaryValuesJson);
    }
    map['calculated_at_utc'] = Variable<int>(calculatedAtUtc);
    return map;
  }

  CalculatedIndicatorsCompanion toCompanion(bool nullToAbsent) {
    return CalculatedIndicatorsCompanion(
      id: Value(id),
      instrumentId: Value(instrumentId),
      timeframe: Value(timeframe),
      indicatorName: Value(indicatorName),
      parametersJson: Value(parametersJson),
      sourceTimestampUtc: Value(sourceTimestampUtc),
      value: value == null && nullToAbsent
          ? const Value.absent()
          : Value(value),
      secondaryValuesJson: secondaryValuesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(secondaryValuesJson),
      calculatedAtUtc: Value(calculatedAtUtc),
    );
  }

  factory CalculatedIndicator.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CalculatedIndicator(
      id: serializer.fromJson<int>(json['id']),
      instrumentId: serializer.fromJson<int>(json['instrumentId']),
      timeframe: serializer.fromJson<String>(json['timeframe']),
      indicatorName: serializer.fromJson<String>(json['indicatorName']),
      parametersJson: serializer.fromJson<String>(json['parametersJson']),
      sourceTimestampUtc: serializer.fromJson<int>(json['sourceTimestampUtc']),
      value: serializer.fromJson<double?>(json['value']),
      secondaryValuesJson: serializer.fromJson<String?>(
        json['secondaryValuesJson'],
      ),
      calculatedAtUtc: serializer.fromJson<int>(json['calculatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'instrumentId': serializer.toJson<int>(instrumentId),
      'timeframe': serializer.toJson<String>(timeframe),
      'indicatorName': serializer.toJson<String>(indicatorName),
      'parametersJson': serializer.toJson<String>(parametersJson),
      'sourceTimestampUtc': serializer.toJson<int>(sourceTimestampUtc),
      'value': serializer.toJson<double?>(value),
      'secondaryValuesJson': serializer.toJson<String?>(secondaryValuesJson),
      'calculatedAtUtc': serializer.toJson<int>(calculatedAtUtc),
    };
  }

  CalculatedIndicator copyWith({
    int? id,
    int? instrumentId,
    String? timeframe,
    String? indicatorName,
    String? parametersJson,
    int? sourceTimestampUtc,
    Value<double?> value = const Value.absent(),
    Value<String?> secondaryValuesJson = const Value.absent(),
    int? calculatedAtUtc,
  }) => CalculatedIndicator(
    id: id ?? this.id,
    instrumentId: instrumentId ?? this.instrumentId,
    timeframe: timeframe ?? this.timeframe,
    indicatorName: indicatorName ?? this.indicatorName,
    parametersJson: parametersJson ?? this.parametersJson,
    sourceTimestampUtc: sourceTimestampUtc ?? this.sourceTimestampUtc,
    value: value.present ? value.value : this.value,
    secondaryValuesJson: secondaryValuesJson.present
        ? secondaryValuesJson.value
        : this.secondaryValuesJson,
    calculatedAtUtc: calculatedAtUtc ?? this.calculatedAtUtc,
  );
  CalculatedIndicator copyWithCompanion(CalculatedIndicatorsCompanion data) {
    return CalculatedIndicator(
      id: data.id.present ? data.id.value : this.id,
      instrumentId: data.instrumentId.present
          ? data.instrumentId.value
          : this.instrumentId,
      timeframe: data.timeframe.present ? data.timeframe.value : this.timeframe,
      indicatorName: data.indicatorName.present
          ? data.indicatorName.value
          : this.indicatorName,
      parametersJson: data.parametersJson.present
          ? data.parametersJson.value
          : this.parametersJson,
      sourceTimestampUtc: data.sourceTimestampUtc.present
          ? data.sourceTimestampUtc.value
          : this.sourceTimestampUtc,
      value: data.value.present ? data.value.value : this.value,
      secondaryValuesJson: data.secondaryValuesJson.present
          ? data.secondaryValuesJson.value
          : this.secondaryValuesJson,
      calculatedAtUtc: data.calculatedAtUtc.present
          ? data.calculatedAtUtc.value
          : this.calculatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CalculatedIndicator(')
          ..write('id: $id, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('timeframe: $timeframe, ')
          ..write('indicatorName: $indicatorName, ')
          ..write('parametersJson: $parametersJson, ')
          ..write('sourceTimestampUtc: $sourceTimestampUtc, ')
          ..write('value: $value, ')
          ..write('secondaryValuesJson: $secondaryValuesJson, ')
          ..write('calculatedAtUtc: $calculatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    instrumentId,
    timeframe,
    indicatorName,
    parametersJson,
    sourceTimestampUtc,
    value,
    secondaryValuesJson,
    calculatedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CalculatedIndicator &&
          other.id == this.id &&
          other.instrumentId == this.instrumentId &&
          other.timeframe == this.timeframe &&
          other.indicatorName == this.indicatorName &&
          other.parametersJson == this.parametersJson &&
          other.sourceTimestampUtc == this.sourceTimestampUtc &&
          other.value == this.value &&
          other.secondaryValuesJson == this.secondaryValuesJson &&
          other.calculatedAtUtc == this.calculatedAtUtc);
}

class CalculatedIndicatorsCompanion
    extends UpdateCompanion<CalculatedIndicator> {
  final Value<int> id;
  final Value<int> instrumentId;
  final Value<String> timeframe;
  final Value<String> indicatorName;
  final Value<String> parametersJson;
  final Value<int> sourceTimestampUtc;
  final Value<double?> value;
  final Value<String?> secondaryValuesJson;
  final Value<int> calculatedAtUtc;
  const CalculatedIndicatorsCompanion({
    this.id = const Value.absent(),
    this.instrumentId = const Value.absent(),
    this.timeframe = const Value.absent(),
    this.indicatorName = const Value.absent(),
    this.parametersJson = const Value.absent(),
    this.sourceTimestampUtc = const Value.absent(),
    this.value = const Value.absent(),
    this.secondaryValuesJson = const Value.absent(),
    this.calculatedAtUtc = const Value.absent(),
  });
  CalculatedIndicatorsCompanion.insert({
    this.id = const Value.absent(),
    required int instrumentId,
    required String timeframe,
    required String indicatorName,
    required String parametersJson,
    required int sourceTimestampUtc,
    this.value = const Value.absent(),
    this.secondaryValuesJson = const Value.absent(),
    required int calculatedAtUtc,
  }) : instrumentId = Value(instrumentId),
       timeframe = Value(timeframe),
       indicatorName = Value(indicatorName),
       parametersJson = Value(parametersJson),
       sourceTimestampUtc = Value(sourceTimestampUtc),
       calculatedAtUtc = Value(calculatedAtUtc);
  static Insertable<CalculatedIndicator> custom({
    Expression<int>? id,
    Expression<int>? instrumentId,
    Expression<String>? timeframe,
    Expression<String>? indicatorName,
    Expression<String>? parametersJson,
    Expression<int>? sourceTimestampUtc,
    Expression<double>? value,
    Expression<String>? secondaryValuesJson,
    Expression<int>? calculatedAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (instrumentId != null) 'instrument_id': instrumentId,
      if (timeframe != null) 'timeframe': timeframe,
      if (indicatorName != null) 'indicator_name': indicatorName,
      if (parametersJson != null) 'parameters_json': parametersJson,
      if (sourceTimestampUtc != null)
        'source_timestamp_utc': sourceTimestampUtc,
      if (value != null) 'value': value,
      if (secondaryValuesJson != null)
        'secondary_values_json': secondaryValuesJson,
      if (calculatedAtUtc != null) 'calculated_at_utc': calculatedAtUtc,
    });
  }

  CalculatedIndicatorsCompanion copyWith({
    Value<int>? id,
    Value<int>? instrumentId,
    Value<String>? timeframe,
    Value<String>? indicatorName,
    Value<String>? parametersJson,
    Value<int>? sourceTimestampUtc,
    Value<double?>? value,
    Value<String?>? secondaryValuesJson,
    Value<int>? calculatedAtUtc,
  }) {
    return CalculatedIndicatorsCompanion(
      id: id ?? this.id,
      instrumentId: instrumentId ?? this.instrumentId,
      timeframe: timeframe ?? this.timeframe,
      indicatorName: indicatorName ?? this.indicatorName,
      parametersJson: parametersJson ?? this.parametersJson,
      sourceTimestampUtc: sourceTimestampUtc ?? this.sourceTimestampUtc,
      value: value ?? this.value,
      secondaryValuesJson: secondaryValuesJson ?? this.secondaryValuesJson,
      calculatedAtUtc: calculatedAtUtc ?? this.calculatedAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (instrumentId.present) {
      map['instrument_id'] = Variable<int>(instrumentId.value);
    }
    if (timeframe.present) {
      map['timeframe'] = Variable<String>(timeframe.value);
    }
    if (indicatorName.present) {
      map['indicator_name'] = Variable<String>(indicatorName.value);
    }
    if (parametersJson.present) {
      map['parameters_json'] = Variable<String>(parametersJson.value);
    }
    if (sourceTimestampUtc.present) {
      map['source_timestamp_utc'] = Variable<int>(sourceTimestampUtc.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (secondaryValuesJson.present) {
      map['secondary_values_json'] = Variable<String>(
        secondaryValuesJson.value,
      );
    }
    if (calculatedAtUtc.present) {
      map['calculated_at_utc'] = Variable<int>(calculatedAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CalculatedIndicatorsCompanion(')
          ..write('id: $id, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('timeframe: $timeframe, ')
          ..write('indicatorName: $indicatorName, ')
          ..write('parametersJson: $parametersJson, ')
          ..write('sourceTimestampUtc: $sourceTimestampUtc, ')
          ..write('value: $value, ')
          ..write('secondaryValuesJson: $secondaryValuesJson, ')
          ..write('calculatedAtUtc: $calculatedAtUtc')
          ..write(')'))
        .toString();
  }
}

class $DetectedPatternsTable extends DetectedPatterns
    with TableInfo<$DetectedPatternsTable, DetectedPattern> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DetectedPatternsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _instrumentIdMeta = const VerificationMeta(
    'instrumentId',
  );
  @override
  late final GeneratedColumn<int> instrumentId = GeneratedColumn<int>(
    'instrument_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES instruments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _timeframeMeta = const VerificationMeta(
    'timeframe',
  );
  @override
  late final GeneratedColumn<String> timeframe = GeneratedColumn<String>(
    'timeframe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTimestampUtcMeta =
      const VerificationMeta('sourceTimestampUtc');
  @override
  late final GeneratedColumn<int> sourceTimestampUtc = GeneratedColumn<int>(
    'source_timestamp_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patternNameMeta = const VerificationMeta(
    'patternName',
  );
  @override
  late final GeneratedColumn<String> patternName = GeneratedColumn<String>(
    'pattern_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _directionMeta = const VerificationMeta(
    'direction',
  );
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
    'direction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detectionRuleMeta = const VerificationMeta(
    'detectionRule',
  );
  @override
  late final GeneratedColumn<String> detectionRule = GeneratedColumn<String>(
    'detection_rule',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contextJsonMeta = const VerificationMeta(
    'contextJson',
  );
  @override
  late final GeneratedColumn<String> contextJson = GeneratedColumn<String>(
    'context_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _historicalWinRateMeta = const VerificationMeta(
    'historicalWinRate',
  );
  @override
  late final GeneratedColumn<double> historicalWinRate =
      GeneratedColumn<double>(
        'historical_win_rate',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _historicalSampleCountMeta =
      const VerificationMeta('historicalSampleCount');
  @override
  late final GeneratedColumn<int> historicalSampleCount = GeneratedColumn<int>(
    'historical_sample_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _detectedAtUtcMeta = const VerificationMeta(
    'detectedAtUtc',
  );
  @override
  late final GeneratedColumn<int> detectedAtUtc = GeneratedColumn<int>(
    'detected_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    instrumentId,
    timeframe,
    sourceTimestampUtc,
    patternName,
    direction,
    detectionRule,
    contextJson,
    historicalWinRate,
    historicalSampleCount,
    detectedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'detected_patterns';
  @override
  VerificationContext validateIntegrity(
    Insertable<DetectedPattern> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('instrument_id')) {
      context.handle(
        _instrumentIdMeta,
        instrumentId.isAcceptableOrUnknown(
          data['instrument_id']!,
          _instrumentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentIdMeta);
    }
    if (data.containsKey('timeframe')) {
      context.handle(
        _timeframeMeta,
        timeframe.isAcceptableOrUnknown(data['timeframe']!, _timeframeMeta),
      );
    } else if (isInserting) {
      context.missing(_timeframeMeta);
    }
    if (data.containsKey('source_timestamp_utc')) {
      context.handle(
        _sourceTimestampUtcMeta,
        sourceTimestampUtc.isAcceptableOrUnknown(
          data['source_timestamp_utc']!,
          _sourceTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceTimestampUtcMeta);
    }
    if (data.containsKey('pattern_name')) {
      context.handle(
        _patternNameMeta,
        patternName.isAcceptableOrUnknown(
          data['pattern_name']!,
          _patternNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_patternNameMeta);
    }
    if (data.containsKey('direction')) {
      context.handle(
        _directionMeta,
        direction.isAcceptableOrUnknown(data['direction']!, _directionMeta),
      );
    } else if (isInserting) {
      context.missing(_directionMeta);
    }
    if (data.containsKey('detection_rule')) {
      context.handle(
        _detectionRuleMeta,
        detectionRule.isAcceptableOrUnknown(
          data['detection_rule']!,
          _detectionRuleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_detectionRuleMeta);
    }
    if (data.containsKey('context_json')) {
      context.handle(
        _contextJsonMeta,
        contextJson.isAcceptableOrUnknown(
          data['context_json']!,
          _contextJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contextJsonMeta);
    }
    if (data.containsKey('historical_win_rate')) {
      context.handle(
        _historicalWinRateMeta,
        historicalWinRate.isAcceptableOrUnknown(
          data['historical_win_rate']!,
          _historicalWinRateMeta,
        ),
      );
    }
    if (data.containsKey('historical_sample_count')) {
      context.handle(
        _historicalSampleCountMeta,
        historicalSampleCount.isAcceptableOrUnknown(
          data['historical_sample_count']!,
          _historicalSampleCountMeta,
        ),
      );
    }
    if (data.containsKey('detected_at_utc')) {
      context.handle(
        _detectedAtUtcMeta,
        detectedAtUtc.isAcceptableOrUnknown(
          data['detected_at_utc']!,
          _detectedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_detectedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DetectedPattern map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DetectedPattern(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      instrumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}instrument_id'],
      )!,
      timeframe: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timeframe'],
      )!,
      sourceTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_timestamp_utc'],
      )!,
      patternName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pattern_name'],
      )!,
      direction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direction'],
      )!,
      detectionRule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detection_rule'],
      )!,
      contextJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}context_json'],
      )!,
      historicalWinRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}historical_win_rate'],
      ),
      historicalSampleCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}historical_sample_count'],
      ),
      detectedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}detected_at_utc'],
      )!,
    );
  }

  @override
  $DetectedPatternsTable createAlias(String alias) {
    return $DetectedPatternsTable(attachedDatabase, alias);
  }
}

class DetectedPattern extends DataClass implements Insertable<DetectedPattern> {
  final int id;
  final int instrumentId;
  final String timeframe;
  final int sourceTimestampUtc;
  final String patternName;
  final String direction;
  final String detectionRule;
  final String contextJson;
  final double? historicalWinRate;
  final int? historicalSampleCount;
  final int detectedAtUtc;
  const DetectedPattern({
    required this.id,
    required this.instrumentId,
    required this.timeframe,
    required this.sourceTimestampUtc,
    required this.patternName,
    required this.direction,
    required this.detectionRule,
    required this.contextJson,
    this.historicalWinRate,
    this.historicalSampleCount,
    required this.detectedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['instrument_id'] = Variable<int>(instrumentId);
    map['timeframe'] = Variable<String>(timeframe);
    map['source_timestamp_utc'] = Variable<int>(sourceTimestampUtc);
    map['pattern_name'] = Variable<String>(patternName);
    map['direction'] = Variable<String>(direction);
    map['detection_rule'] = Variable<String>(detectionRule);
    map['context_json'] = Variable<String>(contextJson);
    if (!nullToAbsent || historicalWinRate != null) {
      map['historical_win_rate'] = Variable<double>(historicalWinRate);
    }
    if (!nullToAbsent || historicalSampleCount != null) {
      map['historical_sample_count'] = Variable<int>(historicalSampleCount);
    }
    map['detected_at_utc'] = Variable<int>(detectedAtUtc);
    return map;
  }

  DetectedPatternsCompanion toCompanion(bool nullToAbsent) {
    return DetectedPatternsCompanion(
      id: Value(id),
      instrumentId: Value(instrumentId),
      timeframe: Value(timeframe),
      sourceTimestampUtc: Value(sourceTimestampUtc),
      patternName: Value(patternName),
      direction: Value(direction),
      detectionRule: Value(detectionRule),
      contextJson: Value(contextJson),
      historicalWinRate: historicalWinRate == null && nullToAbsent
          ? const Value.absent()
          : Value(historicalWinRate),
      historicalSampleCount: historicalSampleCount == null && nullToAbsent
          ? const Value.absent()
          : Value(historicalSampleCount),
      detectedAtUtc: Value(detectedAtUtc),
    );
  }

  factory DetectedPattern.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DetectedPattern(
      id: serializer.fromJson<int>(json['id']),
      instrumentId: serializer.fromJson<int>(json['instrumentId']),
      timeframe: serializer.fromJson<String>(json['timeframe']),
      sourceTimestampUtc: serializer.fromJson<int>(json['sourceTimestampUtc']),
      patternName: serializer.fromJson<String>(json['patternName']),
      direction: serializer.fromJson<String>(json['direction']),
      detectionRule: serializer.fromJson<String>(json['detectionRule']),
      contextJson: serializer.fromJson<String>(json['contextJson']),
      historicalWinRate: serializer.fromJson<double?>(
        json['historicalWinRate'],
      ),
      historicalSampleCount: serializer.fromJson<int?>(
        json['historicalSampleCount'],
      ),
      detectedAtUtc: serializer.fromJson<int>(json['detectedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'instrumentId': serializer.toJson<int>(instrumentId),
      'timeframe': serializer.toJson<String>(timeframe),
      'sourceTimestampUtc': serializer.toJson<int>(sourceTimestampUtc),
      'patternName': serializer.toJson<String>(patternName),
      'direction': serializer.toJson<String>(direction),
      'detectionRule': serializer.toJson<String>(detectionRule),
      'contextJson': serializer.toJson<String>(contextJson),
      'historicalWinRate': serializer.toJson<double?>(historicalWinRate),
      'historicalSampleCount': serializer.toJson<int?>(historicalSampleCount),
      'detectedAtUtc': serializer.toJson<int>(detectedAtUtc),
    };
  }

  DetectedPattern copyWith({
    int? id,
    int? instrumentId,
    String? timeframe,
    int? sourceTimestampUtc,
    String? patternName,
    String? direction,
    String? detectionRule,
    String? contextJson,
    Value<double?> historicalWinRate = const Value.absent(),
    Value<int?> historicalSampleCount = const Value.absent(),
    int? detectedAtUtc,
  }) => DetectedPattern(
    id: id ?? this.id,
    instrumentId: instrumentId ?? this.instrumentId,
    timeframe: timeframe ?? this.timeframe,
    sourceTimestampUtc: sourceTimestampUtc ?? this.sourceTimestampUtc,
    patternName: patternName ?? this.patternName,
    direction: direction ?? this.direction,
    detectionRule: detectionRule ?? this.detectionRule,
    contextJson: contextJson ?? this.contextJson,
    historicalWinRate: historicalWinRate.present
        ? historicalWinRate.value
        : this.historicalWinRate,
    historicalSampleCount: historicalSampleCount.present
        ? historicalSampleCount.value
        : this.historicalSampleCount,
    detectedAtUtc: detectedAtUtc ?? this.detectedAtUtc,
  );
  DetectedPattern copyWithCompanion(DetectedPatternsCompanion data) {
    return DetectedPattern(
      id: data.id.present ? data.id.value : this.id,
      instrumentId: data.instrumentId.present
          ? data.instrumentId.value
          : this.instrumentId,
      timeframe: data.timeframe.present ? data.timeframe.value : this.timeframe,
      sourceTimestampUtc: data.sourceTimestampUtc.present
          ? data.sourceTimestampUtc.value
          : this.sourceTimestampUtc,
      patternName: data.patternName.present
          ? data.patternName.value
          : this.patternName,
      direction: data.direction.present ? data.direction.value : this.direction,
      detectionRule: data.detectionRule.present
          ? data.detectionRule.value
          : this.detectionRule,
      contextJson: data.contextJson.present
          ? data.contextJson.value
          : this.contextJson,
      historicalWinRate: data.historicalWinRate.present
          ? data.historicalWinRate.value
          : this.historicalWinRate,
      historicalSampleCount: data.historicalSampleCount.present
          ? data.historicalSampleCount.value
          : this.historicalSampleCount,
      detectedAtUtc: data.detectedAtUtc.present
          ? data.detectedAtUtc.value
          : this.detectedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DetectedPattern(')
          ..write('id: $id, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('timeframe: $timeframe, ')
          ..write('sourceTimestampUtc: $sourceTimestampUtc, ')
          ..write('patternName: $patternName, ')
          ..write('direction: $direction, ')
          ..write('detectionRule: $detectionRule, ')
          ..write('contextJson: $contextJson, ')
          ..write('historicalWinRate: $historicalWinRate, ')
          ..write('historicalSampleCount: $historicalSampleCount, ')
          ..write('detectedAtUtc: $detectedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    instrumentId,
    timeframe,
    sourceTimestampUtc,
    patternName,
    direction,
    detectionRule,
    contextJson,
    historicalWinRate,
    historicalSampleCount,
    detectedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DetectedPattern &&
          other.id == this.id &&
          other.instrumentId == this.instrumentId &&
          other.timeframe == this.timeframe &&
          other.sourceTimestampUtc == this.sourceTimestampUtc &&
          other.patternName == this.patternName &&
          other.direction == this.direction &&
          other.detectionRule == this.detectionRule &&
          other.contextJson == this.contextJson &&
          other.historicalWinRate == this.historicalWinRate &&
          other.historicalSampleCount == this.historicalSampleCount &&
          other.detectedAtUtc == this.detectedAtUtc);
}

class DetectedPatternsCompanion extends UpdateCompanion<DetectedPattern> {
  final Value<int> id;
  final Value<int> instrumentId;
  final Value<String> timeframe;
  final Value<int> sourceTimestampUtc;
  final Value<String> patternName;
  final Value<String> direction;
  final Value<String> detectionRule;
  final Value<String> contextJson;
  final Value<double?> historicalWinRate;
  final Value<int?> historicalSampleCount;
  final Value<int> detectedAtUtc;
  const DetectedPatternsCompanion({
    this.id = const Value.absent(),
    this.instrumentId = const Value.absent(),
    this.timeframe = const Value.absent(),
    this.sourceTimestampUtc = const Value.absent(),
    this.patternName = const Value.absent(),
    this.direction = const Value.absent(),
    this.detectionRule = const Value.absent(),
    this.contextJson = const Value.absent(),
    this.historicalWinRate = const Value.absent(),
    this.historicalSampleCount = const Value.absent(),
    this.detectedAtUtc = const Value.absent(),
  });
  DetectedPatternsCompanion.insert({
    this.id = const Value.absent(),
    required int instrumentId,
    required String timeframe,
    required int sourceTimestampUtc,
    required String patternName,
    required String direction,
    required String detectionRule,
    required String contextJson,
    this.historicalWinRate = const Value.absent(),
    this.historicalSampleCount = const Value.absent(),
    required int detectedAtUtc,
  }) : instrumentId = Value(instrumentId),
       timeframe = Value(timeframe),
       sourceTimestampUtc = Value(sourceTimestampUtc),
       patternName = Value(patternName),
       direction = Value(direction),
       detectionRule = Value(detectionRule),
       contextJson = Value(contextJson),
       detectedAtUtc = Value(detectedAtUtc);
  static Insertable<DetectedPattern> custom({
    Expression<int>? id,
    Expression<int>? instrumentId,
    Expression<String>? timeframe,
    Expression<int>? sourceTimestampUtc,
    Expression<String>? patternName,
    Expression<String>? direction,
    Expression<String>? detectionRule,
    Expression<String>? contextJson,
    Expression<double>? historicalWinRate,
    Expression<int>? historicalSampleCount,
    Expression<int>? detectedAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (instrumentId != null) 'instrument_id': instrumentId,
      if (timeframe != null) 'timeframe': timeframe,
      if (sourceTimestampUtc != null)
        'source_timestamp_utc': sourceTimestampUtc,
      if (patternName != null) 'pattern_name': patternName,
      if (direction != null) 'direction': direction,
      if (detectionRule != null) 'detection_rule': detectionRule,
      if (contextJson != null) 'context_json': contextJson,
      if (historicalWinRate != null) 'historical_win_rate': historicalWinRate,
      if (historicalSampleCount != null)
        'historical_sample_count': historicalSampleCount,
      if (detectedAtUtc != null) 'detected_at_utc': detectedAtUtc,
    });
  }

  DetectedPatternsCompanion copyWith({
    Value<int>? id,
    Value<int>? instrumentId,
    Value<String>? timeframe,
    Value<int>? sourceTimestampUtc,
    Value<String>? patternName,
    Value<String>? direction,
    Value<String>? detectionRule,
    Value<String>? contextJson,
    Value<double?>? historicalWinRate,
    Value<int?>? historicalSampleCount,
    Value<int>? detectedAtUtc,
  }) {
    return DetectedPatternsCompanion(
      id: id ?? this.id,
      instrumentId: instrumentId ?? this.instrumentId,
      timeframe: timeframe ?? this.timeframe,
      sourceTimestampUtc: sourceTimestampUtc ?? this.sourceTimestampUtc,
      patternName: patternName ?? this.patternName,
      direction: direction ?? this.direction,
      detectionRule: detectionRule ?? this.detectionRule,
      contextJson: contextJson ?? this.contextJson,
      historicalWinRate: historicalWinRate ?? this.historicalWinRate,
      historicalSampleCount:
          historicalSampleCount ?? this.historicalSampleCount,
      detectedAtUtc: detectedAtUtc ?? this.detectedAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (instrumentId.present) {
      map['instrument_id'] = Variable<int>(instrumentId.value);
    }
    if (timeframe.present) {
      map['timeframe'] = Variable<String>(timeframe.value);
    }
    if (sourceTimestampUtc.present) {
      map['source_timestamp_utc'] = Variable<int>(sourceTimestampUtc.value);
    }
    if (patternName.present) {
      map['pattern_name'] = Variable<String>(patternName.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (detectionRule.present) {
      map['detection_rule'] = Variable<String>(detectionRule.value);
    }
    if (contextJson.present) {
      map['context_json'] = Variable<String>(contextJson.value);
    }
    if (historicalWinRate.present) {
      map['historical_win_rate'] = Variable<double>(historicalWinRate.value);
    }
    if (historicalSampleCount.present) {
      map['historical_sample_count'] = Variable<int>(
        historicalSampleCount.value,
      );
    }
    if (detectedAtUtc.present) {
      map['detected_at_utc'] = Variable<int>(detectedAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DetectedPatternsCompanion(')
          ..write('id: $id, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('timeframe: $timeframe, ')
          ..write('sourceTimestampUtc: $sourceTimestampUtc, ')
          ..write('patternName: $patternName, ')
          ..write('direction: $direction, ')
          ..write('detectionRule: $detectionRule, ')
          ..write('contextJson: $contextJson, ')
          ..write('historicalWinRate: $historicalWinRate, ')
          ..write('historicalSampleCount: $historicalSampleCount, ')
          ..write('detectedAtUtc: $detectedAtUtc')
          ..write(')'))
        .toString();
  }
}

class $MarketStructureObservationsTable extends MarketStructureObservations
    with
        TableInfo<
          $MarketStructureObservationsTable,
          MarketStructureObservation
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MarketStructureObservationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _instrumentIdMeta = const VerificationMeta(
    'instrumentId',
  );
  @override
  late final GeneratedColumn<int> instrumentId = GeneratedColumn<int>(
    'instrument_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES instruments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _timeframeMeta = const VerificationMeta(
    'timeframe',
  );
  @override
  late final GeneratedColumn<String> timeframe = GeneratedColumn<String>(
    'timeframe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTimestampUtcMeta =
      const VerificationMeta('sourceTimestampUtc');
  @override
  late final GeneratedColumn<int> sourceTimestampUtc = GeneratedColumn<int>(
    'source_timestamp_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _structureTypeMeta = const VerificationMeta(
    'structureType',
  );
  @override
  late final GeneratedColumn<String> structureType = GeneratedColumn<String>(
    'structure_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _directionMeta = const VerificationMeta(
    'direction',
  );
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
    'direction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceLevelMeta = const VerificationMeta(
    'priceLevel',
  );
  @override
  late final GeneratedColumn<double> priceLevel = GeneratedColumn<double>(
    'price_level',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceLevelHighMeta = const VerificationMeta(
    'priceLevelHigh',
  );
  @override
  late final GeneratedColumn<double> priceLevelHigh = GeneratedColumn<double>(
    'price_level_high',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priceLevelLowMeta = const VerificationMeta(
    'priceLevelLow',
  );
  @override
  late final GeneratedColumn<double> priceLevelLow = GeneratedColumn<double>(
    'price_level_low',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _detectionRuleMeta = const VerificationMeta(
    'detectionRule',
  );
  @override
  late final GeneratedColumn<String> detectionRule = GeneratedColumn<String>(
    'detection_rule',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _evidenceMeta = const VerificationMeta(
    'evidence',
  );
  @override
  late final GeneratedColumn<String> evidence = GeneratedColumn<String>(
    'evidence',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invalidationConditionMeta =
      const VerificationMeta('invalidationCondition');
  @override
  late final GeneratedColumn<String> invalidationCondition =
      GeneratedColumn<String>(
        'invalidation_condition',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _confidenceMethodologyMeta =
      const VerificationMeta('confidenceMethodology');
  @override
  late final GeneratedColumn<String> confidenceMethodology =
      GeneratedColumn<String>(
        'confidence_methodology',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _detectedAtUtcMeta = const VerificationMeta(
    'detectedAtUtc',
  );
  @override
  late final GeneratedColumn<int> detectedAtUtc = GeneratedColumn<int>(
    'detected_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    instrumentId,
    timeframe,
    sourceTimestampUtc,
    structureType,
    direction,
    priceLevel,
    priceLevelHigh,
    priceLevelLow,
    detectionRule,
    evidence,
    invalidationCondition,
    confidenceMethodology,
    detectedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'market_structure_observations';
  @override
  VerificationContext validateIntegrity(
    Insertable<MarketStructureObservation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('instrument_id')) {
      context.handle(
        _instrumentIdMeta,
        instrumentId.isAcceptableOrUnknown(
          data['instrument_id']!,
          _instrumentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentIdMeta);
    }
    if (data.containsKey('timeframe')) {
      context.handle(
        _timeframeMeta,
        timeframe.isAcceptableOrUnknown(data['timeframe']!, _timeframeMeta),
      );
    } else if (isInserting) {
      context.missing(_timeframeMeta);
    }
    if (data.containsKey('source_timestamp_utc')) {
      context.handle(
        _sourceTimestampUtcMeta,
        sourceTimestampUtc.isAcceptableOrUnknown(
          data['source_timestamp_utc']!,
          _sourceTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceTimestampUtcMeta);
    }
    if (data.containsKey('structure_type')) {
      context.handle(
        _structureTypeMeta,
        structureType.isAcceptableOrUnknown(
          data['structure_type']!,
          _structureTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_structureTypeMeta);
    }
    if (data.containsKey('direction')) {
      context.handle(
        _directionMeta,
        direction.isAcceptableOrUnknown(data['direction']!, _directionMeta),
      );
    } else if (isInserting) {
      context.missing(_directionMeta);
    }
    if (data.containsKey('price_level')) {
      context.handle(
        _priceLevelMeta,
        priceLevel.isAcceptableOrUnknown(data['price_level']!, _priceLevelMeta),
      );
    } else if (isInserting) {
      context.missing(_priceLevelMeta);
    }
    if (data.containsKey('price_level_high')) {
      context.handle(
        _priceLevelHighMeta,
        priceLevelHigh.isAcceptableOrUnknown(
          data['price_level_high']!,
          _priceLevelHighMeta,
        ),
      );
    }
    if (data.containsKey('price_level_low')) {
      context.handle(
        _priceLevelLowMeta,
        priceLevelLow.isAcceptableOrUnknown(
          data['price_level_low']!,
          _priceLevelLowMeta,
        ),
      );
    }
    if (data.containsKey('detection_rule')) {
      context.handle(
        _detectionRuleMeta,
        detectionRule.isAcceptableOrUnknown(
          data['detection_rule']!,
          _detectionRuleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_detectionRuleMeta);
    }
    if (data.containsKey('evidence')) {
      context.handle(
        _evidenceMeta,
        evidence.isAcceptableOrUnknown(data['evidence']!, _evidenceMeta),
      );
    } else if (isInserting) {
      context.missing(_evidenceMeta);
    }
    if (data.containsKey('invalidation_condition')) {
      context.handle(
        _invalidationConditionMeta,
        invalidationCondition.isAcceptableOrUnknown(
          data['invalidation_condition']!,
          _invalidationConditionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_invalidationConditionMeta);
    }
    if (data.containsKey('confidence_methodology')) {
      context.handle(
        _confidenceMethodologyMeta,
        confidenceMethodology.isAcceptableOrUnknown(
          data['confidence_methodology']!,
          _confidenceMethodologyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_confidenceMethodologyMeta);
    }
    if (data.containsKey('detected_at_utc')) {
      context.handle(
        _detectedAtUtcMeta,
        detectedAtUtc.isAcceptableOrUnknown(
          data['detected_at_utc']!,
          _detectedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_detectedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MarketStructureObservation map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MarketStructureObservation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      instrumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}instrument_id'],
      )!,
      timeframe: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timeframe'],
      )!,
      sourceTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_timestamp_utc'],
      )!,
      structureType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}structure_type'],
      )!,
      direction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direction'],
      )!,
      priceLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price_level'],
      )!,
      priceLevelHigh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price_level_high'],
      ),
      priceLevelLow: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price_level_low'],
      ),
      detectionRule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detection_rule'],
      )!,
      evidence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evidence'],
      )!,
      invalidationCondition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invalidation_condition'],
      )!,
      confidenceMethodology: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confidence_methodology'],
      )!,
      detectedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}detected_at_utc'],
      )!,
    );
  }

  @override
  $MarketStructureObservationsTable createAlias(String alias) {
    return $MarketStructureObservationsTable(attachedDatabase, alias);
  }
}

class MarketStructureObservation extends DataClass
    implements Insertable<MarketStructureObservation> {
  final int id;
  final int instrumentId;
  final String timeframe;
  final int sourceTimestampUtc;
  final String structureType;
  final String direction;
  final double priceLevel;
  final double? priceLevelHigh;
  final double? priceLevelLow;
  final String detectionRule;
  final String evidence;
  final String invalidationCondition;
  final String confidenceMethodology;
  final int detectedAtUtc;
  const MarketStructureObservation({
    required this.id,
    required this.instrumentId,
    required this.timeframe,
    required this.sourceTimestampUtc,
    required this.structureType,
    required this.direction,
    required this.priceLevel,
    this.priceLevelHigh,
    this.priceLevelLow,
    required this.detectionRule,
    required this.evidence,
    required this.invalidationCondition,
    required this.confidenceMethodology,
    required this.detectedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['instrument_id'] = Variable<int>(instrumentId);
    map['timeframe'] = Variable<String>(timeframe);
    map['source_timestamp_utc'] = Variable<int>(sourceTimestampUtc);
    map['structure_type'] = Variable<String>(structureType);
    map['direction'] = Variable<String>(direction);
    map['price_level'] = Variable<double>(priceLevel);
    if (!nullToAbsent || priceLevelHigh != null) {
      map['price_level_high'] = Variable<double>(priceLevelHigh);
    }
    if (!nullToAbsent || priceLevelLow != null) {
      map['price_level_low'] = Variable<double>(priceLevelLow);
    }
    map['detection_rule'] = Variable<String>(detectionRule);
    map['evidence'] = Variable<String>(evidence);
    map['invalidation_condition'] = Variable<String>(invalidationCondition);
    map['confidence_methodology'] = Variable<String>(confidenceMethodology);
    map['detected_at_utc'] = Variable<int>(detectedAtUtc);
    return map;
  }

  MarketStructureObservationsCompanion toCompanion(bool nullToAbsent) {
    return MarketStructureObservationsCompanion(
      id: Value(id),
      instrumentId: Value(instrumentId),
      timeframe: Value(timeframe),
      sourceTimestampUtc: Value(sourceTimestampUtc),
      structureType: Value(structureType),
      direction: Value(direction),
      priceLevel: Value(priceLevel),
      priceLevelHigh: priceLevelHigh == null && nullToAbsent
          ? const Value.absent()
          : Value(priceLevelHigh),
      priceLevelLow: priceLevelLow == null && nullToAbsent
          ? const Value.absent()
          : Value(priceLevelLow),
      detectionRule: Value(detectionRule),
      evidence: Value(evidence),
      invalidationCondition: Value(invalidationCondition),
      confidenceMethodology: Value(confidenceMethodology),
      detectedAtUtc: Value(detectedAtUtc),
    );
  }

  factory MarketStructureObservation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MarketStructureObservation(
      id: serializer.fromJson<int>(json['id']),
      instrumentId: serializer.fromJson<int>(json['instrumentId']),
      timeframe: serializer.fromJson<String>(json['timeframe']),
      sourceTimestampUtc: serializer.fromJson<int>(json['sourceTimestampUtc']),
      structureType: serializer.fromJson<String>(json['structureType']),
      direction: serializer.fromJson<String>(json['direction']),
      priceLevel: serializer.fromJson<double>(json['priceLevel']),
      priceLevelHigh: serializer.fromJson<double?>(json['priceLevelHigh']),
      priceLevelLow: serializer.fromJson<double?>(json['priceLevelLow']),
      detectionRule: serializer.fromJson<String>(json['detectionRule']),
      evidence: serializer.fromJson<String>(json['evidence']),
      invalidationCondition: serializer.fromJson<String>(
        json['invalidationCondition'],
      ),
      confidenceMethodology: serializer.fromJson<String>(
        json['confidenceMethodology'],
      ),
      detectedAtUtc: serializer.fromJson<int>(json['detectedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'instrumentId': serializer.toJson<int>(instrumentId),
      'timeframe': serializer.toJson<String>(timeframe),
      'sourceTimestampUtc': serializer.toJson<int>(sourceTimestampUtc),
      'structureType': serializer.toJson<String>(structureType),
      'direction': serializer.toJson<String>(direction),
      'priceLevel': serializer.toJson<double>(priceLevel),
      'priceLevelHigh': serializer.toJson<double?>(priceLevelHigh),
      'priceLevelLow': serializer.toJson<double?>(priceLevelLow),
      'detectionRule': serializer.toJson<String>(detectionRule),
      'evidence': serializer.toJson<String>(evidence),
      'invalidationCondition': serializer.toJson<String>(invalidationCondition),
      'confidenceMethodology': serializer.toJson<String>(confidenceMethodology),
      'detectedAtUtc': serializer.toJson<int>(detectedAtUtc),
    };
  }

  MarketStructureObservation copyWith({
    int? id,
    int? instrumentId,
    String? timeframe,
    int? sourceTimestampUtc,
    String? structureType,
    String? direction,
    double? priceLevel,
    Value<double?> priceLevelHigh = const Value.absent(),
    Value<double?> priceLevelLow = const Value.absent(),
    String? detectionRule,
    String? evidence,
    String? invalidationCondition,
    String? confidenceMethodology,
    int? detectedAtUtc,
  }) => MarketStructureObservation(
    id: id ?? this.id,
    instrumentId: instrumentId ?? this.instrumentId,
    timeframe: timeframe ?? this.timeframe,
    sourceTimestampUtc: sourceTimestampUtc ?? this.sourceTimestampUtc,
    structureType: structureType ?? this.structureType,
    direction: direction ?? this.direction,
    priceLevel: priceLevel ?? this.priceLevel,
    priceLevelHigh: priceLevelHigh.present
        ? priceLevelHigh.value
        : this.priceLevelHigh,
    priceLevelLow: priceLevelLow.present
        ? priceLevelLow.value
        : this.priceLevelLow,
    detectionRule: detectionRule ?? this.detectionRule,
    evidence: evidence ?? this.evidence,
    invalidationCondition: invalidationCondition ?? this.invalidationCondition,
    confidenceMethodology: confidenceMethodology ?? this.confidenceMethodology,
    detectedAtUtc: detectedAtUtc ?? this.detectedAtUtc,
  );
  MarketStructureObservation copyWithCompanion(
    MarketStructureObservationsCompanion data,
  ) {
    return MarketStructureObservation(
      id: data.id.present ? data.id.value : this.id,
      instrumentId: data.instrumentId.present
          ? data.instrumentId.value
          : this.instrumentId,
      timeframe: data.timeframe.present ? data.timeframe.value : this.timeframe,
      sourceTimestampUtc: data.sourceTimestampUtc.present
          ? data.sourceTimestampUtc.value
          : this.sourceTimestampUtc,
      structureType: data.structureType.present
          ? data.structureType.value
          : this.structureType,
      direction: data.direction.present ? data.direction.value : this.direction,
      priceLevel: data.priceLevel.present
          ? data.priceLevel.value
          : this.priceLevel,
      priceLevelHigh: data.priceLevelHigh.present
          ? data.priceLevelHigh.value
          : this.priceLevelHigh,
      priceLevelLow: data.priceLevelLow.present
          ? data.priceLevelLow.value
          : this.priceLevelLow,
      detectionRule: data.detectionRule.present
          ? data.detectionRule.value
          : this.detectionRule,
      evidence: data.evidence.present ? data.evidence.value : this.evidence,
      invalidationCondition: data.invalidationCondition.present
          ? data.invalidationCondition.value
          : this.invalidationCondition,
      confidenceMethodology: data.confidenceMethodology.present
          ? data.confidenceMethodology.value
          : this.confidenceMethodology,
      detectedAtUtc: data.detectedAtUtc.present
          ? data.detectedAtUtc.value
          : this.detectedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MarketStructureObservation(')
          ..write('id: $id, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('timeframe: $timeframe, ')
          ..write('sourceTimestampUtc: $sourceTimestampUtc, ')
          ..write('structureType: $structureType, ')
          ..write('direction: $direction, ')
          ..write('priceLevel: $priceLevel, ')
          ..write('priceLevelHigh: $priceLevelHigh, ')
          ..write('priceLevelLow: $priceLevelLow, ')
          ..write('detectionRule: $detectionRule, ')
          ..write('evidence: $evidence, ')
          ..write('invalidationCondition: $invalidationCondition, ')
          ..write('confidenceMethodology: $confidenceMethodology, ')
          ..write('detectedAtUtc: $detectedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    instrumentId,
    timeframe,
    sourceTimestampUtc,
    structureType,
    direction,
    priceLevel,
    priceLevelHigh,
    priceLevelLow,
    detectionRule,
    evidence,
    invalidationCondition,
    confidenceMethodology,
    detectedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MarketStructureObservation &&
          other.id == this.id &&
          other.instrumentId == this.instrumentId &&
          other.timeframe == this.timeframe &&
          other.sourceTimestampUtc == this.sourceTimestampUtc &&
          other.structureType == this.structureType &&
          other.direction == this.direction &&
          other.priceLevel == this.priceLevel &&
          other.priceLevelHigh == this.priceLevelHigh &&
          other.priceLevelLow == this.priceLevelLow &&
          other.detectionRule == this.detectionRule &&
          other.evidence == this.evidence &&
          other.invalidationCondition == this.invalidationCondition &&
          other.confidenceMethodology == this.confidenceMethodology &&
          other.detectedAtUtc == this.detectedAtUtc);
}

class MarketStructureObservationsCompanion
    extends UpdateCompanion<MarketStructureObservation> {
  final Value<int> id;
  final Value<int> instrumentId;
  final Value<String> timeframe;
  final Value<int> sourceTimestampUtc;
  final Value<String> structureType;
  final Value<String> direction;
  final Value<double> priceLevel;
  final Value<double?> priceLevelHigh;
  final Value<double?> priceLevelLow;
  final Value<String> detectionRule;
  final Value<String> evidence;
  final Value<String> invalidationCondition;
  final Value<String> confidenceMethodology;
  final Value<int> detectedAtUtc;
  const MarketStructureObservationsCompanion({
    this.id = const Value.absent(),
    this.instrumentId = const Value.absent(),
    this.timeframe = const Value.absent(),
    this.sourceTimestampUtc = const Value.absent(),
    this.structureType = const Value.absent(),
    this.direction = const Value.absent(),
    this.priceLevel = const Value.absent(),
    this.priceLevelHigh = const Value.absent(),
    this.priceLevelLow = const Value.absent(),
    this.detectionRule = const Value.absent(),
    this.evidence = const Value.absent(),
    this.invalidationCondition = const Value.absent(),
    this.confidenceMethodology = const Value.absent(),
    this.detectedAtUtc = const Value.absent(),
  });
  MarketStructureObservationsCompanion.insert({
    this.id = const Value.absent(),
    required int instrumentId,
    required String timeframe,
    required int sourceTimestampUtc,
    required String structureType,
    required String direction,
    required double priceLevel,
    this.priceLevelHigh = const Value.absent(),
    this.priceLevelLow = const Value.absent(),
    required String detectionRule,
    required String evidence,
    required String invalidationCondition,
    required String confidenceMethodology,
    required int detectedAtUtc,
  }) : instrumentId = Value(instrumentId),
       timeframe = Value(timeframe),
       sourceTimestampUtc = Value(sourceTimestampUtc),
       structureType = Value(structureType),
       direction = Value(direction),
       priceLevel = Value(priceLevel),
       detectionRule = Value(detectionRule),
       evidence = Value(evidence),
       invalidationCondition = Value(invalidationCondition),
       confidenceMethodology = Value(confidenceMethodology),
       detectedAtUtc = Value(detectedAtUtc);
  static Insertable<MarketStructureObservation> custom({
    Expression<int>? id,
    Expression<int>? instrumentId,
    Expression<String>? timeframe,
    Expression<int>? sourceTimestampUtc,
    Expression<String>? structureType,
    Expression<String>? direction,
    Expression<double>? priceLevel,
    Expression<double>? priceLevelHigh,
    Expression<double>? priceLevelLow,
    Expression<String>? detectionRule,
    Expression<String>? evidence,
    Expression<String>? invalidationCondition,
    Expression<String>? confidenceMethodology,
    Expression<int>? detectedAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (instrumentId != null) 'instrument_id': instrumentId,
      if (timeframe != null) 'timeframe': timeframe,
      if (sourceTimestampUtc != null)
        'source_timestamp_utc': sourceTimestampUtc,
      if (structureType != null) 'structure_type': structureType,
      if (direction != null) 'direction': direction,
      if (priceLevel != null) 'price_level': priceLevel,
      if (priceLevelHigh != null) 'price_level_high': priceLevelHigh,
      if (priceLevelLow != null) 'price_level_low': priceLevelLow,
      if (detectionRule != null) 'detection_rule': detectionRule,
      if (evidence != null) 'evidence': evidence,
      if (invalidationCondition != null)
        'invalidation_condition': invalidationCondition,
      if (confidenceMethodology != null)
        'confidence_methodology': confidenceMethodology,
      if (detectedAtUtc != null) 'detected_at_utc': detectedAtUtc,
    });
  }

  MarketStructureObservationsCompanion copyWith({
    Value<int>? id,
    Value<int>? instrumentId,
    Value<String>? timeframe,
    Value<int>? sourceTimestampUtc,
    Value<String>? structureType,
    Value<String>? direction,
    Value<double>? priceLevel,
    Value<double?>? priceLevelHigh,
    Value<double?>? priceLevelLow,
    Value<String>? detectionRule,
    Value<String>? evidence,
    Value<String>? invalidationCondition,
    Value<String>? confidenceMethodology,
    Value<int>? detectedAtUtc,
  }) {
    return MarketStructureObservationsCompanion(
      id: id ?? this.id,
      instrumentId: instrumentId ?? this.instrumentId,
      timeframe: timeframe ?? this.timeframe,
      sourceTimestampUtc: sourceTimestampUtc ?? this.sourceTimestampUtc,
      structureType: structureType ?? this.structureType,
      direction: direction ?? this.direction,
      priceLevel: priceLevel ?? this.priceLevel,
      priceLevelHigh: priceLevelHigh ?? this.priceLevelHigh,
      priceLevelLow: priceLevelLow ?? this.priceLevelLow,
      detectionRule: detectionRule ?? this.detectionRule,
      evidence: evidence ?? this.evidence,
      invalidationCondition:
          invalidationCondition ?? this.invalidationCondition,
      confidenceMethodology:
          confidenceMethodology ?? this.confidenceMethodology,
      detectedAtUtc: detectedAtUtc ?? this.detectedAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (instrumentId.present) {
      map['instrument_id'] = Variable<int>(instrumentId.value);
    }
    if (timeframe.present) {
      map['timeframe'] = Variable<String>(timeframe.value);
    }
    if (sourceTimestampUtc.present) {
      map['source_timestamp_utc'] = Variable<int>(sourceTimestampUtc.value);
    }
    if (structureType.present) {
      map['structure_type'] = Variable<String>(structureType.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (priceLevel.present) {
      map['price_level'] = Variable<double>(priceLevel.value);
    }
    if (priceLevelHigh.present) {
      map['price_level_high'] = Variable<double>(priceLevelHigh.value);
    }
    if (priceLevelLow.present) {
      map['price_level_low'] = Variable<double>(priceLevelLow.value);
    }
    if (detectionRule.present) {
      map['detection_rule'] = Variable<String>(detectionRule.value);
    }
    if (evidence.present) {
      map['evidence'] = Variable<String>(evidence.value);
    }
    if (invalidationCondition.present) {
      map['invalidation_condition'] = Variable<String>(
        invalidationCondition.value,
      );
    }
    if (confidenceMethodology.present) {
      map['confidence_methodology'] = Variable<String>(
        confidenceMethodology.value,
      );
    }
    if (detectedAtUtc.present) {
      map['detected_at_utc'] = Variable<int>(detectedAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MarketStructureObservationsCompanion(')
          ..write('id: $id, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('timeframe: $timeframe, ')
          ..write('sourceTimestampUtc: $sourceTimestampUtc, ')
          ..write('structureType: $structureType, ')
          ..write('direction: $direction, ')
          ..write('priceLevel: $priceLevel, ')
          ..write('priceLevelHigh: $priceLevelHigh, ')
          ..write('priceLevelLow: $priceLevelLow, ')
          ..write('detectionRule: $detectionRule, ')
          ..write('evidence: $evidence, ')
          ..write('invalidationCondition: $invalidationCondition, ')
          ..write('confidenceMethodology: $confidenceMethodology, ')
          ..write('detectedAtUtc: $detectedAtUtc')
          ..write(')'))
        .toString();
  }
}

class $EventsTable extends Events with TableInfo<$EventsTable, Event> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _publicationTimestampUtcMeta =
      const VerificationMeta('publicationTimestampUtc');
  @override
  late final GeneratedColumn<int> publicationTimestampUtc =
      GeneratedColumn<int>(
        'publication_timestamp_utc',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _eventTimestampUtcMeta = const VerificationMeta(
    'eventTimestampUtc',
  );
  @override
  late final GeneratedColumn<int> eventTimestampUtc = GeneratedColumn<int>(
    'event_timestamp_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedAtUtcMeta = const VerificationMeta(
    'importedAtUtc',
  );
  @override
  late final GeneratedColumn<int> importedAtUtc = GeneratedColumn<int>(
    'imported_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _affectedInstrumentsMeta =
      const VerificationMeta('affectedInstruments');
  @override
  late final GeneratedColumn<String> affectedInstruments =
      GeneratedColumn<String>(
        'affected_instruments',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _severityMeta = const VerificationMeta(
    'severity',
  );
  @override
  late final GeneratedColumn<String> severity = GeneratedColumn<String>(
    'severity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _verificationStatusMeta =
      const VerificationMeta('verificationStatus');
  @override
  late final GeneratedColumn<String> verificationStatus =
      GeneratedColumn<String>(
        'verification_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _impactHypothesisMeta = const VerificationMeta(
    'impactHypothesis',
  );
  @override
  late final GeneratedColumn<String> impactHypothesis = GeneratedColumn<String>(
    'impact_hypothesis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    category,
    source,
    publicationTimestampUtc,
    eventTimestampUtc,
    importedAtUtc,
    affectedInstruments,
    severity,
    description,
    verificationStatus,
    impactHypothesis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'events';
  @override
  VerificationContext validateIntegrity(
    Insertable<Event> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('publication_timestamp_utc')) {
      context.handle(
        _publicationTimestampUtcMeta,
        publicationTimestampUtc.isAcceptableOrUnknown(
          data['publication_timestamp_utc']!,
          _publicationTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_publicationTimestampUtcMeta);
    }
    if (data.containsKey('event_timestamp_utc')) {
      context.handle(
        _eventTimestampUtcMeta,
        eventTimestampUtc.isAcceptableOrUnknown(
          data['event_timestamp_utc']!,
          _eventTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_eventTimestampUtcMeta);
    }
    if (data.containsKey('imported_at_utc')) {
      context.handle(
        _importedAtUtcMeta,
        importedAtUtc.isAcceptableOrUnknown(
          data['imported_at_utc']!,
          _importedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedAtUtcMeta);
    }
    if (data.containsKey('affected_instruments')) {
      context.handle(
        _affectedInstrumentsMeta,
        affectedInstruments.isAcceptableOrUnknown(
          data['affected_instruments']!,
          _affectedInstrumentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_affectedInstrumentsMeta);
    }
    if (data.containsKey('severity')) {
      context.handle(
        _severityMeta,
        severity.isAcceptableOrUnknown(data['severity']!, _severityMeta),
      );
    } else if (isInserting) {
      context.missing(_severityMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('verification_status')) {
      context.handle(
        _verificationStatusMeta,
        verificationStatus.isAcceptableOrUnknown(
          data['verification_status']!,
          _verificationStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_verificationStatusMeta);
    }
    if (data.containsKey('impact_hypothesis')) {
      context.handle(
        _impactHypothesisMeta,
        impactHypothesis.isAcceptableOrUnknown(
          data['impact_hypothesis']!,
          _impactHypothesisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_impactHypothesisMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Event map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Event(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      publicationTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}publication_timestamp_utc'],
      )!,
      eventTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}event_timestamp_utc'],
      )!,
      importedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_at_utc'],
      )!,
      affectedInstruments: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}affected_instruments'],
      )!,
      severity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}severity'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      verificationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verification_status'],
      )!,
      impactHypothesis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}impact_hypothesis'],
      )!,
    );
  }

  @override
  $EventsTable createAlias(String alias) {
    return $EventsTable(attachedDatabase, alias);
  }
}

class Event extends DataClass implements Insertable<Event> {
  final int id;
  final String title;
  final String category;
  final String source;
  final int publicationTimestampUtc;
  final int eventTimestampUtc;
  final int importedAtUtc;
  final String affectedInstruments;
  final String severity;
  final String description;
  final String verificationStatus;
  final String impactHypothesis;
  const Event({
    required this.id,
    required this.title,
    required this.category,
    required this.source,
    required this.publicationTimestampUtc,
    required this.eventTimestampUtc,
    required this.importedAtUtc,
    required this.affectedInstruments,
    required this.severity,
    required this.description,
    required this.verificationStatus,
    required this.impactHypothesis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['source'] = Variable<String>(source);
    map['publication_timestamp_utc'] = Variable<int>(publicationTimestampUtc);
    map['event_timestamp_utc'] = Variable<int>(eventTimestampUtc);
    map['imported_at_utc'] = Variable<int>(importedAtUtc);
    map['affected_instruments'] = Variable<String>(affectedInstruments);
    map['severity'] = Variable<String>(severity);
    map['description'] = Variable<String>(description);
    map['verification_status'] = Variable<String>(verificationStatus);
    map['impact_hypothesis'] = Variable<String>(impactHypothesis);
    return map;
  }

  EventsCompanion toCompanion(bool nullToAbsent) {
    return EventsCompanion(
      id: Value(id),
      title: Value(title),
      category: Value(category),
      source: Value(source),
      publicationTimestampUtc: Value(publicationTimestampUtc),
      eventTimestampUtc: Value(eventTimestampUtc),
      importedAtUtc: Value(importedAtUtc),
      affectedInstruments: Value(affectedInstruments),
      severity: Value(severity),
      description: Value(description),
      verificationStatus: Value(verificationStatus),
      impactHypothesis: Value(impactHypothesis),
    );
  }

  factory Event.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Event(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      source: serializer.fromJson<String>(json['source']),
      publicationTimestampUtc: serializer.fromJson<int>(
        json['publicationTimestampUtc'],
      ),
      eventTimestampUtc: serializer.fromJson<int>(json['eventTimestampUtc']),
      importedAtUtc: serializer.fromJson<int>(json['importedAtUtc']),
      affectedInstruments: serializer.fromJson<String>(
        json['affectedInstruments'],
      ),
      severity: serializer.fromJson<String>(json['severity']),
      description: serializer.fromJson<String>(json['description']),
      verificationStatus: serializer.fromJson<String>(
        json['verificationStatus'],
      ),
      impactHypothesis: serializer.fromJson<String>(json['impactHypothesis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'source': serializer.toJson<String>(source),
      'publicationTimestampUtc': serializer.toJson<int>(
        publicationTimestampUtc,
      ),
      'eventTimestampUtc': serializer.toJson<int>(eventTimestampUtc),
      'importedAtUtc': serializer.toJson<int>(importedAtUtc),
      'affectedInstruments': serializer.toJson<String>(affectedInstruments),
      'severity': serializer.toJson<String>(severity),
      'description': serializer.toJson<String>(description),
      'verificationStatus': serializer.toJson<String>(verificationStatus),
      'impactHypothesis': serializer.toJson<String>(impactHypothesis),
    };
  }

  Event copyWith({
    int? id,
    String? title,
    String? category,
    String? source,
    int? publicationTimestampUtc,
    int? eventTimestampUtc,
    int? importedAtUtc,
    String? affectedInstruments,
    String? severity,
    String? description,
    String? verificationStatus,
    String? impactHypothesis,
  }) => Event(
    id: id ?? this.id,
    title: title ?? this.title,
    category: category ?? this.category,
    source: source ?? this.source,
    publicationTimestampUtc:
        publicationTimestampUtc ?? this.publicationTimestampUtc,
    eventTimestampUtc: eventTimestampUtc ?? this.eventTimestampUtc,
    importedAtUtc: importedAtUtc ?? this.importedAtUtc,
    affectedInstruments: affectedInstruments ?? this.affectedInstruments,
    severity: severity ?? this.severity,
    description: description ?? this.description,
    verificationStatus: verificationStatus ?? this.verificationStatus,
    impactHypothesis: impactHypothesis ?? this.impactHypothesis,
  );
  Event copyWithCompanion(EventsCompanion data) {
    return Event(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      source: data.source.present ? data.source.value : this.source,
      publicationTimestampUtc: data.publicationTimestampUtc.present
          ? data.publicationTimestampUtc.value
          : this.publicationTimestampUtc,
      eventTimestampUtc: data.eventTimestampUtc.present
          ? data.eventTimestampUtc.value
          : this.eventTimestampUtc,
      importedAtUtc: data.importedAtUtc.present
          ? data.importedAtUtc.value
          : this.importedAtUtc,
      affectedInstruments: data.affectedInstruments.present
          ? data.affectedInstruments.value
          : this.affectedInstruments,
      severity: data.severity.present ? data.severity.value : this.severity,
      description: data.description.present
          ? data.description.value
          : this.description,
      verificationStatus: data.verificationStatus.present
          ? data.verificationStatus.value
          : this.verificationStatus,
      impactHypothesis: data.impactHypothesis.present
          ? data.impactHypothesis.value
          : this.impactHypothesis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Event(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('source: $source, ')
          ..write('publicationTimestampUtc: $publicationTimestampUtc, ')
          ..write('eventTimestampUtc: $eventTimestampUtc, ')
          ..write('importedAtUtc: $importedAtUtc, ')
          ..write('affectedInstruments: $affectedInstruments, ')
          ..write('severity: $severity, ')
          ..write('description: $description, ')
          ..write('verificationStatus: $verificationStatus, ')
          ..write('impactHypothesis: $impactHypothesis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    category,
    source,
    publicationTimestampUtc,
    eventTimestampUtc,
    importedAtUtc,
    affectedInstruments,
    severity,
    description,
    verificationStatus,
    impactHypothesis,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Event &&
          other.id == this.id &&
          other.title == this.title &&
          other.category == this.category &&
          other.source == this.source &&
          other.publicationTimestampUtc == this.publicationTimestampUtc &&
          other.eventTimestampUtc == this.eventTimestampUtc &&
          other.importedAtUtc == this.importedAtUtc &&
          other.affectedInstruments == this.affectedInstruments &&
          other.severity == this.severity &&
          other.description == this.description &&
          other.verificationStatus == this.verificationStatus &&
          other.impactHypothesis == this.impactHypothesis);
}

class EventsCompanion extends UpdateCompanion<Event> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> category;
  final Value<String> source;
  final Value<int> publicationTimestampUtc;
  final Value<int> eventTimestampUtc;
  final Value<int> importedAtUtc;
  final Value<String> affectedInstruments;
  final Value<String> severity;
  final Value<String> description;
  final Value<String> verificationStatus;
  final Value<String> impactHypothesis;
  const EventsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.source = const Value.absent(),
    this.publicationTimestampUtc = const Value.absent(),
    this.eventTimestampUtc = const Value.absent(),
    this.importedAtUtc = const Value.absent(),
    this.affectedInstruments = const Value.absent(),
    this.severity = const Value.absent(),
    this.description = const Value.absent(),
    this.verificationStatus = const Value.absent(),
    this.impactHypothesis = const Value.absent(),
  });
  EventsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String category,
    required String source,
    required int publicationTimestampUtc,
    required int eventTimestampUtc,
    required int importedAtUtc,
    required String affectedInstruments,
    required String severity,
    required String description,
    required String verificationStatus,
    required String impactHypothesis,
  }) : title = Value(title),
       category = Value(category),
       source = Value(source),
       publicationTimestampUtc = Value(publicationTimestampUtc),
       eventTimestampUtc = Value(eventTimestampUtc),
       importedAtUtc = Value(importedAtUtc),
       affectedInstruments = Value(affectedInstruments),
       severity = Value(severity),
       description = Value(description),
       verificationStatus = Value(verificationStatus),
       impactHypothesis = Value(impactHypothesis);
  static Insertable<Event> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? source,
    Expression<int>? publicationTimestampUtc,
    Expression<int>? eventTimestampUtc,
    Expression<int>? importedAtUtc,
    Expression<String>? affectedInstruments,
    Expression<String>? severity,
    Expression<String>? description,
    Expression<String>? verificationStatus,
    Expression<String>? impactHypothesis,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (source != null) 'source': source,
      if (publicationTimestampUtc != null)
        'publication_timestamp_utc': publicationTimestampUtc,
      if (eventTimestampUtc != null) 'event_timestamp_utc': eventTimestampUtc,
      if (importedAtUtc != null) 'imported_at_utc': importedAtUtc,
      if (affectedInstruments != null)
        'affected_instruments': affectedInstruments,
      if (severity != null) 'severity': severity,
      if (description != null) 'description': description,
      if (verificationStatus != null) 'verification_status': verificationStatus,
      if (impactHypothesis != null) 'impact_hypothesis': impactHypothesis,
    });
  }

  EventsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? category,
    Value<String>? source,
    Value<int>? publicationTimestampUtc,
    Value<int>? eventTimestampUtc,
    Value<int>? importedAtUtc,
    Value<String>? affectedInstruments,
    Value<String>? severity,
    Value<String>? description,
    Value<String>? verificationStatus,
    Value<String>? impactHypothesis,
  }) {
    return EventsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      source: source ?? this.source,
      publicationTimestampUtc:
          publicationTimestampUtc ?? this.publicationTimestampUtc,
      eventTimestampUtc: eventTimestampUtc ?? this.eventTimestampUtc,
      importedAtUtc: importedAtUtc ?? this.importedAtUtc,
      affectedInstruments: affectedInstruments ?? this.affectedInstruments,
      severity: severity ?? this.severity,
      description: description ?? this.description,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      impactHypothesis: impactHypothesis ?? this.impactHypothesis,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (publicationTimestampUtc.present) {
      map['publication_timestamp_utc'] = Variable<int>(
        publicationTimestampUtc.value,
      );
    }
    if (eventTimestampUtc.present) {
      map['event_timestamp_utc'] = Variable<int>(eventTimestampUtc.value);
    }
    if (importedAtUtc.present) {
      map['imported_at_utc'] = Variable<int>(importedAtUtc.value);
    }
    if (affectedInstruments.present) {
      map['affected_instruments'] = Variable<String>(affectedInstruments.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(severity.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (verificationStatus.present) {
      map['verification_status'] = Variable<String>(verificationStatus.value);
    }
    if (impactHypothesis.present) {
      map['impact_hypothesis'] = Variable<String>(impactHypothesis.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('source: $source, ')
          ..write('publicationTimestampUtc: $publicationTimestampUtc, ')
          ..write('eventTimestampUtc: $eventTimestampUtc, ')
          ..write('importedAtUtc: $importedAtUtc, ')
          ..write('affectedInstruments: $affectedInstruments, ')
          ..write('severity: $severity, ')
          ..write('description: $description, ')
          ..write('verificationStatus: $verificationStatus, ')
          ..write('impactHypothesis: $impactHypothesis')
          ..write(')'))
        .toString();
  }
}

class $ModelConfigurationsTable extends ModelConfigurations
    with TableInfo<$ModelConfigurationsTable, ModelConfiguration> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ModelConfigurationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _modelNameMeta = const VerificationMeta(
    'modelName',
  );
  @override
  late final GeneratedColumn<String> modelName = GeneratedColumn<String>(
    'model_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelVersionMeta = const VerificationMeta(
    'modelVersion',
  );
  @override
  late final GeneratedColumn<String> modelVersion = GeneratedColumn<String>(
    'model_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelTypeMeta = const VerificationMeta(
    'modelType',
  );
  @override
  late final GeneratedColumn<String> modelType = GeneratedColumn<String>(
    'model_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inputSchemaJsonMeta = const VerificationMeta(
    'inputSchemaJson',
  );
  @override
  late final GeneratedColumn<String> inputSchemaJson = GeneratedColumn<String>(
    'input_schema_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _registeredAtUtcMeta = const VerificationMeta(
    'registeredAtUtc',
  );
  @override
  late final GeneratedColumn<int> registeredAtUtc = GeneratedColumn<int>(
    'registered_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    modelName,
    modelVersion,
    modelType,
    inputSchemaJson,
    filePath,
    isActive,
    registeredAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'model_configurations';
  @override
  VerificationContext validateIntegrity(
    Insertable<ModelConfiguration> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('model_name')) {
      context.handle(
        _modelNameMeta,
        modelName.isAcceptableOrUnknown(data['model_name']!, _modelNameMeta),
      );
    } else if (isInserting) {
      context.missing(_modelNameMeta);
    }
    if (data.containsKey('model_version')) {
      context.handle(
        _modelVersionMeta,
        modelVersion.isAcceptableOrUnknown(
          data['model_version']!,
          _modelVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_modelVersionMeta);
    }
    if (data.containsKey('model_type')) {
      context.handle(
        _modelTypeMeta,
        modelType.isAcceptableOrUnknown(data['model_type']!, _modelTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_modelTypeMeta);
    }
    if (data.containsKey('input_schema_json')) {
      context.handle(
        _inputSchemaJsonMeta,
        inputSchemaJson.isAcceptableOrUnknown(
          data['input_schema_json']!,
          _inputSchemaJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inputSchemaJsonMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('registered_at_utc')) {
      context.handle(
        _registeredAtUtcMeta,
        registeredAtUtc.isAcceptableOrUnknown(
          data['registered_at_utc']!,
          _registeredAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_registeredAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {modelName, modelVersion},
  ];
  @override
  ModelConfiguration map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ModelConfiguration(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      modelName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_name'],
      )!,
      modelVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_version'],
      )!,
      modelType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_type'],
      )!,
      inputSchemaJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}input_schema_json'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      registeredAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}registered_at_utc'],
      )!,
    );
  }

  @override
  $ModelConfigurationsTable createAlias(String alias) {
    return $ModelConfigurationsTable(attachedDatabase, alias);
  }
}

class ModelConfiguration extends DataClass
    implements Insertable<ModelConfiguration> {
  final int id;
  final String modelName;
  final String modelVersion;
  final String modelType;
  final String inputSchemaJson;
  final String? filePath;
  final bool isActive;
  final int registeredAtUtc;
  const ModelConfiguration({
    required this.id,
    required this.modelName,
    required this.modelVersion,
    required this.modelType,
    required this.inputSchemaJson,
    this.filePath,
    required this.isActive,
    required this.registeredAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['model_name'] = Variable<String>(modelName);
    map['model_version'] = Variable<String>(modelVersion);
    map['model_type'] = Variable<String>(modelType);
    map['input_schema_json'] = Variable<String>(inputSchemaJson);
    if (!nullToAbsent || filePath != null) {
      map['file_path'] = Variable<String>(filePath);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['registered_at_utc'] = Variable<int>(registeredAtUtc);
    return map;
  }

  ModelConfigurationsCompanion toCompanion(bool nullToAbsent) {
    return ModelConfigurationsCompanion(
      id: Value(id),
      modelName: Value(modelName),
      modelVersion: Value(modelVersion),
      modelType: Value(modelType),
      inputSchemaJson: Value(inputSchemaJson),
      filePath: filePath == null && nullToAbsent
          ? const Value.absent()
          : Value(filePath),
      isActive: Value(isActive),
      registeredAtUtc: Value(registeredAtUtc),
    );
  }

  factory ModelConfiguration.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ModelConfiguration(
      id: serializer.fromJson<int>(json['id']),
      modelName: serializer.fromJson<String>(json['modelName']),
      modelVersion: serializer.fromJson<String>(json['modelVersion']),
      modelType: serializer.fromJson<String>(json['modelType']),
      inputSchemaJson: serializer.fromJson<String>(json['inputSchemaJson']),
      filePath: serializer.fromJson<String?>(json['filePath']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      registeredAtUtc: serializer.fromJson<int>(json['registeredAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'modelName': serializer.toJson<String>(modelName),
      'modelVersion': serializer.toJson<String>(modelVersion),
      'modelType': serializer.toJson<String>(modelType),
      'inputSchemaJson': serializer.toJson<String>(inputSchemaJson),
      'filePath': serializer.toJson<String?>(filePath),
      'isActive': serializer.toJson<bool>(isActive),
      'registeredAtUtc': serializer.toJson<int>(registeredAtUtc),
    };
  }

  ModelConfiguration copyWith({
    int? id,
    String? modelName,
    String? modelVersion,
    String? modelType,
    String? inputSchemaJson,
    Value<String?> filePath = const Value.absent(),
    bool? isActive,
    int? registeredAtUtc,
  }) => ModelConfiguration(
    id: id ?? this.id,
    modelName: modelName ?? this.modelName,
    modelVersion: modelVersion ?? this.modelVersion,
    modelType: modelType ?? this.modelType,
    inputSchemaJson: inputSchemaJson ?? this.inputSchemaJson,
    filePath: filePath.present ? filePath.value : this.filePath,
    isActive: isActive ?? this.isActive,
    registeredAtUtc: registeredAtUtc ?? this.registeredAtUtc,
  );
  ModelConfiguration copyWithCompanion(ModelConfigurationsCompanion data) {
    return ModelConfiguration(
      id: data.id.present ? data.id.value : this.id,
      modelName: data.modelName.present ? data.modelName.value : this.modelName,
      modelVersion: data.modelVersion.present
          ? data.modelVersion.value
          : this.modelVersion,
      modelType: data.modelType.present ? data.modelType.value : this.modelType,
      inputSchemaJson: data.inputSchemaJson.present
          ? data.inputSchemaJson.value
          : this.inputSchemaJson,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      registeredAtUtc: data.registeredAtUtc.present
          ? data.registeredAtUtc.value
          : this.registeredAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ModelConfiguration(')
          ..write('id: $id, ')
          ..write('modelName: $modelName, ')
          ..write('modelVersion: $modelVersion, ')
          ..write('modelType: $modelType, ')
          ..write('inputSchemaJson: $inputSchemaJson, ')
          ..write('filePath: $filePath, ')
          ..write('isActive: $isActive, ')
          ..write('registeredAtUtc: $registeredAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    modelName,
    modelVersion,
    modelType,
    inputSchemaJson,
    filePath,
    isActive,
    registeredAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ModelConfiguration &&
          other.id == this.id &&
          other.modelName == this.modelName &&
          other.modelVersion == this.modelVersion &&
          other.modelType == this.modelType &&
          other.inputSchemaJson == this.inputSchemaJson &&
          other.filePath == this.filePath &&
          other.isActive == this.isActive &&
          other.registeredAtUtc == this.registeredAtUtc);
}

class ModelConfigurationsCompanion extends UpdateCompanion<ModelConfiguration> {
  final Value<int> id;
  final Value<String> modelName;
  final Value<String> modelVersion;
  final Value<String> modelType;
  final Value<String> inputSchemaJson;
  final Value<String?> filePath;
  final Value<bool> isActive;
  final Value<int> registeredAtUtc;
  const ModelConfigurationsCompanion({
    this.id = const Value.absent(),
    this.modelName = const Value.absent(),
    this.modelVersion = const Value.absent(),
    this.modelType = const Value.absent(),
    this.inputSchemaJson = const Value.absent(),
    this.filePath = const Value.absent(),
    this.isActive = const Value.absent(),
    this.registeredAtUtc = const Value.absent(),
  });
  ModelConfigurationsCompanion.insert({
    this.id = const Value.absent(),
    required String modelName,
    required String modelVersion,
    required String modelType,
    required String inputSchemaJson,
    this.filePath = const Value.absent(),
    this.isActive = const Value.absent(),
    required int registeredAtUtc,
  }) : modelName = Value(modelName),
       modelVersion = Value(modelVersion),
       modelType = Value(modelType),
       inputSchemaJson = Value(inputSchemaJson),
       registeredAtUtc = Value(registeredAtUtc);
  static Insertable<ModelConfiguration> custom({
    Expression<int>? id,
    Expression<String>? modelName,
    Expression<String>? modelVersion,
    Expression<String>? modelType,
    Expression<String>? inputSchemaJson,
    Expression<String>? filePath,
    Expression<bool>? isActive,
    Expression<int>? registeredAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (modelName != null) 'model_name': modelName,
      if (modelVersion != null) 'model_version': modelVersion,
      if (modelType != null) 'model_type': modelType,
      if (inputSchemaJson != null) 'input_schema_json': inputSchemaJson,
      if (filePath != null) 'file_path': filePath,
      if (isActive != null) 'is_active': isActive,
      if (registeredAtUtc != null) 'registered_at_utc': registeredAtUtc,
    });
  }

  ModelConfigurationsCompanion copyWith({
    Value<int>? id,
    Value<String>? modelName,
    Value<String>? modelVersion,
    Value<String>? modelType,
    Value<String>? inputSchemaJson,
    Value<String?>? filePath,
    Value<bool>? isActive,
    Value<int>? registeredAtUtc,
  }) {
    return ModelConfigurationsCompanion(
      id: id ?? this.id,
      modelName: modelName ?? this.modelName,
      modelVersion: modelVersion ?? this.modelVersion,
      modelType: modelType ?? this.modelType,
      inputSchemaJson: inputSchemaJson ?? this.inputSchemaJson,
      filePath: filePath ?? this.filePath,
      isActive: isActive ?? this.isActive,
      registeredAtUtc: registeredAtUtc ?? this.registeredAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (modelName.present) {
      map['model_name'] = Variable<String>(modelName.value);
    }
    if (modelVersion.present) {
      map['model_version'] = Variable<String>(modelVersion.value);
    }
    if (modelType.present) {
      map['model_type'] = Variable<String>(modelType.value);
    }
    if (inputSchemaJson.present) {
      map['input_schema_json'] = Variable<String>(inputSchemaJson.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (registeredAtUtc.present) {
      map['registered_at_utc'] = Variable<int>(registeredAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ModelConfigurationsCompanion(')
          ..write('id: $id, ')
          ..write('modelName: $modelName, ')
          ..write('modelVersion: $modelVersion, ')
          ..write('modelType: $modelType, ')
          ..write('inputSchemaJson: $inputSchemaJson, ')
          ..write('filePath: $filePath, ')
          ..write('isActive: $isActive, ')
          ..write('registeredAtUtc: $registeredAtUtc')
          ..write(')'))
        .toString();
  }
}

class $ModelPredictionsTable extends ModelPredictions
    with TableInfo<$ModelPredictionsTable, ModelPrediction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ModelPredictionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _predictionUuidMeta = const VerificationMeta(
    'predictionUuid',
  );
  @override
  late final GeneratedColumn<String> predictionUuid = GeneratedColumn<String>(
    'prediction_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _instrumentSymbolMeta = const VerificationMeta(
    'instrumentSymbol',
  );
  @override
  late final GeneratedColumn<String> instrumentSymbol = GeneratedColumn<String>(
    'instrument_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timeframeMeta = const VerificationMeta(
    'timeframe',
  );
  @override
  late final GeneratedColumn<String> timeframe = GeneratedColumn<String>(
    'timeframe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _directionMeta = const VerificationMeta(
    'direction',
  );
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
    'direction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _generatedAtUtcMeta = const VerificationMeta(
    'generatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> generatedAtUtc = GeneratedColumn<int>(
    'generated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceDataTimestampUtcMeta =
      const VerificationMeta('sourceDataTimestampUtc');
  @override
  late final GeneratedColumn<int> sourceDataTimestampUtc = GeneratedColumn<int>(
    'source_data_timestamp_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _marketSnapshotRefMeta = const VerificationMeta(
    'marketSnapshotRef',
  );
  @override
  late final GeneratedColumn<String> marketSnapshotRef =
      GeneratedColumn<String>(
        'market_snapshot_ref',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _featureSnapshotJsonMeta =
      const VerificationMeta('featureSnapshotJson');
  @override
  late final GeneratedColumn<String> featureSnapshotJson =
      GeneratedColumn<String>(
        'feature_snapshot_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _modelVersionMeta = const VerificationMeta(
    'modelVersion',
  );
  @override
  late final GeneratedColumn<String> modelVersion = GeneratedColumn<String>(
    'model_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _predictionHorizonMeta = const VerificationMeta(
    'predictionHorizon',
  );
  @override
  late final GeneratedColumn<String> predictionHorizon =
      GeneratedColumn<String>(
        'prediction_horizon',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _estimatedProbabilityMeta =
      const VerificationMeta('estimatedProbability');
  @override
  late final GeneratedColumn<double> estimatedProbability =
      GeneratedColumn<double>(
        'estimated_probability',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _entryConditionMeta = const VerificationMeta(
    'entryCondition',
  );
  @override
  late final GeneratedColumn<String> entryCondition = GeneratedColumn<String>(
    'entry_condition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invalidationConditionMeta =
      const VerificationMeta('invalidationCondition');
  @override
  late final GeneratedColumn<String> invalidationCondition =
      GeneratedColumn<String>(
        'invalidation_condition',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _expectedOutcomeMeta = const VerificationMeta(
    'expectedOutcome',
  );
  @override
  late final GeneratedColumn<String> expectedOutcome = GeneratedColumn<String>(
    'expected_outcome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _decisionSummaryJsonMeta =
      const VerificationMeta('decisionSummaryJson');
  @override
  late final GeneratedColumn<String> decisionSummaryJson =
      GeneratedColumn<String>(
        'decision_summary_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    predictionUuid,
    instrumentSymbol,
    timeframe,
    direction,
    generatedAtUtc,
    sourceDataTimestampUtc,
    marketSnapshotRef,
    featureSnapshotJson,
    modelVersion,
    predictionHorizon,
    estimatedProbability,
    entryCondition,
    invalidationCondition,
    expectedOutcome,
    decisionSummaryJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'model_predictions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ModelPrediction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('prediction_uuid')) {
      context.handle(
        _predictionUuidMeta,
        predictionUuid.isAcceptableOrUnknown(
          data['prediction_uuid']!,
          _predictionUuidMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_predictionUuidMeta);
    }
    if (data.containsKey('instrument_symbol')) {
      context.handle(
        _instrumentSymbolMeta,
        instrumentSymbol.isAcceptableOrUnknown(
          data['instrument_symbol']!,
          _instrumentSymbolMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentSymbolMeta);
    }
    if (data.containsKey('timeframe')) {
      context.handle(
        _timeframeMeta,
        timeframe.isAcceptableOrUnknown(data['timeframe']!, _timeframeMeta),
      );
    } else if (isInserting) {
      context.missing(_timeframeMeta);
    }
    if (data.containsKey('direction')) {
      context.handle(
        _directionMeta,
        direction.isAcceptableOrUnknown(data['direction']!, _directionMeta),
      );
    } else if (isInserting) {
      context.missing(_directionMeta);
    }
    if (data.containsKey('generated_at_utc')) {
      context.handle(
        _generatedAtUtcMeta,
        generatedAtUtc.isAcceptableOrUnknown(
          data['generated_at_utc']!,
          _generatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_generatedAtUtcMeta);
    }
    if (data.containsKey('source_data_timestamp_utc')) {
      context.handle(
        _sourceDataTimestampUtcMeta,
        sourceDataTimestampUtc.isAcceptableOrUnknown(
          data['source_data_timestamp_utc']!,
          _sourceDataTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceDataTimestampUtcMeta);
    }
    if (data.containsKey('market_snapshot_ref')) {
      context.handle(
        _marketSnapshotRefMeta,
        marketSnapshotRef.isAcceptableOrUnknown(
          data['market_snapshot_ref']!,
          _marketSnapshotRefMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_marketSnapshotRefMeta);
    }
    if (data.containsKey('feature_snapshot_json')) {
      context.handle(
        _featureSnapshotJsonMeta,
        featureSnapshotJson.isAcceptableOrUnknown(
          data['feature_snapshot_json']!,
          _featureSnapshotJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_featureSnapshotJsonMeta);
    }
    if (data.containsKey('model_version')) {
      context.handle(
        _modelVersionMeta,
        modelVersion.isAcceptableOrUnknown(
          data['model_version']!,
          _modelVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_modelVersionMeta);
    }
    if (data.containsKey('prediction_horizon')) {
      context.handle(
        _predictionHorizonMeta,
        predictionHorizon.isAcceptableOrUnknown(
          data['prediction_horizon']!,
          _predictionHorizonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_predictionHorizonMeta);
    }
    if (data.containsKey('estimated_probability')) {
      context.handle(
        _estimatedProbabilityMeta,
        estimatedProbability.isAcceptableOrUnknown(
          data['estimated_probability']!,
          _estimatedProbabilityMeta,
        ),
      );
    }
    if (data.containsKey('entry_condition')) {
      context.handle(
        _entryConditionMeta,
        entryCondition.isAcceptableOrUnknown(
          data['entry_condition']!,
          _entryConditionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_entryConditionMeta);
    }
    if (data.containsKey('invalidation_condition')) {
      context.handle(
        _invalidationConditionMeta,
        invalidationCondition.isAcceptableOrUnknown(
          data['invalidation_condition']!,
          _invalidationConditionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_invalidationConditionMeta);
    }
    if (data.containsKey('expected_outcome')) {
      context.handle(
        _expectedOutcomeMeta,
        expectedOutcome.isAcceptableOrUnknown(
          data['expected_outcome']!,
          _expectedOutcomeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedOutcomeMeta);
    }
    if (data.containsKey('decision_summary_json')) {
      context.handle(
        _decisionSummaryJsonMeta,
        decisionSummaryJson.isAcceptableOrUnknown(
          data['decision_summary_json']!,
          _decisionSummaryJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_decisionSummaryJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ModelPrediction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ModelPrediction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      predictionUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prediction_uuid'],
      )!,
      instrumentSymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_symbol'],
      )!,
      timeframe: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timeframe'],
      )!,
      direction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direction'],
      )!,
      generatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}generated_at_utc'],
      )!,
      sourceDataTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_data_timestamp_utc'],
      )!,
      marketSnapshotRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}market_snapshot_ref'],
      )!,
      featureSnapshotJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feature_snapshot_json'],
      )!,
      modelVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_version'],
      )!,
      predictionHorizon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prediction_horizon'],
      )!,
      estimatedProbability: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}estimated_probability'],
      ),
      entryCondition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_condition'],
      )!,
      invalidationCondition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invalidation_condition'],
      )!,
      expectedOutcome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expected_outcome'],
      )!,
      decisionSummaryJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}decision_summary_json'],
      )!,
    );
  }

  @override
  $ModelPredictionsTable createAlias(String alias) {
    return $ModelPredictionsTable(attachedDatabase, alias);
  }
}

class ModelPrediction extends DataClass implements Insertable<ModelPrediction> {
  final int id;
  final String predictionUuid;
  final String instrumentSymbol;
  final String timeframe;
  final String direction;
  final int generatedAtUtc;
  final int sourceDataTimestampUtc;
  final String marketSnapshotRef;
  final String featureSnapshotJson;
  final String modelVersion;
  final String predictionHorizon;
  final double? estimatedProbability;
  final String entryCondition;
  final String invalidationCondition;
  final String expectedOutcome;
  final String decisionSummaryJson;
  const ModelPrediction({
    required this.id,
    required this.predictionUuid,
    required this.instrumentSymbol,
    required this.timeframe,
    required this.direction,
    required this.generatedAtUtc,
    required this.sourceDataTimestampUtc,
    required this.marketSnapshotRef,
    required this.featureSnapshotJson,
    required this.modelVersion,
    required this.predictionHorizon,
    this.estimatedProbability,
    required this.entryCondition,
    required this.invalidationCondition,
    required this.expectedOutcome,
    required this.decisionSummaryJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['prediction_uuid'] = Variable<String>(predictionUuid);
    map['instrument_symbol'] = Variable<String>(instrumentSymbol);
    map['timeframe'] = Variable<String>(timeframe);
    map['direction'] = Variable<String>(direction);
    map['generated_at_utc'] = Variable<int>(generatedAtUtc);
    map['source_data_timestamp_utc'] = Variable<int>(sourceDataTimestampUtc);
    map['market_snapshot_ref'] = Variable<String>(marketSnapshotRef);
    map['feature_snapshot_json'] = Variable<String>(featureSnapshotJson);
    map['model_version'] = Variable<String>(modelVersion);
    map['prediction_horizon'] = Variable<String>(predictionHorizon);
    if (!nullToAbsent || estimatedProbability != null) {
      map['estimated_probability'] = Variable<double>(estimatedProbability);
    }
    map['entry_condition'] = Variable<String>(entryCondition);
    map['invalidation_condition'] = Variable<String>(invalidationCondition);
    map['expected_outcome'] = Variable<String>(expectedOutcome);
    map['decision_summary_json'] = Variable<String>(decisionSummaryJson);
    return map;
  }

  ModelPredictionsCompanion toCompanion(bool nullToAbsent) {
    return ModelPredictionsCompanion(
      id: Value(id),
      predictionUuid: Value(predictionUuid),
      instrumentSymbol: Value(instrumentSymbol),
      timeframe: Value(timeframe),
      direction: Value(direction),
      generatedAtUtc: Value(generatedAtUtc),
      sourceDataTimestampUtc: Value(sourceDataTimestampUtc),
      marketSnapshotRef: Value(marketSnapshotRef),
      featureSnapshotJson: Value(featureSnapshotJson),
      modelVersion: Value(modelVersion),
      predictionHorizon: Value(predictionHorizon),
      estimatedProbability: estimatedProbability == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedProbability),
      entryCondition: Value(entryCondition),
      invalidationCondition: Value(invalidationCondition),
      expectedOutcome: Value(expectedOutcome),
      decisionSummaryJson: Value(decisionSummaryJson),
    );
  }

  factory ModelPrediction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ModelPrediction(
      id: serializer.fromJson<int>(json['id']),
      predictionUuid: serializer.fromJson<String>(json['predictionUuid']),
      instrumentSymbol: serializer.fromJson<String>(json['instrumentSymbol']),
      timeframe: serializer.fromJson<String>(json['timeframe']),
      direction: serializer.fromJson<String>(json['direction']),
      generatedAtUtc: serializer.fromJson<int>(json['generatedAtUtc']),
      sourceDataTimestampUtc: serializer.fromJson<int>(
        json['sourceDataTimestampUtc'],
      ),
      marketSnapshotRef: serializer.fromJson<String>(json['marketSnapshotRef']),
      featureSnapshotJson: serializer.fromJson<String>(
        json['featureSnapshotJson'],
      ),
      modelVersion: serializer.fromJson<String>(json['modelVersion']),
      predictionHorizon: serializer.fromJson<String>(json['predictionHorizon']),
      estimatedProbability: serializer.fromJson<double?>(
        json['estimatedProbability'],
      ),
      entryCondition: serializer.fromJson<String>(json['entryCondition']),
      invalidationCondition: serializer.fromJson<String>(
        json['invalidationCondition'],
      ),
      expectedOutcome: serializer.fromJson<String>(json['expectedOutcome']),
      decisionSummaryJson: serializer.fromJson<String>(
        json['decisionSummaryJson'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'predictionUuid': serializer.toJson<String>(predictionUuid),
      'instrumentSymbol': serializer.toJson<String>(instrumentSymbol),
      'timeframe': serializer.toJson<String>(timeframe),
      'direction': serializer.toJson<String>(direction),
      'generatedAtUtc': serializer.toJson<int>(generatedAtUtc),
      'sourceDataTimestampUtc': serializer.toJson<int>(sourceDataTimestampUtc),
      'marketSnapshotRef': serializer.toJson<String>(marketSnapshotRef),
      'featureSnapshotJson': serializer.toJson<String>(featureSnapshotJson),
      'modelVersion': serializer.toJson<String>(modelVersion),
      'predictionHorizon': serializer.toJson<String>(predictionHorizon),
      'estimatedProbability': serializer.toJson<double?>(estimatedProbability),
      'entryCondition': serializer.toJson<String>(entryCondition),
      'invalidationCondition': serializer.toJson<String>(invalidationCondition),
      'expectedOutcome': serializer.toJson<String>(expectedOutcome),
      'decisionSummaryJson': serializer.toJson<String>(decisionSummaryJson),
    };
  }

  ModelPrediction copyWith({
    int? id,
    String? predictionUuid,
    String? instrumentSymbol,
    String? timeframe,
    String? direction,
    int? generatedAtUtc,
    int? sourceDataTimestampUtc,
    String? marketSnapshotRef,
    String? featureSnapshotJson,
    String? modelVersion,
    String? predictionHorizon,
    Value<double?> estimatedProbability = const Value.absent(),
    String? entryCondition,
    String? invalidationCondition,
    String? expectedOutcome,
    String? decisionSummaryJson,
  }) => ModelPrediction(
    id: id ?? this.id,
    predictionUuid: predictionUuid ?? this.predictionUuid,
    instrumentSymbol: instrumentSymbol ?? this.instrumentSymbol,
    timeframe: timeframe ?? this.timeframe,
    direction: direction ?? this.direction,
    generatedAtUtc: generatedAtUtc ?? this.generatedAtUtc,
    sourceDataTimestampUtc:
        sourceDataTimestampUtc ?? this.sourceDataTimestampUtc,
    marketSnapshotRef: marketSnapshotRef ?? this.marketSnapshotRef,
    featureSnapshotJson: featureSnapshotJson ?? this.featureSnapshotJson,
    modelVersion: modelVersion ?? this.modelVersion,
    predictionHorizon: predictionHorizon ?? this.predictionHorizon,
    estimatedProbability: estimatedProbability.present
        ? estimatedProbability.value
        : this.estimatedProbability,
    entryCondition: entryCondition ?? this.entryCondition,
    invalidationCondition: invalidationCondition ?? this.invalidationCondition,
    expectedOutcome: expectedOutcome ?? this.expectedOutcome,
    decisionSummaryJson: decisionSummaryJson ?? this.decisionSummaryJson,
  );
  ModelPrediction copyWithCompanion(ModelPredictionsCompanion data) {
    return ModelPrediction(
      id: data.id.present ? data.id.value : this.id,
      predictionUuid: data.predictionUuid.present
          ? data.predictionUuid.value
          : this.predictionUuid,
      instrumentSymbol: data.instrumentSymbol.present
          ? data.instrumentSymbol.value
          : this.instrumentSymbol,
      timeframe: data.timeframe.present ? data.timeframe.value : this.timeframe,
      direction: data.direction.present ? data.direction.value : this.direction,
      generatedAtUtc: data.generatedAtUtc.present
          ? data.generatedAtUtc.value
          : this.generatedAtUtc,
      sourceDataTimestampUtc: data.sourceDataTimestampUtc.present
          ? data.sourceDataTimestampUtc.value
          : this.sourceDataTimestampUtc,
      marketSnapshotRef: data.marketSnapshotRef.present
          ? data.marketSnapshotRef.value
          : this.marketSnapshotRef,
      featureSnapshotJson: data.featureSnapshotJson.present
          ? data.featureSnapshotJson.value
          : this.featureSnapshotJson,
      modelVersion: data.modelVersion.present
          ? data.modelVersion.value
          : this.modelVersion,
      predictionHorizon: data.predictionHorizon.present
          ? data.predictionHorizon.value
          : this.predictionHorizon,
      estimatedProbability: data.estimatedProbability.present
          ? data.estimatedProbability.value
          : this.estimatedProbability,
      entryCondition: data.entryCondition.present
          ? data.entryCondition.value
          : this.entryCondition,
      invalidationCondition: data.invalidationCondition.present
          ? data.invalidationCondition.value
          : this.invalidationCondition,
      expectedOutcome: data.expectedOutcome.present
          ? data.expectedOutcome.value
          : this.expectedOutcome,
      decisionSummaryJson: data.decisionSummaryJson.present
          ? data.decisionSummaryJson.value
          : this.decisionSummaryJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ModelPrediction(')
          ..write('id: $id, ')
          ..write('predictionUuid: $predictionUuid, ')
          ..write('instrumentSymbol: $instrumentSymbol, ')
          ..write('timeframe: $timeframe, ')
          ..write('direction: $direction, ')
          ..write('generatedAtUtc: $generatedAtUtc, ')
          ..write('sourceDataTimestampUtc: $sourceDataTimestampUtc, ')
          ..write('marketSnapshotRef: $marketSnapshotRef, ')
          ..write('featureSnapshotJson: $featureSnapshotJson, ')
          ..write('modelVersion: $modelVersion, ')
          ..write('predictionHorizon: $predictionHorizon, ')
          ..write('estimatedProbability: $estimatedProbability, ')
          ..write('entryCondition: $entryCondition, ')
          ..write('invalidationCondition: $invalidationCondition, ')
          ..write('expectedOutcome: $expectedOutcome, ')
          ..write('decisionSummaryJson: $decisionSummaryJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    predictionUuid,
    instrumentSymbol,
    timeframe,
    direction,
    generatedAtUtc,
    sourceDataTimestampUtc,
    marketSnapshotRef,
    featureSnapshotJson,
    modelVersion,
    predictionHorizon,
    estimatedProbability,
    entryCondition,
    invalidationCondition,
    expectedOutcome,
    decisionSummaryJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ModelPrediction &&
          other.id == this.id &&
          other.predictionUuid == this.predictionUuid &&
          other.instrumentSymbol == this.instrumentSymbol &&
          other.timeframe == this.timeframe &&
          other.direction == this.direction &&
          other.generatedAtUtc == this.generatedAtUtc &&
          other.sourceDataTimestampUtc == this.sourceDataTimestampUtc &&
          other.marketSnapshotRef == this.marketSnapshotRef &&
          other.featureSnapshotJson == this.featureSnapshotJson &&
          other.modelVersion == this.modelVersion &&
          other.predictionHorizon == this.predictionHorizon &&
          other.estimatedProbability == this.estimatedProbability &&
          other.entryCondition == this.entryCondition &&
          other.invalidationCondition == this.invalidationCondition &&
          other.expectedOutcome == this.expectedOutcome &&
          other.decisionSummaryJson == this.decisionSummaryJson);
}

class ModelPredictionsCompanion extends UpdateCompanion<ModelPrediction> {
  final Value<int> id;
  final Value<String> predictionUuid;
  final Value<String> instrumentSymbol;
  final Value<String> timeframe;
  final Value<String> direction;
  final Value<int> generatedAtUtc;
  final Value<int> sourceDataTimestampUtc;
  final Value<String> marketSnapshotRef;
  final Value<String> featureSnapshotJson;
  final Value<String> modelVersion;
  final Value<String> predictionHorizon;
  final Value<double?> estimatedProbability;
  final Value<String> entryCondition;
  final Value<String> invalidationCondition;
  final Value<String> expectedOutcome;
  final Value<String> decisionSummaryJson;
  const ModelPredictionsCompanion({
    this.id = const Value.absent(),
    this.predictionUuid = const Value.absent(),
    this.instrumentSymbol = const Value.absent(),
    this.timeframe = const Value.absent(),
    this.direction = const Value.absent(),
    this.generatedAtUtc = const Value.absent(),
    this.sourceDataTimestampUtc = const Value.absent(),
    this.marketSnapshotRef = const Value.absent(),
    this.featureSnapshotJson = const Value.absent(),
    this.modelVersion = const Value.absent(),
    this.predictionHorizon = const Value.absent(),
    this.estimatedProbability = const Value.absent(),
    this.entryCondition = const Value.absent(),
    this.invalidationCondition = const Value.absent(),
    this.expectedOutcome = const Value.absent(),
    this.decisionSummaryJson = const Value.absent(),
  });
  ModelPredictionsCompanion.insert({
    this.id = const Value.absent(),
    required String predictionUuid,
    required String instrumentSymbol,
    required String timeframe,
    required String direction,
    required int generatedAtUtc,
    required int sourceDataTimestampUtc,
    required String marketSnapshotRef,
    required String featureSnapshotJson,
    required String modelVersion,
    required String predictionHorizon,
    this.estimatedProbability = const Value.absent(),
    required String entryCondition,
    required String invalidationCondition,
    required String expectedOutcome,
    required String decisionSummaryJson,
  }) : predictionUuid = Value(predictionUuid),
       instrumentSymbol = Value(instrumentSymbol),
       timeframe = Value(timeframe),
       direction = Value(direction),
       generatedAtUtc = Value(generatedAtUtc),
       sourceDataTimestampUtc = Value(sourceDataTimestampUtc),
       marketSnapshotRef = Value(marketSnapshotRef),
       featureSnapshotJson = Value(featureSnapshotJson),
       modelVersion = Value(modelVersion),
       predictionHorizon = Value(predictionHorizon),
       entryCondition = Value(entryCondition),
       invalidationCondition = Value(invalidationCondition),
       expectedOutcome = Value(expectedOutcome),
       decisionSummaryJson = Value(decisionSummaryJson);
  static Insertable<ModelPrediction> custom({
    Expression<int>? id,
    Expression<String>? predictionUuid,
    Expression<String>? instrumentSymbol,
    Expression<String>? timeframe,
    Expression<String>? direction,
    Expression<int>? generatedAtUtc,
    Expression<int>? sourceDataTimestampUtc,
    Expression<String>? marketSnapshotRef,
    Expression<String>? featureSnapshotJson,
    Expression<String>? modelVersion,
    Expression<String>? predictionHorizon,
    Expression<double>? estimatedProbability,
    Expression<String>? entryCondition,
    Expression<String>? invalidationCondition,
    Expression<String>? expectedOutcome,
    Expression<String>? decisionSummaryJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (predictionUuid != null) 'prediction_uuid': predictionUuid,
      if (instrumentSymbol != null) 'instrument_symbol': instrumentSymbol,
      if (timeframe != null) 'timeframe': timeframe,
      if (direction != null) 'direction': direction,
      if (generatedAtUtc != null) 'generated_at_utc': generatedAtUtc,
      if (sourceDataTimestampUtc != null)
        'source_data_timestamp_utc': sourceDataTimestampUtc,
      if (marketSnapshotRef != null) 'market_snapshot_ref': marketSnapshotRef,
      if (featureSnapshotJson != null)
        'feature_snapshot_json': featureSnapshotJson,
      if (modelVersion != null) 'model_version': modelVersion,
      if (predictionHorizon != null) 'prediction_horizon': predictionHorizon,
      if (estimatedProbability != null)
        'estimated_probability': estimatedProbability,
      if (entryCondition != null) 'entry_condition': entryCondition,
      if (invalidationCondition != null)
        'invalidation_condition': invalidationCondition,
      if (expectedOutcome != null) 'expected_outcome': expectedOutcome,
      if (decisionSummaryJson != null)
        'decision_summary_json': decisionSummaryJson,
    });
  }

  ModelPredictionsCompanion copyWith({
    Value<int>? id,
    Value<String>? predictionUuid,
    Value<String>? instrumentSymbol,
    Value<String>? timeframe,
    Value<String>? direction,
    Value<int>? generatedAtUtc,
    Value<int>? sourceDataTimestampUtc,
    Value<String>? marketSnapshotRef,
    Value<String>? featureSnapshotJson,
    Value<String>? modelVersion,
    Value<String>? predictionHorizon,
    Value<double?>? estimatedProbability,
    Value<String>? entryCondition,
    Value<String>? invalidationCondition,
    Value<String>? expectedOutcome,
    Value<String>? decisionSummaryJson,
  }) {
    return ModelPredictionsCompanion(
      id: id ?? this.id,
      predictionUuid: predictionUuid ?? this.predictionUuid,
      instrumentSymbol: instrumentSymbol ?? this.instrumentSymbol,
      timeframe: timeframe ?? this.timeframe,
      direction: direction ?? this.direction,
      generatedAtUtc: generatedAtUtc ?? this.generatedAtUtc,
      sourceDataTimestampUtc:
          sourceDataTimestampUtc ?? this.sourceDataTimestampUtc,
      marketSnapshotRef: marketSnapshotRef ?? this.marketSnapshotRef,
      featureSnapshotJson: featureSnapshotJson ?? this.featureSnapshotJson,
      modelVersion: modelVersion ?? this.modelVersion,
      predictionHorizon: predictionHorizon ?? this.predictionHorizon,
      estimatedProbability: estimatedProbability ?? this.estimatedProbability,
      entryCondition: entryCondition ?? this.entryCondition,
      invalidationCondition:
          invalidationCondition ?? this.invalidationCondition,
      expectedOutcome: expectedOutcome ?? this.expectedOutcome,
      decisionSummaryJson: decisionSummaryJson ?? this.decisionSummaryJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (predictionUuid.present) {
      map['prediction_uuid'] = Variable<String>(predictionUuid.value);
    }
    if (instrumentSymbol.present) {
      map['instrument_symbol'] = Variable<String>(instrumentSymbol.value);
    }
    if (timeframe.present) {
      map['timeframe'] = Variable<String>(timeframe.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (generatedAtUtc.present) {
      map['generated_at_utc'] = Variable<int>(generatedAtUtc.value);
    }
    if (sourceDataTimestampUtc.present) {
      map['source_data_timestamp_utc'] = Variable<int>(
        sourceDataTimestampUtc.value,
      );
    }
    if (marketSnapshotRef.present) {
      map['market_snapshot_ref'] = Variable<String>(marketSnapshotRef.value);
    }
    if (featureSnapshotJson.present) {
      map['feature_snapshot_json'] = Variable<String>(
        featureSnapshotJson.value,
      );
    }
    if (modelVersion.present) {
      map['model_version'] = Variable<String>(modelVersion.value);
    }
    if (predictionHorizon.present) {
      map['prediction_horizon'] = Variable<String>(predictionHorizon.value);
    }
    if (estimatedProbability.present) {
      map['estimated_probability'] = Variable<double>(
        estimatedProbability.value,
      );
    }
    if (entryCondition.present) {
      map['entry_condition'] = Variable<String>(entryCondition.value);
    }
    if (invalidationCondition.present) {
      map['invalidation_condition'] = Variable<String>(
        invalidationCondition.value,
      );
    }
    if (expectedOutcome.present) {
      map['expected_outcome'] = Variable<String>(expectedOutcome.value);
    }
    if (decisionSummaryJson.present) {
      map['decision_summary_json'] = Variable<String>(
        decisionSummaryJson.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ModelPredictionsCompanion(')
          ..write('id: $id, ')
          ..write('predictionUuid: $predictionUuid, ')
          ..write('instrumentSymbol: $instrumentSymbol, ')
          ..write('timeframe: $timeframe, ')
          ..write('direction: $direction, ')
          ..write('generatedAtUtc: $generatedAtUtc, ')
          ..write('sourceDataTimestampUtc: $sourceDataTimestampUtc, ')
          ..write('marketSnapshotRef: $marketSnapshotRef, ')
          ..write('featureSnapshotJson: $featureSnapshotJson, ')
          ..write('modelVersion: $modelVersion, ')
          ..write('predictionHorizon: $predictionHorizon, ')
          ..write('estimatedProbability: $estimatedProbability, ')
          ..write('entryCondition: $entryCondition, ')
          ..write('invalidationCondition: $invalidationCondition, ')
          ..write('expectedOutcome: $expectedOutcome, ')
          ..write('decisionSummaryJson: $decisionSummaryJson')
          ..write(')'))
        .toString();
  }
}

class $PredictionOutcomesTable extends PredictionOutcomes
    with TableInfo<$PredictionOutcomesTable, PredictionOutcome> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PredictionOutcomesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _predictionIdMeta = const VerificationMeta(
    'predictionId',
  );
  @override
  late final GeneratedColumn<int> predictionId = GeneratedColumn<int>(
    'prediction_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES model_predictions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _actualOutcomeMeta = const VerificationMeta(
    'actualOutcome',
  );
  @override
  late final GeneratedColumn<String> actualOutcome = GeneratedColumn<String>(
    'actual_outcome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _realizedReturnPctMeta = const VerificationMeta(
    'realizedReturnPct',
  );
  @override
  late final GeneratedColumn<double> realizedReturnPct =
      GeneratedColumn<double>(
        'realized_return_pct',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _brierScoreMeta = const VerificationMeta(
    'brierScore',
  );
  @override
  late final GeneratedColumn<double> brierScore = GeneratedColumn<double>(
    'brier_score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _marketRegimeAtEvalMeta =
      const VerificationMeta('marketRegimeAtEval');
  @override
  late final GeneratedColumn<String> marketRegimeAtEval =
      GeneratedColumn<String>(
        'market_regime_at_eval',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _evaluatedAtUtcMeta = const VerificationMeta(
    'evaluatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> evaluatedAtUtc = GeneratedColumn<int>(
    'evaluated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    predictionId,
    actualOutcome,
    realizedReturnPct,
    brierScore,
    marketRegimeAtEval,
    evaluatedAtUtc,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prediction_outcomes';
  @override
  VerificationContext validateIntegrity(
    Insertable<PredictionOutcome> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('prediction_id')) {
      context.handle(
        _predictionIdMeta,
        predictionId.isAcceptableOrUnknown(
          data['prediction_id']!,
          _predictionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_predictionIdMeta);
    }
    if (data.containsKey('actual_outcome')) {
      context.handle(
        _actualOutcomeMeta,
        actualOutcome.isAcceptableOrUnknown(
          data['actual_outcome']!,
          _actualOutcomeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualOutcomeMeta);
    }
    if (data.containsKey('realized_return_pct')) {
      context.handle(
        _realizedReturnPctMeta,
        realizedReturnPct.isAcceptableOrUnknown(
          data['realized_return_pct']!,
          _realizedReturnPctMeta,
        ),
      );
    }
    if (data.containsKey('brier_score')) {
      context.handle(
        _brierScoreMeta,
        brierScore.isAcceptableOrUnknown(data['brier_score']!, _brierScoreMeta),
      );
    }
    if (data.containsKey('market_regime_at_eval')) {
      context.handle(
        _marketRegimeAtEvalMeta,
        marketRegimeAtEval.isAcceptableOrUnknown(
          data['market_regime_at_eval']!,
          _marketRegimeAtEvalMeta,
        ),
      );
    }
    if (data.containsKey('evaluated_at_utc')) {
      context.handle(
        _evaluatedAtUtcMeta,
        evaluatedAtUtc.isAcceptableOrUnknown(
          data['evaluated_at_utc']!,
          _evaluatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_evaluatedAtUtcMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PredictionOutcome map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PredictionOutcome(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      predictionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prediction_id'],
      )!,
      actualOutcome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actual_outcome'],
      )!,
      realizedReturnPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}realized_return_pct'],
      ),
      brierScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}brier_score'],
      ),
      marketRegimeAtEval: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}market_regime_at_eval'],
      ),
      evaluatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}evaluated_at_utc'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $PredictionOutcomesTable createAlias(String alias) {
    return $PredictionOutcomesTable(attachedDatabase, alias);
  }
}

class PredictionOutcome extends DataClass
    implements Insertable<PredictionOutcome> {
  final int id;
  final int predictionId;
  final String actualOutcome;
  final double? realizedReturnPct;
  final double? brierScore;
  final String? marketRegimeAtEval;
  final int evaluatedAtUtc;
  final String? notes;
  const PredictionOutcome({
    required this.id,
    required this.predictionId,
    required this.actualOutcome,
    this.realizedReturnPct,
    this.brierScore,
    this.marketRegimeAtEval,
    required this.evaluatedAtUtc,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['prediction_id'] = Variable<int>(predictionId);
    map['actual_outcome'] = Variable<String>(actualOutcome);
    if (!nullToAbsent || realizedReturnPct != null) {
      map['realized_return_pct'] = Variable<double>(realizedReturnPct);
    }
    if (!nullToAbsent || brierScore != null) {
      map['brier_score'] = Variable<double>(brierScore);
    }
    if (!nullToAbsent || marketRegimeAtEval != null) {
      map['market_regime_at_eval'] = Variable<String>(marketRegimeAtEval);
    }
    map['evaluated_at_utc'] = Variable<int>(evaluatedAtUtc);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  PredictionOutcomesCompanion toCompanion(bool nullToAbsent) {
    return PredictionOutcomesCompanion(
      id: Value(id),
      predictionId: Value(predictionId),
      actualOutcome: Value(actualOutcome),
      realizedReturnPct: realizedReturnPct == null && nullToAbsent
          ? const Value.absent()
          : Value(realizedReturnPct),
      brierScore: brierScore == null && nullToAbsent
          ? const Value.absent()
          : Value(brierScore),
      marketRegimeAtEval: marketRegimeAtEval == null && nullToAbsent
          ? const Value.absent()
          : Value(marketRegimeAtEval),
      evaluatedAtUtc: Value(evaluatedAtUtc),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory PredictionOutcome.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PredictionOutcome(
      id: serializer.fromJson<int>(json['id']),
      predictionId: serializer.fromJson<int>(json['predictionId']),
      actualOutcome: serializer.fromJson<String>(json['actualOutcome']),
      realizedReturnPct: serializer.fromJson<double?>(
        json['realizedReturnPct'],
      ),
      brierScore: serializer.fromJson<double?>(json['brierScore']),
      marketRegimeAtEval: serializer.fromJson<String?>(
        json['marketRegimeAtEval'],
      ),
      evaluatedAtUtc: serializer.fromJson<int>(json['evaluatedAtUtc']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'predictionId': serializer.toJson<int>(predictionId),
      'actualOutcome': serializer.toJson<String>(actualOutcome),
      'realizedReturnPct': serializer.toJson<double?>(realizedReturnPct),
      'brierScore': serializer.toJson<double?>(brierScore),
      'marketRegimeAtEval': serializer.toJson<String?>(marketRegimeAtEval),
      'evaluatedAtUtc': serializer.toJson<int>(evaluatedAtUtc),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  PredictionOutcome copyWith({
    int? id,
    int? predictionId,
    String? actualOutcome,
    Value<double?> realizedReturnPct = const Value.absent(),
    Value<double?> brierScore = const Value.absent(),
    Value<String?> marketRegimeAtEval = const Value.absent(),
    int? evaluatedAtUtc,
    Value<String?> notes = const Value.absent(),
  }) => PredictionOutcome(
    id: id ?? this.id,
    predictionId: predictionId ?? this.predictionId,
    actualOutcome: actualOutcome ?? this.actualOutcome,
    realizedReturnPct: realizedReturnPct.present
        ? realizedReturnPct.value
        : this.realizedReturnPct,
    brierScore: brierScore.present ? brierScore.value : this.brierScore,
    marketRegimeAtEval: marketRegimeAtEval.present
        ? marketRegimeAtEval.value
        : this.marketRegimeAtEval,
    evaluatedAtUtc: evaluatedAtUtc ?? this.evaluatedAtUtc,
    notes: notes.present ? notes.value : this.notes,
  );
  PredictionOutcome copyWithCompanion(PredictionOutcomesCompanion data) {
    return PredictionOutcome(
      id: data.id.present ? data.id.value : this.id,
      predictionId: data.predictionId.present
          ? data.predictionId.value
          : this.predictionId,
      actualOutcome: data.actualOutcome.present
          ? data.actualOutcome.value
          : this.actualOutcome,
      realizedReturnPct: data.realizedReturnPct.present
          ? data.realizedReturnPct.value
          : this.realizedReturnPct,
      brierScore: data.brierScore.present
          ? data.brierScore.value
          : this.brierScore,
      marketRegimeAtEval: data.marketRegimeAtEval.present
          ? data.marketRegimeAtEval.value
          : this.marketRegimeAtEval,
      evaluatedAtUtc: data.evaluatedAtUtc.present
          ? data.evaluatedAtUtc.value
          : this.evaluatedAtUtc,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PredictionOutcome(')
          ..write('id: $id, ')
          ..write('predictionId: $predictionId, ')
          ..write('actualOutcome: $actualOutcome, ')
          ..write('realizedReturnPct: $realizedReturnPct, ')
          ..write('brierScore: $brierScore, ')
          ..write('marketRegimeAtEval: $marketRegimeAtEval, ')
          ..write('evaluatedAtUtc: $evaluatedAtUtc, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    predictionId,
    actualOutcome,
    realizedReturnPct,
    brierScore,
    marketRegimeAtEval,
    evaluatedAtUtc,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PredictionOutcome &&
          other.id == this.id &&
          other.predictionId == this.predictionId &&
          other.actualOutcome == this.actualOutcome &&
          other.realizedReturnPct == this.realizedReturnPct &&
          other.brierScore == this.brierScore &&
          other.marketRegimeAtEval == this.marketRegimeAtEval &&
          other.evaluatedAtUtc == this.evaluatedAtUtc &&
          other.notes == this.notes);
}

class PredictionOutcomesCompanion extends UpdateCompanion<PredictionOutcome> {
  final Value<int> id;
  final Value<int> predictionId;
  final Value<String> actualOutcome;
  final Value<double?> realizedReturnPct;
  final Value<double?> brierScore;
  final Value<String?> marketRegimeAtEval;
  final Value<int> evaluatedAtUtc;
  final Value<String?> notes;
  const PredictionOutcomesCompanion({
    this.id = const Value.absent(),
    this.predictionId = const Value.absent(),
    this.actualOutcome = const Value.absent(),
    this.realizedReturnPct = const Value.absent(),
    this.brierScore = const Value.absent(),
    this.marketRegimeAtEval = const Value.absent(),
    this.evaluatedAtUtc = const Value.absent(),
    this.notes = const Value.absent(),
  });
  PredictionOutcomesCompanion.insert({
    this.id = const Value.absent(),
    required int predictionId,
    required String actualOutcome,
    this.realizedReturnPct = const Value.absent(),
    this.brierScore = const Value.absent(),
    this.marketRegimeAtEval = const Value.absent(),
    required int evaluatedAtUtc,
    this.notes = const Value.absent(),
  }) : predictionId = Value(predictionId),
       actualOutcome = Value(actualOutcome),
       evaluatedAtUtc = Value(evaluatedAtUtc);
  static Insertable<PredictionOutcome> custom({
    Expression<int>? id,
    Expression<int>? predictionId,
    Expression<String>? actualOutcome,
    Expression<double>? realizedReturnPct,
    Expression<double>? brierScore,
    Expression<String>? marketRegimeAtEval,
    Expression<int>? evaluatedAtUtc,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (predictionId != null) 'prediction_id': predictionId,
      if (actualOutcome != null) 'actual_outcome': actualOutcome,
      if (realizedReturnPct != null) 'realized_return_pct': realizedReturnPct,
      if (brierScore != null) 'brier_score': brierScore,
      if (marketRegimeAtEval != null)
        'market_regime_at_eval': marketRegimeAtEval,
      if (evaluatedAtUtc != null) 'evaluated_at_utc': evaluatedAtUtc,
      if (notes != null) 'notes': notes,
    });
  }

  PredictionOutcomesCompanion copyWith({
    Value<int>? id,
    Value<int>? predictionId,
    Value<String>? actualOutcome,
    Value<double?>? realizedReturnPct,
    Value<double?>? brierScore,
    Value<String?>? marketRegimeAtEval,
    Value<int>? evaluatedAtUtc,
    Value<String?>? notes,
  }) {
    return PredictionOutcomesCompanion(
      id: id ?? this.id,
      predictionId: predictionId ?? this.predictionId,
      actualOutcome: actualOutcome ?? this.actualOutcome,
      realizedReturnPct: realizedReturnPct ?? this.realizedReturnPct,
      brierScore: brierScore ?? this.brierScore,
      marketRegimeAtEval: marketRegimeAtEval ?? this.marketRegimeAtEval,
      evaluatedAtUtc: evaluatedAtUtc ?? this.evaluatedAtUtc,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (predictionId.present) {
      map['prediction_id'] = Variable<int>(predictionId.value);
    }
    if (actualOutcome.present) {
      map['actual_outcome'] = Variable<String>(actualOutcome.value);
    }
    if (realizedReturnPct.present) {
      map['realized_return_pct'] = Variable<double>(realizedReturnPct.value);
    }
    if (brierScore.present) {
      map['brier_score'] = Variable<double>(brierScore.value);
    }
    if (marketRegimeAtEval.present) {
      map['market_regime_at_eval'] = Variable<String>(marketRegimeAtEval.value);
    }
    if (evaluatedAtUtc.present) {
      map['evaluated_at_utc'] = Variable<int>(evaluatedAtUtc.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PredictionOutcomesCompanion(')
          ..write('id: $id, ')
          ..write('predictionId: $predictionId, ')
          ..write('actualOutcome: $actualOutcome, ')
          ..write('realizedReturnPct: $realizedReturnPct, ')
          ..write('brierScore: $brierScore, ')
          ..write('marketRegimeAtEval: $marketRegimeAtEval, ')
          ..write('evaluatedAtUtc: $evaluatedAtUtc, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $PaperTradingPositionsTable extends PaperTradingPositions
    with TableInfo<$PaperTradingPositionsTable, PaperTradingPosition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaperTradingPositionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _instrumentSymbolMeta = const VerificationMeta(
    'instrumentSymbol',
  );
  @override
  late final GeneratedColumn<String> instrumentSymbol = GeneratedColumn<String>(
    'instrument_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exchangeCodeMeta = const VerificationMeta(
    'exchangeCode',
  );
  @override
  late final GeneratedColumn<String> exchangeCode = GeneratedColumn<String>(
    'exchange_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sideMeta = const VerificationMeta('side');
  @override
  late final GeneratedColumn<String> side = GeneratedColumn<String>(
    'side',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entryPriceMeta = const VerificationMeta(
    'entryPrice',
  );
  @override
  late final GeneratedColumn<double> entryPrice = GeneratedColumn<double>(
    'entry_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stopLossMeta = const VerificationMeta(
    'stopLoss',
  );
  @override
  late final GeneratedColumn<double> stopLoss = GeneratedColumn<double>(
    'stop_loss',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetPriceMeta = const VerificationMeta(
    'targetPrice',
  );
  @override
  late final GeneratedColumn<double> targetPrice = GeneratedColumn<double>(
    'target_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _exitPriceMeta = const VerificationMeta(
    'exitPrice',
  );
  @override
  late final GeneratedColumn<double> exitPrice = GeneratedColumn<double>(
    'exit_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalChargesMeta = const VerificationMeta(
    'totalCharges',
  );
  @override
  late final GeneratedColumn<double> totalCharges = GeneratedColumn<double>(
    'total_charges',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _realizedPnlMeta = const VerificationMeta(
    'realizedPnl',
  );
  @override
  late final GeneratedColumn<double> realizedPnl = GeneratedColumn<double>(
    'realized_pnl',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _openedAtUtcMeta = const VerificationMeta(
    'openedAtUtc',
  );
  @override
  late final GeneratedColumn<int> openedAtUtc = GeneratedColumn<int>(
    'opened_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _closedAtUtcMeta = const VerificationMeta(
    'closedAtUtc',
  );
  @override
  late final GeneratedColumn<int> closedAtUtc = GeneratedColumn<int>(
    'closed_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    instrumentSymbol,
    exchangeCode,
    side,
    quantity,
    entryPrice,
    stopLoss,
    targetPrice,
    exitPrice,
    totalCharges,
    realizedPnl,
    status,
    openedAtUtc,
    closedAtUtc,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'paper_trading_positions';
  @override
  VerificationContext validateIntegrity(
    Insertable<PaperTradingPosition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('instrument_symbol')) {
      context.handle(
        _instrumentSymbolMeta,
        instrumentSymbol.isAcceptableOrUnknown(
          data['instrument_symbol']!,
          _instrumentSymbolMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentSymbolMeta);
    }
    if (data.containsKey('exchange_code')) {
      context.handle(
        _exchangeCodeMeta,
        exchangeCode.isAcceptableOrUnknown(
          data['exchange_code']!,
          _exchangeCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exchangeCodeMeta);
    }
    if (data.containsKey('side')) {
      context.handle(
        _sideMeta,
        side.isAcceptableOrUnknown(data['side']!, _sideMeta),
      );
    } else if (isInserting) {
      context.missing(_sideMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('entry_price')) {
      context.handle(
        _entryPriceMeta,
        entryPrice.isAcceptableOrUnknown(data['entry_price']!, _entryPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_entryPriceMeta);
    }
    if (data.containsKey('stop_loss')) {
      context.handle(
        _stopLossMeta,
        stopLoss.isAcceptableOrUnknown(data['stop_loss']!, _stopLossMeta),
      );
    }
    if (data.containsKey('target_price')) {
      context.handle(
        _targetPriceMeta,
        targetPrice.isAcceptableOrUnknown(
          data['target_price']!,
          _targetPriceMeta,
        ),
      );
    }
    if (data.containsKey('exit_price')) {
      context.handle(
        _exitPriceMeta,
        exitPrice.isAcceptableOrUnknown(data['exit_price']!, _exitPriceMeta),
      );
    }
    if (data.containsKey('total_charges')) {
      context.handle(
        _totalChargesMeta,
        totalCharges.isAcceptableOrUnknown(
          data['total_charges']!,
          _totalChargesMeta,
        ),
      );
    }
    if (data.containsKey('realized_pnl')) {
      context.handle(
        _realizedPnlMeta,
        realizedPnl.isAcceptableOrUnknown(
          data['realized_pnl']!,
          _realizedPnlMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('opened_at_utc')) {
      context.handle(
        _openedAtUtcMeta,
        openedAtUtc.isAcceptableOrUnknown(
          data['opened_at_utc']!,
          _openedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_openedAtUtcMeta);
    }
    if (data.containsKey('closed_at_utc')) {
      context.handle(
        _closedAtUtcMeta,
        closedAtUtc.isAcceptableOrUnknown(
          data['closed_at_utc']!,
          _closedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaperTradingPosition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaperTradingPosition(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      instrumentSymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_symbol'],
      )!,
      exchangeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exchange_code'],
      )!,
      side: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}side'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      entryPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}entry_price'],
      )!,
      stopLoss: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stop_loss'],
      ),
      targetPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_price'],
      ),
      exitPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}exit_price'],
      ),
      totalCharges: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_charges'],
      )!,
      realizedPnl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}realized_pnl'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      openedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}opened_at_utc'],
      )!,
      closedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}closed_at_utc'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $PaperTradingPositionsTable createAlias(String alias) {
    return $PaperTradingPositionsTable(attachedDatabase, alias);
  }
}

class PaperTradingPosition extends DataClass
    implements Insertable<PaperTradingPosition> {
  final int id;
  final String instrumentSymbol;
  final String exchangeCode;
  final String side;
  final double quantity;
  final double entryPrice;
  final double? stopLoss;
  final double? targetPrice;
  final double? exitPrice;
  final double totalCharges;
  final double? realizedPnl;
  final String status;
  final int openedAtUtc;
  final int? closedAtUtc;
  final String? notes;
  const PaperTradingPosition({
    required this.id,
    required this.instrumentSymbol,
    required this.exchangeCode,
    required this.side,
    required this.quantity,
    required this.entryPrice,
    this.stopLoss,
    this.targetPrice,
    this.exitPrice,
    required this.totalCharges,
    this.realizedPnl,
    required this.status,
    required this.openedAtUtc,
    this.closedAtUtc,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['instrument_symbol'] = Variable<String>(instrumentSymbol);
    map['exchange_code'] = Variable<String>(exchangeCode);
    map['side'] = Variable<String>(side);
    map['quantity'] = Variable<double>(quantity);
    map['entry_price'] = Variable<double>(entryPrice);
    if (!nullToAbsent || stopLoss != null) {
      map['stop_loss'] = Variable<double>(stopLoss);
    }
    if (!nullToAbsent || targetPrice != null) {
      map['target_price'] = Variable<double>(targetPrice);
    }
    if (!nullToAbsent || exitPrice != null) {
      map['exit_price'] = Variable<double>(exitPrice);
    }
    map['total_charges'] = Variable<double>(totalCharges);
    if (!nullToAbsent || realizedPnl != null) {
      map['realized_pnl'] = Variable<double>(realizedPnl);
    }
    map['status'] = Variable<String>(status);
    map['opened_at_utc'] = Variable<int>(openedAtUtc);
    if (!nullToAbsent || closedAtUtc != null) {
      map['closed_at_utc'] = Variable<int>(closedAtUtc);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  PaperTradingPositionsCompanion toCompanion(bool nullToAbsent) {
    return PaperTradingPositionsCompanion(
      id: Value(id),
      instrumentSymbol: Value(instrumentSymbol),
      exchangeCode: Value(exchangeCode),
      side: Value(side),
      quantity: Value(quantity),
      entryPrice: Value(entryPrice),
      stopLoss: stopLoss == null && nullToAbsent
          ? const Value.absent()
          : Value(stopLoss),
      targetPrice: targetPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(targetPrice),
      exitPrice: exitPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(exitPrice),
      totalCharges: Value(totalCharges),
      realizedPnl: realizedPnl == null && nullToAbsent
          ? const Value.absent()
          : Value(realizedPnl),
      status: Value(status),
      openedAtUtc: Value(openedAtUtc),
      closedAtUtc: closedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(closedAtUtc),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory PaperTradingPosition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaperTradingPosition(
      id: serializer.fromJson<int>(json['id']),
      instrumentSymbol: serializer.fromJson<String>(json['instrumentSymbol']),
      exchangeCode: serializer.fromJson<String>(json['exchangeCode']),
      side: serializer.fromJson<String>(json['side']),
      quantity: serializer.fromJson<double>(json['quantity']),
      entryPrice: serializer.fromJson<double>(json['entryPrice']),
      stopLoss: serializer.fromJson<double?>(json['stopLoss']),
      targetPrice: serializer.fromJson<double?>(json['targetPrice']),
      exitPrice: serializer.fromJson<double?>(json['exitPrice']),
      totalCharges: serializer.fromJson<double>(json['totalCharges']),
      realizedPnl: serializer.fromJson<double?>(json['realizedPnl']),
      status: serializer.fromJson<String>(json['status']),
      openedAtUtc: serializer.fromJson<int>(json['openedAtUtc']),
      closedAtUtc: serializer.fromJson<int?>(json['closedAtUtc']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'instrumentSymbol': serializer.toJson<String>(instrumentSymbol),
      'exchangeCode': serializer.toJson<String>(exchangeCode),
      'side': serializer.toJson<String>(side),
      'quantity': serializer.toJson<double>(quantity),
      'entryPrice': serializer.toJson<double>(entryPrice),
      'stopLoss': serializer.toJson<double?>(stopLoss),
      'targetPrice': serializer.toJson<double?>(targetPrice),
      'exitPrice': serializer.toJson<double?>(exitPrice),
      'totalCharges': serializer.toJson<double>(totalCharges),
      'realizedPnl': serializer.toJson<double?>(realizedPnl),
      'status': serializer.toJson<String>(status),
      'openedAtUtc': serializer.toJson<int>(openedAtUtc),
      'closedAtUtc': serializer.toJson<int?>(closedAtUtc),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  PaperTradingPosition copyWith({
    int? id,
    String? instrumentSymbol,
    String? exchangeCode,
    String? side,
    double? quantity,
    double? entryPrice,
    Value<double?> stopLoss = const Value.absent(),
    Value<double?> targetPrice = const Value.absent(),
    Value<double?> exitPrice = const Value.absent(),
    double? totalCharges,
    Value<double?> realizedPnl = const Value.absent(),
    String? status,
    int? openedAtUtc,
    Value<int?> closedAtUtc = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => PaperTradingPosition(
    id: id ?? this.id,
    instrumentSymbol: instrumentSymbol ?? this.instrumentSymbol,
    exchangeCode: exchangeCode ?? this.exchangeCode,
    side: side ?? this.side,
    quantity: quantity ?? this.quantity,
    entryPrice: entryPrice ?? this.entryPrice,
    stopLoss: stopLoss.present ? stopLoss.value : this.stopLoss,
    targetPrice: targetPrice.present ? targetPrice.value : this.targetPrice,
    exitPrice: exitPrice.present ? exitPrice.value : this.exitPrice,
    totalCharges: totalCharges ?? this.totalCharges,
    realizedPnl: realizedPnl.present ? realizedPnl.value : this.realizedPnl,
    status: status ?? this.status,
    openedAtUtc: openedAtUtc ?? this.openedAtUtc,
    closedAtUtc: closedAtUtc.present ? closedAtUtc.value : this.closedAtUtc,
    notes: notes.present ? notes.value : this.notes,
  );
  PaperTradingPosition copyWithCompanion(PaperTradingPositionsCompanion data) {
    return PaperTradingPosition(
      id: data.id.present ? data.id.value : this.id,
      instrumentSymbol: data.instrumentSymbol.present
          ? data.instrumentSymbol.value
          : this.instrumentSymbol,
      exchangeCode: data.exchangeCode.present
          ? data.exchangeCode.value
          : this.exchangeCode,
      side: data.side.present ? data.side.value : this.side,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      entryPrice: data.entryPrice.present
          ? data.entryPrice.value
          : this.entryPrice,
      stopLoss: data.stopLoss.present ? data.stopLoss.value : this.stopLoss,
      targetPrice: data.targetPrice.present
          ? data.targetPrice.value
          : this.targetPrice,
      exitPrice: data.exitPrice.present ? data.exitPrice.value : this.exitPrice,
      totalCharges: data.totalCharges.present
          ? data.totalCharges.value
          : this.totalCharges,
      realizedPnl: data.realizedPnl.present
          ? data.realizedPnl.value
          : this.realizedPnl,
      status: data.status.present ? data.status.value : this.status,
      openedAtUtc: data.openedAtUtc.present
          ? data.openedAtUtc.value
          : this.openedAtUtc,
      closedAtUtc: data.closedAtUtc.present
          ? data.closedAtUtc.value
          : this.closedAtUtc,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaperTradingPosition(')
          ..write('id: $id, ')
          ..write('instrumentSymbol: $instrumentSymbol, ')
          ..write('exchangeCode: $exchangeCode, ')
          ..write('side: $side, ')
          ..write('quantity: $quantity, ')
          ..write('entryPrice: $entryPrice, ')
          ..write('stopLoss: $stopLoss, ')
          ..write('targetPrice: $targetPrice, ')
          ..write('exitPrice: $exitPrice, ')
          ..write('totalCharges: $totalCharges, ')
          ..write('realizedPnl: $realizedPnl, ')
          ..write('status: $status, ')
          ..write('openedAtUtc: $openedAtUtc, ')
          ..write('closedAtUtc: $closedAtUtc, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    instrumentSymbol,
    exchangeCode,
    side,
    quantity,
    entryPrice,
    stopLoss,
    targetPrice,
    exitPrice,
    totalCharges,
    realizedPnl,
    status,
    openedAtUtc,
    closedAtUtc,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaperTradingPosition &&
          other.id == this.id &&
          other.instrumentSymbol == this.instrumentSymbol &&
          other.exchangeCode == this.exchangeCode &&
          other.side == this.side &&
          other.quantity == this.quantity &&
          other.entryPrice == this.entryPrice &&
          other.stopLoss == this.stopLoss &&
          other.targetPrice == this.targetPrice &&
          other.exitPrice == this.exitPrice &&
          other.totalCharges == this.totalCharges &&
          other.realizedPnl == this.realizedPnl &&
          other.status == this.status &&
          other.openedAtUtc == this.openedAtUtc &&
          other.closedAtUtc == this.closedAtUtc &&
          other.notes == this.notes);
}

class PaperTradingPositionsCompanion
    extends UpdateCompanion<PaperTradingPosition> {
  final Value<int> id;
  final Value<String> instrumentSymbol;
  final Value<String> exchangeCode;
  final Value<String> side;
  final Value<double> quantity;
  final Value<double> entryPrice;
  final Value<double?> stopLoss;
  final Value<double?> targetPrice;
  final Value<double?> exitPrice;
  final Value<double> totalCharges;
  final Value<double?> realizedPnl;
  final Value<String> status;
  final Value<int> openedAtUtc;
  final Value<int?> closedAtUtc;
  final Value<String?> notes;
  const PaperTradingPositionsCompanion({
    this.id = const Value.absent(),
    this.instrumentSymbol = const Value.absent(),
    this.exchangeCode = const Value.absent(),
    this.side = const Value.absent(),
    this.quantity = const Value.absent(),
    this.entryPrice = const Value.absent(),
    this.stopLoss = const Value.absent(),
    this.targetPrice = const Value.absent(),
    this.exitPrice = const Value.absent(),
    this.totalCharges = const Value.absent(),
    this.realizedPnl = const Value.absent(),
    this.status = const Value.absent(),
    this.openedAtUtc = const Value.absent(),
    this.closedAtUtc = const Value.absent(),
    this.notes = const Value.absent(),
  });
  PaperTradingPositionsCompanion.insert({
    this.id = const Value.absent(),
    required String instrumentSymbol,
    required String exchangeCode,
    required String side,
    required double quantity,
    required double entryPrice,
    this.stopLoss = const Value.absent(),
    this.targetPrice = const Value.absent(),
    this.exitPrice = const Value.absent(),
    this.totalCharges = const Value.absent(),
    this.realizedPnl = const Value.absent(),
    required String status,
    required int openedAtUtc,
    this.closedAtUtc = const Value.absent(),
    this.notes = const Value.absent(),
  }) : instrumentSymbol = Value(instrumentSymbol),
       exchangeCode = Value(exchangeCode),
       side = Value(side),
       quantity = Value(quantity),
       entryPrice = Value(entryPrice),
       status = Value(status),
       openedAtUtc = Value(openedAtUtc);
  static Insertable<PaperTradingPosition> custom({
    Expression<int>? id,
    Expression<String>? instrumentSymbol,
    Expression<String>? exchangeCode,
    Expression<String>? side,
    Expression<double>? quantity,
    Expression<double>? entryPrice,
    Expression<double>? stopLoss,
    Expression<double>? targetPrice,
    Expression<double>? exitPrice,
    Expression<double>? totalCharges,
    Expression<double>? realizedPnl,
    Expression<String>? status,
    Expression<int>? openedAtUtc,
    Expression<int>? closedAtUtc,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (instrumentSymbol != null) 'instrument_symbol': instrumentSymbol,
      if (exchangeCode != null) 'exchange_code': exchangeCode,
      if (side != null) 'side': side,
      if (quantity != null) 'quantity': quantity,
      if (entryPrice != null) 'entry_price': entryPrice,
      if (stopLoss != null) 'stop_loss': stopLoss,
      if (targetPrice != null) 'target_price': targetPrice,
      if (exitPrice != null) 'exit_price': exitPrice,
      if (totalCharges != null) 'total_charges': totalCharges,
      if (realizedPnl != null) 'realized_pnl': realizedPnl,
      if (status != null) 'status': status,
      if (openedAtUtc != null) 'opened_at_utc': openedAtUtc,
      if (closedAtUtc != null) 'closed_at_utc': closedAtUtc,
      if (notes != null) 'notes': notes,
    });
  }

  PaperTradingPositionsCompanion copyWith({
    Value<int>? id,
    Value<String>? instrumentSymbol,
    Value<String>? exchangeCode,
    Value<String>? side,
    Value<double>? quantity,
    Value<double>? entryPrice,
    Value<double?>? stopLoss,
    Value<double?>? targetPrice,
    Value<double?>? exitPrice,
    Value<double>? totalCharges,
    Value<double?>? realizedPnl,
    Value<String>? status,
    Value<int>? openedAtUtc,
    Value<int?>? closedAtUtc,
    Value<String?>? notes,
  }) {
    return PaperTradingPositionsCompanion(
      id: id ?? this.id,
      instrumentSymbol: instrumentSymbol ?? this.instrumentSymbol,
      exchangeCode: exchangeCode ?? this.exchangeCode,
      side: side ?? this.side,
      quantity: quantity ?? this.quantity,
      entryPrice: entryPrice ?? this.entryPrice,
      stopLoss: stopLoss ?? this.stopLoss,
      targetPrice: targetPrice ?? this.targetPrice,
      exitPrice: exitPrice ?? this.exitPrice,
      totalCharges: totalCharges ?? this.totalCharges,
      realizedPnl: realizedPnl ?? this.realizedPnl,
      status: status ?? this.status,
      openedAtUtc: openedAtUtc ?? this.openedAtUtc,
      closedAtUtc: closedAtUtc ?? this.closedAtUtc,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (instrumentSymbol.present) {
      map['instrument_symbol'] = Variable<String>(instrumentSymbol.value);
    }
    if (exchangeCode.present) {
      map['exchange_code'] = Variable<String>(exchangeCode.value);
    }
    if (side.present) {
      map['side'] = Variable<String>(side.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (entryPrice.present) {
      map['entry_price'] = Variable<double>(entryPrice.value);
    }
    if (stopLoss.present) {
      map['stop_loss'] = Variable<double>(stopLoss.value);
    }
    if (targetPrice.present) {
      map['target_price'] = Variable<double>(targetPrice.value);
    }
    if (exitPrice.present) {
      map['exit_price'] = Variable<double>(exitPrice.value);
    }
    if (totalCharges.present) {
      map['total_charges'] = Variable<double>(totalCharges.value);
    }
    if (realizedPnl.present) {
      map['realized_pnl'] = Variable<double>(realizedPnl.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (openedAtUtc.present) {
      map['opened_at_utc'] = Variable<int>(openedAtUtc.value);
    }
    if (closedAtUtc.present) {
      map['closed_at_utc'] = Variable<int>(closedAtUtc.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaperTradingPositionsCompanion(')
          ..write('id: $id, ')
          ..write('instrumentSymbol: $instrumentSymbol, ')
          ..write('exchangeCode: $exchangeCode, ')
          ..write('side: $side, ')
          ..write('quantity: $quantity, ')
          ..write('entryPrice: $entryPrice, ')
          ..write('stopLoss: $stopLoss, ')
          ..write('targetPrice: $targetPrice, ')
          ..write('exitPrice: $exitPrice, ')
          ..write('totalCharges: $totalCharges, ')
          ..write('realizedPnl: $realizedPnl, ')
          ..write('status: $status, ')
          ..write('openedAtUtc: $openedAtUtc, ')
          ..write('closedAtUtc: $closedAtUtc, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $PaperTradingOrdersTable extends PaperTradingOrders
    with TableInfo<$PaperTradingOrdersTable, PaperTradingOrder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaperTradingOrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _positionIdMeta = const VerificationMeta(
    'positionId',
  );
  @override
  late final GeneratedColumn<int> positionId = GeneratedColumn<int>(
    'position_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES paper_trading_positions (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _instrumentSymbolMeta = const VerificationMeta(
    'instrumentSymbol',
  );
  @override
  late final GeneratedColumn<String> instrumentSymbol = GeneratedColumn<String>(
    'instrument_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sideMeta = const VerificationMeta('side');
  @override
  late final GeneratedColumn<String> side = GeneratedColumn<String>(
    'side',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderTypeMeta = const VerificationMeta(
    'orderType',
  );
  @override
  late final GeneratedColumn<String> orderType = GeneratedColumn<String>(
    'order_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chargesMeta = const VerificationMeta(
    'charges',
  );
  @override
  late final GeneratedColumn<double> charges = GeneratedColumn<double>(
    'charges',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    positionId,
    instrumentSymbol,
    side,
    orderType,
    quantity,
    price,
    charges,
    status,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'paper_trading_orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<PaperTradingOrder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('position_id')) {
      context.handle(
        _positionIdMeta,
        positionId.isAcceptableOrUnknown(data['position_id']!, _positionIdMeta),
      );
    }
    if (data.containsKey('instrument_symbol')) {
      context.handle(
        _instrumentSymbolMeta,
        instrumentSymbol.isAcceptableOrUnknown(
          data['instrument_symbol']!,
          _instrumentSymbolMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentSymbolMeta);
    }
    if (data.containsKey('side')) {
      context.handle(
        _sideMeta,
        side.isAcceptableOrUnknown(data['side']!, _sideMeta),
      );
    } else if (isInserting) {
      context.missing(_sideMeta);
    }
    if (data.containsKey('order_type')) {
      context.handle(
        _orderTypeMeta,
        orderType.isAcceptableOrUnknown(data['order_type']!, _orderTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_orderTypeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('charges')) {
      context.handle(
        _chargesMeta,
        charges.isAcceptableOrUnknown(data['charges']!, _chargesMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaperTradingOrder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaperTradingOrder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      positionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position_id'],
      ),
      instrumentSymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_symbol'],
      )!,
      side: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}side'],
      )!,
      orderType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_type'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price'],
      )!,
      charges: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}charges'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $PaperTradingOrdersTable createAlias(String alias) {
    return $PaperTradingOrdersTable(attachedDatabase, alias);
  }
}

class PaperTradingOrder extends DataClass
    implements Insertable<PaperTradingOrder> {
  final int id;
  final int? positionId;
  final String instrumentSymbol;
  final String side;
  final String orderType;
  final double quantity;
  final double price;
  final double charges;
  final String status;
  final int createdAtUtc;
  const PaperTradingOrder({
    required this.id,
    this.positionId,
    required this.instrumentSymbol,
    required this.side,
    required this.orderType,
    required this.quantity,
    required this.price,
    required this.charges,
    required this.status,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || positionId != null) {
      map['position_id'] = Variable<int>(positionId);
    }
    map['instrument_symbol'] = Variable<String>(instrumentSymbol);
    map['side'] = Variable<String>(side);
    map['order_type'] = Variable<String>(orderType);
    map['quantity'] = Variable<double>(quantity);
    map['price'] = Variable<double>(price);
    map['charges'] = Variable<double>(charges);
    map['status'] = Variable<String>(status);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    return map;
  }

  PaperTradingOrdersCompanion toCompanion(bool nullToAbsent) {
    return PaperTradingOrdersCompanion(
      id: Value(id),
      positionId: positionId == null && nullToAbsent
          ? const Value.absent()
          : Value(positionId),
      instrumentSymbol: Value(instrumentSymbol),
      side: Value(side),
      orderType: Value(orderType),
      quantity: Value(quantity),
      price: Value(price),
      charges: Value(charges),
      status: Value(status),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory PaperTradingOrder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaperTradingOrder(
      id: serializer.fromJson<int>(json['id']),
      positionId: serializer.fromJson<int?>(json['positionId']),
      instrumentSymbol: serializer.fromJson<String>(json['instrumentSymbol']),
      side: serializer.fromJson<String>(json['side']),
      orderType: serializer.fromJson<String>(json['orderType']),
      quantity: serializer.fromJson<double>(json['quantity']),
      price: serializer.fromJson<double>(json['price']),
      charges: serializer.fromJson<double>(json['charges']),
      status: serializer.fromJson<String>(json['status']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'positionId': serializer.toJson<int?>(positionId),
      'instrumentSymbol': serializer.toJson<String>(instrumentSymbol),
      'side': serializer.toJson<String>(side),
      'orderType': serializer.toJson<String>(orderType),
      'quantity': serializer.toJson<double>(quantity),
      'price': serializer.toJson<double>(price),
      'charges': serializer.toJson<double>(charges),
      'status': serializer.toJson<String>(status),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
    };
  }

  PaperTradingOrder copyWith({
    int? id,
    Value<int?> positionId = const Value.absent(),
    String? instrumentSymbol,
    String? side,
    String? orderType,
    double? quantity,
    double? price,
    double? charges,
    String? status,
    int? createdAtUtc,
  }) => PaperTradingOrder(
    id: id ?? this.id,
    positionId: positionId.present ? positionId.value : this.positionId,
    instrumentSymbol: instrumentSymbol ?? this.instrumentSymbol,
    side: side ?? this.side,
    orderType: orderType ?? this.orderType,
    quantity: quantity ?? this.quantity,
    price: price ?? this.price,
    charges: charges ?? this.charges,
    status: status ?? this.status,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  PaperTradingOrder copyWithCompanion(PaperTradingOrdersCompanion data) {
    return PaperTradingOrder(
      id: data.id.present ? data.id.value : this.id,
      positionId: data.positionId.present
          ? data.positionId.value
          : this.positionId,
      instrumentSymbol: data.instrumentSymbol.present
          ? data.instrumentSymbol.value
          : this.instrumentSymbol,
      side: data.side.present ? data.side.value : this.side,
      orderType: data.orderType.present ? data.orderType.value : this.orderType,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      price: data.price.present ? data.price.value : this.price,
      charges: data.charges.present ? data.charges.value : this.charges,
      status: data.status.present ? data.status.value : this.status,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaperTradingOrder(')
          ..write('id: $id, ')
          ..write('positionId: $positionId, ')
          ..write('instrumentSymbol: $instrumentSymbol, ')
          ..write('side: $side, ')
          ..write('orderType: $orderType, ')
          ..write('quantity: $quantity, ')
          ..write('price: $price, ')
          ..write('charges: $charges, ')
          ..write('status: $status, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    positionId,
    instrumentSymbol,
    side,
    orderType,
    quantity,
    price,
    charges,
    status,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaperTradingOrder &&
          other.id == this.id &&
          other.positionId == this.positionId &&
          other.instrumentSymbol == this.instrumentSymbol &&
          other.side == this.side &&
          other.orderType == this.orderType &&
          other.quantity == this.quantity &&
          other.price == this.price &&
          other.charges == this.charges &&
          other.status == this.status &&
          other.createdAtUtc == this.createdAtUtc);
}

class PaperTradingOrdersCompanion extends UpdateCompanion<PaperTradingOrder> {
  final Value<int> id;
  final Value<int?> positionId;
  final Value<String> instrumentSymbol;
  final Value<String> side;
  final Value<String> orderType;
  final Value<double> quantity;
  final Value<double> price;
  final Value<double> charges;
  final Value<String> status;
  final Value<int> createdAtUtc;
  const PaperTradingOrdersCompanion({
    this.id = const Value.absent(),
    this.positionId = const Value.absent(),
    this.instrumentSymbol = const Value.absent(),
    this.side = const Value.absent(),
    this.orderType = const Value.absent(),
    this.quantity = const Value.absent(),
    this.price = const Value.absent(),
    this.charges = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
  });
  PaperTradingOrdersCompanion.insert({
    this.id = const Value.absent(),
    this.positionId = const Value.absent(),
    required String instrumentSymbol,
    required String side,
    required String orderType,
    required double quantity,
    required double price,
    this.charges = const Value.absent(),
    required String status,
    required int createdAtUtc,
  }) : instrumentSymbol = Value(instrumentSymbol),
       side = Value(side),
       orderType = Value(orderType),
       quantity = Value(quantity),
       price = Value(price),
       status = Value(status),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<PaperTradingOrder> custom({
    Expression<int>? id,
    Expression<int>? positionId,
    Expression<String>? instrumentSymbol,
    Expression<String>? side,
    Expression<String>? orderType,
    Expression<double>? quantity,
    Expression<double>? price,
    Expression<double>? charges,
    Expression<String>? status,
    Expression<int>? createdAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (positionId != null) 'position_id': positionId,
      if (instrumentSymbol != null) 'instrument_symbol': instrumentSymbol,
      if (side != null) 'side': side,
      if (orderType != null) 'order_type': orderType,
      if (quantity != null) 'quantity': quantity,
      if (price != null) 'price': price,
      if (charges != null) 'charges': charges,
      if (status != null) 'status': status,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
    });
  }

  PaperTradingOrdersCompanion copyWith({
    Value<int>? id,
    Value<int?>? positionId,
    Value<String>? instrumentSymbol,
    Value<String>? side,
    Value<String>? orderType,
    Value<double>? quantity,
    Value<double>? price,
    Value<double>? charges,
    Value<String>? status,
    Value<int>? createdAtUtc,
  }) {
    return PaperTradingOrdersCompanion(
      id: id ?? this.id,
      positionId: positionId ?? this.positionId,
      instrumentSymbol: instrumentSymbol ?? this.instrumentSymbol,
      side: side ?? this.side,
      orderType: orderType ?? this.orderType,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      charges: charges ?? this.charges,
      status: status ?? this.status,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (positionId.present) {
      map['position_id'] = Variable<int>(positionId.value);
    }
    if (instrumentSymbol.present) {
      map['instrument_symbol'] = Variable<String>(instrumentSymbol.value);
    }
    if (side.present) {
      map['side'] = Variable<String>(side.value);
    }
    if (orderType.present) {
      map['order_type'] = Variable<String>(orderType.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (charges.present) {
      map['charges'] = Variable<double>(charges.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaperTradingOrdersCompanion(')
          ..write('id: $id, ')
          ..write('positionId: $positionId, ')
          ..write('instrumentSymbol: $instrumentSymbol, ')
          ..write('side: $side, ')
          ..write('orderType: $orderType, ')
          ..write('quantity: $quantity, ')
          ..write('price: $price, ')
          ..write('charges: $charges, ')
          ..write('status: $status, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }
}

class $TradingJournalTable extends TradingJournal
    with TableInfo<$TradingJournalTable, TradingJournalData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TradingJournalTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _positionIdMeta = const VerificationMeta(
    'positionId',
  );
  @override
  late final GeneratedColumn<int> positionId = GeneratedColumn<int>(
    'position_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES paper_trading_positions (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _setupTypeMeta = const VerificationMeta(
    'setupType',
  );
  @override
  late final GeneratedColumn<String> setupType = GeneratedColumn<String>(
    'setup_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emotionsOrDisciplineMeta =
      const VerificationMeta('emotionsOrDiscipline');
  @override
  late final GeneratedColumn<String> emotionsOrDiscipline =
      GeneratedColumn<String>(
        'emotions_or_discipline',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    positionId,
    title,
    setupType,
    notes,
    emotionsOrDiscipline,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trading_journal';
  @override
  VerificationContext validateIntegrity(
    Insertable<TradingJournalData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('position_id')) {
      context.handle(
        _positionIdMeta,
        positionId.isAcceptableOrUnknown(data['position_id']!, _positionIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('setup_type')) {
      context.handle(
        _setupTypeMeta,
        setupType.isAcceptableOrUnknown(data['setup_type']!, _setupTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_setupTypeMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    if (data.containsKey('emotions_or_discipline')) {
      context.handle(
        _emotionsOrDisciplineMeta,
        emotionsOrDiscipline.isAcceptableOrUnknown(
          data['emotions_or_discipline']!,
          _emotionsOrDisciplineMeta,
        ),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TradingJournalData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TradingJournalData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      positionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      setupType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}setup_type'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      emotionsOrDiscipline: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emotions_or_discipline'],
      ),
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $TradingJournalTable createAlias(String alias) {
    return $TradingJournalTable(attachedDatabase, alias);
  }
}

class TradingJournalData extends DataClass
    implements Insertable<TradingJournalData> {
  final int id;
  final int? positionId;
  final String title;
  final String setupType;
  final String notes;
  final String? emotionsOrDiscipline;
  final int createdAtUtc;
  const TradingJournalData({
    required this.id,
    this.positionId,
    required this.title,
    required this.setupType,
    required this.notes,
    this.emotionsOrDiscipline,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || positionId != null) {
      map['position_id'] = Variable<int>(positionId);
    }
    map['title'] = Variable<String>(title);
    map['setup_type'] = Variable<String>(setupType);
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || emotionsOrDiscipline != null) {
      map['emotions_or_discipline'] = Variable<String>(emotionsOrDiscipline);
    }
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    return map;
  }

  TradingJournalCompanion toCompanion(bool nullToAbsent) {
    return TradingJournalCompanion(
      id: Value(id),
      positionId: positionId == null && nullToAbsent
          ? const Value.absent()
          : Value(positionId),
      title: Value(title),
      setupType: Value(setupType),
      notes: Value(notes),
      emotionsOrDiscipline: emotionsOrDiscipline == null && nullToAbsent
          ? const Value.absent()
          : Value(emotionsOrDiscipline),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory TradingJournalData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TradingJournalData(
      id: serializer.fromJson<int>(json['id']),
      positionId: serializer.fromJson<int?>(json['positionId']),
      title: serializer.fromJson<String>(json['title']),
      setupType: serializer.fromJson<String>(json['setupType']),
      notes: serializer.fromJson<String>(json['notes']),
      emotionsOrDiscipline: serializer.fromJson<String?>(
        json['emotionsOrDiscipline'],
      ),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'positionId': serializer.toJson<int?>(positionId),
      'title': serializer.toJson<String>(title),
      'setupType': serializer.toJson<String>(setupType),
      'notes': serializer.toJson<String>(notes),
      'emotionsOrDiscipline': serializer.toJson<String?>(emotionsOrDiscipline),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
    };
  }

  TradingJournalData copyWith({
    int? id,
    Value<int?> positionId = const Value.absent(),
    String? title,
    String? setupType,
    String? notes,
    Value<String?> emotionsOrDiscipline = const Value.absent(),
    int? createdAtUtc,
  }) => TradingJournalData(
    id: id ?? this.id,
    positionId: positionId.present ? positionId.value : this.positionId,
    title: title ?? this.title,
    setupType: setupType ?? this.setupType,
    notes: notes ?? this.notes,
    emotionsOrDiscipline: emotionsOrDiscipline.present
        ? emotionsOrDiscipline.value
        : this.emotionsOrDiscipline,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  TradingJournalData copyWithCompanion(TradingJournalCompanion data) {
    return TradingJournalData(
      id: data.id.present ? data.id.value : this.id,
      positionId: data.positionId.present
          ? data.positionId.value
          : this.positionId,
      title: data.title.present ? data.title.value : this.title,
      setupType: data.setupType.present ? data.setupType.value : this.setupType,
      notes: data.notes.present ? data.notes.value : this.notes,
      emotionsOrDiscipline: data.emotionsOrDiscipline.present
          ? data.emotionsOrDiscipline.value
          : this.emotionsOrDiscipline,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TradingJournalData(')
          ..write('id: $id, ')
          ..write('positionId: $positionId, ')
          ..write('title: $title, ')
          ..write('setupType: $setupType, ')
          ..write('notes: $notes, ')
          ..write('emotionsOrDiscipline: $emotionsOrDiscipline, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    positionId,
    title,
    setupType,
    notes,
    emotionsOrDiscipline,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TradingJournalData &&
          other.id == this.id &&
          other.positionId == this.positionId &&
          other.title == this.title &&
          other.setupType == this.setupType &&
          other.notes == this.notes &&
          other.emotionsOrDiscipline == this.emotionsOrDiscipline &&
          other.createdAtUtc == this.createdAtUtc);
}

class TradingJournalCompanion extends UpdateCompanion<TradingJournalData> {
  final Value<int> id;
  final Value<int?> positionId;
  final Value<String> title;
  final Value<String> setupType;
  final Value<String> notes;
  final Value<String?> emotionsOrDiscipline;
  final Value<int> createdAtUtc;
  const TradingJournalCompanion({
    this.id = const Value.absent(),
    this.positionId = const Value.absent(),
    this.title = const Value.absent(),
    this.setupType = const Value.absent(),
    this.notes = const Value.absent(),
    this.emotionsOrDiscipline = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
  });
  TradingJournalCompanion.insert({
    this.id = const Value.absent(),
    this.positionId = const Value.absent(),
    required String title,
    required String setupType,
    required String notes,
    this.emotionsOrDiscipline = const Value.absent(),
    required int createdAtUtc,
  }) : title = Value(title),
       setupType = Value(setupType),
       notes = Value(notes),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<TradingJournalData> custom({
    Expression<int>? id,
    Expression<int>? positionId,
    Expression<String>? title,
    Expression<String>? setupType,
    Expression<String>? notes,
    Expression<String>? emotionsOrDiscipline,
    Expression<int>? createdAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (positionId != null) 'position_id': positionId,
      if (title != null) 'title': title,
      if (setupType != null) 'setup_type': setupType,
      if (notes != null) 'notes': notes,
      if (emotionsOrDiscipline != null)
        'emotions_or_discipline': emotionsOrDiscipline,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
    });
  }

  TradingJournalCompanion copyWith({
    Value<int>? id,
    Value<int?>? positionId,
    Value<String>? title,
    Value<String>? setupType,
    Value<String>? notes,
    Value<String?>? emotionsOrDiscipline,
    Value<int>? createdAtUtc,
  }) {
    return TradingJournalCompanion(
      id: id ?? this.id,
      positionId: positionId ?? this.positionId,
      title: title ?? this.title,
      setupType: setupType ?? this.setupType,
      notes: notes ?? this.notes,
      emotionsOrDiscipline: emotionsOrDiscipline ?? this.emotionsOrDiscipline,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (positionId.present) {
      map['position_id'] = Variable<int>(positionId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (setupType.present) {
      map['setup_type'] = Variable<String>(setupType.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (emotionsOrDiscipline.present) {
      map['emotions_or_discipline'] = Variable<String>(
        emotionsOrDiscipline.value,
      );
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TradingJournalCompanion(')
          ..write('id: $id, ')
          ..write('positionId: $positionId, ')
          ..write('title: $title, ')
          ..write('setupType: $setupType, ')
          ..write('notes: $notes, ')
          ..write('emotionsOrDiscipline: $emotionsOrDiscipline, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }
}

class $BacktestingResultsTable extends BacktestingResults
    with TableInfo<$BacktestingResultsTable, BacktestingResult> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BacktestingResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _strategyNameMeta = const VerificationMeta(
    'strategyName',
  );
  @override
  late final GeneratedColumn<String> strategyName = GeneratedColumn<String>(
    'strategy_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instrumentSymbolMeta = const VerificationMeta(
    'instrumentSymbol',
  );
  @override
  late final GeneratedColumn<String> instrumentSymbol = GeneratedColumn<String>(
    'instrument_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timeframeMeta = const VerificationMeta(
    'timeframe',
  );
  @override
  late final GeneratedColumn<String> timeframe = GeneratedColumn<String>(
    'timeframe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startTimestampUtcMeta = const VerificationMeta(
    'startTimestampUtc',
  );
  @override
  late final GeneratedColumn<int> startTimestampUtc = GeneratedColumn<int>(
    'start_timestamp_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endTimestampUtcMeta = const VerificationMeta(
    'endTimestampUtc',
  );
  @override
  late final GeneratedColumn<int> endTimestampUtc = GeneratedColumn<int>(
    'end_timestamp_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isWalkForwardMeta = const VerificationMeta(
    'isWalkForward',
  );
  @override
  late final GeneratedColumn<bool> isWalkForward = GeneratedColumn<bool>(
    'is_walk_forward',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_walk_forward" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _totalTradesMeta = const VerificationMeta(
    'totalTrades',
  );
  @override
  late final GeneratedColumn<int> totalTrades = GeneratedColumn<int>(
    'total_trades',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _winningTradesMeta = const VerificationMeta(
    'winningTrades',
  );
  @override
  late final GeneratedColumn<int> winningTrades = GeneratedColumn<int>(
    'winning_trades',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _losingTradesMeta = const VerificationMeta(
    'losingTrades',
  );
  @override
  late final GeneratedColumn<int> losingTrades = GeneratedColumn<int>(
    'losing_trades',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _winRateMeta = const VerificationMeta(
    'winRate',
  );
  @override
  late final GeneratedColumn<double> winRate = GeneratedColumn<double>(
    'win_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _netReturnPctMeta = const VerificationMeta(
    'netReturnPct',
  );
  @override
  late final GeneratedColumn<double> netReturnPct = GeneratedColumn<double>(
    'net_return_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grossReturnPctMeta = const VerificationMeta(
    'grossReturnPct',
  );
  @override
  late final GeneratedColumn<double> grossReturnPct = GeneratedColumn<double>(
    'gross_return_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profitFactorMeta = const VerificationMeta(
    'profitFactor',
  );
  @override
  late final GeneratedColumn<double> profitFactor = GeneratedColumn<double>(
    'profit_factor',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _expectancyMeta = const VerificationMeta(
    'expectancy',
  );
  @override
  late final GeneratedColumn<double> expectancy = GeneratedColumn<double>(
    'expectancy',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxDrawdownPctMeta = const VerificationMeta(
    'maxDrawdownPct',
  );
  @override
  late final GeneratedColumn<double> maxDrawdownPct = GeneratedColumn<double>(
    'max_drawdown_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sharpeRatioMeta = const VerificationMeta(
    'sharpeRatio',
  );
  @override
  late final GeneratedColumn<double> sharpeRatio = GeneratedColumn<double>(
    'sharpe_ratio',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortinoRatioMeta = const VerificationMeta(
    'sortinoRatio',
  );
  @override
  late final GeneratedColumn<double> sortinoRatio = GeneratedColumn<double>(
    'sortino_ratio',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _equityCurveJsonMeta = const VerificationMeta(
    'equityCurveJson',
  );
  @override
  late final GeneratedColumn<String> equityCurveJson = GeneratedColumn<String>(
    'equity_curve_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parametersJsonMeta = const VerificationMeta(
    'parametersJson',
  );
  @override
  late final GeneratedColumn<String> parametersJson = GeneratedColumn<String>(
    'parameters_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _executedAtUtcMeta = const VerificationMeta(
    'executedAtUtc',
  );
  @override
  late final GeneratedColumn<int> executedAtUtc = GeneratedColumn<int>(
    'executed_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    strategyName,
    instrumentSymbol,
    timeframe,
    startTimestampUtc,
    endTimestampUtc,
    isWalkForward,
    totalTrades,
    winningTrades,
    losingTrades,
    winRate,
    netReturnPct,
    grossReturnPct,
    profitFactor,
    expectancy,
    maxDrawdownPct,
    sharpeRatio,
    sortinoRatio,
    equityCurveJson,
    parametersJson,
    executedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'backtesting_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<BacktestingResult> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('strategy_name')) {
      context.handle(
        _strategyNameMeta,
        strategyName.isAcceptableOrUnknown(
          data['strategy_name']!,
          _strategyNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_strategyNameMeta);
    }
    if (data.containsKey('instrument_symbol')) {
      context.handle(
        _instrumentSymbolMeta,
        instrumentSymbol.isAcceptableOrUnknown(
          data['instrument_symbol']!,
          _instrumentSymbolMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentSymbolMeta);
    }
    if (data.containsKey('timeframe')) {
      context.handle(
        _timeframeMeta,
        timeframe.isAcceptableOrUnknown(data['timeframe']!, _timeframeMeta),
      );
    } else if (isInserting) {
      context.missing(_timeframeMeta);
    }
    if (data.containsKey('start_timestamp_utc')) {
      context.handle(
        _startTimestampUtcMeta,
        startTimestampUtc.isAcceptableOrUnknown(
          data['start_timestamp_utc']!,
          _startTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startTimestampUtcMeta);
    }
    if (data.containsKey('end_timestamp_utc')) {
      context.handle(
        _endTimestampUtcMeta,
        endTimestampUtc.isAcceptableOrUnknown(
          data['end_timestamp_utc']!,
          _endTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_endTimestampUtcMeta);
    }
    if (data.containsKey('is_walk_forward')) {
      context.handle(
        _isWalkForwardMeta,
        isWalkForward.isAcceptableOrUnknown(
          data['is_walk_forward']!,
          _isWalkForwardMeta,
        ),
      );
    }
    if (data.containsKey('total_trades')) {
      context.handle(
        _totalTradesMeta,
        totalTrades.isAcceptableOrUnknown(
          data['total_trades']!,
          _totalTradesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalTradesMeta);
    }
    if (data.containsKey('winning_trades')) {
      context.handle(
        _winningTradesMeta,
        winningTrades.isAcceptableOrUnknown(
          data['winning_trades']!,
          _winningTradesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_winningTradesMeta);
    }
    if (data.containsKey('losing_trades')) {
      context.handle(
        _losingTradesMeta,
        losingTrades.isAcceptableOrUnknown(
          data['losing_trades']!,
          _losingTradesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_losingTradesMeta);
    }
    if (data.containsKey('win_rate')) {
      context.handle(
        _winRateMeta,
        winRate.isAcceptableOrUnknown(data['win_rate']!, _winRateMeta),
      );
    } else if (isInserting) {
      context.missing(_winRateMeta);
    }
    if (data.containsKey('net_return_pct')) {
      context.handle(
        _netReturnPctMeta,
        netReturnPct.isAcceptableOrUnknown(
          data['net_return_pct']!,
          _netReturnPctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_netReturnPctMeta);
    }
    if (data.containsKey('gross_return_pct')) {
      context.handle(
        _grossReturnPctMeta,
        grossReturnPct.isAcceptableOrUnknown(
          data['gross_return_pct']!,
          _grossReturnPctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_grossReturnPctMeta);
    }
    if (data.containsKey('profit_factor')) {
      context.handle(
        _profitFactorMeta,
        profitFactor.isAcceptableOrUnknown(
          data['profit_factor']!,
          _profitFactorMeta,
        ),
      );
    }
    if (data.containsKey('expectancy')) {
      context.handle(
        _expectancyMeta,
        expectancy.isAcceptableOrUnknown(data['expectancy']!, _expectancyMeta),
      );
    }
    if (data.containsKey('max_drawdown_pct')) {
      context.handle(
        _maxDrawdownPctMeta,
        maxDrawdownPct.isAcceptableOrUnknown(
          data['max_drawdown_pct']!,
          _maxDrawdownPctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maxDrawdownPctMeta);
    }
    if (data.containsKey('sharpe_ratio')) {
      context.handle(
        _sharpeRatioMeta,
        sharpeRatio.isAcceptableOrUnknown(
          data['sharpe_ratio']!,
          _sharpeRatioMeta,
        ),
      );
    }
    if (data.containsKey('sortino_ratio')) {
      context.handle(
        _sortinoRatioMeta,
        sortinoRatio.isAcceptableOrUnknown(
          data['sortino_ratio']!,
          _sortinoRatioMeta,
        ),
      );
    }
    if (data.containsKey('equity_curve_json')) {
      context.handle(
        _equityCurveJsonMeta,
        equityCurveJson.isAcceptableOrUnknown(
          data['equity_curve_json']!,
          _equityCurveJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_equityCurveJsonMeta);
    }
    if (data.containsKey('parameters_json')) {
      context.handle(
        _parametersJsonMeta,
        parametersJson.isAcceptableOrUnknown(
          data['parameters_json']!,
          _parametersJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_parametersJsonMeta);
    }
    if (data.containsKey('executed_at_utc')) {
      context.handle(
        _executedAtUtcMeta,
        executedAtUtc.isAcceptableOrUnknown(
          data['executed_at_utc']!,
          _executedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_executedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BacktestingResult map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BacktestingResult(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      strategyName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}strategy_name'],
      )!,
      instrumentSymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_symbol'],
      )!,
      timeframe: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timeframe'],
      )!,
      startTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_timestamp_utc'],
      )!,
      endTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_timestamp_utc'],
      )!,
      isWalkForward: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_walk_forward'],
      )!,
      totalTrades: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_trades'],
      )!,
      winningTrades: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}winning_trades'],
      )!,
      losingTrades: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}losing_trades'],
      )!,
      winRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}win_rate'],
      )!,
      netReturnPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}net_return_pct'],
      )!,
      grossReturnPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gross_return_pct'],
      )!,
      profitFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}profit_factor'],
      ),
      expectancy: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}expectancy'],
      ),
      maxDrawdownPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_drawdown_pct'],
      )!,
      sharpeRatio: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sharpe_ratio'],
      ),
      sortinoRatio: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sortino_ratio'],
      ),
      equityCurveJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}equity_curve_json'],
      )!,
      parametersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parameters_json'],
      )!,
      executedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}executed_at_utc'],
      )!,
    );
  }

  @override
  $BacktestingResultsTable createAlias(String alias) {
    return $BacktestingResultsTable(attachedDatabase, alias);
  }
}

class BacktestingResult extends DataClass
    implements Insertable<BacktestingResult> {
  final int id;
  final String strategyName;
  final String instrumentSymbol;
  final String timeframe;
  final int startTimestampUtc;
  final int endTimestampUtc;
  final bool isWalkForward;
  final int totalTrades;
  final int winningTrades;
  final int losingTrades;
  final double winRate;
  final double netReturnPct;
  final double grossReturnPct;
  final double? profitFactor;
  final double? expectancy;
  final double maxDrawdownPct;
  final double? sharpeRatio;
  final double? sortinoRatio;
  final String equityCurveJson;
  final String parametersJson;
  final int executedAtUtc;
  const BacktestingResult({
    required this.id,
    required this.strategyName,
    required this.instrumentSymbol,
    required this.timeframe,
    required this.startTimestampUtc,
    required this.endTimestampUtc,
    required this.isWalkForward,
    required this.totalTrades,
    required this.winningTrades,
    required this.losingTrades,
    required this.winRate,
    required this.netReturnPct,
    required this.grossReturnPct,
    this.profitFactor,
    this.expectancy,
    required this.maxDrawdownPct,
    this.sharpeRatio,
    this.sortinoRatio,
    required this.equityCurveJson,
    required this.parametersJson,
    required this.executedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['strategy_name'] = Variable<String>(strategyName);
    map['instrument_symbol'] = Variable<String>(instrumentSymbol);
    map['timeframe'] = Variable<String>(timeframe);
    map['start_timestamp_utc'] = Variable<int>(startTimestampUtc);
    map['end_timestamp_utc'] = Variable<int>(endTimestampUtc);
    map['is_walk_forward'] = Variable<bool>(isWalkForward);
    map['total_trades'] = Variable<int>(totalTrades);
    map['winning_trades'] = Variable<int>(winningTrades);
    map['losing_trades'] = Variable<int>(losingTrades);
    map['win_rate'] = Variable<double>(winRate);
    map['net_return_pct'] = Variable<double>(netReturnPct);
    map['gross_return_pct'] = Variable<double>(grossReturnPct);
    if (!nullToAbsent || profitFactor != null) {
      map['profit_factor'] = Variable<double>(profitFactor);
    }
    if (!nullToAbsent || expectancy != null) {
      map['expectancy'] = Variable<double>(expectancy);
    }
    map['max_drawdown_pct'] = Variable<double>(maxDrawdownPct);
    if (!nullToAbsent || sharpeRatio != null) {
      map['sharpe_ratio'] = Variable<double>(sharpeRatio);
    }
    if (!nullToAbsent || sortinoRatio != null) {
      map['sortino_ratio'] = Variable<double>(sortinoRatio);
    }
    map['equity_curve_json'] = Variable<String>(equityCurveJson);
    map['parameters_json'] = Variable<String>(parametersJson);
    map['executed_at_utc'] = Variable<int>(executedAtUtc);
    return map;
  }

  BacktestingResultsCompanion toCompanion(bool nullToAbsent) {
    return BacktestingResultsCompanion(
      id: Value(id),
      strategyName: Value(strategyName),
      instrumentSymbol: Value(instrumentSymbol),
      timeframe: Value(timeframe),
      startTimestampUtc: Value(startTimestampUtc),
      endTimestampUtc: Value(endTimestampUtc),
      isWalkForward: Value(isWalkForward),
      totalTrades: Value(totalTrades),
      winningTrades: Value(winningTrades),
      losingTrades: Value(losingTrades),
      winRate: Value(winRate),
      netReturnPct: Value(netReturnPct),
      grossReturnPct: Value(grossReturnPct),
      profitFactor: profitFactor == null && nullToAbsent
          ? const Value.absent()
          : Value(profitFactor),
      expectancy: expectancy == null && nullToAbsent
          ? const Value.absent()
          : Value(expectancy),
      maxDrawdownPct: Value(maxDrawdownPct),
      sharpeRatio: sharpeRatio == null && nullToAbsent
          ? const Value.absent()
          : Value(sharpeRatio),
      sortinoRatio: sortinoRatio == null && nullToAbsent
          ? const Value.absent()
          : Value(sortinoRatio),
      equityCurveJson: Value(equityCurveJson),
      parametersJson: Value(parametersJson),
      executedAtUtc: Value(executedAtUtc),
    );
  }

  factory BacktestingResult.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BacktestingResult(
      id: serializer.fromJson<int>(json['id']),
      strategyName: serializer.fromJson<String>(json['strategyName']),
      instrumentSymbol: serializer.fromJson<String>(json['instrumentSymbol']),
      timeframe: serializer.fromJson<String>(json['timeframe']),
      startTimestampUtc: serializer.fromJson<int>(json['startTimestampUtc']),
      endTimestampUtc: serializer.fromJson<int>(json['endTimestampUtc']),
      isWalkForward: serializer.fromJson<bool>(json['isWalkForward']),
      totalTrades: serializer.fromJson<int>(json['totalTrades']),
      winningTrades: serializer.fromJson<int>(json['winningTrades']),
      losingTrades: serializer.fromJson<int>(json['losingTrades']),
      winRate: serializer.fromJson<double>(json['winRate']),
      netReturnPct: serializer.fromJson<double>(json['netReturnPct']),
      grossReturnPct: serializer.fromJson<double>(json['grossReturnPct']),
      profitFactor: serializer.fromJson<double?>(json['profitFactor']),
      expectancy: serializer.fromJson<double?>(json['expectancy']),
      maxDrawdownPct: serializer.fromJson<double>(json['maxDrawdownPct']),
      sharpeRatio: serializer.fromJson<double?>(json['sharpeRatio']),
      sortinoRatio: serializer.fromJson<double?>(json['sortinoRatio']),
      equityCurveJson: serializer.fromJson<String>(json['equityCurveJson']),
      parametersJson: serializer.fromJson<String>(json['parametersJson']),
      executedAtUtc: serializer.fromJson<int>(json['executedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'strategyName': serializer.toJson<String>(strategyName),
      'instrumentSymbol': serializer.toJson<String>(instrumentSymbol),
      'timeframe': serializer.toJson<String>(timeframe),
      'startTimestampUtc': serializer.toJson<int>(startTimestampUtc),
      'endTimestampUtc': serializer.toJson<int>(endTimestampUtc),
      'isWalkForward': serializer.toJson<bool>(isWalkForward),
      'totalTrades': serializer.toJson<int>(totalTrades),
      'winningTrades': serializer.toJson<int>(winningTrades),
      'losingTrades': serializer.toJson<int>(losingTrades),
      'winRate': serializer.toJson<double>(winRate),
      'netReturnPct': serializer.toJson<double>(netReturnPct),
      'grossReturnPct': serializer.toJson<double>(grossReturnPct),
      'profitFactor': serializer.toJson<double?>(profitFactor),
      'expectancy': serializer.toJson<double?>(expectancy),
      'maxDrawdownPct': serializer.toJson<double>(maxDrawdownPct),
      'sharpeRatio': serializer.toJson<double?>(sharpeRatio),
      'sortinoRatio': serializer.toJson<double?>(sortinoRatio),
      'equityCurveJson': serializer.toJson<String>(equityCurveJson),
      'parametersJson': serializer.toJson<String>(parametersJson),
      'executedAtUtc': serializer.toJson<int>(executedAtUtc),
    };
  }

  BacktestingResult copyWith({
    int? id,
    String? strategyName,
    String? instrumentSymbol,
    String? timeframe,
    int? startTimestampUtc,
    int? endTimestampUtc,
    bool? isWalkForward,
    int? totalTrades,
    int? winningTrades,
    int? losingTrades,
    double? winRate,
    double? netReturnPct,
    double? grossReturnPct,
    Value<double?> profitFactor = const Value.absent(),
    Value<double?> expectancy = const Value.absent(),
    double? maxDrawdownPct,
    Value<double?> sharpeRatio = const Value.absent(),
    Value<double?> sortinoRatio = const Value.absent(),
    String? equityCurveJson,
    String? parametersJson,
    int? executedAtUtc,
  }) => BacktestingResult(
    id: id ?? this.id,
    strategyName: strategyName ?? this.strategyName,
    instrumentSymbol: instrumentSymbol ?? this.instrumentSymbol,
    timeframe: timeframe ?? this.timeframe,
    startTimestampUtc: startTimestampUtc ?? this.startTimestampUtc,
    endTimestampUtc: endTimestampUtc ?? this.endTimestampUtc,
    isWalkForward: isWalkForward ?? this.isWalkForward,
    totalTrades: totalTrades ?? this.totalTrades,
    winningTrades: winningTrades ?? this.winningTrades,
    losingTrades: losingTrades ?? this.losingTrades,
    winRate: winRate ?? this.winRate,
    netReturnPct: netReturnPct ?? this.netReturnPct,
    grossReturnPct: grossReturnPct ?? this.grossReturnPct,
    profitFactor: profitFactor.present ? profitFactor.value : this.profitFactor,
    expectancy: expectancy.present ? expectancy.value : this.expectancy,
    maxDrawdownPct: maxDrawdownPct ?? this.maxDrawdownPct,
    sharpeRatio: sharpeRatio.present ? sharpeRatio.value : this.sharpeRatio,
    sortinoRatio: sortinoRatio.present ? sortinoRatio.value : this.sortinoRatio,
    equityCurveJson: equityCurveJson ?? this.equityCurveJson,
    parametersJson: parametersJson ?? this.parametersJson,
    executedAtUtc: executedAtUtc ?? this.executedAtUtc,
  );
  BacktestingResult copyWithCompanion(BacktestingResultsCompanion data) {
    return BacktestingResult(
      id: data.id.present ? data.id.value : this.id,
      strategyName: data.strategyName.present
          ? data.strategyName.value
          : this.strategyName,
      instrumentSymbol: data.instrumentSymbol.present
          ? data.instrumentSymbol.value
          : this.instrumentSymbol,
      timeframe: data.timeframe.present ? data.timeframe.value : this.timeframe,
      startTimestampUtc: data.startTimestampUtc.present
          ? data.startTimestampUtc.value
          : this.startTimestampUtc,
      endTimestampUtc: data.endTimestampUtc.present
          ? data.endTimestampUtc.value
          : this.endTimestampUtc,
      isWalkForward: data.isWalkForward.present
          ? data.isWalkForward.value
          : this.isWalkForward,
      totalTrades: data.totalTrades.present
          ? data.totalTrades.value
          : this.totalTrades,
      winningTrades: data.winningTrades.present
          ? data.winningTrades.value
          : this.winningTrades,
      losingTrades: data.losingTrades.present
          ? data.losingTrades.value
          : this.losingTrades,
      winRate: data.winRate.present ? data.winRate.value : this.winRate,
      netReturnPct: data.netReturnPct.present
          ? data.netReturnPct.value
          : this.netReturnPct,
      grossReturnPct: data.grossReturnPct.present
          ? data.grossReturnPct.value
          : this.grossReturnPct,
      profitFactor: data.profitFactor.present
          ? data.profitFactor.value
          : this.profitFactor,
      expectancy: data.expectancy.present
          ? data.expectancy.value
          : this.expectancy,
      maxDrawdownPct: data.maxDrawdownPct.present
          ? data.maxDrawdownPct.value
          : this.maxDrawdownPct,
      sharpeRatio: data.sharpeRatio.present
          ? data.sharpeRatio.value
          : this.sharpeRatio,
      sortinoRatio: data.sortinoRatio.present
          ? data.sortinoRatio.value
          : this.sortinoRatio,
      equityCurveJson: data.equityCurveJson.present
          ? data.equityCurveJson.value
          : this.equityCurveJson,
      parametersJson: data.parametersJson.present
          ? data.parametersJson.value
          : this.parametersJson,
      executedAtUtc: data.executedAtUtc.present
          ? data.executedAtUtc.value
          : this.executedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BacktestingResult(')
          ..write('id: $id, ')
          ..write('strategyName: $strategyName, ')
          ..write('instrumentSymbol: $instrumentSymbol, ')
          ..write('timeframe: $timeframe, ')
          ..write('startTimestampUtc: $startTimestampUtc, ')
          ..write('endTimestampUtc: $endTimestampUtc, ')
          ..write('isWalkForward: $isWalkForward, ')
          ..write('totalTrades: $totalTrades, ')
          ..write('winningTrades: $winningTrades, ')
          ..write('losingTrades: $losingTrades, ')
          ..write('winRate: $winRate, ')
          ..write('netReturnPct: $netReturnPct, ')
          ..write('grossReturnPct: $grossReturnPct, ')
          ..write('profitFactor: $profitFactor, ')
          ..write('expectancy: $expectancy, ')
          ..write('maxDrawdownPct: $maxDrawdownPct, ')
          ..write('sharpeRatio: $sharpeRatio, ')
          ..write('sortinoRatio: $sortinoRatio, ')
          ..write('equityCurveJson: $equityCurveJson, ')
          ..write('parametersJson: $parametersJson, ')
          ..write('executedAtUtc: $executedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    strategyName,
    instrumentSymbol,
    timeframe,
    startTimestampUtc,
    endTimestampUtc,
    isWalkForward,
    totalTrades,
    winningTrades,
    losingTrades,
    winRate,
    netReturnPct,
    grossReturnPct,
    profitFactor,
    expectancy,
    maxDrawdownPct,
    sharpeRatio,
    sortinoRatio,
    equityCurveJson,
    parametersJson,
    executedAtUtc,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BacktestingResult &&
          other.id == this.id &&
          other.strategyName == this.strategyName &&
          other.instrumentSymbol == this.instrumentSymbol &&
          other.timeframe == this.timeframe &&
          other.startTimestampUtc == this.startTimestampUtc &&
          other.endTimestampUtc == this.endTimestampUtc &&
          other.isWalkForward == this.isWalkForward &&
          other.totalTrades == this.totalTrades &&
          other.winningTrades == this.winningTrades &&
          other.losingTrades == this.losingTrades &&
          other.winRate == this.winRate &&
          other.netReturnPct == this.netReturnPct &&
          other.grossReturnPct == this.grossReturnPct &&
          other.profitFactor == this.profitFactor &&
          other.expectancy == this.expectancy &&
          other.maxDrawdownPct == this.maxDrawdownPct &&
          other.sharpeRatio == this.sharpeRatio &&
          other.sortinoRatio == this.sortinoRatio &&
          other.equityCurveJson == this.equityCurveJson &&
          other.parametersJson == this.parametersJson &&
          other.executedAtUtc == this.executedAtUtc);
}

class BacktestingResultsCompanion extends UpdateCompanion<BacktestingResult> {
  final Value<int> id;
  final Value<String> strategyName;
  final Value<String> instrumentSymbol;
  final Value<String> timeframe;
  final Value<int> startTimestampUtc;
  final Value<int> endTimestampUtc;
  final Value<bool> isWalkForward;
  final Value<int> totalTrades;
  final Value<int> winningTrades;
  final Value<int> losingTrades;
  final Value<double> winRate;
  final Value<double> netReturnPct;
  final Value<double> grossReturnPct;
  final Value<double?> profitFactor;
  final Value<double?> expectancy;
  final Value<double> maxDrawdownPct;
  final Value<double?> sharpeRatio;
  final Value<double?> sortinoRatio;
  final Value<String> equityCurveJson;
  final Value<String> parametersJson;
  final Value<int> executedAtUtc;
  const BacktestingResultsCompanion({
    this.id = const Value.absent(),
    this.strategyName = const Value.absent(),
    this.instrumentSymbol = const Value.absent(),
    this.timeframe = const Value.absent(),
    this.startTimestampUtc = const Value.absent(),
    this.endTimestampUtc = const Value.absent(),
    this.isWalkForward = const Value.absent(),
    this.totalTrades = const Value.absent(),
    this.winningTrades = const Value.absent(),
    this.losingTrades = const Value.absent(),
    this.winRate = const Value.absent(),
    this.netReturnPct = const Value.absent(),
    this.grossReturnPct = const Value.absent(),
    this.profitFactor = const Value.absent(),
    this.expectancy = const Value.absent(),
    this.maxDrawdownPct = const Value.absent(),
    this.sharpeRatio = const Value.absent(),
    this.sortinoRatio = const Value.absent(),
    this.equityCurveJson = const Value.absent(),
    this.parametersJson = const Value.absent(),
    this.executedAtUtc = const Value.absent(),
  });
  BacktestingResultsCompanion.insert({
    this.id = const Value.absent(),
    required String strategyName,
    required String instrumentSymbol,
    required String timeframe,
    required int startTimestampUtc,
    required int endTimestampUtc,
    this.isWalkForward = const Value.absent(),
    required int totalTrades,
    required int winningTrades,
    required int losingTrades,
    required double winRate,
    required double netReturnPct,
    required double grossReturnPct,
    this.profitFactor = const Value.absent(),
    this.expectancy = const Value.absent(),
    required double maxDrawdownPct,
    this.sharpeRatio = const Value.absent(),
    this.sortinoRatio = const Value.absent(),
    required String equityCurveJson,
    required String parametersJson,
    required int executedAtUtc,
  }) : strategyName = Value(strategyName),
       instrumentSymbol = Value(instrumentSymbol),
       timeframe = Value(timeframe),
       startTimestampUtc = Value(startTimestampUtc),
       endTimestampUtc = Value(endTimestampUtc),
       totalTrades = Value(totalTrades),
       winningTrades = Value(winningTrades),
       losingTrades = Value(losingTrades),
       winRate = Value(winRate),
       netReturnPct = Value(netReturnPct),
       grossReturnPct = Value(grossReturnPct),
       maxDrawdownPct = Value(maxDrawdownPct),
       equityCurveJson = Value(equityCurveJson),
       parametersJson = Value(parametersJson),
       executedAtUtc = Value(executedAtUtc);
  static Insertable<BacktestingResult> custom({
    Expression<int>? id,
    Expression<String>? strategyName,
    Expression<String>? instrumentSymbol,
    Expression<String>? timeframe,
    Expression<int>? startTimestampUtc,
    Expression<int>? endTimestampUtc,
    Expression<bool>? isWalkForward,
    Expression<int>? totalTrades,
    Expression<int>? winningTrades,
    Expression<int>? losingTrades,
    Expression<double>? winRate,
    Expression<double>? netReturnPct,
    Expression<double>? grossReturnPct,
    Expression<double>? profitFactor,
    Expression<double>? expectancy,
    Expression<double>? maxDrawdownPct,
    Expression<double>? sharpeRatio,
    Expression<double>? sortinoRatio,
    Expression<String>? equityCurveJson,
    Expression<String>? parametersJson,
    Expression<int>? executedAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (strategyName != null) 'strategy_name': strategyName,
      if (instrumentSymbol != null) 'instrument_symbol': instrumentSymbol,
      if (timeframe != null) 'timeframe': timeframe,
      if (startTimestampUtc != null) 'start_timestamp_utc': startTimestampUtc,
      if (endTimestampUtc != null) 'end_timestamp_utc': endTimestampUtc,
      if (isWalkForward != null) 'is_walk_forward': isWalkForward,
      if (totalTrades != null) 'total_trades': totalTrades,
      if (winningTrades != null) 'winning_trades': winningTrades,
      if (losingTrades != null) 'losing_trades': losingTrades,
      if (winRate != null) 'win_rate': winRate,
      if (netReturnPct != null) 'net_return_pct': netReturnPct,
      if (grossReturnPct != null) 'gross_return_pct': grossReturnPct,
      if (profitFactor != null) 'profit_factor': profitFactor,
      if (expectancy != null) 'expectancy': expectancy,
      if (maxDrawdownPct != null) 'max_drawdown_pct': maxDrawdownPct,
      if (sharpeRatio != null) 'sharpe_ratio': sharpeRatio,
      if (sortinoRatio != null) 'sortino_ratio': sortinoRatio,
      if (equityCurveJson != null) 'equity_curve_json': equityCurveJson,
      if (parametersJson != null) 'parameters_json': parametersJson,
      if (executedAtUtc != null) 'executed_at_utc': executedAtUtc,
    });
  }

  BacktestingResultsCompanion copyWith({
    Value<int>? id,
    Value<String>? strategyName,
    Value<String>? instrumentSymbol,
    Value<String>? timeframe,
    Value<int>? startTimestampUtc,
    Value<int>? endTimestampUtc,
    Value<bool>? isWalkForward,
    Value<int>? totalTrades,
    Value<int>? winningTrades,
    Value<int>? losingTrades,
    Value<double>? winRate,
    Value<double>? netReturnPct,
    Value<double>? grossReturnPct,
    Value<double?>? profitFactor,
    Value<double?>? expectancy,
    Value<double>? maxDrawdownPct,
    Value<double?>? sharpeRatio,
    Value<double?>? sortinoRatio,
    Value<String>? equityCurveJson,
    Value<String>? parametersJson,
    Value<int>? executedAtUtc,
  }) {
    return BacktestingResultsCompanion(
      id: id ?? this.id,
      strategyName: strategyName ?? this.strategyName,
      instrumentSymbol: instrumentSymbol ?? this.instrumentSymbol,
      timeframe: timeframe ?? this.timeframe,
      startTimestampUtc: startTimestampUtc ?? this.startTimestampUtc,
      endTimestampUtc: endTimestampUtc ?? this.endTimestampUtc,
      isWalkForward: isWalkForward ?? this.isWalkForward,
      totalTrades: totalTrades ?? this.totalTrades,
      winningTrades: winningTrades ?? this.winningTrades,
      losingTrades: losingTrades ?? this.losingTrades,
      winRate: winRate ?? this.winRate,
      netReturnPct: netReturnPct ?? this.netReturnPct,
      grossReturnPct: grossReturnPct ?? this.grossReturnPct,
      profitFactor: profitFactor ?? this.profitFactor,
      expectancy: expectancy ?? this.expectancy,
      maxDrawdownPct: maxDrawdownPct ?? this.maxDrawdownPct,
      sharpeRatio: sharpeRatio ?? this.sharpeRatio,
      sortinoRatio: sortinoRatio ?? this.sortinoRatio,
      equityCurveJson: equityCurveJson ?? this.equityCurveJson,
      parametersJson: parametersJson ?? this.parametersJson,
      executedAtUtc: executedAtUtc ?? this.executedAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (strategyName.present) {
      map['strategy_name'] = Variable<String>(strategyName.value);
    }
    if (instrumentSymbol.present) {
      map['instrument_symbol'] = Variable<String>(instrumentSymbol.value);
    }
    if (timeframe.present) {
      map['timeframe'] = Variable<String>(timeframe.value);
    }
    if (startTimestampUtc.present) {
      map['start_timestamp_utc'] = Variable<int>(startTimestampUtc.value);
    }
    if (endTimestampUtc.present) {
      map['end_timestamp_utc'] = Variable<int>(endTimestampUtc.value);
    }
    if (isWalkForward.present) {
      map['is_walk_forward'] = Variable<bool>(isWalkForward.value);
    }
    if (totalTrades.present) {
      map['total_trades'] = Variable<int>(totalTrades.value);
    }
    if (winningTrades.present) {
      map['winning_trades'] = Variable<int>(winningTrades.value);
    }
    if (losingTrades.present) {
      map['losing_trades'] = Variable<int>(losingTrades.value);
    }
    if (winRate.present) {
      map['win_rate'] = Variable<double>(winRate.value);
    }
    if (netReturnPct.present) {
      map['net_return_pct'] = Variable<double>(netReturnPct.value);
    }
    if (grossReturnPct.present) {
      map['gross_return_pct'] = Variable<double>(grossReturnPct.value);
    }
    if (profitFactor.present) {
      map['profit_factor'] = Variable<double>(profitFactor.value);
    }
    if (expectancy.present) {
      map['expectancy'] = Variable<double>(expectancy.value);
    }
    if (maxDrawdownPct.present) {
      map['max_drawdown_pct'] = Variable<double>(maxDrawdownPct.value);
    }
    if (sharpeRatio.present) {
      map['sharpe_ratio'] = Variable<double>(sharpeRatio.value);
    }
    if (sortinoRatio.present) {
      map['sortino_ratio'] = Variable<double>(sortinoRatio.value);
    }
    if (equityCurveJson.present) {
      map['equity_curve_json'] = Variable<String>(equityCurveJson.value);
    }
    if (parametersJson.present) {
      map['parameters_json'] = Variable<String>(parametersJson.value);
    }
    if (executedAtUtc.present) {
      map['executed_at_utc'] = Variable<int>(executedAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BacktestingResultsCompanion(')
          ..write('id: $id, ')
          ..write('strategyName: $strategyName, ')
          ..write('instrumentSymbol: $instrumentSymbol, ')
          ..write('timeframe: $timeframe, ')
          ..write('startTimestampUtc: $startTimestampUtc, ')
          ..write('endTimestampUtc: $endTimestampUtc, ')
          ..write('isWalkForward: $isWalkForward, ')
          ..write('totalTrades: $totalTrades, ')
          ..write('winningTrades: $winningTrades, ')
          ..write('losingTrades: $losingTrades, ')
          ..write('winRate: $winRate, ')
          ..write('netReturnPct: $netReturnPct, ')
          ..write('grossReturnPct: $grossReturnPct, ')
          ..write('profitFactor: $profitFactor, ')
          ..write('expectancy: $expectancy, ')
          ..write('maxDrawdownPct: $maxDrawdownPct, ')
          ..write('sharpeRatio: $sharpeRatio, ')
          ..write('sortinoRatio: $sortinoRatio, ')
          ..write('equityCurveJson: $equityCurveJson, ')
          ..write('parametersJson: $parametersJson, ')
          ..write('executedAtUtc: $executedAtUtc')
          ..write(')'))
        .toString();
  }
}

class $RiskConfigurationsTable extends RiskConfigurations
    with TableInfo<$RiskConfigurationsTable, RiskConfiguration> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RiskConfigurationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _accountCapitalMeta = const VerificationMeta(
    'accountCapital',
  );
  @override
  late final GeneratedColumn<double> accountCapital = GeneratedColumn<double>(
    'account_capital',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxRiskPerTradePctMeta =
      const VerificationMeta('maxRiskPerTradePct');
  @override
  late final GeneratedColumn<double> maxRiskPerTradePct =
      GeneratedColumn<double>(
        'max_risk_per_trade_pct',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _maxDailyLossPctMeta = const VerificationMeta(
    'maxDailyLossPct',
  );
  @override
  late final GeneratedColumn<double> maxDailyLossPct = GeneratedColumn<double>(
    'max_daily_loss_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxDrawdownPctMeta = const VerificationMeta(
    'maxDrawdownPct',
  );
  @override
  late final GeneratedColumn<double> maxDrawdownPct = GeneratedColumn<double>(
    'max_drawdown_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxConsecutiveLossesMeta =
      const VerificationMeta('maxConsecutiveLosses');
  @override
  late final GeneratedColumn<int> maxConsecutiveLosses = GeneratedColumn<int>(
    'max_consecutive_losses',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _brokeragePerOrderMeta = const VerificationMeta(
    'brokeragePerOrder',
  );
  @override
  late final GeneratedColumn<double> brokeragePerOrder =
      GeneratedColumn<double>(
        'brokerage_per_order',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _sttPctMeta = const VerificationMeta('sttPct');
  @override
  late final GeneratedColumn<double> sttPct = GeneratedColumn<double>(
    'stt_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exchangeTxnPctMeta = const VerificationMeta(
    'exchangeTxnPct',
  );
  @override
  late final GeneratedColumn<double> exchangeTxnPct = GeneratedColumn<double>(
    'exchange_txn_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sebiTurnoverPctMeta = const VerificationMeta(
    'sebiTurnoverPct',
  );
  @override
  late final GeneratedColumn<double> sebiTurnoverPct = GeneratedColumn<double>(
    'sebi_turnover_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stampDutyPctMeta = const VerificationMeta(
    'stampDutyPct',
  );
  @override
  late final GeneratedColumn<double> stampDutyPct = GeneratedColumn<double>(
    'stamp_duty_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gstPctMeta = const VerificationMeta('gstPct');
  @override
  late final GeneratedColumn<double> gstPct = GeneratedColumn<double>(
    'gst_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _defaultSlippagePctMeta =
      const VerificationMeta('defaultSlippagePct');
  @override
  late final GeneratedColumn<double> defaultSlippagePct =
      GeneratedColumn<double>(
        'default_slippage_pct',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    accountCapital,
    maxRiskPerTradePct,
    maxDailyLossPct,
    maxDrawdownPct,
    maxConsecutiveLosses,
    brokeragePerOrder,
    sttPct,
    exchangeTxnPct,
    sebiTurnoverPct,
    stampDutyPct,
    gstPct,
    defaultSlippagePct,
    isActive,
    updatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'risk_configurations';
  @override
  VerificationContext validateIntegrity(
    Insertable<RiskConfiguration> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('account_capital')) {
      context.handle(
        _accountCapitalMeta,
        accountCapital.isAcceptableOrUnknown(
          data['account_capital']!,
          _accountCapitalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountCapitalMeta);
    }
    if (data.containsKey('max_risk_per_trade_pct')) {
      context.handle(
        _maxRiskPerTradePctMeta,
        maxRiskPerTradePct.isAcceptableOrUnknown(
          data['max_risk_per_trade_pct']!,
          _maxRiskPerTradePctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maxRiskPerTradePctMeta);
    }
    if (data.containsKey('max_daily_loss_pct')) {
      context.handle(
        _maxDailyLossPctMeta,
        maxDailyLossPct.isAcceptableOrUnknown(
          data['max_daily_loss_pct']!,
          _maxDailyLossPctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maxDailyLossPctMeta);
    }
    if (data.containsKey('max_drawdown_pct')) {
      context.handle(
        _maxDrawdownPctMeta,
        maxDrawdownPct.isAcceptableOrUnknown(
          data['max_drawdown_pct']!,
          _maxDrawdownPctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maxDrawdownPctMeta);
    }
    if (data.containsKey('max_consecutive_losses')) {
      context.handle(
        _maxConsecutiveLossesMeta,
        maxConsecutiveLosses.isAcceptableOrUnknown(
          data['max_consecutive_losses']!,
          _maxConsecutiveLossesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maxConsecutiveLossesMeta);
    }
    if (data.containsKey('brokerage_per_order')) {
      context.handle(
        _brokeragePerOrderMeta,
        brokeragePerOrder.isAcceptableOrUnknown(
          data['brokerage_per_order']!,
          _brokeragePerOrderMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_brokeragePerOrderMeta);
    }
    if (data.containsKey('stt_pct')) {
      context.handle(
        _sttPctMeta,
        sttPct.isAcceptableOrUnknown(data['stt_pct']!, _sttPctMeta),
      );
    } else if (isInserting) {
      context.missing(_sttPctMeta);
    }
    if (data.containsKey('exchange_txn_pct')) {
      context.handle(
        _exchangeTxnPctMeta,
        exchangeTxnPct.isAcceptableOrUnknown(
          data['exchange_txn_pct']!,
          _exchangeTxnPctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exchangeTxnPctMeta);
    }
    if (data.containsKey('sebi_turnover_pct')) {
      context.handle(
        _sebiTurnoverPctMeta,
        sebiTurnoverPct.isAcceptableOrUnknown(
          data['sebi_turnover_pct']!,
          _sebiTurnoverPctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sebiTurnoverPctMeta);
    }
    if (data.containsKey('stamp_duty_pct')) {
      context.handle(
        _stampDutyPctMeta,
        stampDutyPct.isAcceptableOrUnknown(
          data['stamp_duty_pct']!,
          _stampDutyPctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stampDutyPctMeta);
    }
    if (data.containsKey('gst_pct')) {
      context.handle(
        _gstPctMeta,
        gstPct.isAcceptableOrUnknown(data['gst_pct']!, _gstPctMeta),
      );
    } else if (isInserting) {
      context.missing(_gstPctMeta);
    }
    if (data.containsKey('default_slippage_pct')) {
      context.handle(
        _defaultSlippagePctMeta,
        defaultSlippagePct.isAcceptableOrUnknown(
          data['default_slippage_pct']!,
          _defaultSlippagePctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_defaultSlippagePctMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RiskConfiguration map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RiskConfiguration(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      accountCapital: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}account_capital'],
      )!,
      maxRiskPerTradePct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_risk_per_trade_pct'],
      )!,
      maxDailyLossPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_daily_loss_pct'],
      )!,
      maxDrawdownPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_drawdown_pct'],
      )!,
      maxConsecutiveLosses: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_consecutive_losses'],
      )!,
      brokeragePerOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}brokerage_per_order'],
      )!,
      sttPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stt_pct'],
      )!,
      exchangeTxnPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}exchange_txn_pct'],
      )!,
      sebiTurnoverPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sebi_turnover_pct'],
      )!,
      stampDutyPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stamp_duty_pct'],
      )!,
      gstPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gst_pct'],
      )!,
      defaultSlippagePct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}default_slippage_pct'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
    );
  }

  @override
  $RiskConfigurationsTable createAlias(String alias) {
    return $RiskConfigurationsTable(attachedDatabase, alias);
  }
}

class RiskConfiguration extends DataClass
    implements Insertable<RiskConfiguration> {
  final int id;
  final String name;
  final double accountCapital;
  final double maxRiskPerTradePct;
  final double maxDailyLossPct;
  final double maxDrawdownPct;
  final int maxConsecutiveLosses;
  final double brokeragePerOrder;
  final double sttPct;
  final double exchangeTxnPct;
  final double sebiTurnoverPct;
  final double stampDutyPct;
  final double gstPct;
  final double defaultSlippagePct;
  final bool isActive;
  final int updatedAtUtc;
  const RiskConfiguration({
    required this.id,
    required this.name,
    required this.accountCapital,
    required this.maxRiskPerTradePct,
    required this.maxDailyLossPct,
    required this.maxDrawdownPct,
    required this.maxConsecutiveLosses,
    required this.brokeragePerOrder,
    required this.sttPct,
    required this.exchangeTxnPct,
    required this.sebiTurnoverPct,
    required this.stampDutyPct,
    required this.gstPct,
    required this.defaultSlippagePct,
    required this.isActive,
    required this.updatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['account_capital'] = Variable<double>(accountCapital);
    map['max_risk_per_trade_pct'] = Variable<double>(maxRiskPerTradePct);
    map['max_daily_loss_pct'] = Variable<double>(maxDailyLossPct);
    map['max_drawdown_pct'] = Variable<double>(maxDrawdownPct);
    map['max_consecutive_losses'] = Variable<int>(maxConsecutiveLosses);
    map['brokerage_per_order'] = Variable<double>(brokeragePerOrder);
    map['stt_pct'] = Variable<double>(sttPct);
    map['exchange_txn_pct'] = Variable<double>(exchangeTxnPct);
    map['sebi_turnover_pct'] = Variable<double>(sebiTurnoverPct);
    map['stamp_duty_pct'] = Variable<double>(stampDutyPct);
    map['gst_pct'] = Variable<double>(gstPct);
    map['default_slippage_pct'] = Variable<double>(defaultSlippagePct);
    map['is_active'] = Variable<bool>(isActive);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    return map;
  }

  RiskConfigurationsCompanion toCompanion(bool nullToAbsent) {
    return RiskConfigurationsCompanion(
      id: Value(id),
      name: Value(name),
      accountCapital: Value(accountCapital),
      maxRiskPerTradePct: Value(maxRiskPerTradePct),
      maxDailyLossPct: Value(maxDailyLossPct),
      maxDrawdownPct: Value(maxDrawdownPct),
      maxConsecutiveLosses: Value(maxConsecutiveLosses),
      brokeragePerOrder: Value(brokeragePerOrder),
      sttPct: Value(sttPct),
      exchangeTxnPct: Value(exchangeTxnPct),
      sebiTurnoverPct: Value(sebiTurnoverPct),
      stampDutyPct: Value(stampDutyPct),
      gstPct: Value(gstPct),
      defaultSlippagePct: Value(defaultSlippagePct),
      isActive: Value(isActive),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory RiskConfiguration.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RiskConfiguration(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      accountCapital: serializer.fromJson<double>(json['accountCapital']),
      maxRiskPerTradePct: serializer.fromJson<double>(
        json['maxRiskPerTradePct'],
      ),
      maxDailyLossPct: serializer.fromJson<double>(json['maxDailyLossPct']),
      maxDrawdownPct: serializer.fromJson<double>(json['maxDrawdownPct']),
      maxConsecutiveLosses: serializer.fromJson<int>(
        json['maxConsecutiveLosses'],
      ),
      brokeragePerOrder: serializer.fromJson<double>(json['brokeragePerOrder']),
      sttPct: serializer.fromJson<double>(json['sttPct']),
      exchangeTxnPct: serializer.fromJson<double>(json['exchangeTxnPct']),
      sebiTurnoverPct: serializer.fromJson<double>(json['sebiTurnoverPct']),
      stampDutyPct: serializer.fromJson<double>(json['stampDutyPct']),
      gstPct: serializer.fromJson<double>(json['gstPct']),
      defaultSlippagePct: serializer.fromJson<double>(
        json['defaultSlippagePct'],
      ),
      isActive: serializer.fromJson<bool>(json['isActive']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'accountCapital': serializer.toJson<double>(accountCapital),
      'maxRiskPerTradePct': serializer.toJson<double>(maxRiskPerTradePct),
      'maxDailyLossPct': serializer.toJson<double>(maxDailyLossPct),
      'maxDrawdownPct': serializer.toJson<double>(maxDrawdownPct),
      'maxConsecutiveLosses': serializer.toJson<int>(maxConsecutiveLosses),
      'brokeragePerOrder': serializer.toJson<double>(brokeragePerOrder),
      'sttPct': serializer.toJson<double>(sttPct),
      'exchangeTxnPct': serializer.toJson<double>(exchangeTxnPct),
      'sebiTurnoverPct': serializer.toJson<double>(sebiTurnoverPct),
      'stampDutyPct': serializer.toJson<double>(stampDutyPct),
      'gstPct': serializer.toJson<double>(gstPct),
      'defaultSlippagePct': serializer.toJson<double>(defaultSlippagePct),
      'isActive': serializer.toJson<bool>(isActive),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
    };
  }

  RiskConfiguration copyWith({
    int? id,
    String? name,
    double? accountCapital,
    double? maxRiskPerTradePct,
    double? maxDailyLossPct,
    double? maxDrawdownPct,
    int? maxConsecutiveLosses,
    double? brokeragePerOrder,
    double? sttPct,
    double? exchangeTxnPct,
    double? sebiTurnoverPct,
    double? stampDutyPct,
    double? gstPct,
    double? defaultSlippagePct,
    bool? isActive,
    int? updatedAtUtc,
  }) => RiskConfiguration(
    id: id ?? this.id,
    name: name ?? this.name,
    accountCapital: accountCapital ?? this.accountCapital,
    maxRiskPerTradePct: maxRiskPerTradePct ?? this.maxRiskPerTradePct,
    maxDailyLossPct: maxDailyLossPct ?? this.maxDailyLossPct,
    maxDrawdownPct: maxDrawdownPct ?? this.maxDrawdownPct,
    maxConsecutiveLosses: maxConsecutiveLosses ?? this.maxConsecutiveLosses,
    brokeragePerOrder: brokeragePerOrder ?? this.brokeragePerOrder,
    sttPct: sttPct ?? this.sttPct,
    exchangeTxnPct: exchangeTxnPct ?? this.exchangeTxnPct,
    sebiTurnoverPct: sebiTurnoverPct ?? this.sebiTurnoverPct,
    stampDutyPct: stampDutyPct ?? this.stampDutyPct,
    gstPct: gstPct ?? this.gstPct,
    defaultSlippagePct: defaultSlippagePct ?? this.defaultSlippagePct,
    isActive: isActive ?? this.isActive,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
  );
  RiskConfiguration copyWithCompanion(RiskConfigurationsCompanion data) {
    return RiskConfiguration(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      accountCapital: data.accountCapital.present
          ? data.accountCapital.value
          : this.accountCapital,
      maxRiskPerTradePct: data.maxRiskPerTradePct.present
          ? data.maxRiskPerTradePct.value
          : this.maxRiskPerTradePct,
      maxDailyLossPct: data.maxDailyLossPct.present
          ? data.maxDailyLossPct.value
          : this.maxDailyLossPct,
      maxDrawdownPct: data.maxDrawdownPct.present
          ? data.maxDrawdownPct.value
          : this.maxDrawdownPct,
      maxConsecutiveLosses: data.maxConsecutiveLosses.present
          ? data.maxConsecutiveLosses.value
          : this.maxConsecutiveLosses,
      brokeragePerOrder: data.brokeragePerOrder.present
          ? data.brokeragePerOrder.value
          : this.brokeragePerOrder,
      sttPct: data.sttPct.present ? data.sttPct.value : this.sttPct,
      exchangeTxnPct: data.exchangeTxnPct.present
          ? data.exchangeTxnPct.value
          : this.exchangeTxnPct,
      sebiTurnoverPct: data.sebiTurnoverPct.present
          ? data.sebiTurnoverPct.value
          : this.sebiTurnoverPct,
      stampDutyPct: data.stampDutyPct.present
          ? data.stampDutyPct.value
          : this.stampDutyPct,
      gstPct: data.gstPct.present ? data.gstPct.value : this.gstPct,
      defaultSlippagePct: data.defaultSlippagePct.present
          ? data.defaultSlippagePct.value
          : this.defaultSlippagePct,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RiskConfiguration(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('accountCapital: $accountCapital, ')
          ..write('maxRiskPerTradePct: $maxRiskPerTradePct, ')
          ..write('maxDailyLossPct: $maxDailyLossPct, ')
          ..write('maxDrawdownPct: $maxDrawdownPct, ')
          ..write('maxConsecutiveLosses: $maxConsecutiveLosses, ')
          ..write('brokeragePerOrder: $brokeragePerOrder, ')
          ..write('sttPct: $sttPct, ')
          ..write('exchangeTxnPct: $exchangeTxnPct, ')
          ..write('sebiTurnoverPct: $sebiTurnoverPct, ')
          ..write('stampDutyPct: $stampDutyPct, ')
          ..write('gstPct: $gstPct, ')
          ..write('defaultSlippagePct: $defaultSlippagePct, ')
          ..write('isActive: $isActive, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    accountCapital,
    maxRiskPerTradePct,
    maxDailyLossPct,
    maxDrawdownPct,
    maxConsecutiveLosses,
    brokeragePerOrder,
    sttPct,
    exchangeTxnPct,
    sebiTurnoverPct,
    stampDutyPct,
    gstPct,
    defaultSlippagePct,
    isActive,
    updatedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RiskConfiguration &&
          other.id == this.id &&
          other.name == this.name &&
          other.accountCapital == this.accountCapital &&
          other.maxRiskPerTradePct == this.maxRiskPerTradePct &&
          other.maxDailyLossPct == this.maxDailyLossPct &&
          other.maxDrawdownPct == this.maxDrawdownPct &&
          other.maxConsecutiveLosses == this.maxConsecutiveLosses &&
          other.brokeragePerOrder == this.brokeragePerOrder &&
          other.sttPct == this.sttPct &&
          other.exchangeTxnPct == this.exchangeTxnPct &&
          other.sebiTurnoverPct == this.sebiTurnoverPct &&
          other.stampDutyPct == this.stampDutyPct &&
          other.gstPct == this.gstPct &&
          other.defaultSlippagePct == this.defaultSlippagePct &&
          other.isActive == this.isActive &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class RiskConfigurationsCompanion extends UpdateCompanion<RiskConfiguration> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> accountCapital;
  final Value<double> maxRiskPerTradePct;
  final Value<double> maxDailyLossPct;
  final Value<double> maxDrawdownPct;
  final Value<int> maxConsecutiveLosses;
  final Value<double> brokeragePerOrder;
  final Value<double> sttPct;
  final Value<double> exchangeTxnPct;
  final Value<double> sebiTurnoverPct;
  final Value<double> stampDutyPct;
  final Value<double> gstPct;
  final Value<double> defaultSlippagePct;
  final Value<bool> isActive;
  final Value<int> updatedAtUtc;
  const RiskConfigurationsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.accountCapital = const Value.absent(),
    this.maxRiskPerTradePct = const Value.absent(),
    this.maxDailyLossPct = const Value.absent(),
    this.maxDrawdownPct = const Value.absent(),
    this.maxConsecutiveLosses = const Value.absent(),
    this.brokeragePerOrder = const Value.absent(),
    this.sttPct = const Value.absent(),
    this.exchangeTxnPct = const Value.absent(),
    this.sebiTurnoverPct = const Value.absent(),
    this.stampDutyPct = const Value.absent(),
    this.gstPct = const Value.absent(),
    this.defaultSlippagePct = const Value.absent(),
    this.isActive = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
  });
  RiskConfigurationsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required double accountCapital,
    required double maxRiskPerTradePct,
    required double maxDailyLossPct,
    required double maxDrawdownPct,
    required int maxConsecutiveLosses,
    required double brokeragePerOrder,
    required double sttPct,
    required double exchangeTxnPct,
    required double sebiTurnoverPct,
    required double stampDutyPct,
    required double gstPct,
    required double defaultSlippagePct,
    this.isActive = const Value.absent(),
    required int updatedAtUtc,
  }) : name = Value(name),
       accountCapital = Value(accountCapital),
       maxRiskPerTradePct = Value(maxRiskPerTradePct),
       maxDailyLossPct = Value(maxDailyLossPct),
       maxDrawdownPct = Value(maxDrawdownPct),
       maxConsecutiveLosses = Value(maxConsecutiveLosses),
       brokeragePerOrder = Value(brokeragePerOrder),
       sttPct = Value(sttPct),
       exchangeTxnPct = Value(exchangeTxnPct),
       sebiTurnoverPct = Value(sebiTurnoverPct),
       stampDutyPct = Value(stampDutyPct),
       gstPct = Value(gstPct),
       defaultSlippagePct = Value(defaultSlippagePct),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<RiskConfiguration> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? accountCapital,
    Expression<double>? maxRiskPerTradePct,
    Expression<double>? maxDailyLossPct,
    Expression<double>? maxDrawdownPct,
    Expression<int>? maxConsecutiveLosses,
    Expression<double>? brokeragePerOrder,
    Expression<double>? sttPct,
    Expression<double>? exchangeTxnPct,
    Expression<double>? sebiTurnoverPct,
    Expression<double>? stampDutyPct,
    Expression<double>? gstPct,
    Expression<double>? defaultSlippagePct,
    Expression<bool>? isActive,
    Expression<int>? updatedAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (accountCapital != null) 'account_capital': accountCapital,
      if (maxRiskPerTradePct != null)
        'max_risk_per_trade_pct': maxRiskPerTradePct,
      if (maxDailyLossPct != null) 'max_daily_loss_pct': maxDailyLossPct,
      if (maxDrawdownPct != null) 'max_drawdown_pct': maxDrawdownPct,
      if (maxConsecutiveLosses != null)
        'max_consecutive_losses': maxConsecutiveLosses,
      if (brokeragePerOrder != null) 'brokerage_per_order': brokeragePerOrder,
      if (sttPct != null) 'stt_pct': sttPct,
      if (exchangeTxnPct != null) 'exchange_txn_pct': exchangeTxnPct,
      if (sebiTurnoverPct != null) 'sebi_turnover_pct': sebiTurnoverPct,
      if (stampDutyPct != null) 'stamp_duty_pct': stampDutyPct,
      if (gstPct != null) 'gst_pct': gstPct,
      if (defaultSlippagePct != null)
        'default_slippage_pct': defaultSlippagePct,
      if (isActive != null) 'is_active': isActive,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
    });
  }

  RiskConfigurationsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<double>? accountCapital,
    Value<double>? maxRiskPerTradePct,
    Value<double>? maxDailyLossPct,
    Value<double>? maxDrawdownPct,
    Value<int>? maxConsecutiveLosses,
    Value<double>? brokeragePerOrder,
    Value<double>? sttPct,
    Value<double>? exchangeTxnPct,
    Value<double>? sebiTurnoverPct,
    Value<double>? stampDutyPct,
    Value<double>? gstPct,
    Value<double>? defaultSlippagePct,
    Value<bool>? isActive,
    Value<int>? updatedAtUtc,
  }) {
    return RiskConfigurationsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      accountCapital: accountCapital ?? this.accountCapital,
      maxRiskPerTradePct: maxRiskPerTradePct ?? this.maxRiskPerTradePct,
      maxDailyLossPct: maxDailyLossPct ?? this.maxDailyLossPct,
      maxDrawdownPct: maxDrawdownPct ?? this.maxDrawdownPct,
      maxConsecutiveLosses: maxConsecutiveLosses ?? this.maxConsecutiveLosses,
      brokeragePerOrder: brokeragePerOrder ?? this.brokeragePerOrder,
      sttPct: sttPct ?? this.sttPct,
      exchangeTxnPct: exchangeTxnPct ?? this.exchangeTxnPct,
      sebiTurnoverPct: sebiTurnoverPct ?? this.sebiTurnoverPct,
      stampDutyPct: stampDutyPct ?? this.stampDutyPct,
      gstPct: gstPct ?? this.gstPct,
      defaultSlippagePct: defaultSlippagePct ?? this.defaultSlippagePct,
      isActive: isActive ?? this.isActive,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (accountCapital.present) {
      map['account_capital'] = Variable<double>(accountCapital.value);
    }
    if (maxRiskPerTradePct.present) {
      map['max_risk_per_trade_pct'] = Variable<double>(
        maxRiskPerTradePct.value,
      );
    }
    if (maxDailyLossPct.present) {
      map['max_daily_loss_pct'] = Variable<double>(maxDailyLossPct.value);
    }
    if (maxDrawdownPct.present) {
      map['max_drawdown_pct'] = Variable<double>(maxDrawdownPct.value);
    }
    if (maxConsecutiveLosses.present) {
      map['max_consecutive_losses'] = Variable<int>(maxConsecutiveLosses.value);
    }
    if (brokeragePerOrder.present) {
      map['brokerage_per_order'] = Variable<double>(brokeragePerOrder.value);
    }
    if (sttPct.present) {
      map['stt_pct'] = Variable<double>(sttPct.value);
    }
    if (exchangeTxnPct.present) {
      map['exchange_txn_pct'] = Variable<double>(exchangeTxnPct.value);
    }
    if (sebiTurnoverPct.present) {
      map['sebi_turnover_pct'] = Variable<double>(sebiTurnoverPct.value);
    }
    if (stampDutyPct.present) {
      map['stamp_duty_pct'] = Variable<double>(stampDutyPct.value);
    }
    if (gstPct.present) {
      map['gst_pct'] = Variable<double>(gstPct.value);
    }
    if (defaultSlippagePct.present) {
      map['default_slippage_pct'] = Variable<double>(defaultSlippagePct.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RiskConfigurationsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('accountCapital: $accountCapital, ')
          ..write('maxRiskPerTradePct: $maxRiskPerTradePct, ')
          ..write('maxDailyLossPct: $maxDailyLossPct, ')
          ..write('maxDrawdownPct: $maxDrawdownPct, ')
          ..write('maxConsecutiveLosses: $maxConsecutiveLosses, ')
          ..write('brokeragePerOrder: $brokeragePerOrder, ')
          ..write('sttPct: $sttPct, ')
          ..write('exchangeTxnPct: $exchangeTxnPct, ')
          ..write('sebiTurnoverPct: $sebiTurnoverPct, ')
          ..write('stampDutyPct: $stampDutyPct, ')
          ..write('gstPct: $gstPct, ')
          ..write('defaultSlippagePct: $defaultSlippagePct, ')
          ..write('isActive: $isActive, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }
}

class $ImportHistoryTable extends ImportHistory
    with TableInfo<$ImportHistoryTable, ImportHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImportHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileFormatMeta = const VerificationMeta(
    'fileFormat',
  );
  @override
  late final GeneratedColumn<String> fileFormat = GeneratedColumn<String>(
    'file_format',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _datasetTypeMeta = const VerificationMeta(
    'datasetType',
  );
  @override
  late final GeneratedColumn<String> datasetType = GeneratedColumn<String>(
    'dataset_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileSha256Meta = const VerificationMeta(
    'fileSha256',
  );
  @override
  late final GeneratedColumn<String> fileSha256 = GeneratedColumn<String>(
    'file_sha256',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordsDetectedMeta = const VerificationMeta(
    'recordsDetected',
  );
  @override
  late final GeneratedColumn<int> recordsDetected = GeneratedColumn<int>(
    'records_detected',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordsAcceptedMeta = const VerificationMeta(
    'recordsAccepted',
  );
  @override
  late final GeneratedColumn<int> recordsAccepted = GeneratedColumn<int>(
    'records_accepted',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordsRejectedMeta = const VerificationMeta(
    'recordsRejected',
  );
  @override
  late final GeneratedColumn<int> recordsRejected = GeneratedColumn<int>(
    'records_rejected',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _duplicateRecordsMeta = const VerificationMeta(
    'duplicateRecords',
  );
  @override
  late final GeneratedColumn<int> duplicateRecords = GeneratedColumn<int>(
    'duplicate_records',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rangeStartUtcMeta = const VerificationMeta(
    'rangeStartUtc',
  );
  @override
  late final GeneratedColumn<int> rangeStartUtc = GeneratedColumn<int>(
    'range_start_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rangeEndUtcMeta = const VerificationMeta(
    'rangeEndUtc',
  );
  @override
  late final GeneratedColumn<int> rangeEndUtc = GeneratedColumn<int>(
    'range_end_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedAtUtcMeta = const VerificationMeta(
    'importedAtUtc',
  );
  @override
  late final GeneratedColumn<int> importedAtUtc = GeneratedColumn<int>(
    'imported_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fileName,
    fileFormat,
    datasetType,
    fileSha256,
    recordsDetected,
    recordsAccepted,
    recordsRejected,
    duplicateRecords,
    rangeStartUtc,
    rangeEndUtc,
    status,
    importedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'import_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<ImportHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('file_format')) {
      context.handle(
        _fileFormatMeta,
        fileFormat.isAcceptableOrUnknown(data['file_format']!, _fileFormatMeta),
      );
    } else if (isInserting) {
      context.missing(_fileFormatMeta);
    }
    if (data.containsKey('dataset_type')) {
      context.handle(
        _datasetTypeMeta,
        datasetType.isAcceptableOrUnknown(
          data['dataset_type']!,
          _datasetTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_datasetTypeMeta);
    }
    if (data.containsKey('file_sha256')) {
      context.handle(
        _fileSha256Meta,
        fileSha256.isAcceptableOrUnknown(data['file_sha256']!, _fileSha256Meta),
      );
    } else if (isInserting) {
      context.missing(_fileSha256Meta);
    }
    if (data.containsKey('records_detected')) {
      context.handle(
        _recordsDetectedMeta,
        recordsDetected.isAcceptableOrUnknown(
          data['records_detected']!,
          _recordsDetectedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordsDetectedMeta);
    }
    if (data.containsKey('records_accepted')) {
      context.handle(
        _recordsAcceptedMeta,
        recordsAccepted.isAcceptableOrUnknown(
          data['records_accepted']!,
          _recordsAcceptedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordsAcceptedMeta);
    }
    if (data.containsKey('records_rejected')) {
      context.handle(
        _recordsRejectedMeta,
        recordsRejected.isAcceptableOrUnknown(
          data['records_rejected']!,
          _recordsRejectedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordsRejectedMeta);
    }
    if (data.containsKey('duplicate_records')) {
      context.handle(
        _duplicateRecordsMeta,
        duplicateRecords.isAcceptableOrUnknown(
          data['duplicate_records']!,
          _duplicateRecordsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_duplicateRecordsMeta);
    }
    if (data.containsKey('range_start_utc')) {
      context.handle(
        _rangeStartUtcMeta,
        rangeStartUtc.isAcceptableOrUnknown(
          data['range_start_utc']!,
          _rangeStartUtcMeta,
        ),
      );
    }
    if (data.containsKey('range_end_utc')) {
      context.handle(
        _rangeEndUtcMeta,
        rangeEndUtc.isAcceptableOrUnknown(
          data['range_end_utc']!,
          _rangeEndUtcMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('imported_at_utc')) {
      context.handle(
        _importedAtUtcMeta,
        importedAtUtc.isAcceptableOrUnknown(
          data['imported_at_utc']!,
          _importedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ImportHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ImportHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      fileFormat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_format'],
      )!,
      datasetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dataset_type'],
      )!,
      fileSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_sha256'],
      )!,
      recordsDetected: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}records_detected'],
      )!,
      recordsAccepted: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}records_accepted'],
      )!,
      recordsRejected: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}records_rejected'],
      )!,
      duplicateRecords: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duplicate_records'],
      )!,
      rangeStartUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}range_start_utc'],
      ),
      rangeEndUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}range_end_utc'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      importedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_at_utc'],
      )!,
    );
  }

  @override
  $ImportHistoryTable createAlias(String alias) {
    return $ImportHistoryTable(attachedDatabase, alias);
  }
}

class ImportHistoryData extends DataClass
    implements Insertable<ImportHistoryData> {
  final int id;
  final String fileName;
  final String fileFormat;
  final String datasetType;
  final String fileSha256;
  final int recordsDetected;
  final int recordsAccepted;
  final int recordsRejected;
  final int duplicateRecords;
  final int? rangeStartUtc;
  final int? rangeEndUtc;
  final String status;
  final int importedAtUtc;
  const ImportHistoryData({
    required this.id,
    required this.fileName,
    required this.fileFormat,
    required this.datasetType,
    required this.fileSha256,
    required this.recordsDetected,
    required this.recordsAccepted,
    required this.recordsRejected,
    required this.duplicateRecords,
    this.rangeStartUtc,
    this.rangeEndUtc,
    required this.status,
    required this.importedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['file_name'] = Variable<String>(fileName);
    map['file_format'] = Variable<String>(fileFormat);
    map['dataset_type'] = Variable<String>(datasetType);
    map['file_sha256'] = Variable<String>(fileSha256);
    map['records_detected'] = Variable<int>(recordsDetected);
    map['records_accepted'] = Variable<int>(recordsAccepted);
    map['records_rejected'] = Variable<int>(recordsRejected);
    map['duplicate_records'] = Variable<int>(duplicateRecords);
    if (!nullToAbsent || rangeStartUtc != null) {
      map['range_start_utc'] = Variable<int>(rangeStartUtc);
    }
    if (!nullToAbsent || rangeEndUtc != null) {
      map['range_end_utc'] = Variable<int>(rangeEndUtc);
    }
    map['status'] = Variable<String>(status);
    map['imported_at_utc'] = Variable<int>(importedAtUtc);
    return map;
  }

  ImportHistoryCompanion toCompanion(bool nullToAbsent) {
    return ImportHistoryCompanion(
      id: Value(id),
      fileName: Value(fileName),
      fileFormat: Value(fileFormat),
      datasetType: Value(datasetType),
      fileSha256: Value(fileSha256),
      recordsDetected: Value(recordsDetected),
      recordsAccepted: Value(recordsAccepted),
      recordsRejected: Value(recordsRejected),
      duplicateRecords: Value(duplicateRecords),
      rangeStartUtc: rangeStartUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(rangeStartUtc),
      rangeEndUtc: rangeEndUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(rangeEndUtc),
      status: Value(status),
      importedAtUtc: Value(importedAtUtc),
    );
  }

  factory ImportHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ImportHistoryData(
      id: serializer.fromJson<int>(json['id']),
      fileName: serializer.fromJson<String>(json['fileName']),
      fileFormat: serializer.fromJson<String>(json['fileFormat']),
      datasetType: serializer.fromJson<String>(json['datasetType']),
      fileSha256: serializer.fromJson<String>(json['fileSha256']),
      recordsDetected: serializer.fromJson<int>(json['recordsDetected']),
      recordsAccepted: serializer.fromJson<int>(json['recordsAccepted']),
      recordsRejected: serializer.fromJson<int>(json['recordsRejected']),
      duplicateRecords: serializer.fromJson<int>(json['duplicateRecords']),
      rangeStartUtc: serializer.fromJson<int?>(json['rangeStartUtc']),
      rangeEndUtc: serializer.fromJson<int?>(json['rangeEndUtc']),
      status: serializer.fromJson<String>(json['status']),
      importedAtUtc: serializer.fromJson<int>(json['importedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fileName': serializer.toJson<String>(fileName),
      'fileFormat': serializer.toJson<String>(fileFormat),
      'datasetType': serializer.toJson<String>(datasetType),
      'fileSha256': serializer.toJson<String>(fileSha256),
      'recordsDetected': serializer.toJson<int>(recordsDetected),
      'recordsAccepted': serializer.toJson<int>(recordsAccepted),
      'recordsRejected': serializer.toJson<int>(recordsRejected),
      'duplicateRecords': serializer.toJson<int>(duplicateRecords),
      'rangeStartUtc': serializer.toJson<int?>(rangeStartUtc),
      'rangeEndUtc': serializer.toJson<int?>(rangeEndUtc),
      'status': serializer.toJson<String>(status),
      'importedAtUtc': serializer.toJson<int>(importedAtUtc),
    };
  }

  ImportHistoryData copyWith({
    int? id,
    String? fileName,
    String? fileFormat,
    String? datasetType,
    String? fileSha256,
    int? recordsDetected,
    int? recordsAccepted,
    int? recordsRejected,
    int? duplicateRecords,
    Value<int?> rangeStartUtc = const Value.absent(),
    Value<int?> rangeEndUtc = const Value.absent(),
    String? status,
    int? importedAtUtc,
  }) => ImportHistoryData(
    id: id ?? this.id,
    fileName: fileName ?? this.fileName,
    fileFormat: fileFormat ?? this.fileFormat,
    datasetType: datasetType ?? this.datasetType,
    fileSha256: fileSha256 ?? this.fileSha256,
    recordsDetected: recordsDetected ?? this.recordsDetected,
    recordsAccepted: recordsAccepted ?? this.recordsAccepted,
    recordsRejected: recordsRejected ?? this.recordsRejected,
    duplicateRecords: duplicateRecords ?? this.duplicateRecords,
    rangeStartUtc: rangeStartUtc.present
        ? rangeStartUtc.value
        : this.rangeStartUtc,
    rangeEndUtc: rangeEndUtc.present ? rangeEndUtc.value : this.rangeEndUtc,
    status: status ?? this.status,
    importedAtUtc: importedAtUtc ?? this.importedAtUtc,
  );
  ImportHistoryData copyWithCompanion(ImportHistoryCompanion data) {
    return ImportHistoryData(
      id: data.id.present ? data.id.value : this.id,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      fileFormat: data.fileFormat.present
          ? data.fileFormat.value
          : this.fileFormat,
      datasetType: data.datasetType.present
          ? data.datasetType.value
          : this.datasetType,
      fileSha256: data.fileSha256.present
          ? data.fileSha256.value
          : this.fileSha256,
      recordsDetected: data.recordsDetected.present
          ? data.recordsDetected.value
          : this.recordsDetected,
      recordsAccepted: data.recordsAccepted.present
          ? data.recordsAccepted.value
          : this.recordsAccepted,
      recordsRejected: data.recordsRejected.present
          ? data.recordsRejected.value
          : this.recordsRejected,
      duplicateRecords: data.duplicateRecords.present
          ? data.duplicateRecords.value
          : this.duplicateRecords,
      rangeStartUtc: data.rangeStartUtc.present
          ? data.rangeStartUtc.value
          : this.rangeStartUtc,
      rangeEndUtc: data.rangeEndUtc.present
          ? data.rangeEndUtc.value
          : this.rangeEndUtc,
      status: data.status.present ? data.status.value : this.status,
      importedAtUtc: data.importedAtUtc.present
          ? data.importedAtUtc.value
          : this.importedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ImportHistoryData(')
          ..write('id: $id, ')
          ..write('fileName: $fileName, ')
          ..write('fileFormat: $fileFormat, ')
          ..write('datasetType: $datasetType, ')
          ..write('fileSha256: $fileSha256, ')
          ..write('recordsDetected: $recordsDetected, ')
          ..write('recordsAccepted: $recordsAccepted, ')
          ..write('recordsRejected: $recordsRejected, ')
          ..write('duplicateRecords: $duplicateRecords, ')
          ..write('rangeStartUtc: $rangeStartUtc, ')
          ..write('rangeEndUtc: $rangeEndUtc, ')
          ..write('status: $status, ')
          ..write('importedAtUtc: $importedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fileName,
    fileFormat,
    datasetType,
    fileSha256,
    recordsDetected,
    recordsAccepted,
    recordsRejected,
    duplicateRecords,
    rangeStartUtc,
    rangeEndUtc,
    status,
    importedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImportHistoryData &&
          other.id == this.id &&
          other.fileName == this.fileName &&
          other.fileFormat == this.fileFormat &&
          other.datasetType == this.datasetType &&
          other.fileSha256 == this.fileSha256 &&
          other.recordsDetected == this.recordsDetected &&
          other.recordsAccepted == this.recordsAccepted &&
          other.recordsRejected == this.recordsRejected &&
          other.duplicateRecords == this.duplicateRecords &&
          other.rangeStartUtc == this.rangeStartUtc &&
          other.rangeEndUtc == this.rangeEndUtc &&
          other.status == this.status &&
          other.importedAtUtc == this.importedAtUtc);
}

class ImportHistoryCompanion extends UpdateCompanion<ImportHistoryData> {
  final Value<int> id;
  final Value<String> fileName;
  final Value<String> fileFormat;
  final Value<String> datasetType;
  final Value<String> fileSha256;
  final Value<int> recordsDetected;
  final Value<int> recordsAccepted;
  final Value<int> recordsRejected;
  final Value<int> duplicateRecords;
  final Value<int?> rangeStartUtc;
  final Value<int?> rangeEndUtc;
  final Value<String> status;
  final Value<int> importedAtUtc;
  const ImportHistoryCompanion({
    this.id = const Value.absent(),
    this.fileName = const Value.absent(),
    this.fileFormat = const Value.absent(),
    this.datasetType = const Value.absent(),
    this.fileSha256 = const Value.absent(),
    this.recordsDetected = const Value.absent(),
    this.recordsAccepted = const Value.absent(),
    this.recordsRejected = const Value.absent(),
    this.duplicateRecords = const Value.absent(),
    this.rangeStartUtc = const Value.absent(),
    this.rangeEndUtc = const Value.absent(),
    this.status = const Value.absent(),
    this.importedAtUtc = const Value.absent(),
  });
  ImportHistoryCompanion.insert({
    this.id = const Value.absent(),
    required String fileName,
    required String fileFormat,
    required String datasetType,
    required String fileSha256,
    required int recordsDetected,
    required int recordsAccepted,
    required int recordsRejected,
    required int duplicateRecords,
    this.rangeStartUtc = const Value.absent(),
    this.rangeEndUtc = const Value.absent(),
    required String status,
    required int importedAtUtc,
  }) : fileName = Value(fileName),
       fileFormat = Value(fileFormat),
       datasetType = Value(datasetType),
       fileSha256 = Value(fileSha256),
       recordsDetected = Value(recordsDetected),
       recordsAccepted = Value(recordsAccepted),
       recordsRejected = Value(recordsRejected),
       duplicateRecords = Value(duplicateRecords),
       status = Value(status),
       importedAtUtc = Value(importedAtUtc);
  static Insertable<ImportHistoryData> custom({
    Expression<int>? id,
    Expression<String>? fileName,
    Expression<String>? fileFormat,
    Expression<String>? datasetType,
    Expression<String>? fileSha256,
    Expression<int>? recordsDetected,
    Expression<int>? recordsAccepted,
    Expression<int>? recordsRejected,
    Expression<int>? duplicateRecords,
    Expression<int>? rangeStartUtc,
    Expression<int>? rangeEndUtc,
    Expression<String>? status,
    Expression<int>? importedAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fileName != null) 'file_name': fileName,
      if (fileFormat != null) 'file_format': fileFormat,
      if (datasetType != null) 'dataset_type': datasetType,
      if (fileSha256 != null) 'file_sha256': fileSha256,
      if (recordsDetected != null) 'records_detected': recordsDetected,
      if (recordsAccepted != null) 'records_accepted': recordsAccepted,
      if (recordsRejected != null) 'records_rejected': recordsRejected,
      if (duplicateRecords != null) 'duplicate_records': duplicateRecords,
      if (rangeStartUtc != null) 'range_start_utc': rangeStartUtc,
      if (rangeEndUtc != null) 'range_end_utc': rangeEndUtc,
      if (status != null) 'status': status,
      if (importedAtUtc != null) 'imported_at_utc': importedAtUtc,
    });
  }

  ImportHistoryCompanion copyWith({
    Value<int>? id,
    Value<String>? fileName,
    Value<String>? fileFormat,
    Value<String>? datasetType,
    Value<String>? fileSha256,
    Value<int>? recordsDetected,
    Value<int>? recordsAccepted,
    Value<int>? recordsRejected,
    Value<int>? duplicateRecords,
    Value<int?>? rangeStartUtc,
    Value<int?>? rangeEndUtc,
    Value<String>? status,
    Value<int>? importedAtUtc,
  }) {
    return ImportHistoryCompanion(
      id: id ?? this.id,
      fileName: fileName ?? this.fileName,
      fileFormat: fileFormat ?? this.fileFormat,
      datasetType: datasetType ?? this.datasetType,
      fileSha256: fileSha256 ?? this.fileSha256,
      recordsDetected: recordsDetected ?? this.recordsDetected,
      recordsAccepted: recordsAccepted ?? this.recordsAccepted,
      recordsRejected: recordsRejected ?? this.recordsRejected,
      duplicateRecords: duplicateRecords ?? this.duplicateRecords,
      rangeStartUtc: rangeStartUtc ?? this.rangeStartUtc,
      rangeEndUtc: rangeEndUtc ?? this.rangeEndUtc,
      status: status ?? this.status,
      importedAtUtc: importedAtUtc ?? this.importedAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (fileFormat.present) {
      map['file_format'] = Variable<String>(fileFormat.value);
    }
    if (datasetType.present) {
      map['dataset_type'] = Variable<String>(datasetType.value);
    }
    if (fileSha256.present) {
      map['file_sha256'] = Variable<String>(fileSha256.value);
    }
    if (recordsDetected.present) {
      map['records_detected'] = Variable<int>(recordsDetected.value);
    }
    if (recordsAccepted.present) {
      map['records_accepted'] = Variable<int>(recordsAccepted.value);
    }
    if (recordsRejected.present) {
      map['records_rejected'] = Variable<int>(recordsRejected.value);
    }
    if (duplicateRecords.present) {
      map['duplicate_records'] = Variable<int>(duplicateRecords.value);
    }
    if (rangeStartUtc.present) {
      map['range_start_utc'] = Variable<int>(rangeStartUtc.value);
    }
    if (rangeEndUtc.present) {
      map['range_end_utc'] = Variable<int>(rangeEndUtc.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (importedAtUtc.present) {
      map['imported_at_utc'] = Variable<int>(importedAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImportHistoryCompanion(')
          ..write('id: $id, ')
          ..write('fileName: $fileName, ')
          ..write('fileFormat: $fileFormat, ')
          ..write('datasetType: $datasetType, ')
          ..write('fileSha256: $fileSha256, ')
          ..write('recordsDetected: $recordsDetected, ')
          ..write('recordsAccepted: $recordsAccepted, ')
          ..write('recordsRejected: $recordsRejected, ')
          ..write('duplicateRecords: $duplicateRecords, ')
          ..write('rangeStartUtc: $rangeStartUtc, ')
          ..write('rangeEndUtc: $rangeEndUtc, ')
          ..write('status: $status, ')
          ..write('importedAtUtc: $importedAtUtc')
          ..write(')'))
        .toString();
  }
}

class $DataQualityReportsTable extends DataQualityReports
    with TableInfo<$DataQualityReportsTable, DataQualityReport> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DataQualityReportsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _importBatchIdMeta = const VerificationMeta(
    'importBatchId',
  );
  @override
  late final GeneratedColumn<int> importBatchId = GeneratedColumn<int>(
    'import_batch_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES import_history (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _missingValuesCountMeta =
      const VerificationMeta('missingValuesCount');
  @override
  late final GeneratedColumn<int> missingValuesCount = GeneratedColumn<int>(
    'missing_values_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outOfOrderCountMeta = const VerificationMeta(
    'outOfOrderCount',
  );
  @override
  late final GeneratedColumn<int> outOfOrderCount = GeneratedColumn<int>(
    'out_of_order_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invalidOhlcCountMeta = const VerificationMeta(
    'invalidOhlcCount',
  );
  @override
  late final GeneratedColumn<int> invalidOhlcCount = GeneratedColumn<int>(
    'invalid_ohlc_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instrumentCoverageJsonMeta =
      const VerificationMeta('instrumentCoverageJson');
  @override
  late final GeneratedColumn<String> instrumentCoverageJson =
      GeneratedColumn<String>(
        'instrument_coverage_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _warningsJsonMeta = const VerificationMeta(
    'warningsJson',
  );
  @override
  late final GeneratedColumn<String> warningsJson = GeneratedColumn<String>(
    'warnings_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    importBatchId,
    missingValuesCount,
    outOfOrderCount,
    invalidOhlcCount,
    instrumentCoverageJson,
    warningsJson,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'data_quality_reports';
  @override
  VerificationContext validateIntegrity(
    Insertable<DataQualityReport> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('import_batch_id')) {
      context.handle(
        _importBatchIdMeta,
        importBatchId.isAcceptableOrUnknown(
          data['import_batch_id']!,
          _importBatchIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importBatchIdMeta);
    }
    if (data.containsKey('missing_values_count')) {
      context.handle(
        _missingValuesCountMeta,
        missingValuesCount.isAcceptableOrUnknown(
          data['missing_values_count']!,
          _missingValuesCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_missingValuesCountMeta);
    }
    if (data.containsKey('out_of_order_count')) {
      context.handle(
        _outOfOrderCountMeta,
        outOfOrderCount.isAcceptableOrUnknown(
          data['out_of_order_count']!,
          _outOfOrderCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_outOfOrderCountMeta);
    }
    if (data.containsKey('invalid_ohlc_count')) {
      context.handle(
        _invalidOhlcCountMeta,
        invalidOhlcCount.isAcceptableOrUnknown(
          data['invalid_ohlc_count']!,
          _invalidOhlcCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_invalidOhlcCountMeta);
    }
    if (data.containsKey('instrument_coverage_json')) {
      context.handle(
        _instrumentCoverageJsonMeta,
        instrumentCoverageJson.isAcceptableOrUnknown(
          data['instrument_coverage_json']!,
          _instrumentCoverageJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentCoverageJsonMeta);
    }
    if (data.containsKey('warnings_json')) {
      context.handle(
        _warningsJsonMeta,
        warningsJson.isAcceptableOrUnknown(
          data['warnings_json']!,
          _warningsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_warningsJsonMeta);
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DataQualityReport map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DataQualityReport(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      importBatchId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}import_batch_id'],
      )!,
      missingValuesCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}missing_values_count'],
      )!,
      outOfOrderCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}out_of_order_count'],
      )!,
      invalidOhlcCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}invalid_ohlc_count'],
      )!,
      instrumentCoverageJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_coverage_json'],
      )!,
      warningsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}warnings_json'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $DataQualityReportsTable createAlias(String alias) {
    return $DataQualityReportsTable(attachedDatabase, alias);
  }
}

class DataQualityReport extends DataClass
    implements Insertable<DataQualityReport> {
  final int id;
  final int importBatchId;
  final int missingValuesCount;
  final int outOfOrderCount;
  final int invalidOhlcCount;
  final String instrumentCoverageJson;
  final String warningsJson;
  final int createdAtUtc;
  const DataQualityReport({
    required this.id,
    required this.importBatchId,
    required this.missingValuesCount,
    required this.outOfOrderCount,
    required this.invalidOhlcCount,
    required this.instrumentCoverageJson,
    required this.warningsJson,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['import_batch_id'] = Variable<int>(importBatchId);
    map['missing_values_count'] = Variable<int>(missingValuesCount);
    map['out_of_order_count'] = Variable<int>(outOfOrderCount);
    map['invalid_ohlc_count'] = Variable<int>(invalidOhlcCount);
    map['instrument_coverage_json'] = Variable<String>(instrumentCoverageJson);
    map['warnings_json'] = Variable<String>(warningsJson);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    return map;
  }

  DataQualityReportsCompanion toCompanion(bool nullToAbsent) {
    return DataQualityReportsCompanion(
      id: Value(id),
      importBatchId: Value(importBatchId),
      missingValuesCount: Value(missingValuesCount),
      outOfOrderCount: Value(outOfOrderCount),
      invalidOhlcCount: Value(invalidOhlcCount),
      instrumentCoverageJson: Value(instrumentCoverageJson),
      warningsJson: Value(warningsJson),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory DataQualityReport.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DataQualityReport(
      id: serializer.fromJson<int>(json['id']),
      importBatchId: serializer.fromJson<int>(json['importBatchId']),
      missingValuesCount: serializer.fromJson<int>(json['missingValuesCount']),
      outOfOrderCount: serializer.fromJson<int>(json['outOfOrderCount']),
      invalidOhlcCount: serializer.fromJson<int>(json['invalidOhlcCount']),
      instrumentCoverageJson: serializer.fromJson<String>(
        json['instrumentCoverageJson'],
      ),
      warningsJson: serializer.fromJson<String>(json['warningsJson']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'importBatchId': serializer.toJson<int>(importBatchId),
      'missingValuesCount': serializer.toJson<int>(missingValuesCount),
      'outOfOrderCount': serializer.toJson<int>(outOfOrderCount),
      'invalidOhlcCount': serializer.toJson<int>(invalidOhlcCount),
      'instrumentCoverageJson': serializer.toJson<String>(
        instrumentCoverageJson,
      ),
      'warningsJson': serializer.toJson<String>(warningsJson),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
    };
  }

  DataQualityReport copyWith({
    int? id,
    int? importBatchId,
    int? missingValuesCount,
    int? outOfOrderCount,
    int? invalidOhlcCount,
    String? instrumentCoverageJson,
    String? warningsJson,
    int? createdAtUtc,
  }) => DataQualityReport(
    id: id ?? this.id,
    importBatchId: importBatchId ?? this.importBatchId,
    missingValuesCount: missingValuesCount ?? this.missingValuesCount,
    outOfOrderCount: outOfOrderCount ?? this.outOfOrderCount,
    invalidOhlcCount: invalidOhlcCount ?? this.invalidOhlcCount,
    instrumentCoverageJson:
        instrumentCoverageJson ?? this.instrumentCoverageJson,
    warningsJson: warningsJson ?? this.warningsJson,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  DataQualityReport copyWithCompanion(DataQualityReportsCompanion data) {
    return DataQualityReport(
      id: data.id.present ? data.id.value : this.id,
      importBatchId: data.importBatchId.present
          ? data.importBatchId.value
          : this.importBatchId,
      missingValuesCount: data.missingValuesCount.present
          ? data.missingValuesCount.value
          : this.missingValuesCount,
      outOfOrderCount: data.outOfOrderCount.present
          ? data.outOfOrderCount.value
          : this.outOfOrderCount,
      invalidOhlcCount: data.invalidOhlcCount.present
          ? data.invalidOhlcCount.value
          : this.invalidOhlcCount,
      instrumentCoverageJson: data.instrumentCoverageJson.present
          ? data.instrumentCoverageJson.value
          : this.instrumentCoverageJson,
      warningsJson: data.warningsJson.present
          ? data.warningsJson.value
          : this.warningsJson,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DataQualityReport(')
          ..write('id: $id, ')
          ..write('importBatchId: $importBatchId, ')
          ..write('missingValuesCount: $missingValuesCount, ')
          ..write('outOfOrderCount: $outOfOrderCount, ')
          ..write('invalidOhlcCount: $invalidOhlcCount, ')
          ..write('instrumentCoverageJson: $instrumentCoverageJson, ')
          ..write('warningsJson: $warningsJson, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    importBatchId,
    missingValuesCount,
    outOfOrderCount,
    invalidOhlcCount,
    instrumentCoverageJson,
    warningsJson,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DataQualityReport &&
          other.id == this.id &&
          other.importBatchId == this.importBatchId &&
          other.missingValuesCount == this.missingValuesCount &&
          other.outOfOrderCount == this.outOfOrderCount &&
          other.invalidOhlcCount == this.invalidOhlcCount &&
          other.instrumentCoverageJson == this.instrumentCoverageJson &&
          other.warningsJson == this.warningsJson &&
          other.createdAtUtc == this.createdAtUtc);
}

class DataQualityReportsCompanion extends UpdateCompanion<DataQualityReport> {
  final Value<int> id;
  final Value<int> importBatchId;
  final Value<int> missingValuesCount;
  final Value<int> outOfOrderCount;
  final Value<int> invalidOhlcCount;
  final Value<String> instrumentCoverageJson;
  final Value<String> warningsJson;
  final Value<int> createdAtUtc;
  const DataQualityReportsCompanion({
    this.id = const Value.absent(),
    this.importBatchId = const Value.absent(),
    this.missingValuesCount = const Value.absent(),
    this.outOfOrderCount = const Value.absent(),
    this.invalidOhlcCount = const Value.absent(),
    this.instrumentCoverageJson = const Value.absent(),
    this.warningsJson = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
  });
  DataQualityReportsCompanion.insert({
    this.id = const Value.absent(),
    required int importBatchId,
    required int missingValuesCount,
    required int outOfOrderCount,
    required int invalidOhlcCount,
    required String instrumentCoverageJson,
    required String warningsJson,
    required int createdAtUtc,
  }) : importBatchId = Value(importBatchId),
       missingValuesCount = Value(missingValuesCount),
       outOfOrderCount = Value(outOfOrderCount),
       invalidOhlcCount = Value(invalidOhlcCount),
       instrumentCoverageJson = Value(instrumentCoverageJson),
       warningsJson = Value(warningsJson),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<DataQualityReport> custom({
    Expression<int>? id,
    Expression<int>? importBatchId,
    Expression<int>? missingValuesCount,
    Expression<int>? outOfOrderCount,
    Expression<int>? invalidOhlcCount,
    Expression<String>? instrumentCoverageJson,
    Expression<String>? warningsJson,
    Expression<int>? createdAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (importBatchId != null) 'import_batch_id': importBatchId,
      if (missingValuesCount != null)
        'missing_values_count': missingValuesCount,
      if (outOfOrderCount != null) 'out_of_order_count': outOfOrderCount,
      if (invalidOhlcCount != null) 'invalid_ohlc_count': invalidOhlcCount,
      if (instrumentCoverageJson != null)
        'instrument_coverage_json': instrumentCoverageJson,
      if (warningsJson != null) 'warnings_json': warningsJson,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
    });
  }

  DataQualityReportsCompanion copyWith({
    Value<int>? id,
    Value<int>? importBatchId,
    Value<int>? missingValuesCount,
    Value<int>? outOfOrderCount,
    Value<int>? invalidOhlcCount,
    Value<String>? instrumentCoverageJson,
    Value<String>? warningsJson,
    Value<int>? createdAtUtc,
  }) {
    return DataQualityReportsCompanion(
      id: id ?? this.id,
      importBatchId: importBatchId ?? this.importBatchId,
      missingValuesCount: missingValuesCount ?? this.missingValuesCount,
      outOfOrderCount: outOfOrderCount ?? this.outOfOrderCount,
      invalidOhlcCount: invalidOhlcCount ?? this.invalidOhlcCount,
      instrumentCoverageJson:
          instrumentCoverageJson ?? this.instrumentCoverageJson,
      warningsJson: warningsJson ?? this.warningsJson,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (importBatchId.present) {
      map['import_batch_id'] = Variable<int>(importBatchId.value);
    }
    if (missingValuesCount.present) {
      map['missing_values_count'] = Variable<int>(missingValuesCount.value);
    }
    if (outOfOrderCount.present) {
      map['out_of_order_count'] = Variable<int>(outOfOrderCount.value);
    }
    if (invalidOhlcCount.present) {
      map['invalid_ohlc_count'] = Variable<int>(invalidOhlcCount.value);
    }
    if (instrumentCoverageJson.present) {
      map['instrument_coverage_json'] = Variable<String>(
        instrumentCoverageJson.value,
      );
    }
    if (warningsJson.present) {
      map['warnings_json'] = Variable<String>(warningsJson.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DataQualityReportsCompanion(')
          ..write('id: $id, ')
          ..write('importBatchId: $importBatchId, ')
          ..write('missingValuesCount: $missingValuesCount, ')
          ..write('outOfOrderCount: $outOfOrderCount, ')
          ..write('invalidOhlcCount: $invalidOhlcCount, ')
          ..write('instrumentCoverageJson: $instrumentCoverageJson, ')
          ..write('warningsJson: $warningsJson, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }
}

class $NewsHeadlinesTable extends NewsHeadlines
    with TableInfo<$NewsHeadlinesTable, NewsHeadline> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NewsHeadlinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _headlineMeta = const VerificationMeta(
    'headline',
  );
  @override
  late final GeneratedColumn<String> headline = GeneratedColumn<String>(
    'headline',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _publicationTimestampUtcMeta =
      const VerificationMeta('publicationTimestampUtc');
  @override
  late final GeneratedColumn<int> publicationTimestampUtc =
      GeneratedColumn<int>(
        'publication_timestamp_utc',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relatedInstrumentsMeta =
      const VerificationMeta('relatedInstruments');
  @override
  late final GeneratedColumn<String> relatedInstruments =
      GeneratedColumn<String>(
        'related_instruments',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _importedAtUtcMeta = const VerificationMeta(
    'importedAtUtc',
  );
  @override
  late final GeneratedColumn<int> importedAtUtc = GeneratedColumn<int>(
    'imported_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _providerIdMeta = const VerificationMeta(
    'providerId',
  );
  @override
  late final GeneratedColumn<String> providerId = GeneratedColumn<String>(
    'provider_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    headline,
    source,
    publicationTimestampUtc,
    url,
    category,
    relatedInstruments,
    importedAtUtc,
    providerId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'news_headlines';
  @override
  VerificationContext validateIntegrity(
    Insertable<NewsHeadline> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('headline')) {
      context.handle(
        _headlineMeta,
        headline.isAcceptableOrUnknown(data['headline']!, _headlineMeta),
      );
    } else if (isInserting) {
      context.missing(_headlineMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('publication_timestamp_utc')) {
      context.handle(
        _publicationTimestampUtcMeta,
        publicationTimestampUtc.isAcceptableOrUnknown(
          data['publication_timestamp_utc']!,
          _publicationTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_publicationTimestampUtcMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('related_instruments')) {
      context.handle(
        _relatedInstrumentsMeta,
        relatedInstruments.isAcceptableOrUnknown(
          data['related_instruments']!,
          _relatedInstrumentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_relatedInstrumentsMeta);
    }
    if (data.containsKey('imported_at_utc')) {
      context.handle(
        _importedAtUtcMeta,
        importedAtUtc.isAcceptableOrUnknown(
          data['imported_at_utc']!,
          _importedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedAtUtcMeta);
    }
    if (data.containsKey('provider_id')) {
      context.handle(
        _providerIdMeta,
        providerId.isAcceptableOrUnknown(data['provider_id']!, _providerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_providerIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NewsHeadline map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NewsHeadline(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      headline: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}headline'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      publicationTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}publication_timestamp_utc'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      relatedInstruments: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}related_instruments'],
      )!,
      importedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_at_utc'],
      )!,
      providerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider_id'],
      )!,
    );
  }

  @override
  $NewsHeadlinesTable createAlias(String alias) {
    return $NewsHeadlinesTable(attachedDatabase, alias);
  }
}

class NewsHeadline extends DataClass implements Insertable<NewsHeadline> {
  final int id;
  final String headline;
  final String source;
  final int publicationTimestampUtc;
  final String url;
  final String category;
  final String relatedInstruments;
  final int importedAtUtc;
  final String providerId;
  const NewsHeadline({
    required this.id,
    required this.headline,
    required this.source,
    required this.publicationTimestampUtc,
    required this.url,
    required this.category,
    required this.relatedInstruments,
    required this.importedAtUtc,
    required this.providerId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['headline'] = Variable<String>(headline);
    map['source'] = Variable<String>(source);
    map['publication_timestamp_utc'] = Variable<int>(publicationTimestampUtc);
    map['url'] = Variable<String>(url);
    map['category'] = Variable<String>(category);
    map['related_instruments'] = Variable<String>(relatedInstruments);
    map['imported_at_utc'] = Variable<int>(importedAtUtc);
    map['provider_id'] = Variable<String>(providerId);
    return map;
  }

  NewsHeadlinesCompanion toCompanion(bool nullToAbsent) {
    return NewsHeadlinesCompanion(
      id: Value(id),
      headline: Value(headline),
      source: Value(source),
      publicationTimestampUtc: Value(publicationTimestampUtc),
      url: Value(url),
      category: Value(category),
      relatedInstruments: Value(relatedInstruments),
      importedAtUtc: Value(importedAtUtc),
      providerId: Value(providerId),
    );
  }

  factory NewsHeadline.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NewsHeadline(
      id: serializer.fromJson<int>(json['id']),
      headline: serializer.fromJson<String>(json['headline']),
      source: serializer.fromJson<String>(json['source']),
      publicationTimestampUtc: serializer.fromJson<int>(
        json['publicationTimestampUtc'],
      ),
      url: serializer.fromJson<String>(json['url']),
      category: serializer.fromJson<String>(json['category']),
      relatedInstruments: serializer.fromJson<String>(
        json['relatedInstruments'],
      ),
      importedAtUtc: serializer.fromJson<int>(json['importedAtUtc']),
      providerId: serializer.fromJson<String>(json['providerId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'headline': serializer.toJson<String>(headline),
      'source': serializer.toJson<String>(source),
      'publicationTimestampUtc': serializer.toJson<int>(
        publicationTimestampUtc,
      ),
      'url': serializer.toJson<String>(url),
      'category': serializer.toJson<String>(category),
      'relatedInstruments': serializer.toJson<String>(relatedInstruments),
      'importedAtUtc': serializer.toJson<int>(importedAtUtc),
      'providerId': serializer.toJson<String>(providerId),
    };
  }

  NewsHeadline copyWith({
    int? id,
    String? headline,
    String? source,
    int? publicationTimestampUtc,
    String? url,
    String? category,
    String? relatedInstruments,
    int? importedAtUtc,
    String? providerId,
  }) => NewsHeadline(
    id: id ?? this.id,
    headline: headline ?? this.headline,
    source: source ?? this.source,
    publicationTimestampUtc:
        publicationTimestampUtc ?? this.publicationTimestampUtc,
    url: url ?? this.url,
    category: category ?? this.category,
    relatedInstruments: relatedInstruments ?? this.relatedInstruments,
    importedAtUtc: importedAtUtc ?? this.importedAtUtc,
    providerId: providerId ?? this.providerId,
  );
  NewsHeadline copyWithCompanion(NewsHeadlinesCompanion data) {
    return NewsHeadline(
      id: data.id.present ? data.id.value : this.id,
      headline: data.headline.present ? data.headline.value : this.headline,
      source: data.source.present ? data.source.value : this.source,
      publicationTimestampUtc: data.publicationTimestampUtc.present
          ? data.publicationTimestampUtc.value
          : this.publicationTimestampUtc,
      url: data.url.present ? data.url.value : this.url,
      category: data.category.present ? data.category.value : this.category,
      relatedInstruments: data.relatedInstruments.present
          ? data.relatedInstruments.value
          : this.relatedInstruments,
      importedAtUtc: data.importedAtUtc.present
          ? data.importedAtUtc.value
          : this.importedAtUtc,
      providerId: data.providerId.present
          ? data.providerId.value
          : this.providerId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NewsHeadline(')
          ..write('id: $id, ')
          ..write('headline: $headline, ')
          ..write('source: $source, ')
          ..write('publicationTimestampUtc: $publicationTimestampUtc, ')
          ..write('url: $url, ')
          ..write('category: $category, ')
          ..write('relatedInstruments: $relatedInstruments, ')
          ..write('importedAtUtc: $importedAtUtc, ')
          ..write('providerId: $providerId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    headline,
    source,
    publicationTimestampUtc,
    url,
    category,
    relatedInstruments,
    importedAtUtc,
    providerId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NewsHeadline &&
          other.id == this.id &&
          other.headline == this.headline &&
          other.source == this.source &&
          other.publicationTimestampUtc == this.publicationTimestampUtc &&
          other.url == this.url &&
          other.category == this.category &&
          other.relatedInstruments == this.relatedInstruments &&
          other.importedAtUtc == this.importedAtUtc &&
          other.providerId == this.providerId);
}

class NewsHeadlinesCompanion extends UpdateCompanion<NewsHeadline> {
  final Value<int> id;
  final Value<String> headline;
  final Value<String> source;
  final Value<int> publicationTimestampUtc;
  final Value<String> url;
  final Value<String> category;
  final Value<String> relatedInstruments;
  final Value<int> importedAtUtc;
  final Value<String> providerId;
  const NewsHeadlinesCompanion({
    this.id = const Value.absent(),
    this.headline = const Value.absent(),
    this.source = const Value.absent(),
    this.publicationTimestampUtc = const Value.absent(),
    this.url = const Value.absent(),
    this.category = const Value.absent(),
    this.relatedInstruments = const Value.absent(),
    this.importedAtUtc = const Value.absent(),
    this.providerId = const Value.absent(),
  });
  NewsHeadlinesCompanion.insert({
    this.id = const Value.absent(),
    required String headline,
    required String source,
    required int publicationTimestampUtc,
    required String url,
    required String category,
    required String relatedInstruments,
    required int importedAtUtc,
    required String providerId,
  }) : headline = Value(headline),
       source = Value(source),
       publicationTimestampUtc = Value(publicationTimestampUtc),
       url = Value(url),
       category = Value(category),
       relatedInstruments = Value(relatedInstruments),
       importedAtUtc = Value(importedAtUtc),
       providerId = Value(providerId);
  static Insertable<NewsHeadline> custom({
    Expression<int>? id,
    Expression<String>? headline,
    Expression<String>? source,
    Expression<int>? publicationTimestampUtc,
    Expression<String>? url,
    Expression<String>? category,
    Expression<String>? relatedInstruments,
    Expression<int>? importedAtUtc,
    Expression<String>? providerId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (headline != null) 'headline': headline,
      if (source != null) 'source': source,
      if (publicationTimestampUtc != null)
        'publication_timestamp_utc': publicationTimestampUtc,
      if (url != null) 'url': url,
      if (category != null) 'category': category,
      if (relatedInstruments != null) 'related_instruments': relatedInstruments,
      if (importedAtUtc != null) 'imported_at_utc': importedAtUtc,
      if (providerId != null) 'provider_id': providerId,
    });
  }

  NewsHeadlinesCompanion copyWith({
    Value<int>? id,
    Value<String>? headline,
    Value<String>? source,
    Value<int>? publicationTimestampUtc,
    Value<String>? url,
    Value<String>? category,
    Value<String>? relatedInstruments,
    Value<int>? importedAtUtc,
    Value<String>? providerId,
  }) {
    return NewsHeadlinesCompanion(
      id: id ?? this.id,
      headline: headline ?? this.headline,
      source: source ?? this.source,
      publicationTimestampUtc:
          publicationTimestampUtc ?? this.publicationTimestampUtc,
      url: url ?? this.url,
      category: category ?? this.category,
      relatedInstruments: relatedInstruments ?? this.relatedInstruments,
      importedAtUtc: importedAtUtc ?? this.importedAtUtc,
      providerId: providerId ?? this.providerId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (headline.present) {
      map['headline'] = Variable<String>(headline.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (publicationTimestampUtc.present) {
      map['publication_timestamp_utc'] = Variable<int>(
        publicationTimestampUtc.value,
      );
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (relatedInstruments.present) {
      map['related_instruments'] = Variable<String>(relatedInstruments.value);
    }
    if (importedAtUtc.present) {
      map['imported_at_utc'] = Variable<int>(importedAtUtc.value);
    }
    if (providerId.present) {
      map['provider_id'] = Variable<String>(providerId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NewsHeadlinesCompanion(')
          ..write('id: $id, ')
          ..write('headline: $headline, ')
          ..write('source: $source, ')
          ..write('publicationTimestampUtc: $publicationTimestampUtc, ')
          ..write('url: $url, ')
          ..write('category: $category, ')
          ..write('relatedInstruments: $relatedInstruments, ')
          ..write('importedAtUtc: $importedAtUtc, ')
          ..write('providerId: $providerId')
          ..write(')'))
        .toString();
  }
}

class $CorporateAnnouncementsTable extends CorporateAnnouncements
    with TableInfo<$CorporateAnnouncementsTable, CorporateAnnouncement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CorporateAnnouncementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _symbolMeta = const VerificationMeta('symbol');
  @override
  late final GeneratedColumn<String> symbol = GeneratedColumn<String>(
    'symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exchangeCodeMeta = const VerificationMeta(
    'exchangeCode',
  );
  @override
  late final GeneratedColumn<String> exchangeCode = GeneratedColumn<String>(
    'exchange_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _publicationTimestampUtcMeta =
      const VerificationMeta('publicationTimestampUtc');
  @override
  late final GeneratedColumn<int> publicationTimestampUtc =
      GeneratedColumn<int>(
        'publication_timestamp_utc',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedAtUtcMeta = const VerificationMeta(
    'importedAtUtc',
  );
  @override
  late final GeneratedColumn<int> importedAtUtc = GeneratedColumn<int>(
    'imported_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _providerIdMeta = const VerificationMeta(
    'providerId',
  );
  @override
  late final GeneratedColumn<String> providerId = GeneratedColumn<String>(
    'provider_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    symbol,
    exchangeCode,
    source,
    publicationTimestampUtc,
    url,
    category,
    importedAtUtc,
    providerId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'corporate_announcements';
  @override
  VerificationContext validateIntegrity(
    Insertable<CorporateAnnouncement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('symbol')) {
      context.handle(
        _symbolMeta,
        symbol.isAcceptableOrUnknown(data['symbol']!, _symbolMeta),
      );
    } else if (isInserting) {
      context.missing(_symbolMeta);
    }
    if (data.containsKey('exchange_code')) {
      context.handle(
        _exchangeCodeMeta,
        exchangeCode.isAcceptableOrUnknown(
          data['exchange_code']!,
          _exchangeCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exchangeCodeMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('publication_timestamp_utc')) {
      context.handle(
        _publicationTimestampUtcMeta,
        publicationTimestampUtc.isAcceptableOrUnknown(
          data['publication_timestamp_utc']!,
          _publicationTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_publicationTimestampUtcMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('imported_at_utc')) {
      context.handle(
        _importedAtUtcMeta,
        importedAtUtc.isAcceptableOrUnknown(
          data['imported_at_utc']!,
          _importedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedAtUtcMeta);
    }
    if (data.containsKey('provider_id')) {
      context.handle(
        _providerIdMeta,
        providerId.isAcceptableOrUnknown(data['provider_id']!, _providerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_providerIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {symbol, title, publicationTimestampUtc},
  ];
  @override
  CorporateAnnouncement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CorporateAnnouncement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      symbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symbol'],
      )!,
      exchangeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exchange_code'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      publicationTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}publication_timestamp_utc'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      importedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_at_utc'],
      )!,
      providerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider_id'],
      )!,
    );
  }

  @override
  $CorporateAnnouncementsTable createAlias(String alias) {
    return $CorporateAnnouncementsTable(attachedDatabase, alias);
  }
}

class CorporateAnnouncement extends DataClass
    implements Insertable<CorporateAnnouncement> {
  final int id;
  final String title;
  final String symbol;
  final String exchangeCode;
  final String source;
  final int publicationTimestampUtc;
  final String url;
  final String category;
  final int importedAtUtc;
  final String providerId;
  const CorporateAnnouncement({
    required this.id,
    required this.title,
    required this.symbol,
    required this.exchangeCode,
    required this.source,
    required this.publicationTimestampUtc,
    required this.url,
    required this.category,
    required this.importedAtUtc,
    required this.providerId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['symbol'] = Variable<String>(symbol);
    map['exchange_code'] = Variable<String>(exchangeCode);
    map['source'] = Variable<String>(source);
    map['publication_timestamp_utc'] = Variable<int>(publicationTimestampUtc);
    map['url'] = Variable<String>(url);
    map['category'] = Variable<String>(category);
    map['imported_at_utc'] = Variable<int>(importedAtUtc);
    map['provider_id'] = Variable<String>(providerId);
    return map;
  }

  CorporateAnnouncementsCompanion toCompanion(bool nullToAbsent) {
    return CorporateAnnouncementsCompanion(
      id: Value(id),
      title: Value(title),
      symbol: Value(symbol),
      exchangeCode: Value(exchangeCode),
      source: Value(source),
      publicationTimestampUtc: Value(publicationTimestampUtc),
      url: Value(url),
      category: Value(category),
      importedAtUtc: Value(importedAtUtc),
      providerId: Value(providerId),
    );
  }

  factory CorporateAnnouncement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CorporateAnnouncement(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      symbol: serializer.fromJson<String>(json['symbol']),
      exchangeCode: serializer.fromJson<String>(json['exchangeCode']),
      source: serializer.fromJson<String>(json['source']),
      publicationTimestampUtc: serializer.fromJson<int>(
        json['publicationTimestampUtc'],
      ),
      url: serializer.fromJson<String>(json['url']),
      category: serializer.fromJson<String>(json['category']),
      importedAtUtc: serializer.fromJson<int>(json['importedAtUtc']),
      providerId: serializer.fromJson<String>(json['providerId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'symbol': serializer.toJson<String>(symbol),
      'exchangeCode': serializer.toJson<String>(exchangeCode),
      'source': serializer.toJson<String>(source),
      'publicationTimestampUtc': serializer.toJson<int>(
        publicationTimestampUtc,
      ),
      'url': serializer.toJson<String>(url),
      'category': serializer.toJson<String>(category),
      'importedAtUtc': serializer.toJson<int>(importedAtUtc),
      'providerId': serializer.toJson<String>(providerId),
    };
  }

  CorporateAnnouncement copyWith({
    int? id,
    String? title,
    String? symbol,
    String? exchangeCode,
    String? source,
    int? publicationTimestampUtc,
    String? url,
    String? category,
    int? importedAtUtc,
    String? providerId,
  }) => CorporateAnnouncement(
    id: id ?? this.id,
    title: title ?? this.title,
    symbol: symbol ?? this.symbol,
    exchangeCode: exchangeCode ?? this.exchangeCode,
    source: source ?? this.source,
    publicationTimestampUtc:
        publicationTimestampUtc ?? this.publicationTimestampUtc,
    url: url ?? this.url,
    category: category ?? this.category,
    importedAtUtc: importedAtUtc ?? this.importedAtUtc,
    providerId: providerId ?? this.providerId,
  );
  CorporateAnnouncement copyWithCompanion(
    CorporateAnnouncementsCompanion data,
  ) {
    return CorporateAnnouncement(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      symbol: data.symbol.present ? data.symbol.value : this.symbol,
      exchangeCode: data.exchangeCode.present
          ? data.exchangeCode.value
          : this.exchangeCode,
      source: data.source.present ? data.source.value : this.source,
      publicationTimestampUtc: data.publicationTimestampUtc.present
          ? data.publicationTimestampUtc.value
          : this.publicationTimestampUtc,
      url: data.url.present ? data.url.value : this.url,
      category: data.category.present ? data.category.value : this.category,
      importedAtUtc: data.importedAtUtc.present
          ? data.importedAtUtc.value
          : this.importedAtUtc,
      providerId: data.providerId.present
          ? data.providerId.value
          : this.providerId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CorporateAnnouncement(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('symbol: $symbol, ')
          ..write('exchangeCode: $exchangeCode, ')
          ..write('source: $source, ')
          ..write('publicationTimestampUtc: $publicationTimestampUtc, ')
          ..write('url: $url, ')
          ..write('category: $category, ')
          ..write('importedAtUtc: $importedAtUtc, ')
          ..write('providerId: $providerId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    symbol,
    exchangeCode,
    source,
    publicationTimestampUtc,
    url,
    category,
    importedAtUtc,
    providerId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CorporateAnnouncement &&
          other.id == this.id &&
          other.title == this.title &&
          other.symbol == this.symbol &&
          other.exchangeCode == this.exchangeCode &&
          other.source == this.source &&
          other.publicationTimestampUtc == this.publicationTimestampUtc &&
          other.url == this.url &&
          other.category == this.category &&
          other.importedAtUtc == this.importedAtUtc &&
          other.providerId == this.providerId);
}

class CorporateAnnouncementsCompanion
    extends UpdateCompanion<CorporateAnnouncement> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> symbol;
  final Value<String> exchangeCode;
  final Value<String> source;
  final Value<int> publicationTimestampUtc;
  final Value<String> url;
  final Value<String> category;
  final Value<int> importedAtUtc;
  final Value<String> providerId;
  const CorporateAnnouncementsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.symbol = const Value.absent(),
    this.exchangeCode = const Value.absent(),
    this.source = const Value.absent(),
    this.publicationTimestampUtc = const Value.absent(),
    this.url = const Value.absent(),
    this.category = const Value.absent(),
    this.importedAtUtc = const Value.absent(),
    this.providerId = const Value.absent(),
  });
  CorporateAnnouncementsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String symbol,
    required String exchangeCode,
    required String source,
    required int publicationTimestampUtc,
    required String url,
    required String category,
    required int importedAtUtc,
    required String providerId,
  }) : title = Value(title),
       symbol = Value(symbol),
       exchangeCode = Value(exchangeCode),
       source = Value(source),
       publicationTimestampUtc = Value(publicationTimestampUtc),
       url = Value(url),
       category = Value(category),
       importedAtUtc = Value(importedAtUtc),
       providerId = Value(providerId);
  static Insertable<CorporateAnnouncement> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? symbol,
    Expression<String>? exchangeCode,
    Expression<String>? source,
    Expression<int>? publicationTimestampUtc,
    Expression<String>? url,
    Expression<String>? category,
    Expression<int>? importedAtUtc,
    Expression<String>? providerId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (symbol != null) 'symbol': symbol,
      if (exchangeCode != null) 'exchange_code': exchangeCode,
      if (source != null) 'source': source,
      if (publicationTimestampUtc != null)
        'publication_timestamp_utc': publicationTimestampUtc,
      if (url != null) 'url': url,
      if (category != null) 'category': category,
      if (importedAtUtc != null) 'imported_at_utc': importedAtUtc,
      if (providerId != null) 'provider_id': providerId,
    });
  }

  CorporateAnnouncementsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? symbol,
    Value<String>? exchangeCode,
    Value<String>? source,
    Value<int>? publicationTimestampUtc,
    Value<String>? url,
    Value<String>? category,
    Value<int>? importedAtUtc,
    Value<String>? providerId,
  }) {
    return CorporateAnnouncementsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      symbol: symbol ?? this.symbol,
      exchangeCode: exchangeCode ?? this.exchangeCode,
      source: source ?? this.source,
      publicationTimestampUtc:
          publicationTimestampUtc ?? this.publicationTimestampUtc,
      url: url ?? this.url,
      category: category ?? this.category,
      importedAtUtc: importedAtUtc ?? this.importedAtUtc,
      providerId: providerId ?? this.providerId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (symbol.present) {
      map['symbol'] = Variable<String>(symbol.value);
    }
    if (exchangeCode.present) {
      map['exchange_code'] = Variable<String>(exchangeCode.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (publicationTimestampUtc.present) {
      map['publication_timestamp_utc'] = Variable<int>(
        publicationTimestampUtc.value,
      );
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (importedAtUtc.present) {
      map['imported_at_utc'] = Variable<int>(importedAtUtc.value);
    }
    if (providerId.present) {
      map['provider_id'] = Variable<String>(providerId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CorporateAnnouncementsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('symbol: $symbol, ')
          ..write('exchangeCode: $exchangeCode, ')
          ..write('source: $source, ')
          ..write('publicationTimestampUtc: $publicationTimestampUtc, ')
          ..write('url: $url, ')
          ..write('category: $category, ')
          ..write('importedAtUtc: $importedAtUtc, ')
          ..write('providerId: $providerId')
          ..write(')'))
        .toString();
  }
}

class $SyncCheckpointsTable extends SyncCheckpoints
    with TableInfo<$SyncCheckpointsTable, SyncCheckpoint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncCheckpointsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _providerIdMeta = const VerificationMeta(
    'providerId',
  );
  @override
  late final GeneratedColumn<String> providerId = GeneratedColumn<String>(
    'provider_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataCategoryMeta = const VerificationMeta(
    'dataCategory',
  );
  @override
  late final GeneratedColumn<String> dataCategory = GeneratedColumn<String>(
    'data_category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instrumentSymbolMeta = const VerificationMeta(
    'instrumentSymbol',
  );
  @override
  late final GeneratedColumn<String> instrumentSymbol = GeneratedColumn<String>(
    'instrument_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSyncedTimestampUtcMeta =
      const VerificationMeta('lastSyncedTimestampUtc');
  @override
  late final GeneratedColumn<int> lastSyncedTimestampUtc = GeneratedColumn<int>(
    'last_synced_timestamp_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastSyncStatusMeta = const VerificationMeta(
    'lastSyncStatus',
  );
  @override
  late final GeneratedColumn<String> lastSyncStatus = GeneratedColumn<String>(
    'last_sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _downloadedCountMeta = const VerificationMeta(
    'downloadedCount',
  );
  @override
  late final GeneratedColumn<int> downloadedCount = GeneratedColumn<int>(
    'downloaded_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _skippedCountMeta = const VerificationMeta(
    'skippedCount',
  );
  @override
  late final GeneratedColumn<int> skippedCount = GeneratedColumn<int>(
    'skipped_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _rejectedCountMeta = const VerificationMeta(
    'rejectedCount',
  );
  @override
  late final GeneratedColumn<int> rejectedCount = GeneratedColumn<int>(
    'rejected_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _errorMessageMeta = const VerificationMeta(
    'errorMessage',
  );
  @override
  late final GeneratedColumn<String> errorMessage = GeneratedColumn<String>(
    'error_message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    providerId,
    dataCategory,
    instrumentSymbol,
    lastSyncedTimestampUtc,
    lastSyncStatus,
    downloadedCount,
    skippedCount,
    rejectedCount,
    errorMessage,
    updatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_checkpoints';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncCheckpoint> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('provider_id')) {
      context.handle(
        _providerIdMeta,
        providerId.isAcceptableOrUnknown(data['provider_id']!, _providerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_providerIdMeta);
    }
    if (data.containsKey('data_category')) {
      context.handle(
        _dataCategoryMeta,
        dataCategory.isAcceptableOrUnknown(
          data['data_category']!,
          _dataCategoryMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dataCategoryMeta);
    }
    if (data.containsKey('instrument_symbol')) {
      context.handle(
        _instrumentSymbolMeta,
        instrumentSymbol.isAcceptableOrUnknown(
          data['instrument_symbol']!,
          _instrumentSymbolMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentSymbolMeta);
    }
    if (data.containsKey('last_synced_timestamp_utc')) {
      context.handle(
        _lastSyncedTimestampUtcMeta,
        lastSyncedTimestampUtc.isAcceptableOrUnknown(
          data['last_synced_timestamp_utc']!,
          _lastSyncedTimestampUtcMeta,
        ),
      );
    }
    if (data.containsKey('last_sync_status')) {
      context.handle(
        _lastSyncStatusMeta,
        lastSyncStatus.isAcceptableOrUnknown(
          data['last_sync_status']!,
          _lastSyncStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastSyncStatusMeta);
    }
    if (data.containsKey('downloaded_count')) {
      context.handle(
        _downloadedCountMeta,
        downloadedCount.isAcceptableOrUnknown(
          data['downloaded_count']!,
          _downloadedCountMeta,
        ),
      );
    }
    if (data.containsKey('skipped_count')) {
      context.handle(
        _skippedCountMeta,
        skippedCount.isAcceptableOrUnknown(
          data['skipped_count']!,
          _skippedCountMeta,
        ),
      );
    }
    if (data.containsKey('rejected_count')) {
      context.handle(
        _rejectedCountMeta,
        rejectedCount.isAcceptableOrUnknown(
          data['rejected_count']!,
          _rejectedCountMeta,
        ),
      );
    }
    if (data.containsKey('error_message')) {
      context.handle(
        _errorMessageMeta,
        errorMessage.isAcceptableOrUnknown(
          data['error_message']!,
          _errorMessageMeta,
        ),
      );
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {providerId, dataCategory, instrumentSymbol},
  ];
  @override
  SyncCheckpoint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncCheckpoint(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      providerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider_id'],
      )!,
      dataCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_category'],
      )!,
      instrumentSymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_symbol'],
      )!,
      lastSyncedTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_synced_timestamp_utc'],
      ),
      lastSyncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_sync_status'],
      )!,
      downloadedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}downloaded_count'],
      )!,
      skippedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}skipped_count'],
      )!,
      rejectedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rejected_count'],
      )!,
      errorMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_message'],
      ),
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
    );
  }

  @override
  $SyncCheckpointsTable createAlias(String alias) {
    return $SyncCheckpointsTable(attachedDatabase, alias);
  }
}

class SyncCheckpoint extends DataClass implements Insertable<SyncCheckpoint> {
  final int id;
  final String providerId;
  final String dataCategory;
  final String instrumentSymbol;
  final int? lastSyncedTimestampUtc;
  final String lastSyncStatus;
  final int downloadedCount;
  final int skippedCount;
  final int rejectedCount;
  final String? errorMessage;
  final int updatedAtUtc;
  const SyncCheckpoint({
    required this.id,
    required this.providerId,
    required this.dataCategory,
    required this.instrumentSymbol,
    this.lastSyncedTimestampUtc,
    required this.lastSyncStatus,
    required this.downloadedCount,
    required this.skippedCount,
    required this.rejectedCount,
    this.errorMessage,
    required this.updatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['provider_id'] = Variable<String>(providerId);
    map['data_category'] = Variable<String>(dataCategory);
    map['instrument_symbol'] = Variable<String>(instrumentSymbol);
    if (!nullToAbsent || lastSyncedTimestampUtc != null) {
      map['last_synced_timestamp_utc'] = Variable<int>(lastSyncedTimestampUtc);
    }
    map['last_sync_status'] = Variable<String>(lastSyncStatus);
    map['downloaded_count'] = Variable<int>(downloadedCount);
    map['skipped_count'] = Variable<int>(skippedCount);
    map['rejected_count'] = Variable<int>(rejectedCount);
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    return map;
  }

  SyncCheckpointsCompanion toCompanion(bool nullToAbsent) {
    return SyncCheckpointsCompanion(
      id: Value(id),
      providerId: Value(providerId),
      dataCategory: Value(dataCategory),
      instrumentSymbol: Value(instrumentSymbol),
      lastSyncedTimestampUtc: lastSyncedTimestampUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedTimestampUtc),
      lastSyncStatus: Value(lastSyncStatus),
      downloadedCount: Value(downloadedCount),
      skippedCount: Value(skippedCount),
      rejectedCount: Value(rejectedCount),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory SyncCheckpoint.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncCheckpoint(
      id: serializer.fromJson<int>(json['id']),
      providerId: serializer.fromJson<String>(json['providerId']),
      dataCategory: serializer.fromJson<String>(json['dataCategory']),
      instrumentSymbol: serializer.fromJson<String>(json['instrumentSymbol']),
      lastSyncedTimestampUtc: serializer.fromJson<int?>(
        json['lastSyncedTimestampUtc'],
      ),
      lastSyncStatus: serializer.fromJson<String>(json['lastSyncStatus']),
      downloadedCount: serializer.fromJson<int>(json['downloadedCount']),
      skippedCount: serializer.fromJson<int>(json['skippedCount']),
      rejectedCount: serializer.fromJson<int>(json['rejectedCount']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'providerId': serializer.toJson<String>(providerId),
      'dataCategory': serializer.toJson<String>(dataCategory),
      'instrumentSymbol': serializer.toJson<String>(instrumentSymbol),
      'lastSyncedTimestampUtc': serializer.toJson<int?>(lastSyncedTimestampUtc),
      'lastSyncStatus': serializer.toJson<String>(lastSyncStatus),
      'downloadedCount': serializer.toJson<int>(downloadedCount),
      'skippedCount': serializer.toJson<int>(skippedCount),
      'rejectedCount': serializer.toJson<int>(rejectedCount),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
    };
  }

  SyncCheckpoint copyWith({
    int? id,
    String? providerId,
    String? dataCategory,
    String? instrumentSymbol,
    Value<int?> lastSyncedTimestampUtc = const Value.absent(),
    String? lastSyncStatus,
    int? downloadedCount,
    int? skippedCount,
    int? rejectedCount,
    Value<String?> errorMessage = const Value.absent(),
    int? updatedAtUtc,
  }) => SyncCheckpoint(
    id: id ?? this.id,
    providerId: providerId ?? this.providerId,
    dataCategory: dataCategory ?? this.dataCategory,
    instrumentSymbol: instrumentSymbol ?? this.instrumentSymbol,
    lastSyncedTimestampUtc: lastSyncedTimestampUtc.present
        ? lastSyncedTimestampUtc.value
        : this.lastSyncedTimestampUtc,
    lastSyncStatus: lastSyncStatus ?? this.lastSyncStatus,
    downloadedCount: downloadedCount ?? this.downloadedCount,
    skippedCount: skippedCount ?? this.skippedCount,
    rejectedCount: rejectedCount ?? this.rejectedCount,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
  );
  SyncCheckpoint copyWithCompanion(SyncCheckpointsCompanion data) {
    return SyncCheckpoint(
      id: data.id.present ? data.id.value : this.id,
      providerId: data.providerId.present
          ? data.providerId.value
          : this.providerId,
      dataCategory: data.dataCategory.present
          ? data.dataCategory.value
          : this.dataCategory,
      instrumentSymbol: data.instrumentSymbol.present
          ? data.instrumentSymbol.value
          : this.instrumentSymbol,
      lastSyncedTimestampUtc: data.lastSyncedTimestampUtc.present
          ? data.lastSyncedTimestampUtc.value
          : this.lastSyncedTimestampUtc,
      lastSyncStatus: data.lastSyncStatus.present
          ? data.lastSyncStatus.value
          : this.lastSyncStatus,
      downloadedCount: data.downloadedCount.present
          ? data.downloadedCount.value
          : this.downloadedCount,
      skippedCount: data.skippedCount.present
          ? data.skippedCount.value
          : this.skippedCount,
      rejectedCount: data.rejectedCount.present
          ? data.rejectedCount.value
          : this.rejectedCount,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncCheckpoint(')
          ..write('id: $id, ')
          ..write('providerId: $providerId, ')
          ..write('dataCategory: $dataCategory, ')
          ..write('instrumentSymbol: $instrumentSymbol, ')
          ..write('lastSyncedTimestampUtc: $lastSyncedTimestampUtc, ')
          ..write('lastSyncStatus: $lastSyncStatus, ')
          ..write('downloadedCount: $downloadedCount, ')
          ..write('skippedCount: $skippedCount, ')
          ..write('rejectedCount: $rejectedCount, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    providerId,
    dataCategory,
    instrumentSymbol,
    lastSyncedTimestampUtc,
    lastSyncStatus,
    downloadedCount,
    skippedCount,
    rejectedCount,
    errorMessage,
    updatedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncCheckpoint &&
          other.id == this.id &&
          other.providerId == this.providerId &&
          other.dataCategory == this.dataCategory &&
          other.instrumentSymbol == this.instrumentSymbol &&
          other.lastSyncedTimestampUtc == this.lastSyncedTimestampUtc &&
          other.lastSyncStatus == this.lastSyncStatus &&
          other.downloadedCount == this.downloadedCount &&
          other.skippedCount == this.skippedCount &&
          other.rejectedCount == this.rejectedCount &&
          other.errorMessage == this.errorMessage &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class SyncCheckpointsCompanion extends UpdateCompanion<SyncCheckpoint> {
  final Value<int> id;
  final Value<String> providerId;
  final Value<String> dataCategory;
  final Value<String> instrumentSymbol;
  final Value<int?> lastSyncedTimestampUtc;
  final Value<String> lastSyncStatus;
  final Value<int> downloadedCount;
  final Value<int> skippedCount;
  final Value<int> rejectedCount;
  final Value<String?> errorMessage;
  final Value<int> updatedAtUtc;
  const SyncCheckpointsCompanion({
    this.id = const Value.absent(),
    this.providerId = const Value.absent(),
    this.dataCategory = const Value.absent(),
    this.instrumentSymbol = const Value.absent(),
    this.lastSyncedTimestampUtc = const Value.absent(),
    this.lastSyncStatus = const Value.absent(),
    this.downloadedCount = const Value.absent(),
    this.skippedCount = const Value.absent(),
    this.rejectedCount = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
  });
  SyncCheckpointsCompanion.insert({
    this.id = const Value.absent(),
    required String providerId,
    required String dataCategory,
    required String instrumentSymbol,
    this.lastSyncedTimestampUtc = const Value.absent(),
    required String lastSyncStatus,
    this.downloadedCount = const Value.absent(),
    this.skippedCount = const Value.absent(),
    this.rejectedCount = const Value.absent(),
    this.errorMessage = const Value.absent(),
    required int updatedAtUtc,
  }) : providerId = Value(providerId),
       dataCategory = Value(dataCategory),
       instrumentSymbol = Value(instrumentSymbol),
       lastSyncStatus = Value(lastSyncStatus),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<SyncCheckpoint> custom({
    Expression<int>? id,
    Expression<String>? providerId,
    Expression<String>? dataCategory,
    Expression<String>? instrumentSymbol,
    Expression<int>? lastSyncedTimestampUtc,
    Expression<String>? lastSyncStatus,
    Expression<int>? downloadedCount,
    Expression<int>? skippedCount,
    Expression<int>? rejectedCount,
    Expression<String>? errorMessage,
    Expression<int>? updatedAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (providerId != null) 'provider_id': providerId,
      if (dataCategory != null) 'data_category': dataCategory,
      if (instrumentSymbol != null) 'instrument_symbol': instrumentSymbol,
      if (lastSyncedTimestampUtc != null)
        'last_synced_timestamp_utc': lastSyncedTimestampUtc,
      if (lastSyncStatus != null) 'last_sync_status': lastSyncStatus,
      if (downloadedCount != null) 'downloaded_count': downloadedCount,
      if (skippedCount != null) 'skipped_count': skippedCount,
      if (rejectedCount != null) 'rejected_count': rejectedCount,
      if (errorMessage != null) 'error_message': errorMessage,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
    });
  }

  SyncCheckpointsCompanion copyWith({
    Value<int>? id,
    Value<String>? providerId,
    Value<String>? dataCategory,
    Value<String>? instrumentSymbol,
    Value<int?>? lastSyncedTimestampUtc,
    Value<String>? lastSyncStatus,
    Value<int>? downloadedCount,
    Value<int>? skippedCount,
    Value<int>? rejectedCount,
    Value<String?>? errorMessage,
    Value<int>? updatedAtUtc,
  }) {
    return SyncCheckpointsCompanion(
      id: id ?? this.id,
      providerId: providerId ?? this.providerId,
      dataCategory: dataCategory ?? this.dataCategory,
      instrumentSymbol: instrumentSymbol ?? this.instrumentSymbol,
      lastSyncedTimestampUtc:
          lastSyncedTimestampUtc ?? this.lastSyncedTimestampUtc,
      lastSyncStatus: lastSyncStatus ?? this.lastSyncStatus,
      downloadedCount: downloadedCount ?? this.downloadedCount,
      skippedCount: skippedCount ?? this.skippedCount,
      rejectedCount: rejectedCount ?? this.rejectedCount,
      errorMessage: errorMessage ?? this.errorMessage,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (providerId.present) {
      map['provider_id'] = Variable<String>(providerId.value);
    }
    if (dataCategory.present) {
      map['data_category'] = Variable<String>(dataCategory.value);
    }
    if (instrumentSymbol.present) {
      map['instrument_symbol'] = Variable<String>(instrumentSymbol.value);
    }
    if (lastSyncedTimestampUtc.present) {
      map['last_synced_timestamp_utc'] = Variable<int>(
        lastSyncedTimestampUtc.value,
      );
    }
    if (lastSyncStatus.present) {
      map['last_sync_status'] = Variable<String>(lastSyncStatus.value);
    }
    if (downloadedCount.present) {
      map['downloaded_count'] = Variable<int>(downloadedCount.value);
    }
    if (skippedCount.present) {
      map['skipped_count'] = Variable<int>(skippedCount.value);
    }
    if (rejectedCount.present) {
      map['rejected_count'] = Variable<int>(rejectedCount.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncCheckpointsCompanion(')
          ..write('id: $id, ')
          ..write('providerId: $providerId, ')
          ..write('dataCategory: $dataCategory, ')
          ..write('instrumentSymbol: $instrumentSymbol, ')
          ..write('lastSyncedTimestampUtc: $lastSyncedTimestampUtc, ')
          ..write('lastSyncStatus: $lastSyncStatus, ')
          ..write('downloadedCount: $downloadedCount, ')
          ..write('skippedCount: $skippedCount, ')
          ..write('rejectedCount: $rejectedCount, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }
}

class $InstrumentMasterTable extends InstrumentMaster
    with TableInfo<$InstrumentMasterTable, InstrumentMasterData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstrumentMasterTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _tokenMeta = const VerificationMeta('token');
  @override
  late final GeneratedColumn<String> token = GeneratedColumn<String>(
    'token',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _symbolMeta = const VerificationMeta('symbol');
  @override
  late final GeneratedColumn<String> symbol = GeneratedColumn<String>(
    'symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiryMeta = const VerificationMeta('expiry');
  @override
  late final GeneratedColumn<String> expiry = GeneratedColumn<String>(
    'expiry',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _strikeMeta = const VerificationMeta('strike');
  @override
  late final GeneratedColumn<double> strike = GeneratedColumn<double>(
    'strike',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lotSizeMeta = const VerificationMeta(
    'lotSize',
  );
  @override
  late final GeneratedColumn<int> lotSize = GeneratedColumn<int>(
    'lot_size',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _instrumentTypeMeta = const VerificationMeta(
    'instrumentType',
  );
  @override
  late final GeneratedColumn<String> instrumentType = GeneratedColumn<String>(
    'instrument_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exchSegMeta = const VerificationMeta(
    'exchSeg',
  );
  @override
  late final GeneratedColumn<String> exchSeg = GeneratedColumn<String>(
    'exch_seg',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tickSizeMeta = const VerificationMeta(
    'tickSize',
  );
  @override
  late final GeneratedColumn<double> tickSize = GeneratedColumn<double>(
    'tick_size',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    token,
    symbol,
    name,
    expiry,
    strike,
    lotSize,
    instrumentType,
    exchSeg,
    tickSize,
    updatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'instrument_master';
  @override
  VerificationContext validateIntegrity(
    Insertable<InstrumentMasterData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('token')) {
      context.handle(
        _tokenMeta,
        token.isAcceptableOrUnknown(data['token']!, _tokenMeta),
      );
    } else if (isInserting) {
      context.missing(_tokenMeta);
    }
    if (data.containsKey('symbol')) {
      context.handle(
        _symbolMeta,
        symbol.isAcceptableOrUnknown(data['symbol']!, _symbolMeta),
      );
    } else if (isInserting) {
      context.missing(_symbolMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('expiry')) {
      context.handle(
        _expiryMeta,
        expiry.isAcceptableOrUnknown(data['expiry']!, _expiryMeta),
      );
    } else if (isInserting) {
      context.missing(_expiryMeta);
    }
    if (data.containsKey('strike')) {
      context.handle(
        _strikeMeta,
        strike.isAcceptableOrUnknown(data['strike']!, _strikeMeta),
      );
    }
    if (data.containsKey('lot_size')) {
      context.handle(
        _lotSizeMeta,
        lotSize.isAcceptableOrUnknown(data['lot_size']!, _lotSizeMeta),
      );
    }
    if (data.containsKey('instrument_type')) {
      context.handle(
        _instrumentTypeMeta,
        instrumentType.isAcceptableOrUnknown(
          data['instrument_type']!,
          _instrumentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentTypeMeta);
    }
    if (data.containsKey('exch_seg')) {
      context.handle(
        _exchSegMeta,
        exchSeg.isAcceptableOrUnknown(data['exch_seg']!, _exchSegMeta),
      );
    } else if (isInserting) {
      context.missing(_exchSegMeta);
    }
    if (data.containsKey('tick_size')) {
      context.handle(
        _tickSizeMeta,
        tickSize.isAcceptableOrUnknown(data['tick_size']!, _tickSizeMeta),
      );
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {token, exchSeg},
  ];
  @override
  InstrumentMasterData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InstrumentMasterData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      token: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}token'],
      )!,
      symbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symbol'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      expiry: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expiry'],
      )!,
      strike: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}strike'],
      ),
      lotSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lot_size'],
      ),
      instrumentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_type'],
      )!,
      exchSeg: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exch_seg'],
      )!,
      tickSize: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tick_size'],
      ),
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
    );
  }

  @override
  $InstrumentMasterTable createAlias(String alias) {
    return $InstrumentMasterTable(attachedDatabase, alias);
  }
}

class InstrumentMasterData extends DataClass
    implements Insertable<InstrumentMasterData> {
  final int id;
  final String token;
  final String symbol;
  final String name;
  final String expiry;
  final double? strike;
  final int? lotSize;
  final String instrumentType;
  final String exchSeg;
  final double? tickSize;
  final int updatedAtUtc;
  const InstrumentMasterData({
    required this.id,
    required this.token,
    required this.symbol,
    required this.name,
    required this.expiry,
    this.strike,
    this.lotSize,
    required this.instrumentType,
    required this.exchSeg,
    this.tickSize,
    required this.updatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['token'] = Variable<String>(token);
    map['symbol'] = Variable<String>(symbol);
    map['name'] = Variable<String>(name);
    map['expiry'] = Variable<String>(expiry);
    if (!nullToAbsent || strike != null) {
      map['strike'] = Variable<double>(strike);
    }
    if (!nullToAbsent || lotSize != null) {
      map['lot_size'] = Variable<int>(lotSize);
    }
    map['instrument_type'] = Variable<String>(instrumentType);
    map['exch_seg'] = Variable<String>(exchSeg);
    if (!nullToAbsent || tickSize != null) {
      map['tick_size'] = Variable<double>(tickSize);
    }
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    return map;
  }

  InstrumentMasterCompanion toCompanion(bool nullToAbsent) {
    return InstrumentMasterCompanion(
      id: Value(id),
      token: Value(token),
      symbol: Value(symbol),
      name: Value(name),
      expiry: Value(expiry),
      strike: strike == null && nullToAbsent
          ? const Value.absent()
          : Value(strike),
      lotSize: lotSize == null && nullToAbsent
          ? const Value.absent()
          : Value(lotSize),
      instrumentType: Value(instrumentType),
      exchSeg: Value(exchSeg),
      tickSize: tickSize == null && nullToAbsent
          ? const Value.absent()
          : Value(tickSize),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory InstrumentMasterData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InstrumentMasterData(
      id: serializer.fromJson<int>(json['id']),
      token: serializer.fromJson<String>(json['token']),
      symbol: serializer.fromJson<String>(json['symbol']),
      name: serializer.fromJson<String>(json['name']),
      expiry: serializer.fromJson<String>(json['expiry']),
      strike: serializer.fromJson<double?>(json['strike']),
      lotSize: serializer.fromJson<int?>(json['lotSize']),
      instrumentType: serializer.fromJson<String>(json['instrumentType']),
      exchSeg: serializer.fromJson<String>(json['exchSeg']),
      tickSize: serializer.fromJson<double?>(json['tickSize']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'token': serializer.toJson<String>(token),
      'symbol': serializer.toJson<String>(symbol),
      'name': serializer.toJson<String>(name),
      'expiry': serializer.toJson<String>(expiry),
      'strike': serializer.toJson<double?>(strike),
      'lotSize': serializer.toJson<int?>(lotSize),
      'instrumentType': serializer.toJson<String>(instrumentType),
      'exchSeg': serializer.toJson<String>(exchSeg),
      'tickSize': serializer.toJson<double?>(tickSize),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
    };
  }

  InstrumentMasterData copyWith({
    int? id,
    String? token,
    String? symbol,
    String? name,
    String? expiry,
    Value<double?> strike = const Value.absent(),
    Value<int?> lotSize = const Value.absent(),
    String? instrumentType,
    String? exchSeg,
    Value<double?> tickSize = const Value.absent(),
    int? updatedAtUtc,
  }) => InstrumentMasterData(
    id: id ?? this.id,
    token: token ?? this.token,
    symbol: symbol ?? this.symbol,
    name: name ?? this.name,
    expiry: expiry ?? this.expiry,
    strike: strike.present ? strike.value : this.strike,
    lotSize: lotSize.present ? lotSize.value : this.lotSize,
    instrumentType: instrumentType ?? this.instrumentType,
    exchSeg: exchSeg ?? this.exchSeg,
    tickSize: tickSize.present ? tickSize.value : this.tickSize,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
  );
  InstrumentMasterData copyWithCompanion(InstrumentMasterCompanion data) {
    return InstrumentMasterData(
      id: data.id.present ? data.id.value : this.id,
      token: data.token.present ? data.token.value : this.token,
      symbol: data.symbol.present ? data.symbol.value : this.symbol,
      name: data.name.present ? data.name.value : this.name,
      expiry: data.expiry.present ? data.expiry.value : this.expiry,
      strike: data.strike.present ? data.strike.value : this.strike,
      lotSize: data.lotSize.present ? data.lotSize.value : this.lotSize,
      instrumentType: data.instrumentType.present
          ? data.instrumentType.value
          : this.instrumentType,
      exchSeg: data.exchSeg.present ? data.exchSeg.value : this.exchSeg,
      tickSize: data.tickSize.present ? data.tickSize.value : this.tickSize,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InstrumentMasterData(')
          ..write('id: $id, ')
          ..write('token: $token, ')
          ..write('symbol: $symbol, ')
          ..write('name: $name, ')
          ..write('expiry: $expiry, ')
          ..write('strike: $strike, ')
          ..write('lotSize: $lotSize, ')
          ..write('instrumentType: $instrumentType, ')
          ..write('exchSeg: $exchSeg, ')
          ..write('tickSize: $tickSize, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    token,
    symbol,
    name,
    expiry,
    strike,
    lotSize,
    instrumentType,
    exchSeg,
    tickSize,
    updatedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InstrumentMasterData &&
          other.id == this.id &&
          other.token == this.token &&
          other.symbol == this.symbol &&
          other.name == this.name &&
          other.expiry == this.expiry &&
          other.strike == this.strike &&
          other.lotSize == this.lotSize &&
          other.instrumentType == this.instrumentType &&
          other.exchSeg == this.exchSeg &&
          other.tickSize == this.tickSize &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class InstrumentMasterCompanion extends UpdateCompanion<InstrumentMasterData> {
  final Value<int> id;
  final Value<String> token;
  final Value<String> symbol;
  final Value<String> name;
  final Value<String> expiry;
  final Value<double?> strike;
  final Value<int?> lotSize;
  final Value<String> instrumentType;
  final Value<String> exchSeg;
  final Value<double?> tickSize;
  final Value<int> updatedAtUtc;
  const InstrumentMasterCompanion({
    this.id = const Value.absent(),
    this.token = const Value.absent(),
    this.symbol = const Value.absent(),
    this.name = const Value.absent(),
    this.expiry = const Value.absent(),
    this.strike = const Value.absent(),
    this.lotSize = const Value.absent(),
    this.instrumentType = const Value.absent(),
    this.exchSeg = const Value.absent(),
    this.tickSize = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
  });
  InstrumentMasterCompanion.insert({
    this.id = const Value.absent(),
    required String token,
    required String symbol,
    required String name,
    required String expiry,
    this.strike = const Value.absent(),
    this.lotSize = const Value.absent(),
    required String instrumentType,
    required String exchSeg,
    this.tickSize = const Value.absent(),
    required int updatedAtUtc,
  }) : token = Value(token),
       symbol = Value(symbol),
       name = Value(name),
       expiry = Value(expiry),
       instrumentType = Value(instrumentType),
       exchSeg = Value(exchSeg),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<InstrumentMasterData> custom({
    Expression<int>? id,
    Expression<String>? token,
    Expression<String>? symbol,
    Expression<String>? name,
    Expression<String>? expiry,
    Expression<double>? strike,
    Expression<int>? lotSize,
    Expression<String>? instrumentType,
    Expression<String>? exchSeg,
    Expression<double>? tickSize,
    Expression<int>? updatedAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (token != null) 'token': token,
      if (symbol != null) 'symbol': symbol,
      if (name != null) 'name': name,
      if (expiry != null) 'expiry': expiry,
      if (strike != null) 'strike': strike,
      if (lotSize != null) 'lot_size': lotSize,
      if (instrumentType != null) 'instrument_type': instrumentType,
      if (exchSeg != null) 'exch_seg': exchSeg,
      if (tickSize != null) 'tick_size': tickSize,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
    });
  }

  InstrumentMasterCompanion copyWith({
    Value<int>? id,
    Value<String>? token,
    Value<String>? symbol,
    Value<String>? name,
    Value<String>? expiry,
    Value<double?>? strike,
    Value<int?>? lotSize,
    Value<String>? instrumentType,
    Value<String>? exchSeg,
    Value<double?>? tickSize,
    Value<int>? updatedAtUtc,
  }) {
    return InstrumentMasterCompanion(
      id: id ?? this.id,
      token: token ?? this.token,
      symbol: symbol ?? this.symbol,
      name: name ?? this.name,
      expiry: expiry ?? this.expiry,
      strike: strike ?? this.strike,
      lotSize: lotSize ?? this.lotSize,
      instrumentType: instrumentType ?? this.instrumentType,
      exchSeg: exchSeg ?? this.exchSeg,
      tickSize: tickSize ?? this.tickSize,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (token.present) {
      map['token'] = Variable<String>(token.value);
    }
    if (symbol.present) {
      map['symbol'] = Variable<String>(symbol.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (expiry.present) {
      map['expiry'] = Variable<String>(expiry.value);
    }
    if (strike.present) {
      map['strike'] = Variable<double>(strike.value);
    }
    if (lotSize.present) {
      map['lot_size'] = Variable<int>(lotSize.value);
    }
    if (instrumentType.present) {
      map['instrument_type'] = Variable<String>(instrumentType.value);
    }
    if (exchSeg.present) {
      map['exch_seg'] = Variable<String>(exchSeg.value);
    }
    if (tickSize.present) {
      map['tick_size'] = Variable<double>(tickSize.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstrumentMasterCompanion(')
          ..write('id: $id, ')
          ..write('token: $token, ')
          ..write('symbol: $symbol, ')
          ..write('name: $name, ')
          ..write('expiry: $expiry, ')
          ..write('strike: $strike, ')
          ..write('lotSize: $lotSize, ')
          ..write('instrumentType: $instrumentType, ')
          ..write('exchSeg: $exchSeg, ')
          ..write('tickSize: $tickSize, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ExchangesTable exchanges = $ExchangesTable(this);
  late final $InstrumentsTable instruments = $InstrumentsTable(this);
  late final $HistoricalCandlesTable historicalCandles =
      $HistoricalCandlesTable(this);
  late final $ImportedMarketSnapshotsTable importedMarketSnapshots =
      $ImportedMarketSnapshotsTable(this);
  late final $OptionsChainSnapshotsTable optionsChainSnapshots =
      $OptionsChainSnapshotsTable(this);
  late final $OptionsContractsTable optionsContracts = $OptionsContractsTable(
    this,
  );
  late final $CalculatedIndicatorsTable calculatedIndicators =
      $CalculatedIndicatorsTable(this);
  late final $DetectedPatternsTable detectedPatterns = $DetectedPatternsTable(
    this,
  );
  late final $MarketStructureObservationsTable marketStructureObservations =
      $MarketStructureObservationsTable(this);
  late final $EventsTable events = $EventsTable(this);
  late final $ModelConfigurationsTable modelConfigurations =
      $ModelConfigurationsTable(this);
  late final $ModelPredictionsTable modelPredictions = $ModelPredictionsTable(
    this,
  );
  late final $PredictionOutcomesTable predictionOutcomes =
      $PredictionOutcomesTable(this);
  late final $PaperTradingPositionsTable paperTradingPositions =
      $PaperTradingPositionsTable(this);
  late final $PaperTradingOrdersTable paperTradingOrders =
      $PaperTradingOrdersTable(this);
  late final $TradingJournalTable tradingJournal = $TradingJournalTable(this);
  late final $BacktestingResultsTable backtestingResults =
      $BacktestingResultsTable(this);
  late final $RiskConfigurationsTable riskConfigurations =
      $RiskConfigurationsTable(this);
  late final $ImportHistoryTable importHistory = $ImportHistoryTable(this);
  late final $DataQualityReportsTable dataQualityReports =
      $DataQualityReportsTable(this);
  late final $NewsHeadlinesTable newsHeadlines = $NewsHeadlinesTable(this);
  late final $CorporateAnnouncementsTable corporateAnnouncements =
      $CorporateAnnouncementsTable(this);
  late final $SyncCheckpointsTable syncCheckpoints = $SyncCheckpointsTable(
    this,
  );
  late final $InstrumentMasterTable instrumentMaster = $InstrumentMasterTable(
    this,
  );
  late final Index idxCandlesInstTfTs = Index(
    'idx_candles_inst_tf_ts',
    'CREATE INDEX idx_candles_inst_tf_ts ON historical_candles (instrument_id, timeframe, source_timestamp_utc)',
  );
  late final Index idxSnapshotsInstTs = Index(
    'idx_snapshots_inst_ts',
    'CREATE INDEX idx_snapshots_inst_ts ON imported_market_snapshots (instrument_id, source_timestamp_utc)',
  );
  late final Index idxOptSnapUnderTs = Index(
    'idx_opt_snap_under_ts',
    'CREATE INDEX idx_opt_snap_under_ts ON options_chain_snapshots (underlying_symbol, source_timestamp_utc)',
  );
  late final Index idxOptContractsSnapStrike = Index(
    'idx_opt_contracts_snap_strike',
    'CREATE INDEX idx_opt_contracts_snap_strike ON options_contracts (snapshot_id, strike, option_type)',
  );
  late final Index idxCalcIndLookup = Index(
    'idx_calc_ind_lookup',
    'CREATE INDEX idx_calc_ind_lookup ON calculated_indicators (instrument_id, timeframe, indicator_name, source_timestamp_utc)',
  );
  late final Index idxPatternsInstTfTs = Index(
    'idx_patterns_inst_tf_ts',
    'CREATE INDEX idx_patterns_inst_tf_ts ON detected_patterns (instrument_id, timeframe, source_timestamp_utc)',
  );
  late final Index idxStructureInstTfTs = Index(
    'idx_structure_inst_tf_ts',
    'CREATE INDEX idx_structure_inst_tf_ts ON market_structure_observations (instrument_id, timeframe, source_timestamp_utc)',
  );
  late final Index idxEventsTs = Index(
    'idx_events_ts',
    'CREATE INDEX idx_events_ts ON events (event_timestamp_utc, category)',
  );
  late final Index idxPredictionsInstTs = Index(
    'idx_predictions_inst_ts',
    'CREATE INDEX idx_predictions_inst_ts ON model_predictions (instrument_symbol, generated_at_utc)',
  );
  late final Index idxPaperPosStatus = Index(
    'idx_paper_pos_status',
    'CREATE INDEX idx_paper_pos_status ON paper_trading_positions (status, opened_at_utc)',
  );
  late final Index idxNewsPubTs = Index(
    'idx_news_pub_ts',
    'CREATE INDEX idx_news_pub_ts ON news_headlines (publication_timestamp_utc)',
  );
  late final Index idxCorpAnnSymTs = Index(
    'idx_corp_ann_sym_ts',
    'CREATE INDEX idx_corp_ann_sym_ts ON corporate_announcements (symbol, publication_timestamp_utc)',
  );
  late final Index idxMasterSymExch = Index(
    'idx_master_sym_exch',
    'CREATE INDEX idx_master_sym_exch ON instrument_master (symbol, exch_seg)',
  );
  late final Index idxMasterOptLookup = Index(
    'idx_master_opt_lookup',
    'CREATE INDEX idx_master_opt_lookup ON instrument_master (name, exch_seg, instrument_type)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    exchanges,
    instruments,
    historicalCandles,
    importedMarketSnapshots,
    optionsChainSnapshots,
    optionsContracts,
    calculatedIndicators,
    detectedPatterns,
    marketStructureObservations,
    events,
    modelConfigurations,
    modelPredictions,
    predictionOutcomes,
    paperTradingPositions,
    paperTradingOrders,
    tradingJournal,
    backtestingResults,
    riskConfigurations,
    importHistory,
    dataQualityReports,
    newsHeadlines,
    corporateAnnouncements,
    syncCheckpoints,
    instrumentMaster,
    idxCandlesInstTfTs,
    idxSnapshotsInstTs,
    idxOptSnapUnderTs,
    idxOptContractsSnapStrike,
    idxCalcIndLookup,
    idxPatternsInstTfTs,
    idxStructureInstTfTs,
    idxEventsTs,
    idxPredictionsInstTs,
    idxPaperPosStatus,
    idxNewsPubTs,
    idxCorpAnnSymTs,
    idxMasterSymExch,
    idxMasterOptLookup,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'instruments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('historical_candles', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'instruments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('imported_market_snapshots', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'options_chain_snapshots',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('options_contracts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'instruments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('calculated_indicators', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'instruments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('detected_patterns', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'instruments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('market_structure_observations', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'model_predictions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('prediction_outcomes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'paper_trading_positions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('paper_trading_orders', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'paper_trading_positions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('trading_journal', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'import_history',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('data_quality_reports', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ExchangesTableCreateCompanionBuilder = ExchangesCompanion Function({
  Value<int> id,
  required String code,
  required String name,
  Value<String> timezone,
  Value<String> currency,
  required int createdAtUtc,
});
typedef $$ExchangesTableUpdateCompanionBuilder = ExchangesCompanion Function({
  Value<int> id,
  Value<String> code,
  Value<String> name,
  Value<String> timezone,
  Value<String> currency,
  Value<int> createdAtUtc,
});

class $$ExchangesTableFilterComposer
    extends Composer<_$AppDatabase, $ExchangesTable> {
  $$ExchangesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timezone => $composableBuilder(
    column: $table.timezone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExchangesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExchangesTable> {
  $$ExchangesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timezone => $composableBuilder(
    column: $table.timezone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExchangesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExchangesTable> {
  $$ExchangesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get timezone =>
      $composableBuilder(column: $table.timezone, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );
}

class $$ExchangesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExchangesTable,
          Exchange,
          $$ExchangesTableFilterComposer,
          $$ExchangesTableOrderingComposer,
          $$ExchangesTableAnnotationComposer,
          $$ExchangesTableCreateCompanionBuilder,
          $$ExchangesTableUpdateCompanionBuilder,
          (Exchange, BaseReferences<_$AppDatabase, $ExchangesTable, Exchange>),
          Exchange,
          PrefetchHooks Function()
        > {
  $$ExchangesTableTableManager(_$AppDatabase db, $ExchangesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExchangesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExchangesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExchangesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> timezone = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
              }) => ExchangesCompanion(
                id: id,
                code: code,
                name: name,
                timezone: timezone,
                currency: currency,
                createdAtUtc: createdAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String name,
                Value<String> timezone = const Value.absent(),
                Value<String> currency = const Value.absent(),
                required int createdAtUtc,
              }) => ExchangesCompanion.insert(
                id: id,
                code: code,
                name: name,
                timezone: timezone,
                currency: currency,
                createdAtUtc: createdAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExchangesTable, Exchange>(table),
                  BaseReferences<_$AppDatabase, $ExchangesTable, Exchange>(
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

typedef $$ExchangesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExchangesTable,
      Exchange,
      $$ExchangesTableFilterComposer,
      $$ExchangesTableOrderingComposer,
      $$ExchangesTableAnnotationComposer,
      $$ExchangesTableCreateCompanionBuilder,
      $$ExchangesTableUpdateCompanionBuilder,
      (Exchange, BaseReferences<_$AppDatabase, $ExchangesTable, Exchange>),
      Exchange,
      PrefetchHooks Function()
    >;
typedef $$InstrumentsTableCreateCompanionBuilder =
    InstrumentsCompanion Function({
      Value<int> id,
      required String symbol,
      required String exchangeCode,
      required String instrumentType,
      Value<String?> underlyingSymbol,
      Value<int?> lotSize,
      Value<double?> tickSize,
      Value<int?> expiryUtc,
      Value<double?> strike,
      Value<String?> optionType,
      Value<bool> isWatchlisted,
      required int importedAtUtc,
    });
typedef $$InstrumentsTableUpdateCompanionBuilder =
    InstrumentsCompanion Function({
      Value<int> id,
      Value<String> symbol,
      Value<String> exchangeCode,
      Value<String> instrumentType,
      Value<String?> underlyingSymbol,
      Value<int?> lotSize,
      Value<double?> tickSize,
      Value<int?> expiryUtc,
      Value<double?> strike,
      Value<String?> optionType,
      Value<bool> isWatchlisted,
      Value<int> importedAtUtc,
    });

final class $$InstrumentsTableReferences
    extends BaseReferences<_$AppDatabase, $InstrumentsTable, Instrument> {
  $$InstrumentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$HistoricalCandlesTable, List<HistoricalCandle>>
  _historicalCandlesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.historicalCandles,
        aliasName: 'instruments__id__historical_candles__instrument_id',
      );

  $$HistoricalCandlesTableProcessedTableManager get historicalCandlesRefs {
    final manager = $$HistoricalCandlesTableTableManager(
      $_db,
      $_db.historicalCandles,
    ).filter((f) => f.instrumentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _historicalCandlesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ImportedMarketSnapshotsTable,
    List<ImportedMarketSnapshot>
  >
  _importedMarketSnapshotsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.importedMarketSnapshots,
        aliasName: 'instruments__id__imported_market_snapshots__instrument_id',
      );

  $$ImportedMarketSnapshotsTableProcessedTableManager
  get importedMarketSnapshotsRefs {
    final manager = $$ImportedMarketSnapshotsTableTableManager(
      $_db,
      $_db.importedMarketSnapshots,
    ).filter((f) => f.instrumentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _importedMarketSnapshotsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CalculatedIndicatorsTable,
    List<CalculatedIndicator>
  >
  _calculatedIndicatorsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.calculatedIndicators,
        aliasName: 'instruments__id__calculated_indicators__instrument_id',
      );

  $$CalculatedIndicatorsTableProcessedTableManager
  get calculatedIndicatorsRefs {
    final manager = $$CalculatedIndicatorsTableTableManager(
      $_db,
      $_db.calculatedIndicators,
    ).filter((f) => f.instrumentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _calculatedIndicatorsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DetectedPatternsTable, List<DetectedPattern>>
  _detectedPatternsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.detectedPatterns,
    aliasName: 'instruments__id__detected_patterns__instrument_id',
  );

  $$DetectedPatternsTableProcessedTableManager get detectedPatternsRefs {
    final manager = $$DetectedPatternsTableTableManager(
      $_db,
      $_db.detectedPatterns,
    ).filter((f) => f.instrumentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _detectedPatternsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MarketStructureObservationsTable,
    List<MarketStructureObservation>
  >
  _marketStructureObservationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.marketStructureObservations,
        aliasName:
            'instruments__id__market_structure_observations__instrument_id',
      );

  $$MarketStructureObservationsTableProcessedTableManager
  get marketStructureObservationsRefs {
    final manager = $$MarketStructureObservationsTableTableManager(
      $_db,
      $_db.marketStructureObservations,
    ).filter((f) => f.instrumentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _marketStructureObservationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$InstrumentsTableFilterComposer
    extends Composer<_$AppDatabase, $InstrumentsTable> {
  $$InstrumentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exchangeCode => $composableBuilder(
    column: $table.exchangeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get underlyingSymbol => $composableBuilder(
    column: $table.underlyingSymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lotSize => $composableBuilder(
    column: $table.lotSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tickSize => $composableBuilder(
    column: $table.tickSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expiryUtc => $composableBuilder(
    column: $table.expiryUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get strike => $composableBuilder(
    column: $table.strike,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get optionType => $composableBuilder(
    column: $table.optionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isWatchlisted => $composableBuilder(
    column: $table.isWatchlisted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> historicalCandlesRefs(
    Expression<bool> Function($$HistoricalCandlesTableFilterComposer f) f,
  ) {
    final $$HistoricalCandlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.historicalCandles,
      getReferencedColumn: (t) => t.instrumentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HistoricalCandlesTableFilterComposer(
            $db: $db,
            $table: $db.historicalCandles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> importedMarketSnapshotsRefs(
    Expression<bool> Function($$ImportedMarketSnapshotsTableFilterComposer f) f,
  ) {
    final $$ImportedMarketSnapshotsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.importedMarketSnapshots,
          getReferencedColumn: (t) => t.instrumentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ImportedMarketSnapshotsTableFilterComposer(
                $db: $db,
                $table: $db.importedMarketSnapshots,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> calculatedIndicatorsRefs(
    Expression<bool> Function($$CalculatedIndicatorsTableFilterComposer f) f,
  ) {
    final $$CalculatedIndicatorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.calculatedIndicators,
      getReferencedColumn: (t) => t.instrumentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CalculatedIndicatorsTableFilterComposer(
            $db: $db,
            $table: $db.calculatedIndicators,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> detectedPatternsRefs(
    Expression<bool> Function($$DetectedPatternsTableFilterComposer f) f,
  ) {
    final $$DetectedPatternsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.detectedPatterns,
      getReferencedColumn: (t) => t.instrumentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DetectedPatternsTableFilterComposer(
            $db: $db,
            $table: $db.detectedPatterns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> marketStructureObservationsRefs(
    Expression<bool> Function(
      $$MarketStructureObservationsTableFilterComposer f,
    )
    f,
  ) {
    final $$MarketStructureObservationsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.marketStructureObservations,
          getReferencedColumn: (t) => t.instrumentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MarketStructureObservationsTableFilterComposer(
                $db: $db,
                $table: $db.marketStructureObservations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$InstrumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $InstrumentsTable> {
  $$InstrumentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exchangeCode => $composableBuilder(
    column: $table.exchangeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get underlyingSymbol => $composableBuilder(
    column: $table.underlyingSymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lotSize => $composableBuilder(
    column: $table.lotSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tickSize => $composableBuilder(
    column: $table.tickSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expiryUtc => $composableBuilder(
    column: $table.expiryUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get strike => $composableBuilder(
    column: $table.strike,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get optionType => $composableBuilder(
    column: $table.optionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isWatchlisted => $composableBuilder(
    column: $table.isWatchlisted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InstrumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstrumentsTable> {
  $$InstrumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get symbol =>
      $composableBuilder(column: $table.symbol, builder: (column) => column);

  GeneratedColumn<String> get exchangeCode => $composableBuilder(
    column: $table.exchangeCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get underlyingSymbol => $composableBuilder(
    column: $table.underlyingSymbol,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lotSize =>
      $composableBuilder(column: $table.lotSize, builder: (column) => column);

  GeneratedColumn<double> get tickSize =>
      $composableBuilder(column: $table.tickSize, builder: (column) => column);

  GeneratedColumn<int> get expiryUtc =>
      $composableBuilder(column: $table.expiryUtc, builder: (column) => column);

  GeneratedColumn<double> get strike =>
      $composableBuilder(column: $table.strike, builder: (column) => column);

  GeneratedColumn<String> get optionType => $composableBuilder(
    column: $table.optionType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isWatchlisted => $composableBuilder(
    column: $table.isWatchlisted,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => column,
  );

  Expression<T> historicalCandlesRefs<T extends Object>(
    Expression<T> Function($$HistoricalCandlesTableAnnotationComposer a) f,
  ) {
    final $$HistoricalCandlesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.historicalCandles,
          getReferencedColumn: (t) => t.instrumentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HistoricalCandlesTableAnnotationComposer(
                $db: $db,
                $table: $db.historicalCandles,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> importedMarketSnapshotsRefs<T extends Object>(
    Expression<T> Function($$ImportedMarketSnapshotsTableAnnotationComposer a)
    f,
  ) {
    final $$ImportedMarketSnapshotsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.importedMarketSnapshots,
          getReferencedColumn: (t) => t.instrumentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ImportedMarketSnapshotsTableAnnotationComposer(
                $db: $db,
                $table: $db.importedMarketSnapshots,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> calculatedIndicatorsRefs<T extends Object>(
    Expression<T> Function($$CalculatedIndicatorsTableAnnotationComposer a) f,
  ) {
    final $$CalculatedIndicatorsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.calculatedIndicators,
          getReferencedColumn: (t) => t.instrumentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CalculatedIndicatorsTableAnnotationComposer(
                $db: $db,
                $table: $db.calculatedIndicators,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> detectedPatternsRefs<T extends Object>(
    Expression<T> Function($$DetectedPatternsTableAnnotationComposer a) f,
  ) {
    final $$DetectedPatternsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.detectedPatterns,
      getReferencedColumn: (t) => t.instrumentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DetectedPatternsTableAnnotationComposer(
            $db: $db,
            $table: $db.detectedPatterns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> marketStructureObservationsRefs<T extends Object>(
    Expression<T> Function(
      $$MarketStructureObservationsTableAnnotationComposer a,
    )
    f,
  ) {
    final $$MarketStructureObservationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.marketStructureObservations,
          getReferencedColumn: (t) => t.instrumentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MarketStructureObservationsTableAnnotationComposer(
                $db: $db,
                $table: $db.marketStructureObservations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$InstrumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InstrumentsTable,
          Instrument,
          $$InstrumentsTableFilterComposer,
          $$InstrumentsTableOrderingComposer,
          $$InstrumentsTableAnnotationComposer,
          $$InstrumentsTableCreateCompanionBuilder,
          $$InstrumentsTableUpdateCompanionBuilder,
          (Instrument, $$InstrumentsTableReferences),
          Instrument,
          PrefetchHooks Function({
            bool historicalCandlesRefs,
            bool importedMarketSnapshotsRefs,
            bool calculatedIndicatorsRefs,
            bool detectedPatternsRefs,
            bool marketStructureObservationsRefs,
          })
        > {
  $$InstrumentsTableTableManager(_$AppDatabase db, $InstrumentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstrumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InstrumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InstrumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> symbol = const Value.absent(),
                Value<String> exchangeCode = const Value.absent(),
                Value<String> instrumentType = const Value.absent(),
                Value<String?> underlyingSymbol = const Value.absent(),
                Value<int?> lotSize = const Value.absent(),
                Value<double?> tickSize = const Value.absent(),
                Value<int?> expiryUtc = const Value.absent(),
                Value<double?> strike = const Value.absent(),
                Value<String?> optionType = const Value.absent(),
                Value<bool> isWatchlisted = const Value.absent(),
                Value<int> importedAtUtc = const Value.absent(),
              }) => InstrumentsCompanion(
                id: id,
                symbol: symbol,
                exchangeCode: exchangeCode,
                instrumentType: instrumentType,
                underlyingSymbol: underlyingSymbol,
                lotSize: lotSize,
                tickSize: tickSize,
                expiryUtc: expiryUtc,
                strike: strike,
                optionType: optionType,
                isWatchlisted: isWatchlisted,
                importedAtUtc: importedAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String symbol,
                required String exchangeCode,
                required String instrumentType,
                Value<String?> underlyingSymbol = const Value.absent(),
                Value<int?> lotSize = const Value.absent(),
                Value<double?> tickSize = const Value.absent(),
                Value<int?> expiryUtc = const Value.absent(),
                Value<double?> strike = const Value.absent(),
                Value<String?> optionType = const Value.absent(),
                Value<bool> isWatchlisted = const Value.absent(),
                required int importedAtUtc,
              }) => InstrumentsCompanion.insert(
                id: id,
                symbol: symbol,
                exchangeCode: exchangeCode,
                instrumentType: instrumentType,
                underlyingSymbol: underlyingSymbol,
                lotSize: lotSize,
                tickSize: tickSize,
                expiryUtc: expiryUtc,
                strike: strike,
                optionType: optionType,
                isWatchlisted: isWatchlisted,
                importedAtUtc: importedAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InstrumentsTable, Instrument>(table),
                  $$InstrumentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                historicalCandlesRefs = false,
                importedMarketSnapshotsRefs = false,
                calculatedIndicatorsRefs = false,
                detectedPatternsRefs = false,
                marketStructureObservationsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (historicalCandlesRefs) db.historicalCandles,
                    if (importedMarketSnapshotsRefs) db.importedMarketSnapshots,
                    if (calculatedIndicatorsRefs) db.calculatedIndicators,
                    if (detectedPatternsRefs) db.detectedPatterns,
                    if (marketStructureObservationsRefs)
                      db.marketStructureObservations,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (historicalCandlesRefs)
                        await $_getPrefetchedDataByColumns<
                          Instrument,
                          $InstrumentsTable,
                          HistoricalCandle,
                          $HistoricalCandlesTable
                        >(
                          currentTable: table,
                          referencedTable: $$InstrumentsTableReferences
                              ._historicalCandlesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InstrumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).historicalCandlesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'instrument_id',
                          typedResults: items,
                        ),
                      if (importedMarketSnapshotsRefs)
                        await $_getPrefetchedDataByColumns<
                          Instrument,
                          $InstrumentsTable,
                          ImportedMarketSnapshot,
                          $ImportedMarketSnapshotsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InstrumentsTableReferences
                              ._importedMarketSnapshotsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InstrumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).importedMarketSnapshotsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'instrument_id',
                          typedResults: items,
                        ),
                      if (calculatedIndicatorsRefs)
                        await $_getPrefetchedDataByColumns<
                          Instrument,
                          $InstrumentsTable,
                          CalculatedIndicator,
                          $CalculatedIndicatorsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InstrumentsTableReferences
                              ._calculatedIndicatorsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InstrumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).calculatedIndicatorsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'instrument_id',
                          typedResults: items,
                        ),
                      if (detectedPatternsRefs)
                        await $_getPrefetchedDataByColumns<
                          Instrument,
                          $InstrumentsTable,
                          DetectedPattern,
                          $DetectedPatternsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InstrumentsTableReferences
                              ._detectedPatternsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InstrumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).detectedPatternsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'instrument_id',
                          typedResults: items,
                        ),
                      if (marketStructureObservationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Instrument,
                          $InstrumentsTable,
                          MarketStructureObservation,
                          $MarketStructureObservationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InstrumentsTableReferences
                              ._marketStructureObservationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InstrumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).marketStructureObservationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'instrument_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$InstrumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InstrumentsTable,
      Instrument,
      $$InstrumentsTableFilterComposer,
      $$InstrumentsTableOrderingComposer,
      $$InstrumentsTableAnnotationComposer,
      $$InstrumentsTableCreateCompanionBuilder,
      $$InstrumentsTableUpdateCompanionBuilder,
      (Instrument, $$InstrumentsTableReferences),
      Instrument,
      PrefetchHooks Function({
        bool historicalCandlesRefs,
        bool importedMarketSnapshotsRefs,
        bool calculatedIndicatorsRefs,
        bool detectedPatternsRefs,
        bool marketStructureObservationsRefs,
      })
    >;
typedef $$HistoricalCandlesTableCreateCompanionBuilder =
    HistoricalCandlesCompanion Function({
      Value<int> id,
      required int instrumentId,
      required String timeframe,
      required int sourceTimestampUtc,
      required String sourceTimezone,
      required int importedAtUtc,
      Value<int?> importBatchId,
      Value<String?> providerId,
      required double open,
      required double high,
      required double low,
      required double close,
      required double volume,
      Value<double?> openInterest,
    });
typedef $$HistoricalCandlesTableUpdateCompanionBuilder =
    HistoricalCandlesCompanion Function({
      Value<int> id,
      Value<int> instrumentId,
      Value<String> timeframe,
      Value<int> sourceTimestampUtc,
      Value<String> sourceTimezone,
      Value<int> importedAtUtc,
      Value<int?> importBatchId,
      Value<String?> providerId,
      Value<double> open,
      Value<double> high,
      Value<double> low,
      Value<double> close,
      Value<double> volume,
      Value<double?> openInterest,
    });

final class $$HistoricalCandlesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $HistoricalCandlesTable,
          HistoricalCandle
        > {
  $$HistoricalCandlesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InstrumentsTable _instrumentIdTable(_$AppDatabase db) => db
      .instruments
      .createAlias('historical_candles__instrument_id__instruments__id');

  $$InstrumentsTableProcessedTableManager get instrumentId {
    final $_column = $_itemColumn<int>('instrument_id')!;

    final manager = $$InstrumentsTableTableManager(
      $_db,
      $_db.instruments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instrumentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HistoricalCandlesTableFilterComposer
    extends Composer<_$AppDatabase, $HistoricalCandlesTable> {
  $$HistoricalCandlesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeframe => $composableBuilder(
    column: $table.timeframe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceTimezone => $composableBuilder(
    column: $table.sourceTimezone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importBatchId => $composableBuilder(
    column: $table.importBatchId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get open => $composableBuilder(
    column: $table.open,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get high => $composableBuilder(
    column: $table.high,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get low => $composableBuilder(
    column: $table.low,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get close => $composableBuilder(
    column: $table.close,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get openInterest => $composableBuilder(
    column: $table.openInterest,
    builder: (column) => ColumnFilters(column),
  );

  $$InstrumentsTableFilterComposer get instrumentId {
    final $$InstrumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableFilterComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HistoricalCandlesTableOrderingComposer
    extends Composer<_$AppDatabase, $HistoricalCandlesTable> {
  $$HistoricalCandlesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeframe => $composableBuilder(
    column: $table.timeframe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceTimezone => $composableBuilder(
    column: $table.sourceTimezone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importBatchId => $composableBuilder(
    column: $table.importBatchId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get open => $composableBuilder(
    column: $table.open,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get high => $composableBuilder(
    column: $table.high,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get low => $composableBuilder(
    column: $table.low,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get close => $composableBuilder(
    column: $table.close,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get openInterest => $composableBuilder(
    column: $table.openInterest,
    builder: (column) => ColumnOrderings(column),
  );

  $$InstrumentsTableOrderingComposer get instrumentId {
    final $$InstrumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableOrderingComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HistoricalCandlesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HistoricalCandlesTable> {
  $$HistoricalCandlesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get timeframe =>
      $composableBuilder(column: $table.timeframe, builder: (column) => column);

  GeneratedColumn<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceTimezone => $composableBuilder(
    column: $table.sourceTimezone,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importBatchId => $composableBuilder(
    column: $table.importBatchId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get open =>
      $composableBuilder(column: $table.open, builder: (column) => column);

  GeneratedColumn<double> get high =>
      $composableBuilder(column: $table.high, builder: (column) => column);

  GeneratedColumn<double> get low =>
      $composableBuilder(column: $table.low, builder: (column) => column);

  GeneratedColumn<double> get close =>
      $composableBuilder(column: $table.close, builder: (column) => column);

  GeneratedColumn<double> get volume =>
      $composableBuilder(column: $table.volume, builder: (column) => column);

  GeneratedColumn<double> get openInterest => $composableBuilder(
    column: $table.openInterest,
    builder: (column) => column,
  );

  $$InstrumentsTableAnnotationComposer get instrumentId {
    final $$InstrumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HistoricalCandlesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HistoricalCandlesTable,
          HistoricalCandle,
          $$HistoricalCandlesTableFilterComposer,
          $$HistoricalCandlesTableOrderingComposer,
          $$HistoricalCandlesTableAnnotationComposer,
          $$HistoricalCandlesTableCreateCompanionBuilder,
          $$HistoricalCandlesTableUpdateCompanionBuilder,
          (HistoricalCandle, $$HistoricalCandlesTableReferences),
          HistoricalCandle,
          PrefetchHooks Function({bool instrumentId})
        > {
  $$HistoricalCandlesTableTableManager(
    _$AppDatabase db,
    $HistoricalCandlesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HistoricalCandlesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HistoricalCandlesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HistoricalCandlesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> instrumentId = const Value.absent(),
                Value<String> timeframe = const Value.absent(),
                Value<int> sourceTimestampUtc = const Value.absent(),
                Value<String> sourceTimezone = const Value.absent(),
                Value<int> importedAtUtc = const Value.absent(),
                Value<int?> importBatchId = const Value.absent(),
                Value<String?> providerId = const Value.absent(),
                Value<double> open = const Value.absent(),
                Value<double> high = const Value.absent(),
                Value<double> low = const Value.absent(),
                Value<double> close = const Value.absent(),
                Value<double> volume = const Value.absent(),
                Value<double?> openInterest = const Value.absent(),
              }) => HistoricalCandlesCompanion(
                id: id,
                instrumentId: instrumentId,
                timeframe: timeframe,
                sourceTimestampUtc: sourceTimestampUtc,
                sourceTimezone: sourceTimezone,
                importedAtUtc: importedAtUtc,
                importBatchId: importBatchId,
                providerId: providerId,
                open: open,
                high: high,
                low: low,
                close: close,
                volume: volume,
                openInterest: openInterest,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int instrumentId,
                required String timeframe,
                required int sourceTimestampUtc,
                required String sourceTimezone,
                required int importedAtUtc,
                Value<int?> importBatchId = const Value.absent(),
                Value<String?> providerId = const Value.absent(),
                required double open,
                required double high,
                required double low,
                required double close,
                required double volume,
                Value<double?> openInterest = const Value.absent(),
              }) => HistoricalCandlesCompanion.insert(
                id: id,
                instrumentId: instrumentId,
                timeframe: timeframe,
                sourceTimestampUtc: sourceTimestampUtc,
                sourceTimezone: sourceTimezone,
                importedAtUtc: importedAtUtc,
                importBatchId: importBatchId,
                providerId: providerId,
                open: open,
                high: high,
                low: low,
                close: close,
                volume: volume,
                openInterest: openInterest,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HistoricalCandlesTable, HistoricalCandle>(table),
                  $$HistoricalCandlesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({instrumentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (instrumentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.instrumentId,
                        referencedTable: $$HistoricalCandlesTableReferences
                            ._instrumentIdTable(db),
                        referencedColumn: $$HistoricalCandlesTableReferences
                            ._instrumentIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$HistoricalCandlesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HistoricalCandlesTable,
      HistoricalCandle,
      $$HistoricalCandlesTableFilterComposer,
      $$HistoricalCandlesTableOrderingComposer,
      $$HistoricalCandlesTableAnnotationComposer,
      $$HistoricalCandlesTableCreateCompanionBuilder,
      $$HistoricalCandlesTableUpdateCompanionBuilder,
      (HistoricalCandle, $$HistoricalCandlesTableReferences),
      HistoricalCandle,
      PrefetchHooks Function({bool instrumentId})
    >;
typedef $$ImportedMarketSnapshotsTableCreateCompanionBuilder =
    ImportedMarketSnapshotsCompanion Function({
      Value<int> id,
      required int instrumentId,
      required int sourceTimestampUtc,
      required String sourceTimezone,
      required int importedAtUtc,
      Value<int?> importBatchId,
      Value<String?> providerId,
      required double lastPrice,
      Value<double?> previousClose,
      Value<double?> dayOpen,
      Value<double?> dayHigh,
      Value<double?> dayLow,
      Value<double?> volume,
      Value<double?> turnover,
      Value<double?> openInterest,
      Value<double?> bidPrice,
      Value<double?> askPrice,
      Value<double?> bidQty,
      Value<double?> askQty,
      Value<String?> bestFiveDepthJson,
    });
typedef $$ImportedMarketSnapshotsTableUpdateCompanionBuilder =
    ImportedMarketSnapshotsCompanion Function({
      Value<int> id,
      Value<int> instrumentId,
      Value<int> sourceTimestampUtc,
      Value<String> sourceTimezone,
      Value<int> importedAtUtc,
      Value<int?> importBatchId,
      Value<String?> providerId,
      Value<double> lastPrice,
      Value<double?> previousClose,
      Value<double?> dayOpen,
      Value<double?> dayHigh,
      Value<double?> dayLow,
      Value<double?> volume,
      Value<double?> turnover,
      Value<double?> openInterest,
      Value<double?> bidPrice,
      Value<double?> askPrice,
      Value<double?> bidQty,
      Value<double?> askQty,
      Value<String?> bestFiveDepthJson,
    });

final class $$ImportedMarketSnapshotsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ImportedMarketSnapshotsTable,
          ImportedMarketSnapshot
        > {
  $$ImportedMarketSnapshotsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InstrumentsTable _instrumentIdTable(_$AppDatabase db) => db
      .instruments
      .createAlias('imported_market_snapshots__instrument_id__instruments__id');

  $$InstrumentsTableProcessedTableManager get instrumentId {
    final $_column = $_itemColumn<int>('instrument_id')!;

    final manager = $$InstrumentsTableTableManager(
      $_db,
      $_db.instruments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instrumentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ImportedMarketSnapshotsTableFilterComposer
    extends Composer<_$AppDatabase, $ImportedMarketSnapshotsTable> {
  $$ImportedMarketSnapshotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceTimezone => $composableBuilder(
    column: $table.sourceTimezone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importBatchId => $composableBuilder(
    column: $table.importBatchId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lastPrice => $composableBuilder(
    column: $table.lastPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get previousClose => $composableBuilder(
    column: $table.previousClose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dayOpen => $composableBuilder(
    column: $table.dayOpen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dayHigh => $composableBuilder(
    column: $table.dayHigh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dayLow => $composableBuilder(
    column: $table.dayLow,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get turnover => $composableBuilder(
    column: $table.turnover,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get openInterest => $composableBuilder(
    column: $table.openInterest,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bidPrice => $composableBuilder(
    column: $table.bidPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get askPrice => $composableBuilder(
    column: $table.askPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bidQty => $composableBuilder(
    column: $table.bidQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get askQty => $composableBuilder(
    column: $table.askQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bestFiveDepthJson => $composableBuilder(
    column: $table.bestFiveDepthJson,
    builder: (column) => ColumnFilters(column),
  );

  $$InstrumentsTableFilterComposer get instrumentId {
    final $$InstrumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableFilterComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ImportedMarketSnapshotsTableOrderingComposer
    extends Composer<_$AppDatabase, $ImportedMarketSnapshotsTable> {
  $$ImportedMarketSnapshotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceTimezone => $composableBuilder(
    column: $table.sourceTimezone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importBatchId => $composableBuilder(
    column: $table.importBatchId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lastPrice => $composableBuilder(
    column: $table.lastPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get previousClose => $composableBuilder(
    column: $table.previousClose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dayOpen => $composableBuilder(
    column: $table.dayOpen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dayHigh => $composableBuilder(
    column: $table.dayHigh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dayLow => $composableBuilder(
    column: $table.dayLow,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get turnover => $composableBuilder(
    column: $table.turnover,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get openInterest => $composableBuilder(
    column: $table.openInterest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bidPrice => $composableBuilder(
    column: $table.bidPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get askPrice => $composableBuilder(
    column: $table.askPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bidQty => $composableBuilder(
    column: $table.bidQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get askQty => $composableBuilder(
    column: $table.askQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bestFiveDepthJson => $composableBuilder(
    column: $table.bestFiveDepthJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$InstrumentsTableOrderingComposer get instrumentId {
    final $$InstrumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableOrderingComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ImportedMarketSnapshotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ImportedMarketSnapshotsTable> {
  $$ImportedMarketSnapshotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceTimezone => $composableBuilder(
    column: $table.sourceTimezone,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importBatchId => $composableBuilder(
    column: $table.importBatchId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lastPrice =>
      $composableBuilder(column: $table.lastPrice, builder: (column) => column);

  GeneratedColumn<double> get previousClose => $composableBuilder(
    column: $table.previousClose,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dayOpen =>
      $composableBuilder(column: $table.dayOpen, builder: (column) => column);

  GeneratedColumn<double> get dayHigh =>
      $composableBuilder(column: $table.dayHigh, builder: (column) => column);

  GeneratedColumn<double> get dayLow =>
      $composableBuilder(column: $table.dayLow, builder: (column) => column);

  GeneratedColumn<double> get volume =>
      $composableBuilder(column: $table.volume, builder: (column) => column);

  GeneratedColumn<double> get turnover =>
      $composableBuilder(column: $table.turnover, builder: (column) => column);

  GeneratedColumn<double> get openInterest => $composableBuilder(
    column: $table.openInterest,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bidPrice =>
      $composableBuilder(column: $table.bidPrice, builder: (column) => column);

  GeneratedColumn<double> get askPrice =>
      $composableBuilder(column: $table.askPrice, builder: (column) => column);

  GeneratedColumn<double> get bidQty =>
      $composableBuilder(column: $table.bidQty, builder: (column) => column);

  GeneratedColumn<double> get askQty =>
      $composableBuilder(column: $table.askQty, builder: (column) => column);

  GeneratedColumn<String> get bestFiveDepthJson => $composableBuilder(
    column: $table.bestFiveDepthJson,
    builder: (column) => column,
  );

  $$InstrumentsTableAnnotationComposer get instrumentId {
    final $$InstrumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ImportedMarketSnapshotsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ImportedMarketSnapshotsTable,
          ImportedMarketSnapshot,
          $$ImportedMarketSnapshotsTableFilterComposer,
          $$ImportedMarketSnapshotsTableOrderingComposer,
          $$ImportedMarketSnapshotsTableAnnotationComposer,
          $$ImportedMarketSnapshotsTableCreateCompanionBuilder,
          $$ImportedMarketSnapshotsTableUpdateCompanionBuilder,
          (ImportedMarketSnapshot, $$ImportedMarketSnapshotsTableReferences),
          ImportedMarketSnapshot,
          PrefetchHooks Function({bool instrumentId})
        > {
  $$ImportedMarketSnapshotsTableTableManager(
    _$AppDatabase db,
    $ImportedMarketSnapshotsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ImportedMarketSnapshotsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ImportedMarketSnapshotsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ImportedMarketSnapshotsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> instrumentId = const Value.absent(),
                Value<int> sourceTimestampUtc = const Value.absent(),
                Value<String> sourceTimezone = const Value.absent(),
                Value<int> importedAtUtc = const Value.absent(),
                Value<int?> importBatchId = const Value.absent(),
                Value<String?> providerId = const Value.absent(),
                Value<double> lastPrice = const Value.absent(),
                Value<double?> previousClose = const Value.absent(),
                Value<double?> dayOpen = const Value.absent(),
                Value<double?> dayHigh = const Value.absent(),
                Value<double?> dayLow = const Value.absent(),
                Value<double?> volume = const Value.absent(),
                Value<double?> turnover = const Value.absent(),
                Value<double?> openInterest = const Value.absent(),
                Value<double?> bidPrice = const Value.absent(),
                Value<double?> askPrice = const Value.absent(),
                Value<double?> bidQty = const Value.absent(),
                Value<double?> askQty = const Value.absent(),
                Value<String?> bestFiveDepthJson = const Value.absent(),
              }) => ImportedMarketSnapshotsCompanion(
                id: id,
                instrumentId: instrumentId,
                sourceTimestampUtc: sourceTimestampUtc,
                sourceTimezone: sourceTimezone,
                importedAtUtc: importedAtUtc,
                importBatchId: importBatchId,
                providerId: providerId,
                lastPrice: lastPrice,
                previousClose: previousClose,
                dayOpen: dayOpen,
                dayHigh: dayHigh,
                dayLow: dayLow,
                volume: volume,
                turnover: turnover,
                openInterest: openInterest,
                bidPrice: bidPrice,
                askPrice: askPrice,
                bidQty: bidQty,
                askQty: askQty,
                bestFiveDepthJson: bestFiveDepthJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int instrumentId,
                required int sourceTimestampUtc,
                required String sourceTimezone,
                required int importedAtUtc,
                Value<int?> importBatchId = const Value.absent(),
                Value<String?> providerId = const Value.absent(),
                required double lastPrice,
                Value<double?> previousClose = const Value.absent(),
                Value<double?> dayOpen = const Value.absent(),
                Value<double?> dayHigh = const Value.absent(),
                Value<double?> dayLow = const Value.absent(),
                Value<double?> volume = const Value.absent(),
                Value<double?> turnover = const Value.absent(),
                Value<double?> openInterest = const Value.absent(),
                Value<double?> bidPrice = const Value.absent(),
                Value<double?> askPrice = const Value.absent(),
                Value<double?> bidQty = const Value.absent(),
                Value<double?> askQty = const Value.absent(),
                Value<String?> bestFiveDepthJson = const Value.absent(),
              }) => ImportedMarketSnapshotsCompanion.insert(
                id: id,
                instrumentId: instrumentId,
                sourceTimestampUtc: sourceTimestampUtc,
                sourceTimezone: sourceTimezone,
                importedAtUtc: importedAtUtc,
                importBatchId: importBatchId,
                providerId: providerId,
                lastPrice: lastPrice,
                previousClose: previousClose,
                dayOpen: dayOpen,
                dayHigh: dayHigh,
                dayLow: dayLow,
                volume: volume,
                turnover: turnover,
                openInterest: openInterest,
                bidPrice: bidPrice,
                askPrice: askPrice,
                bidQty: bidQty,
                askQty: askQty,
                bestFiveDepthJson: bestFiveDepthJson,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ImportedMarketSnapshotsTable,
                    ImportedMarketSnapshot
                  >(table),
                  $$ImportedMarketSnapshotsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({instrumentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (instrumentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.instrumentId,
                        referencedTable:
                            $$ImportedMarketSnapshotsTableReferences
                                ._instrumentIdTable(db),
                        referencedColumn:
                            $$ImportedMarketSnapshotsTableReferences
                                ._instrumentIdTable(db)
                                .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ImportedMarketSnapshotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ImportedMarketSnapshotsTable,
      ImportedMarketSnapshot,
      $$ImportedMarketSnapshotsTableFilterComposer,
      $$ImportedMarketSnapshotsTableOrderingComposer,
      $$ImportedMarketSnapshotsTableAnnotationComposer,
      $$ImportedMarketSnapshotsTableCreateCompanionBuilder,
      $$ImportedMarketSnapshotsTableUpdateCompanionBuilder,
      (ImportedMarketSnapshot, $$ImportedMarketSnapshotsTableReferences),
      ImportedMarketSnapshot,
      PrefetchHooks Function({bool instrumentId})
    >;
typedef $$OptionsChainSnapshotsTableCreateCompanionBuilder =
    OptionsChainSnapshotsCompanion Function({
      Value<int> id,
      required String underlyingSymbol,
      required String exchangeCode,
      required int expiryUtc,
      required int sourceTimestampUtc,
      required String sourceTimezone,
      required int importedAtUtc,
      Value<int?> importBatchId,
      Value<String?> providerId,
      Value<double?> underlyingSpot,
      Value<double?> riskFreeRate,
      Value<double?> dividendYield,
    });
typedef $$OptionsChainSnapshotsTableUpdateCompanionBuilder =
    OptionsChainSnapshotsCompanion Function({
      Value<int> id,
      Value<String> underlyingSymbol,
      Value<String> exchangeCode,
      Value<int> expiryUtc,
      Value<int> sourceTimestampUtc,
      Value<String> sourceTimezone,
      Value<int> importedAtUtc,
      Value<int?> importBatchId,
      Value<String?> providerId,
      Value<double?> underlyingSpot,
      Value<double?> riskFreeRate,
      Value<double?> dividendYield,
    });

final class $$OptionsChainSnapshotsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $OptionsChainSnapshotsTable,
          OptionsChainSnapshot
        > {
  $$OptionsChainSnapshotsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$OptionsContractsTable, List<OptionsContract>>
  _optionsContractsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.optionsContracts,
    aliasName: 'options_chain_snapshots__id__options_contracts__snapshot_id',
  );

  $$OptionsContractsTableProcessedTableManager get optionsContractsRefs {
    final manager = $$OptionsContractsTableTableManager(
      $_db,
      $_db.optionsContracts,
    ).filter((f) => f.snapshotId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _optionsContractsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OptionsChainSnapshotsTableFilterComposer
    extends Composer<_$AppDatabase, $OptionsChainSnapshotsTable> {
  $$OptionsChainSnapshotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get underlyingSymbol => $composableBuilder(
    column: $table.underlyingSymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exchangeCode => $composableBuilder(
    column: $table.exchangeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expiryUtc => $composableBuilder(
    column: $table.expiryUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceTimezone => $composableBuilder(
    column: $table.sourceTimezone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importBatchId => $composableBuilder(
    column: $table.importBatchId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get underlyingSpot => $composableBuilder(
    column: $table.underlyingSpot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get riskFreeRate => $composableBuilder(
    column: $table.riskFreeRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dividendYield => $composableBuilder(
    column: $table.dividendYield,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> optionsContractsRefs(
    Expression<bool> Function($$OptionsContractsTableFilterComposer f) f,
  ) {
    final $$OptionsContractsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.optionsContracts,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OptionsContractsTableFilterComposer(
            $db: $db,
            $table: $db.optionsContracts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OptionsChainSnapshotsTableOrderingComposer
    extends Composer<_$AppDatabase, $OptionsChainSnapshotsTable> {
  $$OptionsChainSnapshotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get underlyingSymbol => $composableBuilder(
    column: $table.underlyingSymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exchangeCode => $composableBuilder(
    column: $table.exchangeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expiryUtc => $composableBuilder(
    column: $table.expiryUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceTimezone => $composableBuilder(
    column: $table.sourceTimezone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importBatchId => $composableBuilder(
    column: $table.importBatchId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get underlyingSpot => $composableBuilder(
    column: $table.underlyingSpot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get riskFreeRate => $composableBuilder(
    column: $table.riskFreeRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dividendYield => $composableBuilder(
    column: $table.dividendYield,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OptionsChainSnapshotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OptionsChainSnapshotsTable> {
  $$OptionsChainSnapshotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get underlyingSymbol => $composableBuilder(
    column: $table.underlyingSymbol,
    builder: (column) => column,
  );

  GeneratedColumn<String> get exchangeCode => $composableBuilder(
    column: $table.exchangeCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expiryUtc =>
      $composableBuilder(column: $table.expiryUtc, builder: (column) => column);

  GeneratedColumn<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceTimezone => $composableBuilder(
    column: $table.sourceTimezone,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importBatchId => $composableBuilder(
    column: $table.importBatchId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get underlyingSpot => $composableBuilder(
    column: $table.underlyingSpot,
    builder: (column) => column,
  );

  GeneratedColumn<double> get riskFreeRate => $composableBuilder(
    column: $table.riskFreeRate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dividendYield => $composableBuilder(
    column: $table.dividendYield,
    builder: (column) => column,
  );

  Expression<T> optionsContractsRefs<T extends Object>(
    Expression<T> Function($$OptionsContractsTableAnnotationComposer a) f,
  ) {
    final $$OptionsContractsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.optionsContracts,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OptionsContractsTableAnnotationComposer(
            $db: $db,
            $table: $db.optionsContracts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OptionsChainSnapshotsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OptionsChainSnapshotsTable,
          OptionsChainSnapshot,
          $$OptionsChainSnapshotsTableFilterComposer,
          $$OptionsChainSnapshotsTableOrderingComposer,
          $$OptionsChainSnapshotsTableAnnotationComposer,
          $$OptionsChainSnapshotsTableCreateCompanionBuilder,
          $$OptionsChainSnapshotsTableUpdateCompanionBuilder,
          (OptionsChainSnapshot, $$OptionsChainSnapshotsTableReferences),
          OptionsChainSnapshot,
          PrefetchHooks Function({bool optionsContractsRefs})
        > {
  $$OptionsChainSnapshotsTableTableManager(
    _$AppDatabase db,
    $OptionsChainSnapshotsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OptionsChainSnapshotsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$OptionsChainSnapshotsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$OptionsChainSnapshotsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> underlyingSymbol = const Value.absent(),
                Value<String> exchangeCode = const Value.absent(),
                Value<int> expiryUtc = const Value.absent(),
                Value<int> sourceTimestampUtc = const Value.absent(),
                Value<String> sourceTimezone = const Value.absent(),
                Value<int> importedAtUtc = const Value.absent(),
                Value<int?> importBatchId = const Value.absent(),
                Value<String?> providerId = const Value.absent(),
                Value<double?> underlyingSpot = const Value.absent(),
                Value<double?> riskFreeRate = const Value.absent(),
                Value<double?> dividendYield = const Value.absent(),
              }) => OptionsChainSnapshotsCompanion(
                id: id,
                underlyingSymbol: underlyingSymbol,
                exchangeCode: exchangeCode,
                expiryUtc: expiryUtc,
                sourceTimestampUtc: sourceTimestampUtc,
                sourceTimezone: sourceTimezone,
                importedAtUtc: importedAtUtc,
                importBatchId: importBatchId,
                providerId: providerId,
                underlyingSpot: underlyingSpot,
                riskFreeRate: riskFreeRate,
                dividendYield: dividendYield,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String underlyingSymbol,
                required String exchangeCode,
                required int expiryUtc,
                required int sourceTimestampUtc,
                required String sourceTimezone,
                required int importedAtUtc,
                Value<int?> importBatchId = const Value.absent(),
                Value<String?> providerId = const Value.absent(),
                Value<double?> underlyingSpot = const Value.absent(),
                Value<double?> riskFreeRate = const Value.absent(),
                Value<double?> dividendYield = const Value.absent(),
              }) => OptionsChainSnapshotsCompanion.insert(
                id: id,
                underlyingSymbol: underlyingSymbol,
                exchangeCode: exchangeCode,
                expiryUtc: expiryUtc,
                sourceTimestampUtc: sourceTimestampUtc,
                sourceTimezone: sourceTimezone,
                importedAtUtc: importedAtUtc,
                importBatchId: importBatchId,
                providerId: providerId,
                underlyingSpot: underlyingSpot,
                riskFreeRate: riskFreeRate,
                dividendYield: dividendYield,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $OptionsChainSnapshotsTable,
                    OptionsChainSnapshot
                  >(table),
                  $$OptionsChainSnapshotsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({optionsContractsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (optionsContractsRefs) db.optionsContracts,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (optionsContractsRefs)
                    await $_getPrefetchedDataByColumns<
                      OptionsChainSnapshot,
                      $OptionsChainSnapshotsTable,
                      OptionsContract,
                      $OptionsContractsTable
                    >(
                      currentTable: table,
                      referencedTable: $$OptionsChainSnapshotsTableReferences
                          ._optionsContractsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$OptionsChainSnapshotsTableReferences(
                            db,
                            table,
                            p0,
                          ).optionsContractsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'snapshot_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$OptionsChainSnapshotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OptionsChainSnapshotsTable,
      OptionsChainSnapshot,
      $$OptionsChainSnapshotsTableFilterComposer,
      $$OptionsChainSnapshotsTableOrderingComposer,
      $$OptionsChainSnapshotsTableAnnotationComposer,
      $$OptionsChainSnapshotsTableCreateCompanionBuilder,
      $$OptionsChainSnapshotsTableUpdateCompanionBuilder,
      (OptionsChainSnapshot, $$OptionsChainSnapshotsTableReferences),
      OptionsChainSnapshot,
      PrefetchHooks Function({bool optionsContractsRefs})
    >;
typedef $$OptionsContractsTableCreateCompanionBuilder =
    OptionsContractsCompanion Function({
      Value<int> id,
      required int snapshotId,
      required double strike,
      required String optionType,
      Value<double?> lastPrice,
      Value<double?> openInterest,
      Value<double?> changeInOi,
      Value<double?> volume,
      Value<double?> impliedVolatility,
      Value<double?> bid,
      Value<double?> ask,
      Value<double?> bidQty,
      Value<double?> askQty,
      Value<double?> delta,
      Value<double?> gamma,
      Value<double?> theta,
      Value<double?> vega,
      Value<double?> rho,
    });
typedef $$OptionsContractsTableUpdateCompanionBuilder =
    OptionsContractsCompanion Function({
      Value<int> id,
      Value<int> snapshotId,
      Value<double> strike,
      Value<String> optionType,
      Value<double?> lastPrice,
      Value<double?> openInterest,
      Value<double?> changeInOi,
      Value<double?> volume,
      Value<double?> impliedVolatility,
      Value<double?> bid,
      Value<double?> ask,
      Value<double?> bidQty,
      Value<double?> askQty,
      Value<double?> delta,
      Value<double?> gamma,
      Value<double?> theta,
      Value<double?> vega,
      Value<double?> rho,
    });

final class $$OptionsContractsTableReferences
    extends
        BaseReferences<_$AppDatabase, $OptionsContractsTable, OptionsContract> {
  $$OptionsContractsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $OptionsChainSnapshotsTable _snapshotIdTable(_$AppDatabase db) =>
      db.optionsChainSnapshots.createAlias(
        'options_contracts__snapshot_id__options_chain_snapshots__id',
      );

  $$OptionsChainSnapshotsTableProcessedTableManager get snapshotId {
    final $_column = $_itemColumn<int>('snapshot_id')!;

    final manager = $$OptionsChainSnapshotsTableTableManager(
      $_db,
      $_db.optionsChainSnapshots,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_snapshotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$OptionsContractsTableFilterComposer
    extends Composer<_$AppDatabase, $OptionsContractsTable> {
  $$OptionsContractsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get strike => $composableBuilder(
    column: $table.strike,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get optionType => $composableBuilder(
    column: $table.optionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lastPrice => $composableBuilder(
    column: $table.lastPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get openInterest => $composableBuilder(
    column: $table.openInterest,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get changeInOi => $composableBuilder(
    column: $table.changeInOi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get impliedVolatility => $composableBuilder(
    column: $table.impliedVolatility,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bid => $composableBuilder(
    column: $table.bid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ask => $composableBuilder(
    column: $table.ask,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bidQty => $composableBuilder(
    column: $table.bidQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get askQty => $composableBuilder(
    column: $table.askQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get delta => $composableBuilder(
    column: $table.delta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gamma => $composableBuilder(
    column: $table.gamma,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get theta => $composableBuilder(
    column: $table.theta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vega => $composableBuilder(
    column: $table.vega,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rho => $composableBuilder(
    column: $table.rho,
    builder: (column) => ColumnFilters(column),
  );

  $$OptionsChainSnapshotsTableFilterComposer get snapshotId {
    final $$OptionsChainSnapshotsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.snapshotId,
          referencedTable: $db.optionsChainSnapshots,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$OptionsChainSnapshotsTableFilterComposer(
                $db: $db,
                $table: $db.optionsChainSnapshots,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$OptionsContractsTableOrderingComposer
    extends Composer<_$AppDatabase, $OptionsContractsTable> {
  $$OptionsContractsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get strike => $composableBuilder(
    column: $table.strike,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get optionType => $composableBuilder(
    column: $table.optionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lastPrice => $composableBuilder(
    column: $table.lastPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get openInterest => $composableBuilder(
    column: $table.openInterest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get changeInOi => $composableBuilder(
    column: $table.changeInOi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get impliedVolatility => $composableBuilder(
    column: $table.impliedVolatility,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bid => $composableBuilder(
    column: $table.bid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ask => $composableBuilder(
    column: $table.ask,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bidQty => $composableBuilder(
    column: $table.bidQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get askQty => $composableBuilder(
    column: $table.askQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get delta => $composableBuilder(
    column: $table.delta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gamma => $composableBuilder(
    column: $table.gamma,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get theta => $composableBuilder(
    column: $table.theta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vega => $composableBuilder(
    column: $table.vega,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rho => $composableBuilder(
    column: $table.rho,
    builder: (column) => ColumnOrderings(column),
  );

  $$OptionsChainSnapshotsTableOrderingComposer get snapshotId {
    final $$OptionsChainSnapshotsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.snapshotId,
          referencedTable: $db.optionsChainSnapshots,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$OptionsChainSnapshotsTableOrderingComposer(
                $db: $db,
                $table: $db.optionsChainSnapshots,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$OptionsContractsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OptionsContractsTable> {
  $$OptionsContractsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get strike =>
      $composableBuilder(column: $table.strike, builder: (column) => column);

  GeneratedColumn<String> get optionType => $composableBuilder(
    column: $table.optionType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lastPrice =>
      $composableBuilder(column: $table.lastPrice, builder: (column) => column);

  GeneratedColumn<double> get openInterest => $composableBuilder(
    column: $table.openInterest,
    builder: (column) => column,
  );

  GeneratedColumn<double> get changeInOi => $composableBuilder(
    column: $table.changeInOi,
    builder: (column) => column,
  );

  GeneratedColumn<double> get volume =>
      $composableBuilder(column: $table.volume, builder: (column) => column);

  GeneratedColumn<double> get impliedVolatility => $composableBuilder(
    column: $table.impliedVolatility,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bid =>
      $composableBuilder(column: $table.bid, builder: (column) => column);

  GeneratedColumn<double> get ask =>
      $composableBuilder(column: $table.ask, builder: (column) => column);

  GeneratedColumn<double> get bidQty =>
      $composableBuilder(column: $table.bidQty, builder: (column) => column);

  GeneratedColumn<double> get askQty =>
      $composableBuilder(column: $table.askQty, builder: (column) => column);

  GeneratedColumn<double> get delta =>
      $composableBuilder(column: $table.delta, builder: (column) => column);

  GeneratedColumn<double> get gamma =>
      $composableBuilder(column: $table.gamma, builder: (column) => column);

  GeneratedColumn<double> get theta =>
      $composableBuilder(column: $table.theta, builder: (column) => column);

  GeneratedColumn<double> get vega =>
      $composableBuilder(column: $table.vega, builder: (column) => column);

  GeneratedColumn<double> get rho =>
      $composableBuilder(column: $table.rho, builder: (column) => column);

  $$OptionsChainSnapshotsTableAnnotationComposer get snapshotId {
    final $$OptionsChainSnapshotsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.snapshotId,
          referencedTable: $db.optionsChainSnapshots,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$OptionsChainSnapshotsTableAnnotationComposer(
                $db: $db,
                $table: $db.optionsChainSnapshots,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$OptionsContractsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OptionsContractsTable,
          OptionsContract,
          $$OptionsContractsTableFilterComposer,
          $$OptionsContractsTableOrderingComposer,
          $$OptionsContractsTableAnnotationComposer,
          $$OptionsContractsTableCreateCompanionBuilder,
          $$OptionsContractsTableUpdateCompanionBuilder,
          (OptionsContract, $$OptionsContractsTableReferences),
          OptionsContract,
          PrefetchHooks Function({bool snapshotId})
        > {
  $$OptionsContractsTableTableManager(
    _$AppDatabase db,
    $OptionsContractsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OptionsContractsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OptionsContractsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OptionsContractsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> snapshotId = const Value.absent(),
                Value<double> strike = const Value.absent(),
                Value<String> optionType = const Value.absent(),
                Value<double?> lastPrice = const Value.absent(),
                Value<double?> openInterest = const Value.absent(),
                Value<double?> changeInOi = const Value.absent(),
                Value<double?> volume = const Value.absent(),
                Value<double?> impliedVolatility = const Value.absent(),
                Value<double?> bid = const Value.absent(),
                Value<double?> ask = const Value.absent(),
                Value<double?> bidQty = const Value.absent(),
                Value<double?> askQty = const Value.absent(),
                Value<double?> delta = const Value.absent(),
                Value<double?> gamma = const Value.absent(),
                Value<double?> theta = const Value.absent(),
                Value<double?> vega = const Value.absent(),
                Value<double?> rho = const Value.absent(),
              }) => OptionsContractsCompanion(
                id: id,
                snapshotId: snapshotId,
                strike: strike,
                optionType: optionType,
                lastPrice: lastPrice,
                openInterest: openInterest,
                changeInOi: changeInOi,
                volume: volume,
                impliedVolatility: impliedVolatility,
                bid: bid,
                ask: ask,
                bidQty: bidQty,
                askQty: askQty,
                delta: delta,
                gamma: gamma,
                theta: theta,
                vega: vega,
                rho: rho,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int snapshotId,
                required double strike,
                required String optionType,
                Value<double?> lastPrice = const Value.absent(),
                Value<double?> openInterest = const Value.absent(),
                Value<double?> changeInOi = const Value.absent(),
                Value<double?> volume = const Value.absent(),
                Value<double?> impliedVolatility = const Value.absent(),
                Value<double?> bid = const Value.absent(),
                Value<double?> ask = const Value.absent(),
                Value<double?> bidQty = const Value.absent(),
                Value<double?> askQty = const Value.absent(),
                Value<double?> delta = const Value.absent(),
                Value<double?> gamma = const Value.absent(),
                Value<double?> theta = const Value.absent(),
                Value<double?> vega = const Value.absent(),
                Value<double?> rho = const Value.absent(),
              }) => OptionsContractsCompanion.insert(
                id: id,
                snapshotId: snapshotId,
                strike: strike,
                optionType: optionType,
                lastPrice: lastPrice,
                openInterest: openInterest,
                changeInOi: changeInOi,
                volume: volume,
                impliedVolatility: impliedVolatility,
                bid: bid,
                ask: ask,
                bidQty: bidQty,
                askQty: askQty,
                delta: delta,
                gamma: gamma,
                theta: theta,
                vega: vega,
                rho: rho,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OptionsContractsTable, OptionsContract>(table),
                  $$OptionsContractsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({snapshotId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (snapshotId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.snapshotId,
                        referencedTable: $$OptionsContractsTableReferences
                            ._snapshotIdTable(db),
                        referencedColumn: $$OptionsContractsTableReferences
                            ._snapshotIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$OptionsContractsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OptionsContractsTable,
      OptionsContract,
      $$OptionsContractsTableFilterComposer,
      $$OptionsContractsTableOrderingComposer,
      $$OptionsContractsTableAnnotationComposer,
      $$OptionsContractsTableCreateCompanionBuilder,
      $$OptionsContractsTableUpdateCompanionBuilder,
      (OptionsContract, $$OptionsContractsTableReferences),
      OptionsContract,
      PrefetchHooks Function({bool snapshotId})
    >;
typedef $$CalculatedIndicatorsTableCreateCompanionBuilder =
    CalculatedIndicatorsCompanion Function({
      Value<int> id,
      required int instrumentId,
      required String timeframe,
      required String indicatorName,
      required String parametersJson,
      required int sourceTimestampUtc,
      Value<double?> value,
      Value<String?> secondaryValuesJson,
      required int calculatedAtUtc,
    });
typedef $$CalculatedIndicatorsTableUpdateCompanionBuilder =
    CalculatedIndicatorsCompanion Function({
      Value<int> id,
      Value<int> instrumentId,
      Value<String> timeframe,
      Value<String> indicatorName,
      Value<String> parametersJson,
      Value<int> sourceTimestampUtc,
      Value<double?> value,
      Value<String?> secondaryValuesJson,
      Value<int> calculatedAtUtc,
    });

final class $$CalculatedIndicatorsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CalculatedIndicatorsTable,
          CalculatedIndicator
        > {
  $$CalculatedIndicatorsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InstrumentsTable _instrumentIdTable(_$AppDatabase db) => db
      .instruments
      .createAlias('calculated_indicators__instrument_id__instruments__id');

  $$InstrumentsTableProcessedTableManager get instrumentId {
    final $_column = $_itemColumn<int>('instrument_id')!;

    final manager = $$InstrumentsTableTableManager(
      $_db,
      $_db.instruments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instrumentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CalculatedIndicatorsTableFilterComposer
    extends Composer<_$AppDatabase, $CalculatedIndicatorsTable> {
  $$CalculatedIndicatorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeframe => $composableBuilder(
    column: $table.timeframe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get indicatorName => $composableBuilder(
    column: $table.indicatorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parametersJson => $composableBuilder(
    column: $table.parametersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get secondaryValuesJson => $composableBuilder(
    column: $table.secondaryValuesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get calculatedAtUtc => $composableBuilder(
    column: $table.calculatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$InstrumentsTableFilterComposer get instrumentId {
    final $$InstrumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableFilterComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalculatedIndicatorsTableOrderingComposer
    extends Composer<_$AppDatabase, $CalculatedIndicatorsTable> {
  $$CalculatedIndicatorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeframe => $composableBuilder(
    column: $table.timeframe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get indicatorName => $composableBuilder(
    column: $table.indicatorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parametersJson => $composableBuilder(
    column: $table.parametersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get secondaryValuesJson => $composableBuilder(
    column: $table.secondaryValuesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get calculatedAtUtc => $composableBuilder(
    column: $table.calculatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$InstrumentsTableOrderingComposer get instrumentId {
    final $$InstrumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableOrderingComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalculatedIndicatorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CalculatedIndicatorsTable> {
  $$CalculatedIndicatorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get timeframe =>
      $composableBuilder(column: $table.timeframe, builder: (column) => column);

  GeneratedColumn<String> get indicatorName => $composableBuilder(
    column: $table.indicatorName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parametersJson => $composableBuilder(
    column: $table.parametersJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get secondaryValuesJson => $composableBuilder(
    column: $table.secondaryValuesJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get calculatedAtUtc => $composableBuilder(
    column: $table.calculatedAtUtc,
    builder: (column) => column,
  );

  $$InstrumentsTableAnnotationComposer get instrumentId {
    final $$InstrumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalculatedIndicatorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CalculatedIndicatorsTable,
          CalculatedIndicator,
          $$CalculatedIndicatorsTableFilterComposer,
          $$CalculatedIndicatorsTableOrderingComposer,
          $$CalculatedIndicatorsTableAnnotationComposer,
          $$CalculatedIndicatorsTableCreateCompanionBuilder,
          $$CalculatedIndicatorsTableUpdateCompanionBuilder,
          (CalculatedIndicator, $$CalculatedIndicatorsTableReferences),
          CalculatedIndicator,
          PrefetchHooks Function({bool instrumentId})
        > {
  $$CalculatedIndicatorsTableTableManager(
    _$AppDatabase db,
    $CalculatedIndicatorsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CalculatedIndicatorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CalculatedIndicatorsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CalculatedIndicatorsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> instrumentId = const Value.absent(),
                Value<String> timeframe = const Value.absent(),
                Value<String> indicatorName = const Value.absent(),
                Value<String> parametersJson = const Value.absent(),
                Value<int> sourceTimestampUtc = const Value.absent(),
                Value<double?> value = const Value.absent(),
                Value<String?> secondaryValuesJson = const Value.absent(),
                Value<int> calculatedAtUtc = const Value.absent(),
              }) => CalculatedIndicatorsCompanion(
                id: id,
                instrumentId: instrumentId,
                timeframe: timeframe,
                indicatorName: indicatorName,
                parametersJson: parametersJson,
                sourceTimestampUtc: sourceTimestampUtc,
                value: value,
                secondaryValuesJson: secondaryValuesJson,
                calculatedAtUtc: calculatedAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int instrumentId,
                required String timeframe,
                required String indicatorName,
                required String parametersJson,
                required int sourceTimestampUtc,
                Value<double?> value = const Value.absent(),
                Value<String?> secondaryValuesJson = const Value.absent(),
                required int calculatedAtUtc,
              }) => CalculatedIndicatorsCompanion.insert(
                id: id,
                instrumentId: instrumentId,
                timeframe: timeframe,
                indicatorName: indicatorName,
                parametersJson: parametersJson,
                sourceTimestampUtc: sourceTimestampUtc,
                value: value,
                secondaryValuesJson: secondaryValuesJson,
                calculatedAtUtc: calculatedAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CalculatedIndicatorsTable, CalculatedIndicator>(
                    table,
                  ),
                  $$CalculatedIndicatorsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({instrumentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (instrumentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.instrumentId,
                        referencedTable: $$CalculatedIndicatorsTableReferences
                            ._instrumentIdTable(db),
                        referencedColumn: $$CalculatedIndicatorsTableReferences
                            ._instrumentIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CalculatedIndicatorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CalculatedIndicatorsTable,
      CalculatedIndicator,
      $$CalculatedIndicatorsTableFilterComposer,
      $$CalculatedIndicatorsTableOrderingComposer,
      $$CalculatedIndicatorsTableAnnotationComposer,
      $$CalculatedIndicatorsTableCreateCompanionBuilder,
      $$CalculatedIndicatorsTableUpdateCompanionBuilder,
      (CalculatedIndicator, $$CalculatedIndicatorsTableReferences),
      CalculatedIndicator,
      PrefetchHooks Function({bool instrumentId})
    >;
typedef $$DetectedPatternsTableCreateCompanionBuilder =
    DetectedPatternsCompanion Function({
      Value<int> id,
      required int instrumentId,
      required String timeframe,
      required int sourceTimestampUtc,
      required String patternName,
      required String direction,
      required String detectionRule,
      required String contextJson,
      Value<double?> historicalWinRate,
      Value<int?> historicalSampleCount,
      required int detectedAtUtc,
    });
typedef $$DetectedPatternsTableUpdateCompanionBuilder =
    DetectedPatternsCompanion Function({
      Value<int> id,
      Value<int> instrumentId,
      Value<String> timeframe,
      Value<int> sourceTimestampUtc,
      Value<String> patternName,
      Value<String> direction,
      Value<String> detectionRule,
      Value<String> contextJson,
      Value<double?> historicalWinRate,
      Value<int?> historicalSampleCount,
      Value<int> detectedAtUtc,
    });

final class $$DetectedPatternsTableReferences
    extends
        BaseReferences<_$AppDatabase, $DetectedPatternsTable, DetectedPattern> {
  $$DetectedPatternsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InstrumentsTable _instrumentIdTable(_$AppDatabase db) => db
      .instruments
      .createAlias('detected_patterns__instrument_id__instruments__id');

  $$InstrumentsTableProcessedTableManager get instrumentId {
    final $_column = $_itemColumn<int>('instrument_id')!;

    final manager = $$InstrumentsTableTableManager(
      $_db,
      $_db.instruments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instrumentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DetectedPatternsTableFilterComposer
    extends Composer<_$AppDatabase, $DetectedPatternsTable> {
  $$DetectedPatternsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeframe => $composableBuilder(
    column: $table.timeframe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get patternName => $composableBuilder(
    column: $table.patternName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detectionRule => $composableBuilder(
    column: $table.detectionRule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contextJson => $composableBuilder(
    column: $table.contextJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get historicalWinRate => $composableBuilder(
    column: $table.historicalWinRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get historicalSampleCount => $composableBuilder(
    column: $table.historicalSampleCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get detectedAtUtc => $composableBuilder(
    column: $table.detectedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$InstrumentsTableFilterComposer get instrumentId {
    final $$InstrumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableFilterComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DetectedPatternsTableOrderingComposer
    extends Composer<_$AppDatabase, $DetectedPatternsTable> {
  $$DetectedPatternsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeframe => $composableBuilder(
    column: $table.timeframe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get patternName => $composableBuilder(
    column: $table.patternName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detectionRule => $composableBuilder(
    column: $table.detectionRule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contextJson => $composableBuilder(
    column: $table.contextJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get historicalWinRate => $composableBuilder(
    column: $table.historicalWinRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get historicalSampleCount => $composableBuilder(
    column: $table.historicalSampleCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get detectedAtUtc => $composableBuilder(
    column: $table.detectedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$InstrumentsTableOrderingComposer get instrumentId {
    final $$InstrumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableOrderingComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DetectedPatternsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DetectedPatternsTable> {
  $$DetectedPatternsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get timeframe =>
      $composableBuilder(column: $table.timeframe, builder: (column) => column);

  GeneratedColumn<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get patternName => $composableBuilder(
    column: $table.patternName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<String> get detectionRule => $composableBuilder(
    column: $table.detectionRule,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contextJson => $composableBuilder(
    column: $table.contextJson,
    builder: (column) => column,
  );

  GeneratedColumn<double> get historicalWinRate => $composableBuilder(
    column: $table.historicalWinRate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get historicalSampleCount => $composableBuilder(
    column: $table.historicalSampleCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get detectedAtUtc => $composableBuilder(
    column: $table.detectedAtUtc,
    builder: (column) => column,
  );

  $$InstrumentsTableAnnotationComposer get instrumentId {
    final $$InstrumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DetectedPatternsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DetectedPatternsTable,
          DetectedPattern,
          $$DetectedPatternsTableFilterComposer,
          $$DetectedPatternsTableOrderingComposer,
          $$DetectedPatternsTableAnnotationComposer,
          $$DetectedPatternsTableCreateCompanionBuilder,
          $$DetectedPatternsTableUpdateCompanionBuilder,
          (DetectedPattern, $$DetectedPatternsTableReferences),
          DetectedPattern,
          PrefetchHooks Function({bool instrumentId})
        > {
  $$DetectedPatternsTableTableManager(
    _$AppDatabase db,
    $DetectedPatternsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DetectedPatternsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DetectedPatternsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DetectedPatternsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> instrumentId = const Value.absent(),
                Value<String> timeframe = const Value.absent(),
                Value<int> sourceTimestampUtc = const Value.absent(),
                Value<String> patternName = const Value.absent(),
                Value<String> direction = const Value.absent(),
                Value<String> detectionRule = const Value.absent(),
                Value<String> contextJson = const Value.absent(),
                Value<double?> historicalWinRate = const Value.absent(),
                Value<int?> historicalSampleCount = const Value.absent(),
                Value<int> detectedAtUtc = const Value.absent(),
              }) => DetectedPatternsCompanion(
                id: id,
                instrumentId: instrumentId,
                timeframe: timeframe,
                sourceTimestampUtc: sourceTimestampUtc,
                patternName: patternName,
                direction: direction,
                detectionRule: detectionRule,
                contextJson: contextJson,
                historicalWinRate: historicalWinRate,
                historicalSampleCount: historicalSampleCount,
                detectedAtUtc: detectedAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int instrumentId,
                required String timeframe,
                required int sourceTimestampUtc,
                required String patternName,
                required String direction,
                required String detectionRule,
                required String contextJson,
                Value<double?> historicalWinRate = const Value.absent(),
                Value<int?> historicalSampleCount = const Value.absent(),
                required int detectedAtUtc,
              }) => DetectedPatternsCompanion.insert(
                id: id,
                instrumentId: instrumentId,
                timeframe: timeframe,
                sourceTimestampUtc: sourceTimestampUtc,
                patternName: patternName,
                direction: direction,
                detectionRule: detectionRule,
                contextJson: contextJson,
                historicalWinRate: historicalWinRate,
                historicalSampleCount: historicalSampleCount,
                detectedAtUtc: detectedAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DetectedPatternsTable, DetectedPattern>(table),
                  $$DetectedPatternsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({instrumentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (instrumentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.instrumentId,
                        referencedTable: $$DetectedPatternsTableReferences
                            ._instrumentIdTable(db),
                        referencedColumn: $$DetectedPatternsTableReferences
                            ._instrumentIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DetectedPatternsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DetectedPatternsTable,
      DetectedPattern,
      $$DetectedPatternsTableFilterComposer,
      $$DetectedPatternsTableOrderingComposer,
      $$DetectedPatternsTableAnnotationComposer,
      $$DetectedPatternsTableCreateCompanionBuilder,
      $$DetectedPatternsTableUpdateCompanionBuilder,
      (DetectedPattern, $$DetectedPatternsTableReferences),
      DetectedPattern,
      PrefetchHooks Function({bool instrumentId})
    >;
typedef $$MarketStructureObservationsTableCreateCompanionBuilder =
    MarketStructureObservationsCompanion Function({
      Value<int> id,
      required int instrumentId,
      required String timeframe,
      required int sourceTimestampUtc,
      required String structureType,
      required String direction,
      required double priceLevel,
      Value<double?> priceLevelHigh,
      Value<double?> priceLevelLow,
      required String detectionRule,
      required String evidence,
      required String invalidationCondition,
      required String confidenceMethodology,
      required int detectedAtUtc,
    });
typedef $$MarketStructureObservationsTableUpdateCompanionBuilder =
    MarketStructureObservationsCompanion Function({
      Value<int> id,
      Value<int> instrumentId,
      Value<String> timeframe,
      Value<int> sourceTimestampUtc,
      Value<String> structureType,
      Value<String> direction,
      Value<double> priceLevel,
      Value<double?> priceLevelHigh,
      Value<double?> priceLevelLow,
      Value<String> detectionRule,
      Value<String> evidence,
      Value<String> invalidationCondition,
      Value<String> confidenceMethodology,
      Value<int> detectedAtUtc,
    });

final class $$MarketStructureObservationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MarketStructureObservationsTable,
          MarketStructureObservation
        > {
  $$MarketStructureObservationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InstrumentsTable _instrumentIdTable(_$AppDatabase db) =>
      db.instruments.createAlias(
        'market_structure_observations__instrument_id__instruments__id',
      );

  $$InstrumentsTableProcessedTableManager get instrumentId {
    final $_column = $_itemColumn<int>('instrument_id')!;

    final manager = $$InstrumentsTableTableManager(
      $_db,
      $_db.instruments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instrumentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MarketStructureObservationsTableFilterComposer
    extends Composer<_$AppDatabase, $MarketStructureObservationsTable> {
  $$MarketStructureObservationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeframe => $composableBuilder(
    column: $table.timeframe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get structureType => $composableBuilder(
    column: $table.structureType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get priceLevel => $composableBuilder(
    column: $table.priceLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get priceLevelHigh => $composableBuilder(
    column: $table.priceLevelHigh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get priceLevelLow => $composableBuilder(
    column: $table.priceLevelLow,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detectionRule => $composableBuilder(
    column: $table.detectionRule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get evidence => $composableBuilder(
    column: $table.evidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invalidationCondition => $composableBuilder(
    column: $table.invalidationCondition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confidenceMethodology => $composableBuilder(
    column: $table.confidenceMethodology,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get detectedAtUtc => $composableBuilder(
    column: $table.detectedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$InstrumentsTableFilterComposer get instrumentId {
    final $$InstrumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableFilterComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MarketStructureObservationsTableOrderingComposer
    extends Composer<_$AppDatabase, $MarketStructureObservationsTable> {
  $$MarketStructureObservationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeframe => $composableBuilder(
    column: $table.timeframe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get structureType => $composableBuilder(
    column: $table.structureType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get priceLevel => $composableBuilder(
    column: $table.priceLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get priceLevelHigh => $composableBuilder(
    column: $table.priceLevelHigh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get priceLevelLow => $composableBuilder(
    column: $table.priceLevelLow,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detectionRule => $composableBuilder(
    column: $table.detectionRule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get evidence => $composableBuilder(
    column: $table.evidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invalidationCondition => $composableBuilder(
    column: $table.invalidationCondition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confidenceMethodology => $composableBuilder(
    column: $table.confidenceMethodology,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get detectedAtUtc => $composableBuilder(
    column: $table.detectedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$InstrumentsTableOrderingComposer get instrumentId {
    final $$InstrumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableOrderingComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MarketStructureObservationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MarketStructureObservationsTable> {
  $$MarketStructureObservationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get timeframe =>
      $composableBuilder(column: $table.timeframe, builder: (column) => column);

  GeneratedColumn<int> get sourceTimestampUtc => $composableBuilder(
    column: $table.sourceTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get structureType => $composableBuilder(
    column: $table.structureType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<double> get priceLevel => $composableBuilder(
    column: $table.priceLevel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get priceLevelHigh => $composableBuilder(
    column: $table.priceLevelHigh,
    builder: (column) => column,
  );

  GeneratedColumn<double> get priceLevelLow => $composableBuilder(
    column: $table.priceLevelLow,
    builder: (column) => column,
  );

  GeneratedColumn<String> get detectionRule => $composableBuilder(
    column: $table.detectionRule,
    builder: (column) => column,
  );

  GeneratedColumn<String> get evidence =>
      $composableBuilder(column: $table.evidence, builder: (column) => column);

  GeneratedColumn<String> get invalidationCondition => $composableBuilder(
    column: $table.invalidationCondition,
    builder: (column) => column,
  );

  GeneratedColumn<String> get confidenceMethodology => $composableBuilder(
    column: $table.confidenceMethodology,
    builder: (column) => column,
  );

  GeneratedColumn<int> get detectedAtUtc => $composableBuilder(
    column: $table.detectedAtUtc,
    builder: (column) => column,
  );

  $$InstrumentsTableAnnotationComposer get instrumentId {
    final $$InstrumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MarketStructureObservationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MarketStructureObservationsTable,
          MarketStructureObservation,
          $$MarketStructureObservationsTableFilterComposer,
          $$MarketStructureObservationsTableOrderingComposer,
          $$MarketStructureObservationsTableAnnotationComposer,
          $$MarketStructureObservationsTableCreateCompanionBuilder,
          $$MarketStructureObservationsTableUpdateCompanionBuilder,
          (
            MarketStructureObservation,
            $$MarketStructureObservationsTableReferences,
          ),
          MarketStructureObservation,
          PrefetchHooks Function({bool instrumentId})
        > {
  $$MarketStructureObservationsTableTableManager(
    _$AppDatabase db,
    $MarketStructureObservationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MarketStructureObservationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MarketStructureObservationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MarketStructureObservationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> instrumentId = const Value.absent(),
                Value<String> timeframe = const Value.absent(),
                Value<int> sourceTimestampUtc = const Value.absent(),
                Value<String> structureType = const Value.absent(),
                Value<String> direction = const Value.absent(),
                Value<double> priceLevel = const Value.absent(),
                Value<double?> priceLevelHigh = const Value.absent(),
                Value<double?> priceLevelLow = const Value.absent(),
                Value<String> detectionRule = const Value.absent(),
                Value<String> evidence = const Value.absent(),
                Value<String> invalidationCondition = const Value.absent(),
                Value<String> confidenceMethodology = const Value.absent(),
                Value<int> detectedAtUtc = const Value.absent(),
              }) => MarketStructureObservationsCompanion(
                id: id,
                instrumentId: instrumentId,
                timeframe: timeframe,
                sourceTimestampUtc: sourceTimestampUtc,
                structureType: structureType,
                direction: direction,
                priceLevel: priceLevel,
                priceLevelHigh: priceLevelHigh,
                priceLevelLow: priceLevelLow,
                detectionRule: detectionRule,
                evidence: evidence,
                invalidationCondition: invalidationCondition,
                confidenceMethodology: confidenceMethodology,
                detectedAtUtc: detectedAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int instrumentId,
                required String timeframe,
                required int sourceTimestampUtc,
                required String structureType,
                required String direction,
                required double priceLevel,
                Value<double?> priceLevelHigh = const Value.absent(),
                Value<double?> priceLevelLow = const Value.absent(),
                required String detectionRule,
                required String evidence,
                required String invalidationCondition,
                required String confidenceMethodology,
                required int detectedAtUtc,
              }) => MarketStructureObservationsCompanion.insert(
                id: id,
                instrumentId: instrumentId,
                timeframe: timeframe,
                sourceTimestampUtc: sourceTimestampUtc,
                structureType: structureType,
                direction: direction,
                priceLevel: priceLevel,
                priceLevelHigh: priceLevelHigh,
                priceLevelLow: priceLevelLow,
                detectionRule: detectionRule,
                evidence: evidence,
                invalidationCondition: invalidationCondition,
                confidenceMethodology: confidenceMethodology,
                detectedAtUtc: detectedAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MarketStructureObservationsTable,
                    MarketStructureObservation
                  >(table),
                  $$MarketStructureObservationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({instrumentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (instrumentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.instrumentId,
                        referencedTable:
                            $$MarketStructureObservationsTableReferences
                                ._instrumentIdTable(db),
                        referencedColumn:
                            $$MarketStructureObservationsTableReferences
                                ._instrumentIdTable(db)
                                .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MarketStructureObservationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MarketStructureObservationsTable,
      MarketStructureObservation,
      $$MarketStructureObservationsTableFilterComposer,
      $$MarketStructureObservationsTableOrderingComposer,
      $$MarketStructureObservationsTableAnnotationComposer,
      $$MarketStructureObservationsTableCreateCompanionBuilder,
      $$MarketStructureObservationsTableUpdateCompanionBuilder,
      (
        MarketStructureObservation,
        $$MarketStructureObservationsTableReferences,
      ),
      MarketStructureObservation,
      PrefetchHooks Function({bool instrumentId})
    >;
typedef $$EventsTableCreateCompanionBuilder = EventsCompanion Function({
  Value<int> id,
  required String title,
  required String category,
  required String source,
  required int publicationTimestampUtc,
  required int eventTimestampUtc,
  required int importedAtUtc,
  required String affectedInstruments,
  required String severity,
  required String description,
  required String verificationStatus,
  required String impactHypothesis,
});
typedef $$EventsTableUpdateCompanionBuilder = EventsCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String> category,
  Value<String> source,
  Value<int> publicationTimestampUtc,
  Value<int> eventTimestampUtc,
  Value<int> importedAtUtc,
  Value<String> affectedInstruments,
  Value<String> severity,
  Value<String> description,
  Value<String> verificationStatus,
  Value<String> impactHypothesis,
});

class $$EventsTableFilterComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get publicationTimestampUtc => $composableBuilder(
    column: $table.publicationTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eventTimestampUtc => $composableBuilder(
    column: $table.eventTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get affectedInstruments => $composableBuilder(
    column: $table.affectedInstruments,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get impactHypothesis => $composableBuilder(
    column: $table.impactHypothesis,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EventsTableOrderingComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get publicationTimestampUtc => $composableBuilder(
    column: $table.publicationTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eventTimestampUtc => $composableBuilder(
    column: $table.eventTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get affectedInstruments => $composableBuilder(
    column: $table.affectedInstruments,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get impactHypothesis => $composableBuilder(
    column: $table.impactHypothesis,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get publicationTimestampUtc => $composableBuilder(
    column: $table.publicationTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get eventTimestampUtc => $composableBuilder(
    column: $table.eventTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get affectedInstruments => $composableBuilder(
    column: $table.affectedInstruments,
    builder: (column) => column,
  );

  GeneratedColumn<String> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get impactHypothesis => $composableBuilder(
    column: $table.impactHypothesis,
    builder: (column) => column,
  );
}

class $$EventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EventsTable,
          Event,
          $$EventsTableFilterComposer,
          $$EventsTableOrderingComposer,
          $$EventsTableAnnotationComposer,
          $$EventsTableCreateCompanionBuilder,
          $$EventsTableUpdateCompanionBuilder,
          (Event, BaseReferences<_$AppDatabase, $EventsTable, Event>),
          Event,
          PrefetchHooks Function()
        > {
  $$EventsTableTableManager(_$AppDatabase db, $EventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> publicationTimestampUtc = const Value.absent(),
                Value<int> eventTimestampUtc = const Value.absent(),
                Value<int> importedAtUtc = const Value.absent(),
                Value<String> affectedInstruments = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> verificationStatus = const Value.absent(),
                Value<String> impactHypothesis = const Value.absent(),
              }) => EventsCompanion(
                id: id,
                title: title,
                category: category,
                source: source,
                publicationTimestampUtc: publicationTimestampUtc,
                eventTimestampUtc: eventTimestampUtc,
                importedAtUtc: importedAtUtc,
                affectedInstruments: affectedInstruments,
                severity: severity,
                description: description,
                verificationStatus: verificationStatus,
                impactHypothesis: impactHypothesis,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String category,
                required String source,
                required int publicationTimestampUtc,
                required int eventTimestampUtc,
                required int importedAtUtc,
                required String affectedInstruments,
                required String severity,
                required String description,
                required String verificationStatus,
                required String impactHypothesis,
              }) => EventsCompanion.insert(
                id: id,
                title: title,
                category: category,
                source: source,
                publicationTimestampUtc: publicationTimestampUtc,
                eventTimestampUtc: eventTimestampUtc,
                importedAtUtc: importedAtUtc,
                affectedInstruments: affectedInstruments,
                severity: severity,
                description: description,
                verificationStatus: verificationStatus,
                impactHypothesis: impactHypothesis,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EventsTable, Event>(table),
                  BaseReferences<_$AppDatabase, $EventsTable, Event>(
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

typedef $$EventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EventsTable,
      Event,
      $$EventsTableFilterComposer,
      $$EventsTableOrderingComposer,
      $$EventsTableAnnotationComposer,
      $$EventsTableCreateCompanionBuilder,
      $$EventsTableUpdateCompanionBuilder,
      (Event, BaseReferences<_$AppDatabase, $EventsTable, Event>),
      Event,
      PrefetchHooks Function()
    >;
typedef $$ModelConfigurationsTableCreateCompanionBuilder =
    ModelConfigurationsCompanion Function({
      Value<int> id,
      required String modelName,
      required String modelVersion,
      required String modelType,
      required String inputSchemaJson,
      Value<String?> filePath,
      Value<bool> isActive,
      required int registeredAtUtc,
    });
typedef $$ModelConfigurationsTableUpdateCompanionBuilder =
    ModelConfigurationsCompanion Function({
      Value<int> id,
      Value<String> modelName,
      Value<String> modelVersion,
      Value<String> modelType,
      Value<String> inputSchemaJson,
      Value<String?> filePath,
      Value<bool> isActive,
      Value<int> registeredAtUtc,
    });

class $$ModelConfigurationsTableFilterComposer
    extends Composer<_$AppDatabase, $ModelConfigurationsTable> {
  $$ModelConfigurationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelName => $composableBuilder(
    column: $table.modelName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelVersion => $composableBuilder(
    column: $table.modelVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelType => $composableBuilder(
    column: $table.modelType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inputSchemaJson => $composableBuilder(
    column: $table.inputSchemaJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get registeredAtUtc => $composableBuilder(
    column: $table.registeredAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ModelConfigurationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ModelConfigurationsTable> {
  $$ModelConfigurationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelName => $composableBuilder(
    column: $table.modelName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelVersion => $composableBuilder(
    column: $table.modelVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelType => $composableBuilder(
    column: $table.modelType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inputSchemaJson => $composableBuilder(
    column: $table.inputSchemaJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get registeredAtUtc => $composableBuilder(
    column: $table.registeredAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ModelConfigurationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ModelConfigurationsTable> {
  $$ModelConfigurationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get modelName =>
      $composableBuilder(column: $table.modelName, builder: (column) => column);

  GeneratedColumn<String> get modelVersion => $composableBuilder(
    column: $table.modelVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get modelType =>
      $composableBuilder(column: $table.modelType, builder: (column) => column);

  GeneratedColumn<String> get inputSchemaJson => $composableBuilder(
    column: $table.inputSchemaJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get registeredAtUtc => $composableBuilder(
    column: $table.registeredAtUtc,
    builder: (column) => column,
  );
}

class $$ModelConfigurationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ModelConfigurationsTable,
          ModelConfiguration,
          $$ModelConfigurationsTableFilterComposer,
          $$ModelConfigurationsTableOrderingComposer,
          $$ModelConfigurationsTableAnnotationComposer,
          $$ModelConfigurationsTableCreateCompanionBuilder,
          $$ModelConfigurationsTableUpdateCompanionBuilder,
          (
            ModelConfiguration,
            BaseReferences<
              _$AppDatabase,
              $ModelConfigurationsTable,
              ModelConfiguration
            >,
          ),
          ModelConfiguration,
          PrefetchHooks Function()
        > {
  $$ModelConfigurationsTableTableManager(
    _$AppDatabase db,
    $ModelConfigurationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ModelConfigurationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ModelConfigurationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ModelConfigurationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> modelName = const Value.absent(),
                Value<String> modelVersion = const Value.absent(),
                Value<String> modelType = const Value.absent(),
                Value<String> inputSchemaJson = const Value.absent(),
                Value<String?> filePath = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> registeredAtUtc = const Value.absent(),
              }) => ModelConfigurationsCompanion(
                id: id,
                modelName: modelName,
                modelVersion: modelVersion,
                modelType: modelType,
                inputSchemaJson: inputSchemaJson,
                filePath: filePath,
                isActive: isActive,
                registeredAtUtc: registeredAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String modelName,
                required String modelVersion,
                required String modelType,
                required String inputSchemaJson,
                Value<String?> filePath = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required int registeredAtUtc,
              }) => ModelConfigurationsCompanion.insert(
                id: id,
                modelName: modelName,
                modelVersion: modelVersion,
                modelType: modelType,
                inputSchemaJson: inputSchemaJson,
                filePath: filePath,
                isActive: isActive,
                registeredAtUtc: registeredAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ModelConfigurationsTable, ModelConfiguration>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ModelConfigurationsTable,
                    ModelConfiguration
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ModelConfigurationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ModelConfigurationsTable,
      ModelConfiguration,
      $$ModelConfigurationsTableFilterComposer,
      $$ModelConfigurationsTableOrderingComposer,
      $$ModelConfigurationsTableAnnotationComposer,
      $$ModelConfigurationsTableCreateCompanionBuilder,
      $$ModelConfigurationsTableUpdateCompanionBuilder,
      (
        ModelConfiguration,
        BaseReferences<
          _$AppDatabase,
          $ModelConfigurationsTable,
          ModelConfiguration
        >,
      ),
      ModelConfiguration,
      PrefetchHooks Function()
    >;
typedef $$ModelPredictionsTableCreateCompanionBuilder =
    ModelPredictionsCompanion Function({
      Value<int> id,
      required String predictionUuid,
      required String instrumentSymbol,
      required String timeframe,
      required String direction,
      required int generatedAtUtc,
      required int sourceDataTimestampUtc,
      required String marketSnapshotRef,
      required String featureSnapshotJson,
      required String modelVersion,
      required String predictionHorizon,
      Value<double?> estimatedProbability,
      required String entryCondition,
      required String invalidationCondition,
      required String expectedOutcome,
      required String decisionSummaryJson,
    });
typedef $$ModelPredictionsTableUpdateCompanionBuilder =
    ModelPredictionsCompanion Function({
      Value<int> id,
      Value<String> predictionUuid,
      Value<String> instrumentSymbol,
      Value<String> timeframe,
      Value<String> direction,
      Value<int> generatedAtUtc,
      Value<int> sourceDataTimestampUtc,
      Value<String> marketSnapshotRef,
      Value<String> featureSnapshotJson,
      Value<String> modelVersion,
      Value<String> predictionHorizon,
      Value<double?> estimatedProbability,
      Value<String> entryCondition,
      Value<String> invalidationCondition,
      Value<String> expectedOutcome,
      Value<String> decisionSummaryJson,
    });

final class $$ModelPredictionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $ModelPredictionsTable, ModelPrediction> {
  $$ModelPredictionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$PredictionOutcomesTable, List<PredictionOutcome>>
  _predictionOutcomesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.predictionOutcomes,
        aliasName: 'model_predictions__id__prediction_outcomes__prediction_id',
      );

  $$PredictionOutcomesTableProcessedTableManager get predictionOutcomesRefs {
    final manager = $$PredictionOutcomesTableTableManager(
      $_db,
      $_db.predictionOutcomes,
    ).filter((f) => f.predictionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _predictionOutcomesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ModelPredictionsTableFilterComposer
    extends Composer<_$AppDatabase, $ModelPredictionsTable> {
  $$ModelPredictionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get predictionUuid => $composableBuilder(
    column: $table.predictionUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeframe => $composableBuilder(
    column: $table.timeframe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get generatedAtUtc => $composableBuilder(
    column: $table.generatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceDataTimestampUtc => $composableBuilder(
    column: $table.sourceDataTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get marketSnapshotRef => $composableBuilder(
    column: $table.marketSnapshotRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get featureSnapshotJson => $composableBuilder(
    column: $table.featureSnapshotJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelVersion => $composableBuilder(
    column: $table.modelVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get predictionHorizon => $composableBuilder(
    column: $table.predictionHorizon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get estimatedProbability => $composableBuilder(
    column: $table.estimatedProbability,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryCondition => $composableBuilder(
    column: $table.entryCondition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invalidationCondition => $composableBuilder(
    column: $table.invalidationCondition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expectedOutcome => $composableBuilder(
    column: $table.expectedOutcome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get decisionSummaryJson => $composableBuilder(
    column: $table.decisionSummaryJson,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> predictionOutcomesRefs(
    Expression<bool> Function($$PredictionOutcomesTableFilterComposer f) f,
  ) {
    final $$PredictionOutcomesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.predictionOutcomes,
      getReferencedColumn: (t) => t.predictionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PredictionOutcomesTableFilterComposer(
            $db: $db,
            $table: $db.predictionOutcomes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ModelPredictionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ModelPredictionsTable> {
  $$ModelPredictionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get predictionUuid => $composableBuilder(
    column: $table.predictionUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeframe => $composableBuilder(
    column: $table.timeframe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get generatedAtUtc => $composableBuilder(
    column: $table.generatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceDataTimestampUtc => $composableBuilder(
    column: $table.sourceDataTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get marketSnapshotRef => $composableBuilder(
    column: $table.marketSnapshotRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get featureSnapshotJson => $composableBuilder(
    column: $table.featureSnapshotJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelVersion => $composableBuilder(
    column: $table.modelVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get predictionHorizon => $composableBuilder(
    column: $table.predictionHorizon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get estimatedProbability => $composableBuilder(
    column: $table.estimatedProbability,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryCondition => $composableBuilder(
    column: $table.entryCondition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invalidationCondition => $composableBuilder(
    column: $table.invalidationCondition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expectedOutcome => $composableBuilder(
    column: $table.expectedOutcome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get decisionSummaryJson => $composableBuilder(
    column: $table.decisionSummaryJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ModelPredictionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ModelPredictionsTable> {
  $$ModelPredictionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get predictionUuid => $composableBuilder(
    column: $table.predictionUuid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => column,
  );

  GeneratedColumn<String> get timeframe =>
      $composableBuilder(column: $table.timeframe, builder: (column) => column);

  GeneratedColumn<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<int> get generatedAtUtc => $composableBuilder(
    column: $table.generatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sourceDataTimestampUtc => $composableBuilder(
    column: $table.sourceDataTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get marketSnapshotRef => $composableBuilder(
    column: $table.marketSnapshotRef,
    builder: (column) => column,
  );

  GeneratedColumn<String> get featureSnapshotJson => $composableBuilder(
    column: $table.featureSnapshotJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get modelVersion => $composableBuilder(
    column: $table.modelVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get predictionHorizon => $composableBuilder(
    column: $table.predictionHorizon,
    builder: (column) => column,
  );

  GeneratedColumn<double> get estimatedProbability => $composableBuilder(
    column: $table.estimatedProbability,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entryCondition => $composableBuilder(
    column: $table.entryCondition,
    builder: (column) => column,
  );

  GeneratedColumn<String> get invalidationCondition => $composableBuilder(
    column: $table.invalidationCondition,
    builder: (column) => column,
  );

  GeneratedColumn<String> get expectedOutcome => $composableBuilder(
    column: $table.expectedOutcome,
    builder: (column) => column,
  );

  GeneratedColumn<String> get decisionSummaryJson => $composableBuilder(
    column: $table.decisionSummaryJson,
    builder: (column) => column,
  );

  Expression<T> predictionOutcomesRefs<T extends Object>(
    Expression<T> Function($$PredictionOutcomesTableAnnotationComposer a) f,
  ) {
    final $$PredictionOutcomesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.predictionOutcomes,
          getReferencedColumn: (t) => t.predictionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PredictionOutcomesTableAnnotationComposer(
                $db: $db,
                $table: $db.predictionOutcomes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ModelPredictionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ModelPredictionsTable,
          ModelPrediction,
          $$ModelPredictionsTableFilterComposer,
          $$ModelPredictionsTableOrderingComposer,
          $$ModelPredictionsTableAnnotationComposer,
          $$ModelPredictionsTableCreateCompanionBuilder,
          $$ModelPredictionsTableUpdateCompanionBuilder,
          (ModelPrediction, $$ModelPredictionsTableReferences),
          ModelPrediction,
          PrefetchHooks Function({bool predictionOutcomesRefs})
        > {
  $$ModelPredictionsTableTableManager(
    _$AppDatabase db,
    $ModelPredictionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ModelPredictionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ModelPredictionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ModelPredictionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> predictionUuid = const Value.absent(),
                Value<String> instrumentSymbol = const Value.absent(),
                Value<String> timeframe = const Value.absent(),
                Value<String> direction = const Value.absent(),
                Value<int> generatedAtUtc = const Value.absent(),
                Value<int> sourceDataTimestampUtc = const Value.absent(),
                Value<String> marketSnapshotRef = const Value.absent(),
                Value<String> featureSnapshotJson = const Value.absent(),
                Value<String> modelVersion = const Value.absent(),
                Value<String> predictionHorizon = const Value.absent(),
                Value<double?> estimatedProbability = const Value.absent(),
                Value<String> entryCondition = const Value.absent(),
                Value<String> invalidationCondition = const Value.absent(),
                Value<String> expectedOutcome = const Value.absent(),
                Value<String> decisionSummaryJson = const Value.absent(),
              }) => ModelPredictionsCompanion(
                id: id,
                predictionUuid: predictionUuid,
                instrumentSymbol: instrumentSymbol,
                timeframe: timeframe,
                direction: direction,
                generatedAtUtc: generatedAtUtc,
                sourceDataTimestampUtc: sourceDataTimestampUtc,
                marketSnapshotRef: marketSnapshotRef,
                featureSnapshotJson: featureSnapshotJson,
                modelVersion: modelVersion,
                predictionHorizon: predictionHorizon,
                estimatedProbability: estimatedProbability,
                entryCondition: entryCondition,
                invalidationCondition: invalidationCondition,
                expectedOutcome: expectedOutcome,
                decisionSummaryJson: decisionSummaryJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String predictionUuid,
                required String instrumentSymbol,
                required String timeframe,
                required String direction,
                required int generatedAtUtc,
                required int sourceDataTimestampUtc,
                required String marketSnapshotRef,
                required String featureSnapshotJson,
                required String modelVersion,
                required String predictionHorizon,
                Value<double?> estimatedProbability = const Value.absent(),
                required String entryCondition,
                required String invalidationCondition,
                required String expectedOutcome,
                required String decisionSummaryJson,
              }) => ModelPredictionsCompanion.insert(
                id: id,
                predictionUuid: predictionUuid,
                instrumentSymbol: instrumentSymbol,
                timeframe: timeframe,
                direction: direction,
                generatedAtUtc: generatedAtUtc,
                sourceDataTimestampUtc: sourceDataTimestampUtc,
                marketSnapshotRef: marketSnapshotRef,
                featureSnapshotJson: featureSnapshotJson,
                modelVersion: modelVersion,
                predictionHorizon: predictionHorizon,
                estimatedProbability: estimatedProbability,
                entryCondition: entryCondition,
                invalidationCondition: invalidationCondition,
                expectedOutcome: expectedOutcome,
                decisionSummaryJson: decisionSummaryJson,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ModelPredictionsTable, ModelPrediction>(table),
                  $$ModelPredictionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({predictionOutcomesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (predictionOutcomesRefs) db.predictionOutcomes,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (predictionOutcomesRefs)
                    await $_getPrefetchedDataByColumns<
                      ModelPrediction,
                      $ModelPredictionsTable,
                      PredictionOutcome,
                      $PredictionOutcomesTable
                    >(
                      currentTable: table,
                      referencedTable: $$ModelPredictionsTableReferences
                          ._predictionOutcomesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ModelPredictionsTableReferences(
                            db,
                            table,
                            p0,
                          ).predictionOutcomesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'prediction_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ModelPredictionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ModelPredictionsTable,
      ModelPrediction,
      $$ModelPredictionsTableFilterComposer,
      $$ModelPredictionsTableOrderingComposer,
      $$ModelPredictionsTableAnnotationComposer,
      $$ModelPredictionsTableCreateCompanionBuilder,
      $$ModelPredictionsTableUpdateCompanionBuilder,
      (ModelPrediction, $$ModelPredictionsTableReferences),
      ModelPrediction,
      PrefetchHooks Function({bool predictionOutcomesRefs})
    >;
typedef $$PredictionOutcomesTableCreateCompanionBuilder =
    PredictionOutcomesCompanion Function({
      Value<int> id,
      required int predictionId,
      required String actualOutcome,
      Value<double?> realizedReturnPct,
      Value<double?> brierScore,
      Value<String?> marketRegimeAtEval,
      required int evaluatedAtUtc,
      Value<String?> notes,
    });
typedef $$PredictionOutcomesTableUpdateCompanionBuilder =
    PredictionOutcomesCompanion Function({
      Value<int> id,
      Value<int> predictionId,
      Value<String> actualOutcome,
      Value<double?> realizedReturnPct,
      Value<double?> brierScore,
      Value<String?> marketRegimeAtEval,
      Value<int> evaluatedAtUtc,
      Value<String?> notes,
    });

final class $$PredictionOutcomesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PredictionOutcomesTable,
          PredictionOutcome
        > {
  $$PredictionOutcomesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ModelPredictionsTable _predictionIdTable(_$AppDatabase db) => db
      .modelPredictions
      .createAlias('prediction_outcomes__prediction_id__model_predictions__id');

  $$ModelPredictionsTableProcessedTableManager get predictionId {
    final $_column = $_itemColumn<int>('prediction_id')!;

    final manager = $$ModelPredictionsTableTableManager(
      $_db,
      $_db.modelPredictions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_predictionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PredictionOutcomesTableFilterComposer
    extends Composer<_$AppDatabase, $PredictionOutcomesTable> {
  $$PredictionOutcomesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualOutcome => $composableBuilder(
    column: $table.actualOutcome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get realizedReturnPct => $composableBuilder(
    column: $table.realizedReturnPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get brierScore => $composableBuilder(
    column: $table.brierScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get marketRegimeAtEval => $composableBuilder(
    column: $table.marketRegimeAtEval,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get evaluatedAtUtc => $composableBuilder(
    column: $table.evaluatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$ModelPredictionsTableFilterComposer get predictionId {
    final $$ModelPredictionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.predictionId,
      referencedTable: $db.modelPredictions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModelPredictionsTableFilterComposer(
            $db: $db,
            $table: $db.modelPredictions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PredictionOutcomesTableOrderingComposer
    extends Composer<_$AppDatabase, $PredictionOutcomesTable> {
  $$PredictionOutcomesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualOutcome => $composableBuilder(
    column: $table.actualOutcome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get realizedReturnPct => $composableBuilder(
    column: $table.realizedReturnPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get brierScore => $composableBuilder(
    column: $table.brierScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get marketRegimeAtEval => $composableBuilder(
    column: $table.marketRegimeAtEval,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get evaluatedAtUtc => $composableBuilder(
    column: $table.evaluatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$ModelPredictionsTableOrderingComposer get predictionId {
    final $$ModelPredictionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.predictionId,
      referencedTable: $db.modelPredictions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModelPredictionsTableOrderingComposer(
            $db: $db,
            $table: $db.modelPredictions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PredictionOutcomesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PredictionOutcomesTable> {
  $$PredictionOutcomesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get actualOutcome => $composableBuilder(
    column: $table.actualOutcome,
    builder: (column) => column,
  );

  GeneratedColumn<double> get realizedReturnPct => $composableBuilder(
    column: $table.realizedReturnPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get brierScore => $composableBuilder(
    column: $table.brierScore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get marketRegimeAtEval => $composableBuilder(
    column: $table.marketRegimeAtEval,
    builder: (column) => column,
  );

  GeneratedColumn<int> get evaluatedAtUtc => $composableBuilder(
    column: $table.evaluatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$ModelPredictionsTableAnnotationComposer get predictionId {
    final $$ModelPredictionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.predictionId,
      referencedTable: $db.modelPredictions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModelPredictionsTableAnnotationComposer(
            $db: $db,
            $table: $db.modelPredictions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PredictionOutcomesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PredictionOutcomesTable,
          PredictionOutcome,
          $$PredictionOutcomesTableFilterComposer,
          $$PredictionOutcomesTableOrderingComposer,
          $$PredictionOutcomesTableAnnotationComposer,
          $$PredictionOutcomesTableCreateCompanionBuilder,
          $$PredictionOutcomesTableUpdateCompanionBuilder,
          (PredictionOutcome, $$PredictionOutcomesTableReferences),
          PredictionOutcome,
          PrefetchHooks Function({bool predictionId})
        > {
  $$PredictionOutcomesTableTableManager(
    _$AppDatabase db,
    $PredictionOutcomesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PredictionOutcomesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PredictionOutcomesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PredictionOutcomesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> predictionId = const Value.absent(),
                Value<String> actualOutcome = const Value.absent(),
                Value<double?> realizedReturnPct = const Value.absent(),
                Value<double?> brierScore = const Value.absent(),
                Value<String?> marketRegimeAtEval = const Value.absent(),
                Value<int> evaluatedAtUtc = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => PredictionOutcomesCompanion(
                id: id,
                predictionId: predictionId,
                actualOutcome: actualOutcome,
                realizedReturnPct: realizedReturnPct,
                brierScore: brierScore,
                marketRegimeAtEval: marketRegimeAtEval,
                evaluatedAtUtc: evaluatedAtUtc,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int predictionId,
                required String actualOutcome,
                Value<double?> realizedReturnPct = const Value.absent(),
                Value<double?> brierScore = const Value.absent(),
                Value<String?> marketRegimeAtEval = const Value.absent(),
                required int evaluatedAtUtc,
                Value<String?> notes = const Value.absent(),
              }) => PredictionOutcomesCompanion.insert(
                id: id,
                predictionId: predictionId,
                actualOutcome: actualOutcome,
                realizedReturnPct: realizedReturnPct,
                brierScore: brierScore,
                marketRegimeAtEval: marketRegimeAtEval,
                evaluatedAtUtc: evaluatedAtUtc,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PredictionOutcomesTable, PredictionOutcome>(
                    table,
                  ),
                  $$PredictionOutcomesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({predictionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (predictionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.predictionId,
                        referencedTable: $$PredictionOutcomesTableReferences
                            ._predictionIdTable(db),
                        referencedColumn: $$PredictionOutcomesTableReferences
                            ._predictionIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PredictionOutcomesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PredictionOutcomesTable,
      PredictionOutcome,
      $$PredictionOutcomesTableFilterComposer,
      $$PredictionOutcomesTableOrderingComposer,
      $$PredictionOutcomesTableAnnotationComposer,
      $$PredictionOutcomesTableCreateCompanionBuilder,
      $$PredictionOutcomesTableUpdateCompanionBuilder,
      (PredictionOutcome, $$PredictionOutcomesTableReferences),
      PredictionOutcome,
      PrefetchHooks Function({bool predictionId})
    >;
typedef $$PaperTradingPositionsTableCreateCompanionBuilder =
    PaperTradingPositionsCompanion Function({
      Value<int> id,
      required String instrumentSymbol,
      required String exchangeCode,
      required String side,
      required double quantity,
      required double entryPrice,
      Value<double?> stopLoss,
      Value<double?> targetPrice,
      Value<double?> exitPrice,
      Value<double> totalCharges,
      Value<double?> realizedPnl,
      required String status,
      required int openedAtUtc,
      Value<int?> closedAtUtc,
      Value<String?> notes,
    });
typedef $$PaperTradingPositionsTableUpdateCompanionBuilder =
    PaperTradingPositionsCompanion Function({
      Value<int> id,
      Value<String> instrumentSymbol,
      Value<String> exchangeCode,
      Value<String> side,
      Value<double> quantity,
      Value<double> entryPrice,
      Value<double?> stopLoss,
      Value<double?> targetPrice,
      Value<double?> exitPrice,
      Value<double> totalCharges,
      Value<double?> realizedPnl,
      Value<String> status,
      Value<int> openedAtUtc,
      Value<int?> closedAtUtc,
      Value<String?> notes,
    });

final class $$PaperTradingPositionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PaperTradingPositionsTable,
          PaperTradingPosition
        > {
  $$PaperTradingPositionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$PaperTradingOrdersTable, List<PaperTradingOrder>>
  _paperTradingOrdersRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.paperTradingOrders,
        aliasName:
            'paper_trading_positions__id__paper_trading_orders__position_id',
      );

  $$PaperTradingOrdersTableProcessedTableManager get paperTradingOrdersRefs {
    final manager = $$PaperTradingOrdersTableTableManager(
      $_db,
      $_db.paperTradingOrders,
    ).filter((f) => f.positionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _paperTradingOrdersRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TradingJournalTable, List<TradingJournalData>>
  _tradingJournalRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.tradingJournal,
    aliasName: 'paper_trading_positions__id__trading_journal__position_id',
  );

  $$TradingJournalTableProcessedTableManager get tradingJournalRefs {
    final manager = $$TradingJournalTableTableManager(
      $_db,
      $_db.tradingJournal,
    ).filter((f) => f.positionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_tradingJournalRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PaperTradingPositionsTableFilterComposer
    extends Composer<_$AppDatabase, $PaperTradingPositionsTable> {
  $$PaperTradingPositionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exchangeCode => $composableBuilder(
    column: $table.exchangeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get entryPrice => $composableBuilder(
    column: $table.entryPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stopLoss => $composableBuilder(
    column: $table.stopLoss,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetPrice => $composableBuilder(
    column: $table.targetPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get exitPrice => $composableBuilder(
    column: $table.exitPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalCharges => $composableBuilder(
    column: $table.totalCharges,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get realizedPnl => $composableBuilder(
    column: $table.realizedPnl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get openedAtUtc => $composableBuilder(
    column: $table.openedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get closedAtUtc => $composableBuilder(
    column: $table.closedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> paperTradingOrdersRefs(
    Expression<bool> Function($$PaperTradingOrdersTableFilterComposer f) f,
  ) {
    final $$PaperTradingOrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.paperTradingOrders,
      getReferencedColumn: (t) => t.positionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaperTradingOrdersTableFilterComposer(
            $db: $db,
            $table: $db.paperTradingOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tradingJournalRefs(
    Expression<bool> Function($$TradingJournalTableFilterComposer f) f,
  ) {
    final $$TradingJournalTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tradingJournal,
      getReferencedColumn: (t) => t.positionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TradingJournalTableFilterComposer(
            $db: $db,
            $table: $db.tradingJournal,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PaperTradingPositionsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaperTradingPositionsTable> {
  $$PaperTradingPositionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exchangeCode => $composableBuilder(
    column: $table.exchangeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get entryPrice => $composableBuilder(
    column: $table.entryPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stopLoss => $composableBuilder(
    column: $table.stopLoss,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetPrice => $composableBuilder(
    column: $table.targetPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get exitPrice => $composableBuilder(
    column: $table.exitPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalCharges => $composableBuilder(
    column: $table.totalCharges,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get realizedPnl => $composableBuilder(
    column: $table.realizedPnl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get openedAtUtc => $composableBuilder(
    column: $table.openedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get closedAtUtc => $composableBuilder(
    column: $table.closedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PaperTradingPositionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaperTradingPositionsTable> {
  $$PaperTradingPositionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => column,
  );

  GeneratedColumn<String> get exchangeCode => $composableBuilder(
    column: $table.exchangeCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get side =>
      $composableBuilder(column: $table.side, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get entryPrice => $composableBuilder(
    column: $table.entryPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get stopLoss =>
      $composableBuilder(column: $table.stopLoss, builder: (column) => column);

  GeneratedColumn<double> get targetPrice => $composableBuilder(
    column: $table.targetPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get exitPrice =>
      $composableBuilder(column: $table.exitPrice, builder: (column) => column);

  GeneratedColumn<double> get totalCharges => $composableBuilder(
    column: $table.totalCharges,
    builder: (column) => column,
  );

  GeneratedColumn<double> get realizedPnl => $composableBuilder(
    column: $table.realizedPnl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get openedAtUtc => $composableBuilder(
    column: $table.openedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get closedAtUtc => $composableBuilder(
    column: $table.closedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  Expression<T> paperTradingOrdersRefs<T extends Object>(
    Expression<T> Function($$PaperTradingOrdersTableAnnotationComposer a) f,
  ) {
    final $$PaperTradingOrdersTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.paperTradingOrders,
          getReferencedColumn: (t) => t.positionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PaperTradingOrdersTableAnnotationComposer(
                $db: $db,
                $table: $db.paperTradingOrders,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> tradingJournalRefs<T extends Object>(
    Expression<T> Function($$TradingJournalTableAnnotationComposer a) f,
  ) {
    final $$TradingJournalTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tradingJournal,
      getReferencedColumn: (t) => t.positionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TradingJournalTableAnnotationComposer(
            $db: $db,
            $table: $db.tradingJournal,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PaperTradingPositionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaperTradingPositionsTable,
          PaperTradingPosition,
          $$PaperTradingPositionsTableFilterComposer,
          $$PaperTradingPositionsTableOrderingComposer,
          $$PaperTradingPositionsTableAnnotationComposer,
          $$PaperTradingPositionsTableCreateCompanionBuilder,
          $$PaperTradingPositionsTableUpdateCompanionBuilder,
          (PaperTradingPosition, $$PaperTradingPositionsTableReferences),
          PaperTradingPosition,
          PrefetchHooks Function({
            bool paperTradingOrdersRefs,
            bool tradingJournalRefs,
          })
        > {
  $$PaperTradingPositionsTableTableManager(
    _$AppDatabase db,
    $PaperTradingPositionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaperTradingPositionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PaperTradingPositionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PaperTradingPositionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> instrumentSymbol = const Value.absent(),
                Value<String> exchangeCode = const Value.absent(),
                Value<String> side = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<double> entryPrice = const Value.absent(),
                Value<double?> stopLoss = const Value.absent(),
                Value<double?> targetPrice = const Value.absent(),
                Value<double?> exitPrice = const Value.absent(),
                Value<double> totalCharges = const Value.absent(),
                Value<double?> realizedPnl = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> openedAtUtc = const Value.absent(),
                Value<int?> closedAtUtc = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => PaperTradingPositionsCompanion(
                id: id,
                instrumentSymbol: instrumentSymbol,
                exchangeCode: exchangeCode,
                side: side,
                quantity: quantity,
                entryPrice: entryPrice,
                stopLoss: stopLoss,
                targetPrice: targetPrice,
                exitPrice: exitPrice,
                totalCharges: totalCharges,
                realizedPnl: realizedPnl,
                status: status,
                openedAtUtc: openedAtUtc,
                closedAtUtc: closedAtUtc,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String instrumentSymbol,
                required String exchangeCode,
                required String side,
                required double quantity,
                required double entryPrice,
                Value<double?> stopLoss = const Value.absent(),
                Value<double?> targetPrice = const Value.absent(),
                Value<double?> exitPrice = const Value.absent(),
                Value<double> totalCharges = const Value.absent(),
                Value<double?> realizedPnl = const Value.absent(),
                required String status,
                required int openedAtUtc,
                Value<int?> closedAtUtc = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => PaperTradingPositionsCompanion.insert(
                id: id,
                instrumentSymbol: instrumentSymbol,
                exchangeCode: exchangeCode,
                side: side,
                quantity: quantity,
                entryPrice: entryPrice,
                stopLoss: stopLoss,
                targetPrice: targetPrice,
                exitPrice: exitPrice,
                totalCharges: totalCharges,
                realizedPnl: realizedPnl,
                status: status,
                openedAtUtc: openedAtUtc,
                closedAtUtc: closedAtUtc,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $PaperTradingPositionsTable,
                    PaperTradingPosition
                  >(table),
                  $$PaperTradingPositionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({paperTradingOrdersRefs = false, tradingJournalRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (paperTradingOrdersRefs) db.paperTradingOrders,
                    if (tradingJournalRefs) db.tradingJournal,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (paperTradingOrdersRefs)
                        await $_getPrefetchedDataByColumns<
                          PaperTradingPosition,
                          $PaperTradingPositionsTable,
                          PaperTradingOrder,
                          $PaperTradingOrdersTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$PaperTradingPositionsTableReferences
                                  ._paperTradingOrdersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PaperTradingPositionsTableReferences(
                                db,
                                table,
                                p0,
                              ).paperTradingOrdersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'position_id',
                          typedResults: items,
                        ),
                      if (tradingJournalRefs)
                        await $_getPrefetchedDataByColumns<
                          PaperTradingPosition,
                          $PaperTradingPositionsTable,
                          TradingJournalData,
                          $TradingJournalTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$PaperTradingPositionsTableReferences
                                  ._tradingJournalRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PaperTradingPositionsTableReferences(
                                db,
                                table,
                                p0,
                              ).tradingJournalRefs,
                          currentColumn: 'id',
                          referencedColumn: 'position_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PaperTradingPositionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaperTradingPositionsTable,
      PaperTradingPosition,
      $$PaperTradingPositionsTableFilterComposer,
      $$PaperTradingPositionsTableOrderingComposer,
      $$PaperTradingPositionsTableAnnotationComposer,
      $$PaperTradingPositionsTableCreateCompanionBuilder,
      $$PaperTradingPositionsTableUpdateCompanionBuilder,
      (PaperTradingPosition, $$PaperTradingPositionsTableReferences),
      PaperTradingPosition,
      PrefetchHooks Function({
        bool paperTradingOrdersRefs,
        bool tradingJournalRefs,
      })
    >;
typedef $$PaperTradingOrdersTableCreateCompanionBuilder =
    PaperTradingOrdersCompanion Function({
      Value<int> id,
      Value<int?> positionId,
      required String instrumentSymbol,
      required String side,
      required String orderType,
      required double quantity,
      required double price,
      Value<double> charges,
      required String status,
      required int createdAtUtc,
    });
typedef $$PaperTradingOrdersTableUpdateCompanionBuilder =
    PaperTradingOrdersCompanion Function({
      Value<int> id,
      Value<int?> positionId,
      Value<String> instrumentSymbol,
      Value<String> side,
      Value<String> orderType,
      Value<double> quantity,
      Value<double> price,
      Value<double> charges,
      Value<String> status,
      Value<int> createdAtUtc,
    });

final class $$PaperTradingOrdersTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PaperTradingOrdersTable,
          PaperTradingOrder
        > {
  $$PaperTradingOrdersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PaperTradingPositionsTable _positionIdTable(_$AppDatabase db) =>
      db.paperTradingPositions.createAlias(
        'paper_trading_orders__position_id__paper_trading_positions__id',
      );

  $$PaperTradingPositionsTableProcessedTableManager? get positionId {
    final $_column = $_itemColumn<int>('position_id');
    if ($_column == null) return null;
    final manager = $$PaperTradingPositionsTableTableManager(
      $_db,
      $_db.paperTradingPositions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_positionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PaperTradingOrdersTableFilterComposer
    extends Composer<_$AppDatabase, $PaperTradingOrdersTable> {
  $$PaperTradingOrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orderType => $composableBuilder(
    column: $table.orderType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get charges => $composableBuilder(
    column: $table.charges,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$PaperTradingPositionsTableFilterComposer get positionId {
    final $$PaperTradingPositionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.positionId,
          referencedTable: $db.paperTradingPositions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PaperTradingPositionsTableFilterComposer(
                $db: $db,
                $table: $db.paperTradingPositions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PaperTradingOrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $PaperTradingOrdersTable> {
  $$PaperTradingOrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orderType => $composableBuilder(
    column: $table.orderType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get charges => $composableBuilder(
    column: $table.charges,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$PaperTradingPositionsTableOrderingComposer get positionId {
    final $$PaperTradingPositionsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.positionId,
          referencedTable: $db.paperTradingPositions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PaperTradingPositionsTableOrderingComposer(
                $db: $db,
                $table: $db.paperTradingPositions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PaperTradingOrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaperTradingOrdersTable> {
  $$PaperTradingOrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => column,
  );

  GeneratedColumn<String> get side =>
      $composableBuilder(column: $table.side, builder: (column) => column);

  GeneratedColumn<String> get orderType =>
      $composableBuilder(column: $table.orderType, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<double> get charges =>
      $composableBuilder(column: $table.charges, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  $$PaperTradingPositionsTableAnnotationComposer get positionId {
    final $$PaperTradingPositionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.positionId,
          referencedTable: $db.paperTradingPositions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PaperTradingPositionsTableAnnotationComposer(
                $db: $db,
                $table: $db.paperTradingPositions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PaperTradingOrdersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaperTradingOrdersTable,
          PaperTradingOrder,
          $$PaperTradingOrdersTableFilterComposer,
          $$PaperTradingOrdersTableOrderingComposer,
          $$PaperTradingOrdersTableAnnotationComposer,
          $$PaperTradingOrdersTableCreateCompanionBuilder,
          $$PaperTradingOrdersTableUpdateCompanionBuilder,
          (PaperTradingOrder, $$PaperTradingOrdersTableReferences),
          PaperTradingOrder,
          PrefetchHooks Function({bool positionId})
        > {
  $$PaperTradingOrdersTableTableManager(
    _$AppDatabase db,
    $PaperTradingOrdersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaperTradingOrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaperTradingOrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaperTradingOrdersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> positionId = const Value.absent(),
                Value<String> instrumentSymbol = const Value.absent(),
                Value<String> side = const Value.absent(),
                Value<String> orderType = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<double> price = const Value.absent(),
                Value<double> charges = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
              }) => PaperTradingOrdersCompanion(
                id: id,
                positionId: positionId,
                instrumentSymbol: instrumentSymbol,
                side: side,
                orderType: orderType,
                quantity: quantity,
                price: price,
                charges: charges,
                status: status,
                createdAtUtc: createdAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> positionId = const Value.absent(),
                required String instrumentSymbol,
                required String side,
                required String orderType,
                required double quantity,
                required double price,
                Value<double> charges = const Value.absent(),
                required String status,
                required int createdAtUtc,
              }) => PaperTradingOrdersCompanion.insert(
                id: id,
                positionId: positionId,
                instrumentSymbol: instrumentSymbol,
                side: side,
                orderType: orderType,
                quantity: quantity,
                price: price,
                charges: charges,
                status: status,
                createdAtUtc: createdAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PaperTradingOrdersTable, PaperTradingOrder>(
                    table,
                  ),
                  $$PaperTradingOrdersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({positionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (positionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.positionId,
                        referencedTable: $$PaperTradingOrdersTableReferences
                            ._positionIdTable(db),
                        referencedColumn: $$PaperTradingOrdersTableReferences
                            ._positionIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PaperTradingOrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaperTradingOrdersTable,
      PaperTradingOrder,
      $$PaperTradingOrdersTableFilterComposer,
      $$PaperTradingOrdersTableOrderingComposer,
      $$PaperTradingOrdersTableAnnotationComposer,
      $$PaperTradingOrdersTableCreateCompanionBuilder,
      $$PaperTradingOrdersTableUpdateCompanionBuilder,
      (PaperTradingOrder, $$PaperTradingOrdersTableReferences),
      PaperTradingOrder,
      PrefetchHooks Function({bool positionId})
    >;
typedef $$TradingJournalTableCreateCompanionBuilder =
    TradingJournalCompanion Function({
      Value<int> id,
      Value<int?> positionId,
      required String title,
      required String setupType,
      required String notes,
      Value<String?> emotionsOrDiscipline,
      required int createdAtUtc,
    });
typedef $$TradingJournalTableUpdateCompanionBuilder =
    TradingJournalCompanion Function({
      Value<int> id,
      Value<int?> positionId,
      Value<String> title,
      Value<String> setupType,
      Value<String> notes,
      Value<String?> emotionsOrDiscipline,
      Value<int> createdAtUtc,
    });

final class $$TradingJournalTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TradingJournalTable,
          TradingJournalData
        > {
  $$TradingJournalTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PaperTradingPositionsTable _positionIdTable(_$AppDatabase db) => db
      .paperTradingPositions
      .createAlias('trading_journal__position_id__paper_trading_positions__id');

  $$PaperTradingPositionsTableProcessedTableManager? get positionId {
    final $_column = $_itemColumn<int>('position_id');
    if ($_column == null) return null;
    final manager = $$PaperTradingPositionsTableTableManager(
      $_db,
      $_db.paperTradingPositions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_positionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TradingJournalTableFilterComposer
    extends Composer<_$AppDatabase, $TradingJournalTable> {
  $$TradingJournalTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setupType => $composableBuilder(
    column: $table.setupType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emotionsOrDiscipline => $composableBuilder(
    column: $table.emotionsOrDiscipline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$PaperTradingPositionsTableFilterComposer get positionId {
    final $$PaperTradingPositionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.positionId,
          referencedTable: $db.paperTradingPositions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PaperTradingPositionsTableFilterComposer(
                $db: $db,
                $table: $db.paperTradingPositions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$TradingJournalTableOrderingComposer
    extends Composer<_$AppDatabase, $TradingJournalTable> {
  $$TradingJournalTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setupType => $composableBuilder(
    column: $table.setupType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emotionsOrDiscipline => $composableBuilder(
    column: $table.emotionsOrDiscipline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$PaperTradingPositionsTableOrderingComposer get positionId {
    final $$PaperTradingPositionsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.positionId,
          referencedTable: $db.paperTradingPositions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PaperTradingPositionsTableOrderingComposer(
                $db: $db,
                $table: $db.paperTradingPositions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$TradingJournalTableAnnotationComposer
    extends Composer<_$AppDatabase, $TradingJournalTable> {
  $$TradingJournalTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get setupType =>
      $composableBuilder(column: $table.setupType, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get emotionsOrDiscipline => $composableBuilder(
    column: $table.emotionsOrDiscipline,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  $$PaperTradingPositionsTableAnnotationComposer get positionId {
    final $$PaperTradingPositionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.positionId,
          referencedTable: $db.paperTradingPositions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PaperTradingPositionsTableAnnotationComposer(
                $db: $db,
                $table: $db.paperTradingPositions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$TradingJournalTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TradingJournalTable,
          TradingJournalData,
          $$TradingJournalTableFilterComposer,
          $$TradingJournalTableOrderingComposer,
          $$TradingJournalTableAnnotationComposer,
          $$TradingJournalTableCreateCompanionBuilder,
          $$TradingJournalTableUpdateCompanionBuilder,
          (TradingJournalData, $$TradingJournalTableReferences),
          TradingJournalData,
          PrefetchHooks Function({bool positionId})
        > {
  $$TradingJournalTableTableManager(
    _$AppDatabase db,
    $TradingJournalTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TradingJournalTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TradingJournalTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TradingJournalTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> positionId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> setupType = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String?> emotionsOrDiscipline = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
              }) => TradingJournalCompanion(
                id: id,
                positionId: positionId,
                title: title,
                setupType: setupType,
                notes: notes,
                emotionsOrDiscipline: emotionsOrDiscipline,
                createdAtUtc: createdAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> positionId = const Value.absent(),
                required String title,
                required String setupType,
                required String notes,
                Value<String?> emotionsOrDiscipline = const Value.absent(),
                required int createdAtUtc,
              }) => TradingJournalCompanion.insert(
                id: id,
                positionId: positionId,
                title: title,
                setupType: setupType,
                notes: notes,
                emotionsOrDiscipline: emotionsOrDiscipline,
                createdAtUtc: createdAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TradingJournalTable, TradingJournalData>(table),
                  $$TradingJournalTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({positionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (positionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.positionId,
                        referencedTable: $$TradingJournalTableReferences
                            ._positionIdTable(db),
                        referencedColumn: $$TradingJournalTableReferences
                            ._positionIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TradingJournalTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TradingJournalTable,
      TradingJournalData,
      $$TradingJournalTableFilterComposer,
      $$TradingJournalTableOrderingComposer,
      $$TradingJournalTableAnnotationComposer,
      $$TradingJournalTableCreateCompanionBuilder,
      $$TradingJournalTableUpdateCompanionBuilder,
      (TradingJournalData, $$TradingJournalTableReferences),
      TradingJournalData,
      PrefetchHooks Function({bool positionId})
    >;
typedef $$BacktestingResultsTableCreateCompanionBuilder =
    BacktestingResultsCompanion Function({
      Value<int> id,
      required String strategyName,
      required String instrumentSymbol,
      required String timeframe,
      required int startTimestampUtc,
      required int endTimestampUtc,
      Value<bool> isWalkForward,
      required int totalTrades,
      required int winningTrades,
      required int losingTrades,
      required double winRate,
      required double netReturnPct,
      required double grossReturnPct,
      Value<double?> profitFactor,
      Value<double?> expectancy,
      required double maxDrawdownPct,
      Value<double?> sharpeRatio,
      Value<double?> sortinoRatio,
      required String equityCurveJson,
      required String parametersJson,
      required int executedAtUtc,
    });
typedef $$BacktestingResultsTableUpdateCompanionBuilder =
    BacktestingResultsCompanion Function({
      Value<int> id,
      Value<String> strategyName,
      Value<String> instrumentSymbol,
      Value<String> timeframe,
      Value<int> startTimestampUtc,
      Value<int> endTimestampUtc,
      Value<bool> isWalkForward,
      Value<int> totalTrades,
      Value<int> winningTrades,
      Value<int> losingTrades,
      Value<double> winRate,
      Value<double> netReturnPct,
      Value<double> grossReturnPct,
      Value<double?> profitFactor,
      Value<double?> expectancy,
      Value<double> maxDrawdownPct,
      Value<double?> sharpeRatio,
      Value<double?> sortinoRatio,
      Value<String> equityCurveJson,
      Value<String> parametersJson,
      Value<int> executedAtUtc,
    });

class $$BacktestingResultsTableFilterComposer
    extends Composer<_$AppDatabase, $BacktestingResultsTable> {
  $$BacktestingResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get strategyName => $composableBuilder(
    column: $table.strategyName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeframe => $composableBuilder(
    column: $table.timeframe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startTimestampUtc => $composableBuilder(
    column: $table.startTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endTimestampUtc => $composableBuilder(
    column: $table.endTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isWalkForward => $composableBuilder(
    column: $table.isWalkForward,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalTrades => $composableBuilder(
    column: $table.totalTrades,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get winningTrades => $composableBuilder(
    column: $table.winningTrades,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get losingTrades => $composableBuilder(
    column: $table.losingTrades,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get winRate => $composableBuilder(
    column: $table.winRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get netReturnPct => $composableBuilder(
    column: $table.netReturnPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get grossReturnPct => $composableBuilder(
    column: $table.grossReturnPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get profitFactor => $composableBuilder(
    column: $table.profitFactor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get expectancy => $composableBuilder(
    column: $table.expectancy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxDrawdownPct => $composableBuilder(
    column: $table.maxDrawdownPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sharpeRatio => $composableBuilder(
    column: $table.sharpeRatio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sortinoRatio => $composableBuilder(
    column: $table.sortinoRatio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get equityCurveJson => $composableBuilder(
    column: $table.equityCurveJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parametersJson => $composableBuilder(
    column: $table.parametersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get executedAtUtc => $composableBuilder(
    column: $table.executedAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BacktestingResultsTableOrderingComposer
    extends Composer<_$AppDatabase, $BacktestingResultsTable> {
  $$BacktestingResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get strategyName => $composableBuilder(
    column: $table.strategyName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeframe => $composableBuilder(
    column: $table.timeframe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startTimestampUtc => $composableBuilder(
    column: $table.startTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endTimestampUtc => $composableBuilder(
    column: $table.endTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isWalkForward => $composableBuilder(
    column: $table.isWalkForward,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalTrades => $composableBuilder(
    column: $table.totalTrades,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get winningTrades => $composableBuilder(
    column: $table.winningTrades,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get losingTrades => $composableBuilder(
    column: $table.losingTrades,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get winRate => $composableBuilder(
    column: $table.winRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get netReturnPct => $composableBuilder(
    column: $table.netReturnPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get grossReturnPct => $composableBuilder(
    column: $table.grossReturnPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get profitFactor => $composableBuilder(
    column: $table.profitFactor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get expectancy => $composableBuilder(
    column: $table.expectancy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxDrawdownPct => $composableBuilder(
    column: $table.maxDrawdownPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sharpeRatio => $composableBuilder(
    column: $table.sharpeRatio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sortinoRatio => $composableBuilder(
    column: $table.sortinoRatio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equityCurveJson => $composableBuilder(
    column: $table.equityCurveJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parametersJson => $composableBuilder(
    column: $table.parametersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get executedAtUtc => $composableBuilder(
    column: $table.executedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BacktestingResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BacktestingResultsTable> {
  $$BacktestingResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get strategyName => $composableBuilder(
    column: $table.strategyName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => column,
  );

  GeneratedColumn<String> get timeframe =>
      $composableBuilder(column: $table.timeframe, builder: (column) => column);

  GeneratedColumn<int> get startTimestampUtc => $composableBuilder(
    column: $table.startTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endTimestampUtc => $composableBuilder(
    column: $table.endTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isWalkForward => $composableBuilder(
    column: $table.isWalkForward,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalTrades => $composableBuilder(
    column: $table.totalTrades,
    builder: (column) => column,
  );

  GeneratedColumn<int> get winningTrades => $composableBuilder(
    column: $table.winningTrades,
    builder: (column) => column,
  );

  GeneratedColumn<int> get losingTrades => $composableBuilder(
    column: $table.losingTrades,
    builder: (column) => column,
  );

  GeneratedColumn<double> get winRate =>
      $composableBuilder(column: $table.winRate, builder: (column) => column);

  GeneratedColumn<double> get netReturnPct => $composableBuilder(
    column: $table.netReturnPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get grossReturnPct => $composableBuilder(
    column: $table.grossReturnPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get profitFactor => $composableBuilder(
    column: $table.profitFactor,
    builder: (column) => column,
  );

  GeneratedColumn<double> get expectancy => $composableBuilder(
    column: $table.expectancy,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxDrawdownPct => $composableBuilder(
    column: $table.maxDrawdownPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sharpeRatio => $composableBuilder(
    column: $table.sharpeRatio,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sortinoRatio => $composableBuilder(
    column: $table.sortinoRatio,
    builder: (column) => column,
  );

  GeneratedColumn<String> get equityCurveJson => $composableBuilder(
    column: $table.equityCurveJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parametersJson => $composableBuilder(
    column: $table.parametersJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get executedAtUtc => $composableBuilder(
    column: $table.executedAtUtc,
    builder: (column) => column,
  );
}

class $$BacktestingResultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BacktestingResultsTable,
          BacktestingResult,
          $$BacktestingResultsTableFilterComposer,
          $$BacktestingResultsTableOrderingComposer,
          $$BacktestingResultsTableAnnotationComposer,
          $$BacktestingResultsTableCreateCompanionBuilder,
          $$BacktestingResultsTableUpdateCompanionBuilder,
          (
            BacktestingResult,
            BaseReferences<
              _$AppDatabase,
              $BacktestingResultsTable,
              BacktestingResult
            >,
          ),
          BacktestingResult,
          PrefetchHooks Function()
        > {
  $$BacktestingResultsTableTableManager(
    _$AppDatabase db,
    $BacktestingResultsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BacktestingResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BacktestingResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BacktestingResultsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> strategyName = const Value.absent(),
                Value<String> instrumentSymbol = const Value.absent(),
                Value<String> timeframe = const Value.absent(),
                Value<int> startTimestampUtc = const Value.absent(),
                Value<int> endTimestampUtc = const Value.absent(),
                Value<bool> isWalkForward = const Value.absent(),
                Value<int> totalTrades = const Value.absent(),
                Value<int> winningTrades = const Value.absent(),
                Value<int> losingTrades = const Value.absent(),
                Value<double> winRate = const Value.absent(),
                Value<double> netReturnPct = const Value.absent(),
                Value<double> grossReturnPct = const Value.absent(),
                Value<double?> profitFactor = const Value.absent(),
                Value<double?> expectancy = const Value.absent(),
                Value<double> maxDrawdownPct = const Value.absent(),
                Value<double?> sharpeRatio = const Value.absent(),
                Value<double?> sortinoRatio = const Value.absent(),
                Value<String> equityCurveJson = const Value.absent(),
                Value<String> parametersJson = const Value.absent(),
                Value<int> executedAtUtc = const Value.absent(),
              }) => BacktestingResultsCompanion(
                id: id,
                strategyName: strategyName,
                instrumentSymbol: instrumentSymbol,
                timeframe: timeframe,
                startTimestampUtc: startTimestampUtc,
                endTimestampUtc: endTimestampUtc,
                isWalkForward: isWalkForward,
                totalTrades: totalTrades,
                winningTrades: winningTrades,
                losingTrades: losingTrades,
                winRate: winRate,
                netReturnPct: netReturnPct,
                grossReturnPct: grossReturnPct,
                profitFactor: profitFactor,
                expectancy: expectancy,
                maxDrawdownPct: maxDrawdownPct,
                sharpeRatio: sharpeRatio,
                sortinoRatio: sortinoRatio,
                equityCurveJson: equityCurveJson,
                parametersJson: parametersJson,
                executedAtUtc: executedAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String strategyName,
                required String instrumentSymbol,
                required String timeframe,
                required int startTimestampUtc,
                required int endTimestampUtc,
                Value<bool> isWalkForward = const Value.absent(),
                required int totalTrades,
                required int winningTrades,
                required int losingTrades,
                required double winRate,
                required double netReturnPct,
                required double grossReturnPct,
                Value<double?> profitFactor = const Value.absent(),
                Value<double?> expectancy = const Value.absent(),
                required double maxDrawdownPct,
                Value<double?> sharpeRatio = const Value.absent(),
                Value<double?> sortinoRatio = const Value.absent(),
                required String equityCurveJson,
                required String parametersJson,
                required int executedAtUtc,
              }) => BacktestingResultsCompanion.insert(
                id: id,
                strategyName: strategyName,
                instrumentSymbol: instrumentSymbol,
                timeframe: timeframe,
                startTimestampUtc: startTimestampUtc,
                endTimestampUtc: endTimestampUtc,
                isWalkForward: isWalkForward,
                totalTrades: totalTrades,
                winningTrades: winningTrades,
                losingTrades: losingTrades,
                winRate: winRate,
                netReturnPct: netReturnPct,
                grossReturnPct: grossReturnPct,
                profitFactor: profitFactor,
                expectancy: expectancy,
                maxDrawdownPct: maxDrawdownPct,
                sharpeRatio: sharpeRatio,
                sortinoRatio: sortinoRatio,
                equityCurveJson: equityCurveJson,
                parametersJson: parametersJson,
                executedAtUtc: executedAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BacktestingResultsTable, BacktestingResult>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $BacktestingResultsTable,
                    BacktestingResult
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BacktestingResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BacktestingResultsTable,
      BacktestingResult,
      $$BacktestingResultsTableFilterComposer,
      $$BacktestingResultsTableOrderingComposer,
      $$BacktestingResultsTableAnnotationComposer,
      $$BacktestingResultsTableCreateCompanionBuilder,
      $$BacktestingResultsTableUpdateCompanionBuilder,
      (
        BacktestingResult,
        BaseReferences<
          _$AppDatabase,
          $BacktestingResultsTable,
          BacktestingResult
        >,
      ),
      BacktestingResult,
      PrefetchHooks Function()
    >;
typedef $$RiskConfigurationsTableCreateCompanionBuilder =
    RiskConfigurationsCompanion Function({
      Value<int> id,
      required String name,
      required double accountCapital,
      required double maxRiskPerTradePct,
      required double maxDailyLossPct,
      required double maxDrawdownPct,
      required int maxConsecutiveLosses,
      required double brokeragePerOrder,
      required double sttPct,
      required double exchangeTxnPct,
      required double sebiTurnoverPct,
      required double stampDutyPct,
      required double gstPct,
      required double defaultSlippagePct,
      Value<bool> isActive,
      required int updatedAtUtc,
    });
typedef $$RiskConfigurationsTableUpdateCompanionBuilder =
    RiskConfigurationsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<double> accountCapital,
      Value<double> maxRiskPerTradePct,
      Value<double> maxDailyLossPct,
      Value<double> maxDrawdownPct,
      Value<int> maxConsecutiveLosses,
      Value<double> brokeragePerOrder,
      Value<double> sttPct,
      Value<double> exchangeTxnPct,
      Value<double> sebiTurnoverPct,
      Value<double> stampDutyPct,
      Value<double> gstPct,
      Value<double> defaultSlippagePct,
      Value<bool> isActive,
      Value<int> updatedAtUtc,
    });

class $$RiskConfigurationsTableFilterComposer
    extends Composer<_$AppDatabase, $RiskConfigurationsTable> {
  $$RiskConfigurationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accountCapital => $composableBuilder(
    column: $table.accountCapital,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxRiskPerTradePct => $composableBuilder(
    column: $table.maxRiskPerTradePct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxDailyLossPct => $composableBuilder(
    column: $table.maxDailyLossPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxDrawdownPct => $composableBuilder(
    column: $table.maxDrawdownPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxConsecutiveLosses => $composableBuilder(
    column: $table.maxConsecutiveLosses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get brokeragePerOrder => $composableBuilder(
    column: $table.brokeragePerOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sttPct => $composableBuilder(
    column: $table.sttPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get exchangeTxnPct => $composableBuilder(
    column: $table.exchangeTxnPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sebiTurnoverPct => $composableBuilder(
    column: $table.sebiTurnoverPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stampDutyPct => $composableBuilder(
    column: $table.stampDutyPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gstPct => $composableBuilder(
    column: $table.gstPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get defaultSlippagePct => $composableBuilder(
    column: $table.defaultSlippagePct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RiskConfigurationsTableOrderingComposer
    extends Composer<_$AppDatabase, $RiskConfigurationsTable> {
  $$RiskConfigurationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accountCapital => $composableBuilder(
    column: $table.accountCapital,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxRiskPerTradePct => $composableBuilder(
    column: $table.maxRiskPerTradePct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxDailyLossPct => $composableBuilder(
    column: $table.maxDailyLossPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxDrawdownPct => $composableBuilder(
    column: $table.maxDrawdownPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxConsecutiveLosses => $composableBuilder(
    column: $table.maxConsecutiveLosses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get brokeragePerOrder => $composableBuilder(
    column: $table.brokeragePerOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sttPct => $composableBuilder(
    column: $table.sttPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get exchangeTxnPct => $composableBuilder(
    column: $table.exchangeTxnPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sebiTurnoverPct => $composableBuilder(
    column: $table.sebiTurnoverPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stampDutyPct => $composableBuilder(
    column: $table.stampDutyPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gstPct => $composableBuilder(
    column: $table.gstPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get defaultSlippagePct => $composableBuilder(
    column: $table.defaultSlippagePct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RiskConfigurationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RiskConfigurationsTable> {
  $$RiskConfigurationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get accountCapital => $composableBuilder(
    column: $table.accountCapital,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxRiskPerTradePct => $composableBuilder(
    column: $table.maxRiskPerTradePct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxDailyLossPct => $composableBuilder(
    column: $table.maxDailyLossPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxDrawdownPct => $composableBuilder(
    column: $table.maxDrawdownPct,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxConsecutiveLosses => $composableBuilder(
    column: $table.maxConsecutiveLosses,
    builder: (column) => column,
  );

  GeneratedColumn<double> get brokeragePerOrder => $composableBuilder(
    column: $table.brokeragePerOrder,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sttPct =>
      $composableBuilder(column: $table.sttPct, builder: (column) => column);

  GeneratedColumn<double> get exchangeTxnPct => $composableBuilder(
    column: $table.exchangeTxnPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sebiTurnoverPct => $composableBuilder(
    column: $table.sebiTurnoverPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get stampDutyPct => $composableBuilder(
    column: $table.stampDutyPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gstPct =>
      $composableBuilder(column: $table.gstPct, builder: (column) => column);

  GeneratedColumn<double> get defaultSlippagePct => $composableBuilder(
    column: $table.defaultSlippagePct,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );
}

class $$RiskConfigurationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RiskConfigurationsTable,
          RiskConfiguration,
          $$RiskConfigurationsTableFilterComposer,
          $$RiskConfigurationsTableOrderingComposer,
          $$RiskConfigurationsTableAnnotationComposer,
          $$RiskConfigurationsTableCreateCompanionBuilder,
          $$RiskConfigurationsTableUpdateCompanionBuilder,
          (
            RiskConfiguration,
            BaseReferences<
              _$AppDatabase,
              $RiskConfigurationsTable,
              RiskConfiguration
            >,
          ),
          RiskConfiguration,
          PrefetchHooks Function()
        > {
  $$RiskConfigurationsTableTableManager(
    _$AppDatabase db,
    $RiskConfigurationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RiskConfigurationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RiskConfigurationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RiskConfigurationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> accountCapital = const Value.absent(),
                Value<double> maxRiskPerTradePct = const Value.absent(),
                Value<double> maxDailyLossPct = const Value.absent(),
                Value<double> maxDrawdownPct = const Value.absent(),
                Value<int> maxConsecutiveLosses = const Value.absent(),
                Value<double> brokeragePerOrder = const Value.absent(),
                Value<double> sttPct = const Value.absent(),
                Value<double> exchangeTxnPct = const Value.absent(),
                Value<double> sebiTurnoverPct = const Value.absent(),
                Value<double> stampDutyPct = const Value.absent(),
                Value<double> gstPct = const Value.absent(),
                Value<double> defaultSlippagePct = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
              }) => RiskConfigurationsCompanion(
                id: id,
                name: name,
                accountCapital: accountCapital,
                maxRiskPerTradePct: maxRiskPerTradePct,
                maxDailyLossPct: maxDailyLossPct,
                maxDrawdownPct: maxDrawdownPct,
                maxConsecutiveLosses: maxConsecutiveLosses,
                brokeragePerOrder: brokeragePerOrder,
                sttPct: sttPct,
                exchangeTxnPct: exchangeTxnPct,
                sebiTurnoverPct: sebiTurnoverPct,
                stampDutyPct: stampDutyPct,
                gstPct: gstPct,
                defaultSlippagePct: defaultSlippagePct,
                isActive: isActive,
                updatedAtUtc: updatedAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required double accountCapital,
                required double maxRiskPerTradePct,
                required double maxDailyLossPct,
                required double maxDrawdownPct,
                required int maxConsecutiveLosses,
                required double brokeragePerOrder,
                required double sttPct,
                required double exchangeTxnPct,
                required double sebiTurnoverPct,
                required double stampDutyPct,
                required double gstPct,
                required double defaultSlippagePct,
                Value<bool> isActive = const Value.absent(),
                required int updatedAtUtc,
              }) => RiskConfigurationsCompanion.insert(
                id: id,
                name: name,
                accountCapital: accountCapital,
                maxRiskPerTradePct: maxRiskPerTradePct,
                maxDailyLossPct: maxDailyLossPct,
                maxDrawdownPct: maxDrawdownPct,
                maxConsecutiveLosses: maxConsecutiveLosses,
                brokeragePerOrder: brokeragePerOrder,
                sttPct: sttPct,
                exchangeTxnPct: exchangeTxnPct,
                sebiTurnoverPct: sebiTurnoverPct,
                stampDutyPct: stampDutyPct,
                gstPct: gstPct,
                defaultSlippagePct: defaultSlippagePct,
                isActive: isActive,
                updatedAtUtc: updatedAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RiskConfigurationsTable, RiskConfiguration>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $RiskConfigurationsTable,
                    RiskConfiguration
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RiskConfigurationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RiskConfigurationsTable,
      RiskConfiguration,
      $$RiskConfigurationsTableFilterComposer,
      $$RiskConfigurationsTableOrderingComposer,
      $$RiskConfigurationsTableAnnotationComposer,
      $$RiskConfigurationsTableCreateCompanionBuilder,
      $$RiskConfigurationsTableUpdateCompanionBuilder,
      (
        RiskConfiguration,
        BaseReferences<
          _$AppDatabase,
          $RiskConfigurationsTable,
          RiskConfiguration
        >,
      ),
      RiskConfiguration,
      PrefetchHooks Function()
    >;
typedef $$ImportHistoryTableCreateCompanionBuilder =
    ImportHistoryCompanion Function({
      Value<int> id,
      required String fileName,
      required String fileFormat,
      required String datasetType,
      required String fileSha256,
      required int recordsDetected,
      required int recordsAccepted,
      required int recordsRejected,
      required int duplicateRecords,
      Value<int?> rangeStartUtc,
      Value<int?> rangeEndUtc,
      required String status,
      required int importedAtUtc,
    });
typedef $$ImportHistoryTableUpdateCompanionBuilder =
    ImportHistoryCompanion Function({
      Value<int> id,
      Value<String> fileName,
      Value<String> fileFormat,
      Value<String> datasetType,
      Value<String> fileSha256,
      Value<int> recordsDetected,
      Value<int> recordsAccepted,
      Value<int> recordsRejected,
      Value<int> duplicateRecords,
      Value<int?> rangeStartUtc,
      Value<int?> rangeEndUtc,
      Value<String> status,
      Value<int> importedAtUtc,
    });

final class $$ImportHistoryTableReferences
    extends
        BaseReferences<_$AppDatabase, $ImportHistoryTable, ImportHistoryData> {
  $$ImportHistoryTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$DataQualityReportsTable, List<DataQualityReport>>
  _dataQualityReportsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.dataQualityReports,
        aliasName: 'import_history__id__data_quality_reports__import_batch_id',
      );

  $$DataQualityReportsTableProcessedTableManager get dataQualityReportsRefs {
    final manager = $$DataQualityReportsTableTableManager(
      $_db,
      $_db.dataQualityReports,
    ).filter((f) => f.importBatchId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _dataQualityReportsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ImportHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $ImportHistoryTable> {
  $$ImportHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileFormat => $composableBuilder(
    column: $table.fileFormat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get datasetType => $composableBuilder(
    column: $table.datasetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileSha256 => $composableBuilder(
    column: $table.fileSha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordsDetected => $composableBuilder(
    column: $table.recordsDetected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordsAccepted => $composableBuilder(
    column: $table.recordsAccepted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordsRejected => $composableBuilder(
    column: $table.recordsRejected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duplicateRecords => $composableBuilder(
    column: $table.duplicateRecords,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rangeStartUtc => $composableBuilder(
    column: $table.rangeStartUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rangeEndUtc => $composableBuilder(
    column: $table.rangeEndUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> dataQualityReportsRefs(
    Expression<bool> Function($$DataQualityReportsTableFilterComposer f) f,
  ) {
    final $$DataQualityReportsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dataQualityReports,
      getReferencedColumn: (t) => t.importBatchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DataQualityReportsTableFilterComposer(
            $db: $db,
            $table: $db.dataQualityReports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ImportHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $ImportHistoryTable> {
  $$ImportHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileFormat => $composableBuilder(
    column: $table.fileFormat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get datasetType => $composableBuilder(
    column: $table.datasetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileSha256 => $composableBuilder(
    column: $table.fileSha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordsDetected => $composableBuilder(
    column: $table.recordsDetected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordsAccepted => $composableBuilder(
    column: $table.recordsAccepted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordsRejected => $composableBuilder(
    column: $table.recordsRejected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duplicateRecords => $composableBuilder(
    column: $table.duplicateRecords,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rangeStartUtc => $composableBuilder(
    column: $table.rangeStartUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rangeEndUtc => $composableBuilder(
    column: $table.rangeEndUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ImportHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $ImportHistoryTable> {
  $$ImportHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get fileFormat => $composableBuilder(
    column: $table.fileFormat,
    builder: (column) => column,
  );

  GeneratedColumn<String> get datasetType => $composableBuilder(
    column: $table.datasetType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fileSha256 => $composableBuilder(
    column: $table.fileSha256,
    builder: (column) => column,
  );

  GeneratedColumn<int> get recordsDetected => $composableBuilder(
    column: $table.recordsDetected,
    builder: (column) => column,
  );

  GeneratedColumn<int> get recordsAccepted => $composableBuilder(
    column: $table.recordsAccepted,
    builder: (column) => column,
  );

  GeneratedColumn<int> get recordsRejected => $composableBuilder(
    column: $table.recordsRejected,
    builder: (column) => column,
  );

  GeneratedColumn<int> get duplicateRecords => $composableBuilder(
    column: $table.duplicateRecords,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rangeStartUtc => $composableBuilder(
    column: $table.rangeStartUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rangeEndUtc => $composableBuilder(
    column: $table.rangeEndUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => column,
  );

  Expression<T> dataQualityReportsRefs<T extends Object>(
    Expression<T> Function($$DataQualityReportsTableAnnotationComposer a) f,
  ) {
    final $$DataQualityReportsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.dataQualityReports,
          getReferencedColumn: (t) => t.importBatchId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DataQualityReportsTableAnnotationComposer(
                $db: $db,
                $table: $db.dataQualityReports,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ImportHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ImportHistoryTable,
          ImportHistoryData,
          $$ImportHistoryTableFilterComposer,
          $$ImportHistoryTableOrderingComposer,
          $$ImportHistoryTableAnnotationComposer,
          $$ImportHistoryTableCreateCompanionBuilder,
          $$ImportHistoryTableUpdateCompanionBuilder,
          (ImportHistoryData, $$ImportHistoryTableReferences),
          ImportHistoryData,
          PrefetchHooks Function({bool dataQualityReportsRefs})
        > {
  $$ImportHistoryTableTableManager(_$AppDatabase db, $ImportHistoryTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ImportHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ImportHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ImportHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String> fileFormat = const Value.absent(),
                Value<String> datasetType = const Value.absent(),
                Value<String> fileSha256 = const Value.absent(),
                Value<int> recordsDetected = const Value.absent(),
                Value<int> recordsAccepted = const Value.absent(),
                Value<int> recordsRejected = const Value.absent(),
                Value<int> duplicateRecords = const Value.absent(),
                Value<int?> rangeStartUtc = const Value.absent(),
                Value<int?> rangeEndUtc = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> importedAtUtc = const Value.absent(),
              }) => ImportHistoryCompanion(
                id: id,
                fileName: fileName,
                fileFormat: fileFormat,
                datasetType: datasetType,
                fileSha256: fileSha256,
                recordsDetected: recordsDetected,
                recordsAccepted: recordsAccepted,
                recordsRejected: recordsRejected,
                duplicateRecords: duplicateRecords,
                rangeStartUtc: rangeStartUtc,
                rangeEndUtc: rangeEndUtc,
                status: status,
                importedAtUtc: importedAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String fileName,
                required String fileFormat,
                required String datasetType,
                required String fileSha256,
                required int recordsDetected,
                required int recordsAccepted,
                required int recordsRejected,
                required int duplicateRecords,
                Value<int?> rangeStartUtc = const Value.absent(),
                Value<int?> rangeEndUtc = const Value.absent(),
                required String status,
                required int importedAtUtc,
              }) => ImportHistoryCompanion.insert(
                id: id,
                fileName: fileName,
                fileFormat: fileFormat,
                datasetType: datasetType,
                fileSha256: fileSha256,
                recordsDetected: recordsDetected,
                recordsAccepted: recordsAccepted,
                recordsRejected: recordsRejected,
                duplicateRecords: duplicateRecords,
                rangeStartUtc: rangeStartUtc,
                rangeEndUtc: rangeEndUtc,
                status: status,
                importedAtUtc: importedAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ImportHistoryTable, ImportHistoryData>(table),
                  $$ImportHistoryTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({dataQualityReportsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (dataQualityReportsRefs) db.dataQualityReports,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (dataQualityReportsRefs)
                    await $_getPrefetchedDataByColumns<
                      ImportHistoryData,
                      $ImportHistoryTable,
                      DataQualityReport,
                      $DataQualityReportsTable
                    >(
                      currentTable: table,
                      referencedTable: $$ImportHistoryTableReferences
                          ._dataQualityReportsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ImportHistoryTableReferences(
                            db,
                            table,
                            p0,
                          ).dataQualityReportsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'import_batch_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ImportHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ImportHistoryTable,
      ImportHistoryData,
      $$ImportHistoryTableFilterComposer,
      $$ImportHistoryTableOrderingComposer,
      $$ImportHistoryTableAnnotationComposer,
      $$ImportHistoryTableCreateCompanionBuilder,
      $$ImportHistoryTableUpdateCompanionBuilder,
      (ImportHistoryData, $$ImportHistoryTableReferences),
      ImportHistoryData,
      PrefetchHooks Function({bool dataQualityReportsRefs})
    >;
typedef $$DataQualityReportsTableCreateCompanionBuilder =
    DataQualityReportsCompanion Function({
      Value<int> id,
      required int importBatchId,
      required int missingValuesCount,
      required int outOfOrderCount,
      required int invalidOhlcCount,
      required String instrumentCoverageJson,
      required String warningsJson,
      required int createdAtUtc,
    });
typedef $$DataQualityReportsTableUpdateCompanionBuilder =
    DataQualityReportsCompanion Function({
      Value<int> id,
      Value<int> importBatchId,
      Value<int> missingValuesCount,
      Value<int> outOfOrderCount,
      Value<int> invalidOhlcCount,
      Value<String> instrumentCoverageJson,
      Value<String> warningsJson,
      Value<int> createdAtUtc,
    });

final class $$DataQualityReportsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DataQualityReportsTable,
          DataQualityReport
        > {
  $$DataQualityReportsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ImportHistoryTable _importBatchIdTable(_$AppDatabase db) => db
      .importHistory
      .createAlias('data_quality_reports__import_batch_id__import_history__id');

  $$ImportHistoryTableProcessedTableManager get importBatchId {
    final $_column = $_itemColumn<int>('import_batch_id')!;

    final manager = $$ImportHistoryTableTableManager(
      $_db,
      $_db.importHistory,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_importBatchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DataQualityReportsTableFilterComposer
    extends Composer<_$AppDatabase, $DataQualityReportsTable> {
  $$DataQualityReportsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get missingValuesCount => $composableBuilder(
    column: $table.missingValuesCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get outOfOrderCount => $composableBuilder(
    column: $table.outOfOrderCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get invalidOhlcCount => $composableBuilder(
    column: $table.invalidOhlcCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentCoverageJson => $composableBuilder(
    column: $table.instrumentCoverageJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get warningsJson => $composableBuilder(
    column: $table.warningsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$ImportHistoryTableFilterComposer get importBatchId {
    final $$ImportHistoryTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.importBatchId,
      referencedTable: $db.importHistory,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ImportHistoryTableFilterComposer(
            $db: $db,
            $table: $db.importHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DataQualityReportsTableOrderingComposer
    extends Composer<_$AppDatabase, $DataQualityReportsTable> {
  $$DataQualityReportsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get missingValuesCount => $composableBuilder(
    column: $table.missingValuesCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get outOfOrderCount => $composableBuilder(
    column: $table.outOfOrderCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get invalidOhlcCount => $composableBuilder(
    column: $table.invalidOhlcCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentCoverageJson => $composableBuilder(
    column: $table.instrumentCoverageJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get warningsJson => $composableBuilder(
    column: $table.warningsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$ImportHistoryTableOrderingComposer get importBatchId {
    final $$ImportHistoryTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.importBatchId,
      referencedTable: $db.importHistory,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ImportHistoryTableOrderingComposer(
            $db: $db,
            $table: $db.importHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DataQualityReportsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DataQualityReportsTable> {
  $$DataQualityReportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get missingValuesCount => $composableBuilder(
    column: $table.missingValuesCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get outOfOrderCount => $composableBuilder(
    column: $table.outOfOrderCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get invalidOhlcCount => $composableBuilder(
    column: $table.invalidOhlcCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instrumentCoverageJson => $composableBuilder(
    column: $table.instrumentCoverageJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get warningsJson => $composableBuilder(
    column: $table.warningsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  $$ImportHistoryTableAnnotationComposer get importBatchId {
    final $$ImportHistoryTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.importBatchId,
      referencedTable: $db.importHistory,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ImportHistoryTableAnnotationComposer(
            $db: $db,
            $table: $db.importHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DataQualityReportsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DataQualityReportsTable,
          DataQualityReport,
          $$DataQualityReportsTableFilterComposer,
          $$DataQualityReportsTableOrderingComposer,
          $$DataQualityReportsTableAnnotationComposer,
          $$DataQualityReportsTableCreateCompanionBuilder,
          $$DataQualityReportsTableUpdateCompanionBuilder,
          (DataQualityReport, $$DataQualityReportsTableReferences),
          DataQualityReport,
          PrefetchHooks Function({bool importBatchId})
        > {
  $$DataQualityReportsTableTableManager(
    _$AppDatabase db,
    $DataQualityReportsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DataQualityReportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DataQualityReportsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DataQualityReportsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> importBatchId = const Value.absent(),
                Value<int> missingValuesCount = const Value.absent(),
                Value<int> outOfOrderCount = const Value.absent(),
                Value<int> invalidOhlcCount = const Value.absent(),
                Value<String> instrumentCoverageJson = const Value.absent(),
                Value<String> warningsJson = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
              }) => DataQualityReportsCompanion(
                id: id,
                importBatchId: importBatchId,
                missingValuesCount: missingValuesCount,
                outOfOrderCount: outOfOrderCount,
                invalidOhlcCount: invalidOhlcCount,
                instrumentCoverageJson: instrumentCoverageJson,
                warningsJson: warningsJson,
                createdAtUtc: createdAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int importBatchId,
                required int missingValuesCount,
                required int outOfOrderCount,
                required int invalidOhlcCount,
                required String instrumentCoverageJson,
                required String warningsJson,
                required int createdAtUtc,
              }) => DataQualityReportsCompanion.insert(
                id: id,
                importBatchId: importBatchId,
                missingValuesCount: missingValuesCount,
                outOfOrderCount: outOfOrderCount,
                invalidOhlcCount: invalidOhlcCount,
                instrumentCoverageJson: instrumentCoverageJson,
                warningsJson: warningsJson,
                createdAtUtc: createdAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DataQualityReportsTable, DataQualityReport>(
                    table,
                  ),
                  $$DataQualityReportsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({importBatchId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (importBatchId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.importBatchId,
                        referencedTable: $$DataQualityReportsTableReferences
                            ._importBatchIdTable(db),
                        referencedColumn: $$DataQualityReportsTableReferences
                            ._importBatchIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DataQualityReportsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DataQualityReportsTable,
      DataQualityReport,
      $$DataQualityReportsTableFilterComposer,
      $$DataQualityReportsTableOrderingComposer,
      $$DataQualityReportsTableAnnotationComposer,
      $$DataQualityReportsTableCreateCompanionBuilder,
      $$DataQualityReportsTableUpdateCompanionBuilder,
      (DataQualityReport, $$DataQualityReportsTableReferences),
      DataQualityReport,
      PrefetchHooks Function({bool importBatchId})
    >;
typedef $$NewsHeadlinesTableCreateCompanionBuilder =
    NewsHeadlinesCompanion Function({
      Value<int> id,
      required String headline,
      required String source,
      required int publicationTimestampUtc,
      required String url,
      required String category,
      required String relatedInstruments,
      required int importedAtUtc,
      required String providerId,
    });
typedef $$NewsHeadlinesTableUpdateCompanionBuilder =
    NewsHeadlinesCompanion Function({
      Value<int> id,
      Value<String> headline,
      Value<String> source,
      Value<int> publicationTimestampUtc,
      Value<String> url,
      Value<String> category,
      Value<String> relatedInstruments,
      Value<int> importedAtUtc,
      Value<String> providerId,
    });

class $$NewsHeadlinesTableFilterComposer
    extends Composer<_$AppDatabase, $NewsHeadlinesTable> {
  $$NewsHeadlinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get headline => $composableBuilder(
    column: $table.headline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get publicationTimestampUtc => $composableBuilder(
    column: $table.publicationTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relatedInstruments => $composableBuilder(
    column: $table.relatedInstruments,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NewsHeadlinesTableOrderingComposer
    extends Composer<_$AppDatabase, $NewsHeadlinesTable> {
  $$NewsHeadlinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get headline => $composableBuilder(
    column: $table.headline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get publicationTimestampUtc => $composableBuilder(
    column: $table.publicationTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relatedInstruments => $composableBuilder(
    column: $table.relatedInstruments,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NewsHeadlinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NewsHeadlinesTable> {
  $$NewsHeadlinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get headline =>
      $composableBuilder(column: $table.headline, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get publicationTimestampUtc => $composableBuilder(
    column: $table.publicationTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get relatedInstruments => $composableBuilder(
    column: $table.relatedInstruments,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => column,
  );
}

class $$NewsHeadlinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NewsHeadlinesTable,
          NewsHeadline,
          $$NewsHeadlinesTableFilterComposer,
          $$NewsHeadlinesTableOrderingComposer,
          $$NewsHeadlinesTableAnnotationComposer,
          $$NewsHeadlinesTableCreateCompanionBuilder,
          $$NewsHeadlinesTableUpdateCompanionBuilder,
          (
            NewsHeadline,
            BaseReferences<_$AppDatabase, $NewsHeadlinesTable, NewsHeadline>,
          ),
          NewsHeadline,
          PrefetchHooks Function()
        > {
  $$NewsHeadlinesTableTableManager(_$AppDatabase db, $NewsHeadlinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NewsHeadlinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NewsHeadlinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NewsHeadlinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> headline = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> publicationTimestampUtc = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> relatedInstruments = const Value.absent(),
                Value<int> importedAtUtc = const Value.absent(),
                Value<String> providerId = const Value.absent(),
              }) => NewsHeadlinesCompanion(
                id: id,
                headline: headline,
                source: source,
                publicationTimestampUtc: publicationTimestampUtc,
                url: url,
                category: category,
                relatedInstruments: relatedInstruments,
                importedAtUtc: importedAtUtc,
                providerId: providerId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String headline,
                required String source,
                required int publicationTimestampUtc,
                required String url,
                required String category,
                required String relatedInstruments,
                required int importedAtUtc,
                required String providerId,
              }) => NewsHeadlinesCompanion.insert(
                id: id,
                headline: headline,
                source: source,
                publicationTimestampUtc: publicationTimestampUtc,
                url: url,
                category: category,
                relatedInstruments: relatedInstruments,
                importedAtUtc: importedAtUtc,
                providerId: providerId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NewsHeadlinesTable, NewsHeadline>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $NewsHeadlinesTable,
                    NewsHeadline
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NewsHeadlinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NewsHeadlinesTable,
      NewsHeadline,
      $$NewsHeadlinesTableFilterComposer,
      $$NewsHeadlinesTableOrderingComposer,
      $$NewsHeadlinesTableAnnotationComposer,
      $$NewsHeadlinesTableCreateCompanionBuilder,
      $$NewsHeadlinesTableUpdateCompanionBuilder,
      (
        NewsHeadline,
        BaseReferences<_$AppDatabase, $NewsHeadlinesTable, NewsHeadline>,
      ),
      NewsHeadline,
      PrefetchHooks Function()
    >;
typedef $$CorporateAnnouncementsTableCreateCompanionBuilder =
    CorporateAnnouncementsCompanion Function({
      Value<int> id,
      required String title,
      required String symbol,
      required String exchangeCode,
      required String source,
      required int publicationTimestampUtc,
      required String url,
      required String category,
      required int importedAtUtc,
      required String providerId,
    });
typedef $$CorporateAnnouncementsTableUpdateCompanionBuilder =
    CorporateAnnouncementsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> symbol,
      Value<String> exchangeCode,
      Value<String> source,
      Value<int> publicationTimestampUtc,
      Value<String> url,
      Value<String> category,
      Value<int> importedAtUtc,
      Value<String> providerId,
    });

class $$CorporateAnnouncementsTableFilterComposer
    extends Composer<_$AppDatabase, $CorporateAnnouncementsTable> {
  $$CorporateAnnouncementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exchangeCode => $composableBuilder(
    column: $table.exchangeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get publicationTimestampUtc => $composableBuilder(
    column: $table.publicationTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CorporateAnnouncementsTableOrderingComposer
    extends Composer<_$AppDatabase, $CorporateAnnouncementsTable> {
  $$CorporateAnnouncementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exchangeCode => $composableBuilder(
    column: $table.exchangeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get publicationTimestampUtc => $composableBuilder(
    column: $table.publicationTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CorporateAnnouncementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CorporateAnnouncementsTable> {
  $$CorporateAnnouncementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get symbol =>
      $composableBuilder(column: $table.symbol, builder: (column) => column);

  GeneratedColumn<String> get exchangeCode => $composableBuilder(
    column: $table.exchangeCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get publicationTimestampUtc => $composableBuilder(
    column: $table.publicationTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => column,
  );
}

class $$CorporateAnnouncementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CorporateAnnouncementsTable,
          CorporateAnnouncement,
          $$CorporateAnnouncementsTableFilterComposer,
          $$CorporateAnnouncementsTableOrderingComposer,
          $$CorporateAnnouncementsTableAnnotationComposer,
          $$CorporateAnnouncementsTableCreateCompanionBuilder,
          $$CorporateAnnouncementsTableUpdateCompanionBuilder,
          (
            CorporateAnnouncement,
            BaseReferences<
              _$AppDatabase,
              $CorporateAnnouncementsTable,
              CorporateAnnouncement
            >,
          ),
          CorporateAnnouncement,
          PrefetchHooks Function()
        > {
  $$CorporateAnnouncementsTableTableManager(
    _$AppDatabase db,
    $CorporateAnnouncementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CorporateAnnouncementsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CorporateAnnouncementsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CorporateAnnouncementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> symbol = const Value.absent(),
                Value<String> exchangeCode = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> publicationTimestampUtc = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> importedAtUtc = const Value.absent(),
                Value<String> providerId = const Value.absent(),
              }) => CorporateAnnouncementsCompanion(
                id: id,
                title: title,
                symbol: symbol,
                exchangeCode: exchangeCode,
                source: source,
                publicationTimestampUtc: publicationTimestampUtc,
                url: url,
                category: category,
                importedAtUtc: importedAtUtc,
                providerId: providerId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String symbol,
                required String exchangeCode,
                required String source,
                required int publicationTimestampUtc,
                required String url,
                required String category,
                required int importedAtUtc,
                required String providerId,
              }) => CorporateAnnouncementsCompanion.insert(
                id: id,
                title: title,
                symbol: symbol,
                exchangeCode: exchangeCode,
                source: source,
                publicationTimestampUtc: publicationTimestampUtc,
                url: url,
                category: category,
                importedAtUtc: importedAtUtc,
                providerId: providerId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $CorporateAnnouncementsTable,
                    CorporateAnnouncement
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CorporateAnnouncementsTable,
                    CorporateAnnouncement
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CorporateAnnouncementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CorporateAnnouncementsTable,
      CorporateAnnouncement,
      $$CorporateAnnouncementsTableFilterComposer,
      $$CorporateAnnouncementsTableOrderingComposer,
      $$CorporateAnnouncementsTableAnnotationComposer,
      $$CorporateAnnouncementsTableCreateCompanionBuilder,
      $$CorporateAnnouncementsTableUpdateCompanionBuilder,
      (
        CorporateAnnouncement,
        BaseReferences<
          _$AppDatabase,
          $CorporateAnnouncementsTable,
          CorporateAnnouncement
        >,
      ),
      CorporateAnnouncement,
      PrefetchHooks Function()
    >;
typedef $$SyncCheckpointsTableCreateCompanionBuilder =
    SyncCheckpointsCompanion Function({
      Value<int> id,
      required String providerId,
      required String dataCategory,
      required String instrumentSymbol,
      Value<int?> lastSyncedTimestampUtc,
      required String lastSyncStatus,
      Value<int> downloadedCount,
      Value<int> skippedCount,
      Value<int> rejectedCount,
      Value<String?> errorMessage,
      required int updatedAtUtc,
    });
typedef $$SyncCheckpointsTableUpdateCompanionBuilder =
    SyncCheckpointsCompanion Function({
      Value<int> id,
      Value<String> providerId,
      Value<String> dataCategory,
      Value<String> instrumentSymbol,
      Value<int?> lastSyncedTimestampUtc,
      Value<String> lastSyncStatus,
      Value<int> downloadedCount,
      Value<int> skippedCount,
      Value<int> rejectedCount,
      Value<String?> errorMessage,
      Value<int> updatedAtUtc,
    });

class $$SyncCheckpointsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncCheckpointsTable> {
  $$SyncCheckpointsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataCategory => $composableBuilder(
    column: $table.dataCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSyncedTimestampUtc => $composableBuilder(
    column: $table.lastSyncedTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastSyncStatus => $composableBuilder(
    column: $table.lastSyncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get downloadedCount => $composableBuilder(
    column: $table.downloadedCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get skippedCount => $composableBuilder(
    column: $table.skippedCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rejectedCount => $composableBuilder(
    column: $table.rejectedCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncCheckpointsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncCheckpointsTable> {
  $$SyncCheckpointsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataCategory => $composableBuilder(
    column: $table.dataCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSyncedTimestampUtc => $composableBuilder(
    column: $table.lastSyncedTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastSyncStatus => $composableBuilder(
    column: $table.lastSyncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get downloadedCount => $composableBuilder(
    column: $table.downloadedCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get skippedCount => $composableBuilder(
    column: $table.skippedCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rejectedCount => $composableBuilder(
    column: $table.rejectedCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncCheckpointsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncCheckpointsTable> {
  $$SyncCheckpointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get providerId => $composableBuilder(
    column: $table.providerId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dataCategory => $composableBuilder(
    column: $table.dataCategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instrumentSymbol => $composableBuilder(
    column: $table.instrumentSymbol,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastSyncedTimestampUtc => $composableBuilder(
    column: $table.lastSyncedTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastSyncStatus => $composableBuilder(
    column: $table.lastSyncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get downloadedCount => $composableBuilder(
    column: $table.downloadedCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get skippedCount => $composableBuilder(
    column: $table.skippedCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rejectedCount => $composableBuilder(
    column: $table.rejectedCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );
}

class $$SyncCheckpointsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncCheckpointsTable,
          SyncCheckpoint,
          $$SyncCheckpointsTableFilterComposer,
          $$SyncCheckpointsTableOrderingComposer,
          $$SyncCheckpointsTableAnnotationComposer,
          $$SyncCheckpointsTableCreateCompanionBuilder,
          $$SyncCheckpointsTableUpdateCompanionBuilder,
          (
            SyncCheckpoint,
            BaseReferences<
              _$AppDatabase,
              $SyncCheckpointsTable,
              SyncCheckpoint
            >,
          ),
          SyncCheckpoint,
          PrefetchHooks Function()
        > {
  $$SyncCheckpointsTableTableManager(
    _$AppDatabase db,
    $SyncCheckpointsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncCheckpointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncCheckpointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncCheckpointsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> providerId = const Value.absent(),
                Value<String> dataCategory = const Value.absent(),
                Value<String> instrumentSymbol = const Value.absent(),
                Value<int?> lastSyncedTimestampUtc = const Value.absent(),
                Value<String> lastSyncStatus = const Value.absent(),
                Value<int> downloadedCount = const Value.absent(),
                Value<int> skippedCount = const Value.absent(),
                Value<int> rejectedCount = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
              }) => SyncCheckpointsCompanion(
                id: id,
                providerId: providerId,
                dataCategory: dataCategory,
                instrumentSymbol: instrumentSymbol,
                lastSyncedTimestampUtc: lastSyncedTimestampUtc,
                lastSyncStatus: lastSyncStatus,
                downloadedCount: downloadedCount,
                skippedCount: skippedCount,
                rejectedCount: rejectedCount,
                errorMessage: errorMessage,
                updatedAtUtc: updatedAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String providerId,
                required String dataCategory,
                required String instrumentSymbol,
                Value<int?> lastSyncedTimestampUtc = const Value.absent(),
                required String lastSyncStatus,
                Value<int> downloadedCount = const Value.absent(),
                Value<int> skippedCount = const Value.absent(),
                Value<int> rejectedCount = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                required int updatedAtUtc,
              }) => SyncCheckpointsCompanion.insert(
                id: id,
                providerId: providerId,
                dataCategory: dataCategory,
                instrumentSymbol: instrumentSymbol,
                lastSyncedTimestampUtc: lastSyncedTimestampUtc,
                lastSyncStatus: lastSyncStatus,
                downloadedCount: downloadedCount,
                skippedCount: skippedCount,
                rejectedCount: rejectedCount,
                errorMessage: errorMessage,
                updatedAtUtc: updatedAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncCheckpointsTable, SyncCheckpoint>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncCheckpointsTable,
                    SyncCheckpoint
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncCheckpointsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncCheckpointsTable,
      SyncCheckpoint,
      $$SyncCheckpointsTableFilterComposer,
      $$SyncCheckpointsTableOrderingComposer,
      $$SyncCheckpointsTableAnnotationComposer,
      $$SyncCheckpointsTableCreateCompanionBuilder,
      $$SyncCheckpointsTableUpdateCompanionBuilder,
      (
        SyncCheckpoint,
        BaseReferences<_$AppDatabase, $SyncCheckpointsTable, SyncCheckpoint>,
      ),
      SyncCheckpoint,
      PrefetchHooks Function()
    >;
typedef $$InstrumentMasterTableCreateCompanionBuilder =
    InstrumentMasterCompanion Function({
      Value<int> id,
      required String token,
      required String symbol,
      required String name,
      required String expiry,
      Value<double?> strike,
      Value<int?> lotSize,
      required String instrumentType,
      required String exchSeg,
      Value<double?> tickSize,
      required int updatedAtUtc,
    });
typedef $$InstrumentMasterTableUpdateCompanionBuilder =
    InstrumentMasterCompanion Function({
      Value<int> id,
      Value<String> token,
      Value<String> symbol,
      Value<String> name,
      Value<String> expiry,
      Value<double?> strike,
      Value<int?> lotSize,
      Value<String> instrumentType,
      Value<String> exchSeg,
      Value<double?> tickSize,
      Value<int> updatedAtUtc,
    });

class $$InstrumentMasterTableFilterComposer
    extends Composer<_$AppDatabase, $InstrumentMasterTable> {
  $$InstrumentMasterTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expiry => $composableBuilder(
    column: $table.expiry,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get strike => $composableBuilder(
    column: $table.strike,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lotSize => $composableBuilder(
    column: $table.lotSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exchSeg => $composableBuilder(
    column: $table.exchSeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tickSize => $composableBuilder(
    column: $table.tickSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InstrumentMasterTableOrderingComposer
    extends Composer<_$AppDatabase, $InstrumentMasterTable> {
  $$InstrumentMasterTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expiry => $composableBuilder(
    column: $table.expiry,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get strike => $composableBuilder(
    column: $table.strike,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lotSize => $composableBuilder(
    column: $table.lotSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exchSeg => $composableBuilder(
    column: $table.exchSeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tickSize => $composableBuilder(
    column: $table.tickSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InstrumentMasterTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstrumentMasterTable> {
  $$InstrumentMasterTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get token =>
      $composableBuilder(column: $table.token, builder: (column) => column);

  GeneratedColumn<String> get symbol =>
      $composableBuilder(column: $table.symbol, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get expiry =>
      $composableBuilder(column: $table.expiry, builder: (column) => column);

  GeneratedColumn<double> get strike =>
      $composableBuilder(column: $table.strike, builder: (column) => column);

  GeneratedColumn<int> get lotSize =>
      $composableBuilder(column: $table.lotSize, builder: (column) => column);

  GeneratedColumn<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get exchSeg =>
      $composableBuilder(column: $table.exchSeg, builder: (column) => column);

  GeneratedColumn<double> get tickSize =>
      $composableBuilder(column: $table.tickSize, builder: (column) => column);

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );
}

class $$InstrumentMasterTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InstrumentMasterTable,
          InstrumentMasterData,
          $$InstrumentMasterTableFilterComposer,
          $$InstrumentMasterTableOrderingComposer,
          $$InstrumentMasterTableAnnotationComposer,
          $$InstrumentMasterTableCreateCompanionBuilder,
          $$InstrumentMasterTableUpdateCompanionBuilder,
          (
            InstrumentMasterData,
            BaseReferences<
              _$AppDatabase,
              $InstrumentMasterTable,
              InstrumentMasterData
            >,
          ),
          InstrumentMasterData,
          PrefetchHooks Function()
        > {
  $$InstrumentMasterTableTableManager(
    _$AppDatabase db,
    $InstrumentMasterTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstrumentMasterTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InstrumentMasterTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InstrumentMasterTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> token = const Value.absent(),
                Value<String> symbol = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> expiry = const Value.absent(),
                Value<double?> strike = const Value.absent(),
                Value<int?> lotSize = const Value.absent(),
                Value<String> instrumentType = const Value.absent(),
                Value<String> exchSeg = const Value.absent(),
                Value<double?> tickSize = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
              }) => InstrumentMasterCompanion(
                id: id,
                token: token,
                symbol: symbol,
                name: name,
                expiry: expiry,
                strike: strike,
                lotSize: lotSize,
                instrumentType: instrumentType,
                exchSeg: exchSeg,
                tickSize: tickSize,
                updatedAtUtc: updatedAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String token,
                required String symbol,
                required String name,
                required String expiry,
                Value<double?> strike = const Value.absent(),
                Value<int?> lotSize = const Value.absent(),
                required String instrumentType,
                required String exchSeg,
                Value<double?> tickSize = const Value.absent(),
                required int updatedAtUtc,
              }) => InstrumentMasterCompanion.insert(
                id: id,
                token: token,
                symbol: symbol,
                name: name,
                expiry: expiry,
                strike: strike,
                lotSize: lotSize,
                instrumentType: instrumentType,
                exchSeg: exchSeg,
                tickSize: tickSize,
                updatedAtUtc: updatedAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InstrumentMasterTable, InstrumentMasterData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $InstrumentMasterTable,
                    InstrumentMasterData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InstrumentMasterTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InstrumentMasterTable,
      InstrumentMasterData,
      $$InstrumentMasterTableFilterComposer,
      $$InstrumentMasterTableOrderingComposer,
      $$InstrumentMasterTableAnnotationComposer,
      $$InstrumentMasterTableCreateCompanionBuilder,
      $$InstrumentMasterTableUpdateCompanionBuilder,
      (
        InstrumentMasterData,
        BaseReferences<
          _$AppDatabase,
          $InstrumentMasterTable,
          InstrumentMasterData
        >,
      ),
      InstrumentMasterData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ExchangesTableTableManager get exchanges =>
      $$ExchangesTableTableManager(_db, _db.exchanges);
  $$InstrumentsTableTableManager get instruments =>
      $$InstrumentsTableTableManager(_db, _db.instruments);
  $$HistoricalCandlesTableTableManager get historicalCandles =>
      $$HistoricalCandlesTableTableManager(_db, _db.historicalCandles);
  $$ImportedMarketSnapshotsTableTableManager get importedMarketSnapshots =>
      $$ImportedMarketSnapshotsTableTableManager(
        _db,
        _db.importedMarketSnapshots,
      );
  $$OptionsChainSnapshotsTableTableManager get optionsChainSnapshots =>
      $$OptionsChainSnapshotsTableTableManager(_db, _db.optionsChainSnapshots);
  $$OptionsContractsTableTableManager get optionsContracts =>
      $$OptionsContractsTableTableManager(_db, _db.optionsContracts);
  $$CalculatedIndicatorsTableTableManager get calculatedIndicators =>
      $$CalculatedIndicatorsTableTableManager(_db, _db.calculatedIndicators);
  $$DetectedPatternsTableTableManager get detectedPatterns =>
      $$DetectedPatternsTableTableManager(_db, _db.detectedPatterns);
  $$MarketStructureObservationsTableTableManager
  get marketStructureObservations =>
      $$MarketStructureObservationsTableTableManager(
        _db,
        _db.marketStructureObservations,
      );
  $$EventsTableTableManager get events =>
      $$EventsTableTableManager(_db, _db.events);
  $$ModelConfigurationsTableTableManager get modelConfigurations =>
      $$ModelConfigurationsTableTableManager(_db, _db.modelConfigurations);
  $$ModelPredictionsTableTableManager get modelPredictions =>
      $$ModelPredictionsTableTableManager(_db, _db.modelPredictions);
  $$PredictionOutcomesTableTableManager get predictionOutcomes =>
      $$PredictionOutcomesTableTableManager(_db, _db.predictionOutcomes);
  $$PaperTradingPositionsTableTableManager get paperTradingPositions =>
      $$PaperTradingPositionsTableTableManager(_db, _db.paperTradingPositions);
  $$PaperTradingOrdersTableTableManager get paperTradingOrders =>
      $$PaperTradingOrdersTableTableManager(_db, _db.paperTradingOrders);
  $$TradingJournalTableTableManager get tradingJournal =>
      $$TradingJournalTableTableManager(_db, _db.tradingJournal);
  $$BacktestingResultsTableTableManager get backtestingResults =>
      $$BacktestingResultsTableTableManager(_db, _db.backtestingResults);
  $$RiskConfigurationsTableTableManager get riskConfigurations =>
      $$RiskConfigurationsTableTableManager(_db, _db.riskConfigurations);
  $$ImportHistoryTableTableManager get importHistory =>
      $$ImportHistoryTableTableManager(_db, _db.importHistory);
  $$DataQualityReportsTableTableManager get dataQualityReports =>
      $$DataQualityReportsTableTableManager(_db, _db.dataQualityReports);
  $$NewsHeadlinesTableTableManager get newsHeadlines =>
      $$NewsHeadlinesTableTableManager(_db, _db.newsHeadlines);
  $$CorporateAnnouncementsTableTableManager get corporateAnnouncements =>
      $$CorporateAnnouncementsTableTableManager(
        _db,
        _db.corporateAnnouncements,
      );
  $$SyncCheckpointsTableTableManager get syncCheckpoints =>
      $$SyncCheckpointsTableTableManager(_db, _db.syncCheckpoints);
  $$InstrumentMasterTableTableManager get instrumentMaster =>
      $$InstrumentMasterTableTableManager(_db, _db.instrumentMaster);
}
