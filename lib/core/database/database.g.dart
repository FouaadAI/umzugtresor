// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $MovesTable extends Moves with TableInfo<$MovesTable, MoveRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _targetDateMeta = const VerificationMeta(
    'targetDate',
  );
  @override
  late final GeneratedColumn<int> targetDate = GeneratedColumn<int>(
    'target_date',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _oldAddressMeta = const VerificationMeta(
    'oldAddress',
  );
  @override
  late final GeneratedColumn<String> oldAddress = GeneratedColumn<String>(
    'old_address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _newAddressMeta = const VerificationMeta(
    'newAddress',
  );
  @override
  late final GeneratedColumn<String> newAddress = GeneratedColumn<String>(
    'new_address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _budgetCentsMeta = const VerificationMeta(
    'budgetCents',
  );
  @override
  late final GeneratedColumn<int> budgetCents = GeneratedColumn<int>(
    'budget_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
    defaultValue: const Constant('EUR'),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('planning'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    targetDate,
    oldAddress,
    newAddress,
    budgetCents,
    currency,
    status,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'moves';
  @override
  VerificationContext validateIntegrity(
    Insertable<MoveRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('target_date')) {
      context.handle(
        _targetDateMeta,
        targetDate.isAcceptableOrUnknown(data['target_date']!, _targetDateMeta),
      );
    }
    if (data.containsKey('old_address')) {
      context.handle(
        _oldAddressMeta,
        oldAddress.isAcceptableOrUnknown(data['old_address']!, _oldAddressMeta),
      );
    }
    if (data.containsKey('new_address')) {
      context.handle(
        _newAddressMeta,
        newAddress.isAcceptableOrUnknown(data['new_address']!, _newAddressMeta),
      );
    }
    if (data.containsKey('budget_cents')) {
      context.handle(
        _budgetCentsMeta,
        budgetCents.isAcceptableOrUnknown(
          data['budget_cents']!,
          _budgetCentsMeta,
        ),
      );
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MoveRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MoveRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      targetDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_date'],
      ),
      oldAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}old_address'],
      )!,
      newAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_address'],
      )!,
      budgetCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}budget_cents'],
      ),
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MovesTable createAlias(String alias) {
    return $MovesTable(attachedDatabase, alias);
  }
}

class MoveRow extends DataClass implements Insertable<MoveRow> {
  final String id;
  final String title;
  final int? targetDate;
  final String oldAddress;
  final String newAddress;
  final int? budgetCents;
  final String currency;

  /// planning | active | done | archived
  final String status;
  final int createdAt;
  final int updatedAt;
  const MoveRow({
    required this.id,
    required this.title,
    this.targetDate,
    required this.oldAddress,
    required this.newAddress,
    this.budgetCents,
    required this.currency,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || targetDate != null) {
      map['target_date'] = Variable<int>(targetDate);
    }
    map['old_address'] = Variable<String>(oldAddress);
    map['new_address'] = Variable<String>(newAddress);
    if (!nullToAbsent || budgetCents != null) {
      map['budget_cents'] = Variable<int>(budgetCents);
    }
    map['currency'] = Variable<String>(currency);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  MovesCompanion toCompanion(bool nullToAbsent) {
    return MovesCompanion(
      id: Value(id),
      title: Value(title),
      targetDate: targetDate == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDate),
      oldAddress: Value(oldAddress),
      newAddress: Value(newAddress),
      budgetCents: budgetCents == null && nullToAbsent
          ? const Value.absent()
          : Value(budgetCents),
      currency: Value(currency),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MoveRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MoveRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      targetDate: serializer.fromJson<int?>(json['targetDate']),
      oldAddress: serializer.fromJson<String>(json['oldAddress']),
      newAddress: serializer.fromJson<String>(json['newAddress']),
      budgetCents: serializer.fromJson<int?>(json['budgetCents']),
      currency: serializer.fromJson<String>(json['currency']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'targetDate': serializer.toJson<int?>(targetDate),
      'oldAddress': serializer.toJson<String>(oldAddress),
      'newAddress': serializer.toJson<String>(newAddress),
      'budgetCents': serializer.toJson<int?>(budgetCents),
      'currency': serializer.toJson<String>(currency),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  MoveRow copyWith({
    String? id,
    String? title,
    Value<int?> targetDate = const Value.absent(),
    String? oldAddress,
    String? newAddress,
    Value<int?> budgetCents = const Value.absent(),
    String? currency,
    String? status,
    int? createdAt,
    int? updatedAt,
  }) => MoveRow(
    id: id ?? this.id,
    title: title ?? this.title,
    targetDate: targetDate.present ? targetDate.value : this.targetDate,
    oldAddress: oldAddress ?? this.oldAddress,
    newAddress: newAddress ?? this.newAddress,
    budgetCents: budgetCents.present ? budgetCents.value : this.budgetCents,
    currency: currency ?? this.currency,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MoveRow copyWithCompanion(MovesCompanion data) {
    return MoveRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      targetDate: data.targetDate.present
          ? data.targetDate.value
          : this.targetDate,
      oldAddress: data.oldAddress.present
          ? data.oldAddress.value
          : this.oldAddress,
      newAddress: data.newAddress.present
          ? data.newAddress.value
          : this.newAddress,
      budgetCents: data.budgetCents.present
          ? data.budgetCents.value
          : this.budgetCents,
      currency: data.currency.present ? data.currency.value : this.currency,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MoveRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('targetDate: $targetDate, ')
          ..write('oldAddress: $oldAddress, ')
          ..write('newAddress: $newAddress, ')
          ..write('budgetCents: $budgetCents, ')
          ..write('currency: $currency, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    targetDate,
    oldAddress,
    newAddress,
    budgetCents,
    currency,
    status,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MoveRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.targetDate == this.targetDate &&
          other.oldAddress == this.oldAddress &&
          other.newAddress == this.newAddress &&
          other.budgetCents == this.budgetCents &&
          other.currency == this.currency &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MovesCompanion extends UpdateCompanion<MoveRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<int?> targetDate;
  final Value<String> oldAddress;
  final Value<String> newAddress;
  final Value<int?> budgetCents;
  final Value<String> currency;
  final Value<String> status;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const MovesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.targetDate = const Value.absent(),
    this.oldAddress = const Value.absent(),
    this.newAddress = const Value.absent(),
    this.budgetCents = const Value.absent(),
    this.currency = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MovesCompanion.insert({
    required String id,
    required String title,
    this.targetDate = const Value.absent(),
    this.oldAddress = const Value.absent(),
    this.newAddress = const Value.absent(),
    this.budgetCents = const Value.absent(),
    this.currency = const Value.absent(),
    this.status = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MoveRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<int>? targetDate,
    Expression<String>? oldAddress,
    Expression<String>? newAddress,
    Expression<int>? budgetCents,
    Expression<String>? currency,
    Expression<String>? status,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (targetDate != null) 'target_date': targetDate,
      if (oldAddress != null) 'old_address': oldAddress,
      if (newAddress != null) 'new_address': newAddress,
      if (budgetCents != null) 'budget_cents': budgetCents,
      if (currency != null) 'currency': currency,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MovesCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<int?>? targetDate,
    Value<String>? oldAddress,
    Value<String>? newAddress,
    Value<int?>? budgetCents,
    Value<String>? currency,
    Value<String>? status,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return MovesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      targetDate: targetDate ?? this.targetDate,
      oldAddress: oldAddress ?? this.oldAddress,
      newAddress: newAddress ?? this.newAddress,
      budgetCents: budgetCents ?? this.budgetCents,
      currency: currency ?? this.currency,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (targetDate.present) {
      map['target_date'] = Variable<int>(targetDate.value);
    }
    if (oldAddress.present) {
      map['old_address'] = Variable<String>(oldAddress.value);
    }
    if (newAddress.present) {
      map['new_address'] = Variable<String>(newAddress.value);
    }
    if (budgetCents.present) {
      map['budget_cents'] = Variable<int>(budgetCents.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('targetDate: $targetDate, ')
          ..write('oldAddress: $oldAddress, ')
          ..write('newAddress: $newAddress, ')
          ..write('budgetCents: $budgetCents, ')
          ..write('currency: $currency, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BoxesTable extends Boxes with TableInfo<$BoxesTable, BoxRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BoxesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moveIdMeta = const VerificationMeta('moveId');
  @override
  late final GeneratedColumn<String> moveId = GeneratedColumn<String>(
    'move_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _boxNumberMeta = const VerificationMeta(
    'boxNumber',
  );
  @override
  late final GeneratedColumn<int> boxNumber = GeneratedColumn<int>(
    'box_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _roomMeta = const VerificationMeta('room');
  @override
  late final GeneratedColumn<String> room = GeneratedColumn<String>(
    'room',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('packing'),
  );
  static const VerificationMeta _qrPayloadMeta = const VerificationMeta(
    'qrPayload',
  );
  @override
  late final GeneratedColumn<String> qrPayload = GeneratedColumn<String>(
    'qr_payload',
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
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _labelPrintedAtMeta = const VerificationMeta(
    'labelPrintedAt',
  );
  @override
  late final GeneratedColumn<int> labelPrintedAt = GeneratedColumn<int>(
    'label_printed_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    moveId,
    boxNumber,
    label,
    room,
    status,
    qrPayload,
    notes,
    labelPrintedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'boxes';
  @override
  VerificationContext validateIntegrity(
    Insertable<BoxRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('move_id')) {
      context.handle(
        _moveIdMeta,
        moveId.isAcceptableOrUnknown(data['move_id']!, _moveIdMeta),
      );
    } else if (isInserting) {
      context.missing(_moveIdMeta);
    }
    if (data.containsKey('box_number')) {
      context.handle(
        _boxNumberMeta,
        boxNumber.isAcceptableOrUnknown(data['box_number']!, _boxNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_boxNumberMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    }
    if (data.containsKey('room')) {
      context.handle(
        _roomMeta,
        room.isAcceptableOrUnknown(data['room']!, _roomMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('qr_payload')) {
      context.handle(
        _qrPayloadMeta,
        qrPayload.isAcceptableOrUnknown(data['qr_payload']!, _qrPayloadMeta),
      );
    } else if (isInserting) {
      context.missing(_qrPayloadMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('label_printed_at')) {
      context.handle(
        _labelPrintedAtMeta,
        labelPrintedAt.isAcceptableOrUnknown(
          data['label_printed_at']!,
          _labelPrintedAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {moveId, boxNumber},
  ];
  @override
  BoxRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BoxRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      moveId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}move_id'],
      )!,
      boxNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}box_number'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      room: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      qrPayload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}qr_payload'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      labelPrintedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}label_printed_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $BoxesTable createAlias(String alias) {
    return $BoxesTable(attachedDatabase, alias);
  }
}

class BoxRow extends DataClass implements Insertable<BoxRow> {
  final String id;
  final String moveId;
  final int boxNumber;
  final String label;
  final String room;

  /// packing | sealed | transit | unpacked
  final String status;

  /// Weltweit eindeutiger Etiketten-Code (`UT1:<uuid>:<box_number>`).
  /// Auf der Spalte liegt ein globaler UNIQUE-Index
  /// (`idx_boxes_qr_payload`, angelegt in database.dart analog zum
  /// FTS5-Index), damit der Offline-QR-Scanner einen Karton sofort und
  /// ohne vorherige Umzugsauswahl findet (Spezifikation §6.2).
  final String qrPayload;
  final String notes;
  final int? labelPrintedAt;
  final int createdAt;
  final int updatedAt;
  const BoxRow({
    required this.id,
    required this.moveId,
    required this.boxNumber,
    required this.label,
    required this.room,
    required this.status,
    required this.qrPayload,
    required this.notes,
    this.labelPrintedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['move_id'] = Variable<String>(moveId);
    map['box_number'] = Variable<int>(boxNumber);
    map['label'] = Variable<String>(label);
    map['room'] = Variable<String>(room);
    map['status'] = Variable<String>(status);
    map['qr_payload'] = Variable<String>(qrPayload);
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || labelPrintedAt != null) {
      map['label_printed_at'] = Variable<int>(labelPrintedAt);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  BoxesCompanion toCompanion(bool nullToAbsent) {
    return BoxesCompanion(
      id: Value(id),
      moveId: Value(moveId),
      boxNumber: Value(boxNumber),
      label: Value(label),
      room: Value(room),
      status: Value(status),
      qrPayload: Value(qrPayload),
      notes: Value(notes),
      labelPrintedAt: labelPrintedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(labelPrintedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory BoxRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BoxRow(
      id: serializer.fromJson<String>(json['id']),
      moveId: serializer.fromJson<String>(json['moveId']),
      boxNumber: serializer.fromJson<int>(json['boxNumber']),
      label: serializer.fromJson<String>(json['label']),
      room: serializer.fromJson<String>(json['room']),
      status: serializer.fromJson<String>(json['status']),
      qrPayload: serializer.fromJson<String>(json['qrPayload']),
      notes: serializer.fromJson<String>(json['notes']),
      labelPrintedAt: serializer.fromJson<int?>(json['labelPrintedAt']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'moveId': serializer.toJson<String>(moveId),
      'boxNumber': serializer.toJson<int>(boxNumber),
      'label': serializer.toJson<String>(label),
      'room': serializer.toJson<String>(room),
      'status': serializer.toJson<String>(status),
      'qrPayload': serializer.toJson<String>(qrPayload),
      'notes': serializer.toJson<String>(notes),
      'labelPrintedAt': serializer.toJson<int?>(labelPrintedAt),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  BoxRow copyWith({
    String? id,
    String? moveId,
    int? boxNumber,
    String? label,
    String? room,
    String? status,
    String? qrPayload,
    String? notes,
    Value<int?> labelPrintedAt = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => BoxRow(
    id: id ?? this.id,
    moveId: moveId ?? this.moveId,
    boxNumber: boxNumber ?? this.boxNumber,
    label: label ?? this.label,
    room: room ?? this.room,
    status: status ?? this.status,
    qrPayload: qrPayload ?? this.qrPayload,
    notes: notes ?? this.notes,
    labelPrintedAt: labelPrintedAt.present
        ? labelPrintedAt.value
        : this.labelPrintedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BoxRow copyWithCompanion(BoxesCompanion data) {
    return BoxRow(
      id: data.id.present ? data.id.value : this.id,
      moveId: data.moveId.present ? data.moveId.value : this.moveId,
      boxNumber: data.boxNumber.present ? data.boxNumber.value : this.boxNumber,
      label: data.label.present ? data.label.value : this.label,
      room: data.room.present ? data.room.value : this.room,
      status: data.status.present ? data.status.value : this.status,
      qrPayload: data.qrPayload.present ? data.qrPayload.value : this.qrPayload,
      notes: data.notes.present ? data.notes.value : this.notes,
      labelPrintedAt: data.labelPrintedAt.present
          ? data.labelPrintedAt.value
          : this.labelPrintedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BoxRow(')
          ..write('id: $id, ')
          ..write('moveId: $moveId, ')
          ..write('boxNumber: $boxNumber, ')
          ..write('label: $label, ')
          ..write('room: $room, ')
          ..write('status: $status, ')
          ..write('qrPayload: $qrPayload, ')
          ..write('notes: $notes, ')
          ..write('labelPrintedAt: $labelPrintedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    moveId,
    boxNumber,
    label,
    room,
    status,
    qrPayload,
    notes,
    labelPrintedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BoxRow &&
          other.id == this.id &&
          other.moveId == this.moveId &&
          other.boxNumber == this.boxNumber &&
          other.label == this.label &&
          other.room == this.room &&
          other.status == this.status &&
          other.qrPayload == this.qrPayload &&
          other.notes == this.notes &&
          other.labelPrintedAt == this.labelPrintedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BoxesCompanion extends UpdateCompanion<BoxRow> {
  final Value<String> id;
  final Value<String> moveId;
  final Value<int> boxNumber;
  final Value<String> label;
  final Value<String> room;
  final Value<String> status;
  final Value<String> qrPayload;
  final Value<String> notes;
  final Value<int?> labelPrintedAt;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const BoxesCompanion({
    this.id = const Value.absent(),
    this.moveId = const Value.absent(),
    this.boxNumber = const Value.absent(),
    this.label = const Value.absent(),
    this.room = const Value.absent(),
    this.status = const Value.absent(),
    this.qrPayload = const Value.absent(),
    this.notes = const Value.absent(),
    this.labelPrintedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BoxesCompanion.insert({
    required String id,
    required String moveId,
    required int boxNumber,
    this.label = const Value.absent(),
    this.room = const Value.absent(),
    this.status = const Value.absent(),
    required String qrPayload,
    this.notes = const Value.absent(),
    this.labelPrintedAt = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       moveId = Value(moveId),
       boxNumber = Value(boxNumber),
       qrPayload = Value(qrPayload),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<BoxRow> custom({
    Expression<String>? id,
    Expression<String>? moveId,
    Expression<int>? boxNumber,
    Expression<String>? label,
    Expression<String>? room,
    Expression<String>? status,
    Expression<String>? qrPayload,
    Expression<String>? notes,
    Expression<int>? labelPrintedAt,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (moveId != null) 'move_id': moveId,
      if (boxNumber != null) 'box_number': boxNumber,
      if (label != null) 'label': label,
      if (room != null) 'room': room,
      if (status != null) 'status': status,
      if (qrPayload != null) 'qr_payload': qrPayload,
      if (notes != null) 'notes': notes,
      if (labelPrintedAt != null) 'label_printed_at': labelPrintedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BoxesCompanion copyWith({
    Value<String>? id,
    Value<String>? moveId,
    Value<int>? boxNumber,
    Value<String>? label,
    Value<String>? room,
    Value<String>? status,
    Value<String>? qrPayload,
    Value<String>? notes,
    Value<int?>? labelPrintedAt,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return BoxesCompanion(
      id: id ?? this.id,
      moveId: moveId ?? this.moveId,
      boxNumber: boxNumber ?? this.boxNumber,
      label: label ?? this.label,
      room: room ?? this.room,
      status: status ?? this.status,
      qrPayload: qrPayload ?? this.qrPayload,
      notes: notes ?? this.notes,
      labelPrintedAt: labelPrintedAt ?? this.labelPrintedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (moveId.present) {
      map['move_id'] = Variable<String>(moveId.value);
    }
    if (boxNumber.present) {
      map['box_number'] = Variable<int>(boxNumber.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (room.present) {
      map['room'] = Variable<String>(room.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (qrPayload.present) {
      map['qr_payload'] = Variable<String>(qrPayload.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (labelPrintedAt.present) {
      map['label_printed_at'] = Variable<int>(labelPrintedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BoxesCompanion(')
          ..write('id: $id, ')
          ..write('moveId: $moveId, ')
          ..write('boxNumber: $boxNumber, ')
          ..write('label: $label, ')
          ..write('room: $room, ')
          ..write('status: $status, ')
          ..write('qrPayload: $qrPayload, ')
          ..write('notes: $notes, ')
          ..write('labelPrintedAt: $labelPrintedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BoxItemsTable extends BoxItems
    with TableInfo<$BoxItemsTable, BoxItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BoxItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _boxIdMeta = const VerificationMeta('boxId');
  @override
  late final GeneratedColumn<String> boxId = GeneratedColumn<String>(
    'box_id',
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
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _estimatedValueCentsMeta =
      const VerificationMeta('estimatedValueCents');
  @override
  late final GeneratedColumn<int> estimatedValueCents = GeneratedColumn<int>(
    'estimated_value_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    boxId,
    name,
    quantity,
    estimatedValueCents,
    photoPath,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'box_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<BoxItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('box_id')) {
      context.handle(
        _boxIdMeta,
        boxId.isAcceptableOrUnknown(data['box_id']!, _boxIdMeta),
      );
    } else if (isInserting) {
      context.missing(_boxIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    }
    if (data.containsKey('estimated_value_cents')) {
      context.handle(
        _estimatedValueCentsMeta,
        estimatedValueCents.isAcceptableOrUnknown(
          data['estimated_value_cents']!,
          _estimatedValueCentsMeta,
        ),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BoxItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BoxItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      boxId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}box_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      estimatedValueCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimated_value_cents'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $BoxItemsTable createAlias(String alias) {
    return $BoxItemsTable(attachedDatabase, alias);
  }
}

class BoxItemRow extends DataClass implements Insertable<BoxItemRow> {
  final String id;
  final String boxId;
  final String name;
  final int quantity;
  final int? estimatedValueCents;
  final String? photoPath;
  final String notes;
  final int createdAt;
  final int updatedAt;
  const BoxItemRow({
    required this.id,
    required this.boxId,
    required this.name,
    required this.quantity,
    this.estimatedValueCents,
    this.photoPath,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['box_id'] = Variable<String>(boxId);
    map['name'] = Variable<String>(name);
    map['quantity'] = Variable<int>(quantity);
    if (!nullToAbsent || estimatedValueCents != null) {
      map['estimated_value_cents'] = Variable<int>(estimatedValueCents);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['notes'] = Variable<String>(notes);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  BoxItemsCompanion toCompanion(bool nullToAbsent) {
    return BoxItemsCompanion(
      id: Value(id),
      boxId: Value(boxId),
      name: Value(name),
      quantity: Value(quantity),
      estimatedValueCents: estimatedValueCents == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedValueCents),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      notes: Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory BoxItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BoxItemRow(
      id: serializer.fromJson<String>(json['id']),
      boxId: serializer.fromJson<String>(json['boxId']),
      name: serializer.fromJson<String>(json['name']),
      quantity: serializer.fromJson<int>(json['quantity']),
      estimatedValueCents: serializer.fromJson<int?>(
        json['estimatedValueCents'],
      ),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'boxId': serializer.toJson<String>(boxId),
      'name': serializer.toJson<String>(name),
      'quantity': serializer.toJson<int>(quantity),
      'estimatedValueCents': serializer.toJson<int?>(estimatedValueCents),
      'photoPath': serializer.toJson<String?>(photoPath),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  BoxItemRow copyWith({
    String? id,
    String? boxId,
    String? name,
    int? quantity,
    Value<int?> estimatedValueCents = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
    String? notes,
    int? createdAt,
    int? updatedAt,
  }) => BoxItemRow(
    id: id ?? this.id,
    boxId: boxId ?? this.boxId,
    name: name ?? this.name,
    quantity: quantity ?? this.quantity,
    estimatedValueCents: estimatedValueCents.present
        ? estimatedValueCents.value
        : this.estimatedValueCents,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BoxItemRow copyWithCompanion(BoxItemsCompanion data) {
    return BoxItemRow(
      id: data.id.present ? data.id.value : this.id,
      boxId: data.boxId.present ? data.boxId.value : this.boxId,
      name: data.name.present ? data.name.value : this.name,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      estimatedValueCents: data.estimatedValueCents.present
          ? data.estimatedValueCents.value
          : this.estimatedValueCents,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BoxItemRow(')
          ..write('id: $id, ')
          ..write('boxId: $boxId, ')
          ..write('name: $name, ')
          ..write('quantity: $quantity, ')
          ..write('estimatedValueCents: $estimatedValueCents, ')
          ..write('photoPath: $photoPath, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    boxId,
    name,
    quantity,
    estimatedValueCents,
    photoPath,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BoxItemRow &&
          other.id == this.id &&
          other.boxId == this.boxId &&
          other.name == this.name &&
          other.quantity == this.quantity &&
          other.estimatedValueCents == this.estimatedValueCents &&
          other.photoPath == this.photoPath &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BoxItemsCompanion extends UpdateCompanion<BoxItemRow> {
  final Value<String> id;
  final Value<String> boxId;
  final Value<String> name;
  final Value<int> quantity;
  final Value<int?> estimatedValueCents;
  final Value<String?> photoPath;
  final Value<String> notes;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const BoxItemsCompanion({
    this.id = const Value.absent(),
    this.boxId = const Value.absent(),
    this.name = const Value.absent(),
    this.quantity = const Value.absent(),
    this.estimatedValueCents = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BoxItemsCompanion.insert({
    required String id,
    required String boxId,
    required String name,
    this.quantity = const Value.absent(),
    this.estimatedValueCents = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.notes = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       boxId = Value(boxId),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<BoxItemRow> custom({
    Expression<String>? id,
    Expression<String>? boxId,
    Expression<String>? name,
    Expression<int>? quantity,
    Expression<int>? estimatedValueCents,
    Expression<String>? photoPath,
    Expression<String>? notes,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (boxId != null) 'box_id': boxId,
      if (name != null) 'name': name,
      if (quantity != null) 'quantity': quantity,
      if (estimatedValueCents != null)
        'estimated_value_cents': estimatedValueCents,
      if (photoPath != null) 'photo_path': photoPath,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BoxItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? boxId,
    Value<String>? name,
    Value<int>? quantity,
    Value<int?>? estimatedValueCents,
    Value<String?>? photoPath,
    Value<String>? notes,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return BoxItemsCompanion(
      id: id ?? this.id,
      boxId: boxId ?? this.boxId,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      estimatedValueCents: estimatedValueCents ?? this.estimatedValueCents,
      photoPath: photoPath ?? this.photoPath,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (boxId.present) {
      map['box_id'] = Variable<String>(boxId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (estimatedValueCents.present) {
      map['estimated_value_cents'] = Variable<int>(estimatedValueCents.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BoxItemsCompanion(')
          ..write('id: $id, ')
          ..write('boxId: $boxId, ')
          ..write('name: $name, ')
          ..write('quantity: $quantity, ')
          ..write('estimatedValueCents: $estimatedValueCents, ')
          ..write('photoPath: $photoPath, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChecklistItemsTable extends ChecklistItems
    with TableInfo<$ChecklistItemsTable, ChecklistItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChecklistItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moveIdMeta = const VerificationMeta('moveId');
  @override
  late final GeneratedColumn<String> moveId = GeneratedColumn<String>(
    'move_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
    requiredDuringInsert: false,
    defaultValue: const Constant('other'),
  );
  static const VerificationMeta _daysOffsetMeta = const VerificationMeta(
    'daysOffset',
  );
  @override
  late final GeneratedColumn<int> daysOffset = GeneratedColumn<int>(
    'days_offset',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dueDateOverrideMeta = const VerificationMeta(
    'dueDateOverride',
  );
  @override
  late final GeneratedColumn<int> dueDateOverride = GeneratedColumn<int>(
    'due_date_override',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDoneMeta = const VerificationMeta('isDone');
  @override
  late final GeneratedColumn<bool> isDone = GeneratedColumn<bool>(
    'is_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _doneAtMeta = const VerificationMeta('doneAt');
  @override
  late final GeneratedColumn<int> doneAt = GeneratedColumn<int>(
    'done_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_custom" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    moveId,
    title,
    description,
    category,
    daysOffset,
    dueDateOverride,
    isDone,
    doneAt,
    isCustom,
    sortOrder,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'checklist_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChecklistItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('move_id')) {
      context.handle(
        _moveIdMeta,
        moveId.isAcceptableOrUnknown(data['move_id']!, _moveIdMeta),
      );
    } else if (isInserting) {
      context.missing(_moveIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('days_offset')) {
      context.handle(
        _daysOffsetMeta,
        daysOffset.isAcceptableOrUnknown(data['days_offset']!, _daysOffsetMeta),
      );
    }
    if (data.containsKey('due_date_override')) {
      context.handle(
        _dueDateOverrideMeta,
        dueDateOverride.isAcceptableOrUnknown(
          data['due_date_override']!,
          _dueDateOverrideMeta,
        ),
      );
    }
    if (data.containsKey('is_done')) {
      context.handle(
        _isDoneMeta,
        isDone.isAcceptableOrUnknown(data['is_done']!, _isDoneMeta),
      );
    }
    if (data.containsKey('done_at')) {
      context.handle(
        _doneAtMeta,
        doneAt.isAcceptableOrUnknown(data['done_at']!, _doneAtMeta),
      );
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChecklistItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChecklistItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      moveId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}move_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      daysOffset: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_offset'],
      )!,
      dueDateOverride: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}due_date_override'],
      ),
      isDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_done'],
      )!,
      doneAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}done_at'],
      ),
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_custom'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ChecklistItemsTable createAlias(String alias) {
    return $ChecklistItemsTable(attachedDatabase, alias);
  }
}

class ChecklistItemRow extends DataClass
    implements Insertable<ChecklistItemRow> {
  final String id;
  final String moveId;
  final String title;
  final String description;

  /// admin | contracts | home | finance | other
  final String category;
  final int daysOffset;
  final int? dueDateOverride;
  final bool isDone;
  final int? doneAt;
  final bool isCustom;
  final int sortOrder;
  final int createdAt;
  final int updatedAt;
  const ChecklistItemRow({
    required this.id,
    required this.moveId,
    required this.title,
    required this.description,
    required this.category,
    required this.daysOffset,
    this.dueDateOverride,
    required this.isDone,
    this.doneAt,
    required this.isCustom,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['move_id'] = Variable<String>(moveId);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['category'] = Variable<String>(category);
    map['days_offset'] = Variable<int>(daysOffset);
    if (!nullToAbsent || dueDateOverride != null) {
      map['due_date_override'] = Variable<int>(dueDateOverride);
    }
    map['is_done'] = Variable<bool>(isDone);
    if (!nullToAbsent || doneAt != null) {
      map['done_at'] = Variable<int>(doneAt);
    }
    map['is_custom'] = Variable<bool>(isCustom);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ChecklistItemsCompanion toCompanion(bool nullToAbsent) {
    return ChecklistItemsCompanion(
      id: Value(id),
      moveId: Value(moveId),
      title: Value(title),
      description: Value(description),
      category: Value(category),
      daysOffset: Value(daysOffset),
      dueDateOverride: dueDateOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDateOverride),
      isDone: Value(isDone),
      doneAt: doneAt == null && nullToAbsent
          ? const Value.absent()
          : Value(doneAt),
      isCustom: Value(isCustom),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ChecklistItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChecklistItemRow(
      id: serializer.fromJson<String>(json['id']),
      moveId: serializer.fromJson<String>(json['moveId']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      category: serializer.fromJson<String>(json['category']),
      daysOffset: serializer.fromJson<int>(json['daysOffset']),
      dueDateOverride: serializer.fromJson<int?>(json['dueDateOverride']),
      isDone: serializer.fromJson<bool>(json['isDone']),
      doneAt: serializer.fromJson<int?>(json['doneAt']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'moveId': serializer.toJson<String>(moveId),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'category': serializer.toJson<String>(category),
      'daysOffset': serializer.toJson<int>(daysOffset),
      'dueDateOverride': serializer.toJson<int?>(dueDateOverride),
      'isDone': serializer.toJson<bool>(isDone),
      'doneAt': serializer.toJson<int?>(doneAt),
      'isCustom': serializer.toJson<bool>(isCustom),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  ChecklistItemRow copyWith({
    String? id,
    String? moveId,
    String? title,
    String? description,
    String? category,
    int? daysOffset,
    Value<int?> dueDateOverride = const Value.absent(),
    bool? isDone,
    Value<int?> doneAt = const Value.absent(),
    bool? isCustom,
    int? sortOrder,
    int? createdAt,
    int? updatedAt,
  }) => ChecklistItemRow(
    id: id ?? this.id,
    moveId: moveId ?? this.moveId,
    title: title ?? this.title,
    description: description ?? this.description,
    category: category ?? this.category,
    daysOffset: daysOffset ?? this.daysOffset,
    dueDateOverride: dueDateOverride.present
        ? dueDateOverride.value
        : this.dueDateOverride,
    isDone: isDone ?? this.isDone,
    doneAt: doneAt.present ? doneAt.value : this.doneAt,
    isCustom: isCustom ?? this.isCustom,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ChecklistItemRow copyWithCompanion(ChecklistItemsCompanion data) {
    return ChecklistItemRow(
      id: data.id.present ? data.id.value : this.id,
      moveId: data.moveId.present ? data.moveId.value : this.moveId,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      category: data.category.present ? data.category.value : this.category,
      daysOffset: data.daysOffset.present
          ? data.daysOffset.value
          : this.daysOffset,
      dueDateOverride: data.dueDateOverride.present
          ? data.dueDateOverride.value
          : this.dueDateOverride,
      isDone: data.isDone.present ? data.isDone.value : this.isDone,
      doneAt: data.doneAt.present ? data.doneAt.value : this.doneAt,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChecklistItemRow(')
          ..write('id: $id, ')
          ..write('moveId: $moveId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('daysOffset: $daysOffset, ')
          ..write('dueDateOverride: $dueDateOverride, ')
          ..write('isDone: $isDone, ')
          ..write('doneAt: $doneAt, ')
          ..write('isCustom: $isCustom, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    moveId,
    title,
    description,
    category,
    daysOffset,
    dueDateOverride,
    isDone,
    doneAt,
    isCustom,
    sortOrder,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChecklistItemRow &&
          other.id == this.id &&
          other.moveId == this.moveId &&
          other.title == this.title &&
          other.description == this.description &&
          other.category == this.category &&
          other.daysOffset == this.daysOffset &&
          other.dueDateOverride == this.dueDateOverride &&
          other.isDone == this.isDone &&
          other.doneAt == this.doneAt &&
          other.isCustom == this.isCustom &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ChecklistItemsCompanion extends UpdateCompanion<ChecklistItemRow> {
  final Value<String> id;
  final Value<String> moveId;
  final Value<String> title;
  final Value<String> description;
  final Value<String> category;
  final Value<int> daysOffset;
  final Value<int?> dueDateOverride;
  final Value<bool> isDone;
  final Value<int?> doneAt;
  final Value<bool> isCustom;
  final Value<int> sortOrder;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ChecklistItemsCompanion({
    this.id = const Value.absent(),
    this.moveId = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.daysOffset = const Value.absent(),
    this.dueDateOverride = const Value.absent(),
    this.isDone = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChecklistItemsCompanion.insert({
    required String id,
    required String moveId,
    required String title,
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.daysOffset = const Value.absent(),
    this.dueDateOverride = const Value.absent(),
    this.isDone = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       moveId = Value(moveId),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ChecklistItemRow> custom({
    Expression<String>? id,
    Expression<String>? moveId,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? category,
    Expression<int>? daysOffset,
    Expression<int>? dueDateOverride,
    Expression<bool>? isDone,
    Expression<int>? doneAt,
    Expression<bool>? isCustom,
    Expression<int>? sortOrder,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (moveId != null) 'move_id': moveId,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (category != null) 'category': category,
      if (daysOffset != null) 'days_offset': daysOffset,
      if (dueDateOverride != null) 'due_date_override': dueDateOverride,
      if (isDone != null) 'is_done': isDone,
      if (doneAt != null) 'done_at': doneAt,
      if (isCustom != null) 'is_custom': isCustom,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChecklistItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? moveId,
    Value<String>? title,
    Value<String>? description,
    Value<String>? category,
    Value<int>? daysOffset,
    Value<int?>? dueDateOverride,
    Value<bool>? isDone,
    Value<int?>? doneAt,
    Value<bool>? isCustom,
    Value<int>? sortOrder,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return ChecklistItemsCompanion(
      id: id ?? this.id,
      moveId: moveId ?? this.moveId,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      daysOffset: daysOffset ?? this.daysOffset,
      dueDateOverride: dueDateOverride ?? this.dueDateOverride,
      isDone: isDone ?? this.isDone,
      doneAt: doneAt ?? this.doneAt,
      isCustom: isCustom ?? this.isCustom,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (moveId.present) {
      map['move_id'] = Variable<String>(moveId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (daysOffset.present) {
      map['days_offset'] = Variable<int>(daysOffset.value);
    }
    if (dueDateOverride.present) {
      map['due_date_override'] = Variable<int>(dueDateOverride.value);
    }
    if (isDone.present) {
      map['is_done'] = Variable<bool>(isDone.value);
    }
    if (doneAt.present) {
      map['done_at'] = Variable<int>(doneAt.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChecklistItemsCompanion(')
          ..write('id: $id, ')
          ..write('moveId: $moveId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('daysOffset: $daysOffset, ')
          ..write('dueDateOverride: $dueDateOverride, ')
          ..write('isDone: $isDone, ')
          ..write('doneAt: $doneAt, ')
          ..write('isCustom: $isCustom, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HandoversTable extends Handovers
    with TableInfo<$HandoversTable, HandoverRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HandoversTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moveIdMeta = const VerificationMeta('moveId');
  @override
  late final GeneratedColumn<String> moveId = GeneratedColumn<String>(
    'move_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyAddressMeta = const VerificationMeta(
    'propertyAddress',
  );
  @override
  late final GeneratedColumn<String> propertyAddress = GeneratedColumn<String>(
    'property_address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _handoverDateMeta = const VerificationMeta(
    'handoverDate',
  );
  @override
  late final GeneratedColumn<int> handoverDate = GeneratedColumn<int>(
    'handover_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _landlordNameMeta = const VerificationMeta(
    'landlordName',
  );
  @override
  late final GeneratedColumn<String> landlordName = GeneratedColumn<String>(
    'landlord_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _tenantNameMeta = const VerificationMeta(
    'tenantName',
  );
  @override
  late final GeneratedColumn<String> tenantName = GeneratedColumn<String>(
    'tenant_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _tenantSigPathMeta = const VerificationMeta(
    'tenantSigPath',
  );
  @override
  late final GeneratedColumn<String> tenantSigPath = GeneratedColumn<String>(
    'tenant_sig_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _landlordSigPathMeta = const VerificationMeta(
    'landlordSigPath',
  );
  @override
  late final GeneratedColumn<String> landlordSigPath = GeneratedColumn<String>(
    'landlord_sig_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tenantSigSha256Meta = const VerificationMeta(
    'tenantSigSha256',
  );
  @override
  late final GeneratedColumn<String> tenantSigSha256 = GeneratedColumn<String>(
    'tenant_sig_sha256',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _landlordSigSha256Meta = const VerificationMeta(
    'landlordSigSha256',
  );
  @override
  late final GeneratedColumn<String> landlordSigSha256 =
      GeneratedColumn<String>(
        'landlord_sig_sha256',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _signedAtMeta = const VerificationMeta(
    'signedAt',
  );
  @override
  late final GeneratedColumn<int> signedAt = GeneratedColumn<int>(
    'signed_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _prevHashMeta = const VerificationMeta(
    'prevHash',
  );
  @override
  late final GeneratedColumn<String> prevHash = GeneratedColumn<String>(
    'prev_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chainHashMeta = const VerificationMeta(
    'chainHash',
  );
  @override
  late final GeneratedColumn<String> chainHash = GeneratedColumn<String>(
    'chain_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _supersedesHandoverIdMeta =
      const VerificationMeta('supersedesHandoverId');
  @override
  late final GeneratedColumn<String> supersedesHandoverId =
      GeneratedColumn<String>(
        'supersedes_handover_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    moveId,
    type,
    propertyAddress,
    handoverDate,
    landlordName,
    tenantName,
    tenantSigPath,
    landlordSigPath,
    tenantSigSha256,
    landlordSigSha256,
    signedAt,
    prevHash,
    chainHash,
    supersedesHandoverId,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'handovers';
  @override
  VerificationContext validateIntegrity(
    Insertable<HandoverRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('move_id')) {
      context.handle(
        _moveIdMeta,
        moveId.isAcceptableOrUnknown(data['move_id']!, _moveIdMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('property_address')) {
      context.handle(
        _propertyAddressMeta,
        propertyAddress.isAcceptableOrUnknown(
          data['property_address']!,
          _propertyAddressMeta,
        ),
      );
    }
    if (data.containsKey('handover_date')) {
      context.handle(
        _handoverDateMeta,
        handoverDate.isAcceptableOrUnknown(
          data['handover_date']!,
          _handoverDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_handoverDateMeta);
    }
    if (data.containsKey('landlord_name')) {
      context.handle(
        _landlordNameMeta,
        landlordName.isAcceptableOrUnknown(
          data['landlord_name']!,
          _landlordNameMeta,
        ),
      );
    }
    if (data.containsKey('tenant_name')) {
      context.handle(
        _tenantNameMeta,
        tenantName.isAcceptableOrUnknown(data['tenant_name']!, _tenantNameMeta),
      );
    }
    if (data.containsKey('tenant_sig_path')) {
      context.handle(
        _tenantSigPathMeta,
        tenantSigPath.isAcceptableOrUnknown(
          data['tenant_sig_path']!,
          _tenantSigPathMeta,
        ),
      );
    }
    if (data.containsKey('landlord_sig_path')) {
      context.handle(
        _landlordSigPathMeta,
        landlordSigPath.isAcceptableOrUnknown(
          data['landlord_sig_path']!,
          _landlordSigPathMeta,
        ),
      );
    }
    if (data.containsKey('tenant_sig_sha256')) {
      context.handle(
        _tenantSigSha256Meta,
        tenantSigSha256.isAcceptableOrUnknown(
          data['tenant_sig_sha256']!,
          _tenantSigSha256Meta,
        ),
      );
    }
    if (data.containsKey('landlord_sig_sha256')) {
      context.handle(
        _landlordSigSha256Meta,
        landlordSigSha256.isAcceptableOrUnknown(
          data['landlord_sig_sha256']!,
          _landlordSigSha256Meta,
        ),
      );
    }
    if (data.containsKey('signed_at')) {
      context.handle(
        _signedAtMeta,
        signedAt.isAcceptableOrUnknown(data['signed_at']!, _signedAtMeta),
      );
    }
    if (data.containsKey('prev_hash')) {
      context.handle(
        _prevHashMeta,
        prevHash.isAcceptableOrUnknown(data['prev_hash']!, _prevHashMeta),
      );
    }
    if (data.containsKey('chain_hash')) {
      context.handle(
        _chainHashMeta,
        chainHash.isAcceptableOrUnknown(data['chain_hash']!, _chainHashMeta),
      );
    }
    if (data.containsKey('supersedes_handover_id')) {
      context.handle(
        _supersedesHandoverIdMeta,
        supersedesHandoverId.isAcceptableOrUnknown(
          data['supersedes_handover_id']!,
          _supersedesHandoverIdMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HandoverRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HandoverRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      moveId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}move_id'],
      ),
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      propertyAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_address'],
      )!,
      handoverDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}handover_date'],
      )!,
      landlordName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}landlord_name'],
      )!,
      tenantName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_name'],
      )!,
      tenantSigPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_sig_path'],
      ),
      landlordSigPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}landlord_sig_path'],
      ),
      tenantSigSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_sig_sha256'],
      ),
      landlordSigSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}landlord_sig_sha256'],
      ),
      signedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}signed_at'],
      ),
      prevHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prev_hash'],
      ),
      chainHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chain_hash'],
      ),
      supersedesHandoverId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supersedes_handover_id'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $HandoversTable createAlias(String alias) {
    return $HandoversTable(attachedDatabase, alias);
  }
}

class HandoverRow extends DataClass implements Insertable<HandoverRow> {
  final String id;
  final String? moveId;

  /// move_in | move_out
  final String type;
  final String propertyAddress;
  final int handoverDate;
  final String landlordName;
  final String tenantName;
  final String? tenantSigPath;
  final String? landlordSigPath;

  /// SHA-256 der Signatur-Dateien (SVG), beim Unterschreiben berechnet
  /// und eingefroren — analog zu photo_sha256 bei defect_photos und
  /// meter_readings (Spezifikation §9.2). Die Hashkette nutzt diese
  /// gespeicherten Werte; nur solange sie fehlen (Altbestand), wird der
  /// Hash aus der Datei nachberechnet.
  final String? tenantSigSha256;
  final String? landlordSigSha256;
  final int? signedAt;
  final String? prevHash;
  final String? chainHash;

  /// ID der Version, die dieser Datensatz ersetzt (Versionierung statt
  /// Überschreiben, „Ersetzt Version vom …“). Echter Fremdschlüssel auf
  /// handovers.id mit ON DELETE SET NULL (customConstraints unten).
  final String? supersedesHandoverId;
  final String notes;
  final int createdAt;
  final int updatedAt;
  const HandoverRow({
    required this.id,
    this.moveId,
    required this.type,
    required this.propertyAddress,
    required this.handoverDate,
    required this.landlordName,
    required this.tenantName,
    this.tenantSigPath,
    this.landlordSigPath,
    this.tenantSigSha256,
    this.landlordSigSha256,
    this.signedAt,
    this.prevHash,
    this.chainHash,
    this.supersedesHandoverId,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || moveId != null) {
      map['move_id'] = Variable<String>(moveId);
    }
    map['type'] = Variable<String>(type);
    map['property_address'] = Variable<String>(propertyAddress);
    map['handover_date'] = Variable<int>(handoverDate);
    map['landlord_name'] = Variable<String>(landlordName);
    map['tenant_name'] = Variable<String>(tenantName);
    if (!nullToAbsent || tenantSigPath != null) {
      map['tenant_sig_path'] = Variable<String>(tenantSigPath);
    }
    if (!nullToAbsent || landlordSigPath != null) {
      map['landlord_sig_path'] = Variable<String>(landlordSigPath);
    }
    if (!nullToAbsent || tenantSigSha256 != null) {
      map['tenant_sig_sha256'] = Variable<String>(tenantSigSha256);
    }
    if (!nullToAbsent || landlordSigSha256 != null) {
      map['landlord_sig_sha256'] = Variable<String>(landlordSigSha256);
    }
    if (!nullToAbsent || signedAt != null) {
      map['signed_at'] = Variable<int>(signedAt);
    }
    if (!nullToAbsent || prevHash != null) {
      map['prev_hash'] = Variable<String>(prevHash);
    }
    if (!nullToAbsent || chainHash != null) {
      map['chain_hash'] = Variable<String>(chainHash);
    }
    if (!nullToAbsent || supersedesHandoverId != null) {
      map['supersedes_handover_id'] = Variable<String>(supersedesHandoverId);
    }
    map['notes'] = Variable<String>(notes);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  HandoversCompanion toCompanion(bool nullToAbsent) {
    return HandoversCompanion(
      id: Value(id),
      moveId: moveId == null && nullToAbsent
          ? const Value.absent()
          : Value(moveId),
      type: Value(type),
      propertyAddress: Value(propertyAddress),
      handoverDate: Value(handoverDate),
      landlordName: Value(landlordName),
      tenantName: Value(tenantName),
      tenantSigPath: tenantSigPath == null && nullToAbsent
          ? const Value.absent()
          : Value(tenantSigPath),
      landlordSigPath: landlordSigPath == null && nullToAbsent
          ? const Value.absent()
          : Value(landlordSigPath),
      tenantSigSha256: tenantSigSha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(tenantSigSha256),
      landlordSigSha256: landlordSigSha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(landlordSigSha256),
      signedAt: signedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(signedAt),
      prevHash: prevHash == null && nullToAbsent
          ? const Value.absent()
          : Value(prevHash),
      chainHash: chainHash == null && nullToAbsent
          ? const Value.absent()
          : Value(chainHash),
      supersedesHandoverId: supersedesHandoverId == null && nullToAbsent
          ? const Value.absent()
          : Value(supersedesHandoverId),
      notes: Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory HandoverRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HandoverRow(
      id: serializer.fromJson<String>(json['id']),
      moveId: serializer.fromJson<String?>(json['moveId']),
      type: serializer.fromJson<String>(json['type']),
      propertyAddress: serializer.fromJson<String>(json['propertyAddress']),
      handoverDate: serializer.fromJson<int>(json['handoverDate']),
      landlordName: serializer.fromJson<String>(json['landlordName']),
      tenantName: serializer.fromJson<String>(json['tenantName']),
      tenantSigPath: serializer.fromJson<String?>(json['tenantSigPath']),
      landlordSigPath: serializer.fromJson<String?>(json['landlordSigPath']),
      tenantSigSha256: serializer.fromJson<String?>(json['tenantSigSha256']),
      landlordSigSha256: serializer.fromJson<String?>(
        json['landlordSigSha256'],
      ),
      signedAt: serializer.fromJson<int?>(json['signedAt']),
      prevHash: serializer.fromJson<String?>(json['prevHash']),
      chainHash: serializer.fromJson<String?>(json['chainHash']),
      supersedesHandoverId: serializer.fromJson<String?>(
        json['supersedesHandoverId'],
      ),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'moveId': serializer.toJson<String?>(moveId),
      'type': serializer.toJson<String>(type),
      'propertyAddress': serializer.toJson<String>(propertyAddress),
      'handoverDate': serializer.toJson<int>(handoverDate),
      'landlordName': serializer.toJson<String>(landlordName),
      'tenantName': serializer.toJson<String>(tenantName),
      'tenantSigPath': serializer.toJson<String?>(tenantSigPath),
      'landlordSigPath': serializer.toJson<String?>(landlordSigPath),
      'tenantSigSha256': serializer.toJson<String?>(tenantSigSha256),
      'landlordSigSha256': serializer.toJson<String?>(landlordSigSha256),
      'signedAt': serializer.toJson<int?>(signedAt),
      'prevHash': serializer.toJson<String?>(prevHash),
      'chainHash': serializer.toJson<String?>(chainHash),
      'supersedesHandoverId': serializer.toJson<String?>(supersedesHandoverId),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  HandoverRow copyWith({
    String? id,
    Value<String?> moveId = const Value.absent(),
    String? type,
    String? propertyAddress,
    int? handoverDate,
    String? landlordName,
    String? tenantName,
    Value<String?> tenantSigPath = const Value.absent(),
    Value<String?> landlordSigPath = const Value.absent(),
    Value<String?> tenantSigSha256 = const Value.absent(),
    Value<String?> landlordSigSha256 = const Value.absent(),
    Value<int?> signedAt = const Value.absent(),
    Value<String?> prevHash = const Value.absent(),
    Value<String?> chainHash = const Value.absent(),
    Value<String?> supersedesHandoverId = const Value.absent(),
    String? notes,
    int? createdAt,
    int? updatedAt,
  }) => HandoverRow(
    id: id ?? this.id,
    moveId: moveId.present ? moveId.value : this.moveId,
    type: type ?? this.type,
    propertyAddress: propertyAddress ?? this.propertyAddress,
    handoverDate: handoverDate ?? this.handoverDate,
    landlordName: landlordName ?? this.landlordName,
    tenantName: tenantName ?? this.tenantName,
    tenantSigPath: tenantSigPath.present
        ? tenantSigPath.value
        : this.tenantSigPath,
    landlordSigPath: landlordSigPath.present
        ? landlordSigPath.value
        : this.landlordSigPath,
    tenantSigSha256: tenantSigSha256.present
        ? tenantSigSha256.value
        : this.tenantSigSha256,
    landlordSigSha256: landlordSigSha256.present
        ? landlordSigSha256.value
        : this.landlordSigSha256,
    signedAt: signedAt.present ? signedAt.value : this.signedAt,
    prevHash: prevHash.present ? prevHash.value : this.prevHash,
    chainHash: chainHash.present ? chainHash.value : this.chainHash,
    supersedesHandoverId: supersedesHandoverId.present
        ? supersedesHandoverId.value
        : this.supersedesHandoverId,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  HandoverRow copyWithCompanion(HandoversCompanion data) {
    return HandoverRow(
      id: data.id.present ? data.id.value : this.id,
      moveId: data.moveId.present ? data.moveId.value : this.moveId,
      type: data.type.present ? data.type.value : this.type,
      propertyAddress: data.propertyAddress.present
          ? data.propertyAddress.value
          : this.propertyAddress,
      handoverDate: data.handoverDate.present
          ? data.handoverDate.value
          : this.handoverDate,
      landlordName: data.landlordName.present
          ? data.landlordName.value
          : this.landlordName,
      tenantName: data.tenantName.present
          ? data.tenantName.value
          : this.tenantName,
      tenantSigPath: data.tenantSigPath.present
          ? data.tenantSigPath.value
          : this.tenantSigPath,
      landlordSigPath: data.landlordSigPath.present
          ? data.landlordSigPath.value
          : this.landlordSigPath,
      tenantSigSha256: data.tenantSigSha256.present
          ? data.tenantSigSha256.value
          : this.tenantSigSha256,
      landlordSigSha256: data.landlordSigSha256.present
          ? data.landlordSigSha256.value
          : this.landlordSigSha256,
      signedAt: data.signedAt.present ? data.signedAt.value : this.signedAt,
      prevHash: data.prevHash.present ? data.prevHash.value : this.prevHash,
      chainHash: data.chainHash.present ? data.chainHash.value : this.chainHash,
      supersedesHandoverId: data.supersedesHandoverId.present
          ? data.supersedesHandoverId.value
          : this.supersedesHandoverId,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HandoverRow(')
          ..write('id: $id, ')
          ..write('moveId: $moveId, ')
          ..write('type: $type, ')
          ..write('propertyAddress: $propertyAddress, ')
          ..write('handoverDate: $handoverDate, ')
          ..write('landlordName: $landlordName, ')
          ..write('tenantName: $tenantName, ')
          ..write('tenantSigPath: $tenantSigPath, ')
          ..write('landlordSigPath: $landlordSigPath, ')
          ..write('tenantSigSha256: $tenantSigSha256, ')
          ..write('landlordSigSha256: $landlordSigSha256, ')
          ..write('signedAt: $signedAt, ')
          ..write('prevHash: $prevHash, ')
          ..write('chainHash: $chainHash, ')
          ..write('supersedesHandoverId: $supersedesHandoverId, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    moveId,
    type,
    propertyAddress,
    handoverDate,
    landlordName,
    tenantName,
    tenantSigPath,
    landlordSigPath,
    tenantSigSha256,
    landlordSigSha256,
    signedAt,
    prevHash,
    chainHash,
    supersedesHandoverId,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HandoverRow &&
          other.id == this.id &&
          other.moveId == this.moveId &&
          other.type == this.type &&
          other.propertyAddress == this.propertyAddress &&
          other.handoverDate == this.handoverDate &&
          other.landlordName == this.landlordName &&
          other.tenantName == this.tenantName &&
          other.tenantSigPath == this.tenantSigPath &&
          other.landlordSigPath == this.landlordSigPath &&
          other.tenantSigSha256 == this.tenantSigSha256 &&
          other.landlordSigSha256 == this.landlordSigSha256 &&
          other.signedAt == this.signedAt &&
          other.prevHash == this.prevHash &&
          other.chainHash == this.chainHash &&
          other.supersedesHandoverId == this.supersedesHandoverId &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class HandoversCompanion extends UpdateCompanion<HandoverRow> {
  final Value<String> id;
  final Value<String?> moveId;
  final Value<String> type;
  final Value<String> propertyAddress;
  final Value<int> handoverDate;
  final Value<String> landlordName;
  final Value<String> tenantName;
  final Value<String?> tenantSigPath;
  final Value<String?> landlordSigPath;
  final Value<String?> tenantSigSha256;
  final Value<String?> landlordSigSha256;
  final Value<int?> signedAt;
  final Value<String?> prevHash;
  final Value<String?> chainHash;
  final Value<String?> supersedesHandoverId;
  final Value<String> notes;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const HandoversCompanion({
    this.id = const Value.absent(),
    this.moveId = const Value.absent(),
    this.type = const Value.absent(),
    this.propertyAddress = const Value.absent(),
    this.handoverDate = const Value.absent(),
    this.landlordName = const Value.absent(),
    this.tenantName = const Value.absent(),
    this.tenantSigPath = const Value.absent(),
    this.landlordSigPath = const Value.absent(),
    this.tenantSigSha256 = const Value.absent(),
    this.landlordSigSha256 = const Value.absent(),
    this.signedAt = const Value.absent(),
    this.prevHash = const Value.absent(),
    this.chainHash = const Value.absent(),
    this.supersedesHandoverId = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HandoversCompanion.insert({
    required String id,
    this.moveId = const Value.absent(),
    required String type,
    this.propertyAddress = const Value.absent(),
    required int handoverDate,
    this.landlordName = const Value.absent(),
    this.tenantName = const Value.absent(),
    this.tenantSigPath = const Value.absent(),
    this.landlordSigPath = const Value.absent(),
    this.tenantSigSha256 = const Value.absent(),
    this.landlordSigSha256 = const Value.absent(),
    this.signedAt = const Value.absent(),
    this.prevHash = const Value.absent(),
    this.chainHash = const Value.absent(),
    this.supersedesHandoverId = const Value.absent(),
    this.notes = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       handoverDate = Value(handoverDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<HandoverRow> custom({
    Expression<String>? id,
    Expression<String>? moveId,
    Expression<String>? type,
    Expression<String>? propertyAddress,
    Expression<int>? handoverDate,
    Expression<String>? landlordName,
    Expression<String>? tenantName,
    Expression<String>? tenantSigPath,
    Expression<String>? landlordSigPath,
    Expression<String>? tenantSigSha256,
    Expression<String>? landlordSigSha256,
    Expression<int>? signedAt,
    Expression<String>? prevHash,
    Expression<String>? chainHash,
    Expression<String>? supersedesHandoverId,
    Expression<String>? notes,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (moveId != null) 'move_id': moveId,
      if (type != null) 'type': type,
      if (propertyAddress != null) 'property_address': propertyAddress,
      if (handoverDate != null) 'handover_date': handoverDate,
      if (landlordName != null) 'landlord_name': landlordName,
      if (tenantName != null) 'tenant_name': tenantName,
      if (tenantSigPath != null) 'tenant_sig_path': tenantSigPath,
      if (landlordSigPath != null) 'landlord_sig_path': landlordSigPath,
      if (tenantSigSha256 != null) 'tenant_sig_sha256': tenantSigSha256,
      if (landlordSigSha256 != null) 'landlord_sig_sha256': landlordSigSha256,
      if (signedAt != null) 'signed_at': signedAt,
      if (prevHash != null) 'prev_hash': prevHash,
      if (chainHash != null) 'chain_hash': chainHash,
      if (supersedesHandoverId != null)
        'supersedes_handover_id': supersedesHandoverId,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HandoversCompanion copyWith({
    Value<String>? id,
    Value<String?>? moveId,
    Value<String>? type,
    Value<String>? propertyAddress,
    Value<int>? handoverDate,
    Value<String>? landlordName,
    Value<String>? tenantName,
    Value<String?>? tenantSigPath,
    Value<String?>? landlordSigPath,
    Value<String?>? tenantSigSha256,
    Value<String?>? landlordSigSha256,
    Value<int?>? signedAt,
    Value<String?>? prevHash,
    Value<String?>? chainHash,
    Value<String?>? supersedesHandoverId,
    Value<String>? notes,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return HandoversCompanion(
      id: id ?? this.id,
      moveId: moveId ?? this.moveId,
      type: type ?? this.type,
      propertyAddress: propertyAddress ?? this.propertyAddress,
      handoverDate: handoverDate ?? this.handoverDate,
      landlordName: landlordName ?? this.landlordName,
      tenantName: tenantName ?? this.tenantName,
      tenantSigPath: tenantSigPath ?? this.tenantSigPath,
      landlordSigPath: landlordSigPath ?? this.landlordSigPath,
      tenantSigSha256: tenantSigSha256 ?? this.tenantSigSha256,
      landlordSigSha256: landlordSigSha256 ?? this.landlordSigSha256,
      signedAt: signedAt ?? this.signedAt,
      prevHash: prevHash ?? this.prevHash,
      chainHash: chainHash ?? this.chainHash,
      supersedesHandoverId: supersedesHandoverId ?? this.supersedesHandoverId,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (moveId.present) {
      map['move_id'] = Variable<String>(moveId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (propertyAddress.present) {
      map['property_address'] = Variable<String>(propertyAddress.value);
    }
    if (handoverDate.present) {
      map['handover_date'] = Variable<int>(handoverDate.value);
    }
    if (landlordName.present) {
      map['landlord_name'] = Variable<String>(landlordName.value);
    }
    if (tenantName.present) {
      map['tenant_name'] = Variable<String>(tenantName.value);
    }
    if (tenantSigPath.present) {
      map['tenant_sig_path'] = Variable<String>(tenantSigPath.value);
    }
    if (landlordSigPath.present) {
      map['landlord_sig_path'] = Variable<String>(landlordSigPath.value);
    }
    if (tenantSigSha256.present) {
      map['tenant_sig_sha256'] = Variable<String>(tenantSigSha256.value);
    }
    if (landlordSigSha256.present) {
      map['landlord_sig_sha256'] = Variable<String>(landlordSigSha256.value);
    }
    if (signedAt.present) {
      map['signed_at'] = Variable<int>(signedAt.value);
    }
    if (prevHash.present) {
      map['prev_hash'] = Variable<String>(prevHash.value);
    }
    if (chainHash.present) {
      map['chain_hash'] = Variable<String>(chainHash.value);
    }
    if (supersedesHandoverId.present) {
      map['supersedes_handover_id'] = Variable<String>(
        supersedesHandoverId.value,
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HandoversCompanion(')
          ..write('id: $id, ')
          ..write('moveId: $moveId, ')
          ..write('type: $type, ')
          ..write('propertyAddress: $propertyAddress, ')
          ..write('handoverDate: $handoverDate, ')
          ..write('landlordName: $landlordName, ')
          ..write('tenantName: $tenantName, ')
          ..write('tenantSigPath: $tenantSigPath, ')
          ..write('landlordSigPath: $landlordSigPath, ')
          ..write('tenantSigSha256: $tenantSigSha256, ')
          ..write('landlordSigSha256: $landlordSigSha256, ')
          ..write('signedAt: $signedAt, ')
          ..write('prevHash: $prevHash, ')
          ..write('chainHash: $chainHash, ')
          ..write('supersedesHandoverId: $supersedesHandoverId, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HandoverRoomsTable extends HandoverRooms
    with TableInfo<$HandoverRoomsTable, HandoverRoomRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HandoverRoomsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _handoverIdMeta = const VerificationMeta(
    'handoverId',
  );
  @override
  late final GeneratedColumn<String> handoverId = GeneratedColumn<String>(
    'handover_id',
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
  static const VerificationMeta _conditionMeta = const VerificationMeta(
    'condition',
  );
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('uninspected'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    handoverId,
    name,
    condition,
    notes,
    sortOrder,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'handover_rooms';
  @override
  VerificationContext validateIntegrity(
    Insertable<HandoverRoomRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('handover_id')) {
      context.handle(
        _handoverIdMeta,
        handoverId.isAcceptableOrUnknown(data['handover_id']!, _handoverIdMeta),
      );
    } else if (isInserting) {
      context.missing(_handoverIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('condition')) {
      context.handle(
        _conditionMeta,
        condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HandoverRoomRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HandoverRoomRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      handoverId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}handover_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      condition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $HandoverRoomsTable createAlias(String alias) {
    return $HandoverRoomsTable(attachedDatabase, alias);
  }
}

class HandoverRoomRow extends DataClass implements Insertable<HandoverRoomRow> {
  final String id;
  final String handoverId;
  final String name;

  /// ok | defect | uninspected
  final String condition;
  final String notes;
  final int sortOrder;
  final int createdAt;
  final int updatedAt;
  const HandoverRoomRow({
    required this.id,
    required this.handoverId,
    required this.name,
    required this.condition,
    required this.notes,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['handover_id'] = Variable<String>(handoverId);
    map['name'] = Variable<String>(name);
    map['condition'] = Variable<String>(condition);
    map['notes'] = Variable<String>(notes);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  HandoverRoomsCompanion toCompanion(bool nullToAbsent) {
    return HandoverRoomsCompanion(
      id: Value(id),
      handoverId: Value(handoverId),
      name: Value(name),
      condition: Value(condition),
      notes: Value(notes),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory HandoverRoomRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HandoverRoomRow(
      id: serializer.fromJson<String>(json['id']),
      handoverId: serializer.fromJson<String>(json['handoverId']),
      name: serializer.fromJson<String>(json['name']),
      condition: serializer.fromJson<String>(json['condition']),
      notes: serializer.fromJson<String>(json['notes']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'handoverId': serializer.toJson<String>(handoverId),
      'name': serializer.toJson<String>(name),
      'condition': serializer.toJson<String>(condition),
      'notes': serializer.toJson<String>(notes),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  HandoverRoomRow copyWith({
    String? id,
    String? handoverId,
    String? name,
    String? condition,
    String? notes,
    int? sortOrder,
    int? createdAt,
    int? updatedAt,
  }) => HandoverRoomRow(
    id: id ?? this.id,
    handoverId: handoverId ?? this.handoverId,
    name: name ?? this.name,
    condition: condition ?? this.condition,
    notes: notes ?? this.notes,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  HandoverRoomRow copyWithCompanion(HandoverRoomsCompanion data) {
    return HandoverRoomRow(
      id: data.id.present ? data.id.value : this.id,
      handoverId: data.handoverId.present
          ? data.handoverId.value
          : this.handoverId,
      name: data.name.present ? data.name.value : this.name,
      condition: data.condition.present ? data.condition.value : this.condition,
      notes: data.notes.present ? data.notes.value : this.notes,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HandoverRoomRow(')
          ..write('id: $id, ')
          ..write('handoverId: $handoverId, ')
          ..write('name: $name, ')
          ..write('condition: $condition, ')
          ..write('notes: $notes, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    handoverId,
    name,
    condition,
    notes,
    sortOrder,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HandoverRoomRow &&
          other.id == this.id &&
          other.handoverId == this.handoverId &&
          other.name == this.name &&
          other.condition == this.condition &&
          other.notes == this.notes &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class HandoverRoomsCompanion extends UpdateCompanion<HandoverRoomRow> {
  final Value<String> id;
  final Value<String> handoverId;
  final Value<String> name;
  final Value<String> condition;
  final Value<String> notes;
  final Value<int> sortOrder;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const HandoverRoomsCompanion({
    this.id = const Value.absent(),
    this.handoverId = const Value.absent(),
    this.name = const Value.absent(),
    this.condition = const Value.absent(),
    this.notes = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HandoverRoomsCompanion.insert({
    required String id,
    required String handoverId,
    required String name,
    this.condition = const Value.absent(),
    this.notes = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       handoverId = Value(handoverId),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<HandoverRoomRow> custom({
    Expression<String>? id,
    Expression<String>? handoverId,
    Expression<String>? name,
    Expression<String>? condition,
    Expression<String>? notes,
    Expression<int>? sortOrder,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (handoverId != null) 'handover_id': handoverId,
      if (name != null) 'name': name,
      if (condition != null) 'condition': condition,
      if (notes != null) 'notes': notes,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HandoverRoomsCompanion copyWith({
    Value<String>? id,
    Value<String>? handoverId,
    Value<String>? name,
    Value<String>? condition,
    Value<String>? notes,
    Value<int>? sortOrder,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return HandoverRoomsCompanion(
      id: id ?? this.id,
      handoverId: handoverId ?? this.handoverId,
      name: name ?? this.name,
      condition: condition ?? this.condition,
      notes: notes ?? this.notes,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (handoverId.present) {
      map['handover_id'] = Variable<String>(handoverId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HandoverRoomsCompanion(')
          ..write('id: $id, ')
          ..write('handoverId: $handoverId, ')
          ..write('name: $name, ')
          ..write('condition: $condition, ')
          ..write('notes: $notes, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HandoverDefectsTable extends HandoverDefects
    with TableInfo<$HandoverDefectsTable, HandoverDefectRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HandoverDefectsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<String> roomId = GeneratedColumn<String>(
    'room_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
    requiredDuringInsert: false,
    defaultValue: const Constant('minor'),
  );
  static const VerificationMeta _repairCostCentsMeta = const VerificationMeta(
    'repairCostCents',
  );
  @override
  late final GeneratedColumn<int> repairCostCents = GeneratedColumn<int>(
    'repair_cost_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    roomId,
    title,
    description,
    severity,
    repairCostCents,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'handover_defects';
  @override
  VerificationContext validateIntegrity(
    Insertable<HandoverDefectRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roomIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('severity')) {
      context.handle(
        _severityMeta,
        severity.isAcceptableOrUnknown(data['severity']!, _severityMeta),
      );
    }
    if (data.containsKey('repair_cost_cents')) {
      context.handle(
        _repairCostCentsMeta,
        repairCostCents.isAcceptableOrUnknown(
          data['repair_cost_cents']!,
          _repairCostCentsMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HandoverDefectRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HandoverDefectRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      severity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}severity'],
      )!,
      repairCostCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repair_cost_cents'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $HandoverDefectsTable createAlias(String alias) {
    return $HandoverDefectsTable(attachedDatabase, alias);
  }
}

class HandoverDefectRow extends DataClass
    implements Insertable<HandoverDefectRow> {
  final String id;
  final String roomId;
  final String title;
  final String description;

  /// minor | major
  final String severity;

  /// Geschätzte Reparaturkosten in Cent für die Kautionsabrechnung
  /// (v1.2, Spezifikation §10.1). Null = noch nicht beziffert; die
  /// Abrechnung weist das als „nicht beziffert" aus statt still 0 €.
  final int? repairCostCents;
  final int createdAt;
  final int updatedAt;
  const HandoverDefectRow({
    required this.id,
    required this.roomId,
    required this.title,
    required this.description,
    required this.severity,
    this.repairCostCents,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['room_id'] = Variable<String>(roomId);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['severity'] = Variable<String>(severity);
    if (!nullToAbsent || repairCostCents != null) {
      map['repair_cost_cents'] = Variable<int>(repairCostCents);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  HandoverDefectsCompanion toCompanion(bool nullToAbsent) {
    return HandoverDefectsCompanion(
      id: Value(id),
      roomId: Value(roomId),
      title: Value(title),
      description: Value(description),
      severity: Value(severity),
      repairCostCents: repairCostCents == null && nullToAbsent
          ? const Value.absent()
          : Value(repairCostCents),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory HandoverDefectRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HandoverDefectRow(
      id: serializer.fromJson<String>(json['id']),
      roomId: serializer.fromJson<String>(json['roomId']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      severity: serializer.fromJson<String>(json['severity']),
      repairCostCents: serializer.fromJson<int?>(json['repairCostCents']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'roomId': serializer.toJson<String>(roomId),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'severity': serializer.toJson<String>(severity),
      'repairCostCents': serializer.toJson<int?>(repairCostCents),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  HandoverDefectRow copyWith({
    String? id,
    String? roomId,
    String? title,
    String? description,
    String? severity,
    Value<int?> repairCostCents = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => HandoverDefectRow(
    id: id ?? this.id,
    roomId: roomId ?? this.roomId,
    title: title ?? this.title,
    description: description ?? this.description,
    severity: severity ?? this.severity,
    repairCostCents: repairCostCents.present
        ? repairCostCents.value
        : this.repairCostCents,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  HandoverDefectRow copyWithCompanion(HandoverDefectsCompanion data) {
    return HandoverDefectRow(
      id: data.id.present ? data.id.value : this.id,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      severity: data.severity.present ? data.severity.value : this.severity,
      repairCostCents: data.repairCostCents.present
          ? data.repairCostCents.value
          : this.repairCostCents,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HandoverDefectRow(')
          ..write('id: $id, ')
          ..write('roomId: $roomId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('severity: $severity, ')
          ..write('repairCostCents: $repairCostCents, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    roomId,
    title,
    description,
    severity,
    repairCostCents,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HandoverDefectRow &&
          other.id == this.id &&
          other.roomId == this.roomId &&
          other.title == this.title &&
          other.description == this.description &&
          other.severity == this.severity &&
          other.repairCostCents == this.repairCostCents &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class HandoverDefectsCompanion extends UpdateCompanion<HandoverDefectRow> {
  final Value<String> id;
  final Value<String> roomId;
  final Value<String> title;
  final Value<String> description;
  final Value<String> severity;
  final Value<int?> repairCostCents;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const HandoverDefectsCompanion({
    this.id = const Value.absent(),
    this.roomId = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.severity = const Value.absent(),
    this.repairCostCents = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HandoverDefectsCompanion.insert({
    required String id,
    required String roomId,
    required String title,
    this.description = const Value.absent(),
    this.severity = const Value.absent(),
    this.repairCostCents = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       roomId = Value(roomId),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<HandoverDefectRow> custom({
    Expression<String>? id,
    Expression<String>? roomId,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? severity,
    Expression<int>? repairCostCents,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (roomId != null) 'room_id': roomId,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (severity != null) 'severity': severity,
      if (repairCostCents != null) 'repair_cost_cents': repairCostCents,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HandoverDefectsCompanion copyWith({
    Value<String>? id,
    Value<String>? roomId,
    Value<String>? title,
    Value<String>? description,
    Value<String>? severity,
    Value<int?>? repairCostCents,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return HandoverDefectsCompanion(
      id: id ?? this.id,
      roomId: roomId ?? this.roomId,
      title: title ?? this.title,
      description: description ?? this.description,
      severity: severity ?? this.severity,
      repairCostCents: repairCostCents ?? this.repairCostCents,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<String>(roomId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(severity.value);
    }
    if (repairCostCents.present) {
      map['repair_cost_cents'] = Variable<int>(repairCostCents.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HandoverDefectsCompanion(')
          ..write('id: $id, ')
          ..write('roomId: $roomId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('severity: $severity, ')
          ..write('repairCostCents: $repairCostCents, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DefectPhotosTable extends DefectPhotos
    with TableInfo<$DefectPhotosTable, DefectPhotoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DefectPhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _defectIdMeta = const VerificationMeta(
    'defectId',
  );
  @override
  late final GeneratedColumn<String> defectId = GeneratedColumn<String>(
    'defect_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _photoSha256Meta = const VerificationMeta(
    'photoSha256',
  );
  @override
  late final GeneratedColumn<String> photoSha256 = GeneratedColumn<String>(
    'photo_sha256',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    defectId,
    photoPath,
    photoSha256,
    caption,
    sortOrder,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'defect_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<DefectPhotoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('defect_id')) {
      context.handle(
        _defectIdMeta,
        defectId.isAcceptableOrUnknown(data['defect_id']!, _defectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_defectIdMeta);
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    } else if (isInserting) {
      context.missing(_photoPathMeta);
    }
    if (data.containsKey('photo_sha256')) {
      context.handle(
        _photoSha256Meta,
        photoSha256.isAcceptableOrUnknown(
          data['photo_sha256']!,
          _photoSha256Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_photoSha256Meta);
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DefectPhotoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DefectPhotoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      defectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}defect_id'],
      )!,
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      )!,
      photoSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_sha256'],
      )!,
      caption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caption'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DefectPhotosTable createAlias(String alias) {
    return $DefectPhotosTable(attachedDatabase, alias);
  }
}

class DefectPhotoRow extends DataClass implements Insertable<DefectPhotoRow> {
  final String id;
  final String defectId;
  final String photoPath;
  final String photoSha256;
  final String caption;
  final int sortOrder;
  final int createdAt;
  const DefectPhotoRow({
    required this.id,
    required this.defectId,
    required this.photoPath,
    required this.photoSha256,
    required this.caption,
    required this.sortOrder,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['defect_id'] = Variable<String>(defectId);
    map['photo_path'] = Variable<String>(photoPath);
    map['photo_sha256'] = Variable<String>(photoSha256);
    map['caption'] = Variable<String>(caption);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  DefectPhotosCompanion toCompanion(bool nullToAbsent) {
    return DefectPhotosCompanion(
      id: Value(id),
      defectId: Value(defectId),
      photoPath: Value(photoPath),
      photoSha256: Value(photoSha256),
      caption: Value(caption),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
    );
  }

  factory DefectPhotoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DefectPhotoRow(
      id: serializer.fromJson<String>(json['id']),
      defectId: serializer.fromJson<String>(json['defectId']),
      photoPath: serializer.fromJson<String>(json['photoPath']),
      photoSha256: serializer.fromJson<String>(json['photoSha256']),
      caption: serializer.fromJson<String>(json['caption']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'defectId': serializer.toJson<String>(defectId),
      'photoPath': serializer.toJson<String>(photoPath),
      'photoSha256': serializer.toJson<String>(photoSha256),
      'caption': serializer.toJson<String>(caption),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  DefectPhotoRow copyWith({
    String? id,
    String? defectId,
    String? photoPath,
    String? photoSha256,
    String? caption,
    int? sortOrder,
    int? createdAt,
  }) => DefectPhotoRow(
    id: id ?? this.id,
    defectId: defectId ?? this.defectId,
    photoPath: photoPath ?? this.photoPath,
    photoSha256: photoSha256 ?? this.photoSha256,
    caption: caption ?? this.caption,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
  );
  DefectPhotoRow copyWithCompanion(DefectPhotosCompanion data) {
    return DefectPhotoRow(
      id: data.id.present ? data.id.value : this.id,
      defectId: data.defectId.present ? data.defectId.value : this.defectId,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      photoSha256: data.photoSha256.present
          ? data.photoSha256.value
          : this.photoSha256,
      caption: data.caption.present ? data.caption.value : this.caption,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DefectPhotoRow(')
          ..write('id: $id, ')
          ..write('defectId: $defectId, ')
          ..write('photoPath: $photoPath, ')
          ..write('photoSha256: $photoSha256, ')
          ..write('caption: $caption, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    defectId,
    photoPath,
    photoSha256,
    caption,
    sortOrder,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DefectPhotoRow &&
          other.id == this.id &&
          other.defectId == this.defectId &&
          other.photoPath == this.photoPath &&
          other.photoSha256 == this.photoSha256 &&
          other.caption == this.caption &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt);
}

class DefectPhotosCompanion extends UpdateCompanion<DefectPhotoRow> {
  final Value<String> id;
  final Value<String> defectId;
  final Value<String> photoPath;
  final Value<String> photoSha256;
  final Value<String> caption;
  final Value<int> sortOrder;
  final Value<int> createdAt;
  final Value<int> rowid;
  const DefectPhotosCompanion({
    this.id = const Value.absent(),
    this.defectId = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.photoSha256 = const Value.absent(),
    this.caption = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DefectPhotosCompanion.insert({
    required String id,
    required String defectId,
    required String photoPath,
    required String photoSha256,
    this.caption = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       defectId = Value(defectId),
       photoPath = Value(photoPath),
       photoSha256 = Value(photoSha256),
       createdAt = Value(createdAt);
  static Insertable<DefectPhotoRow> custom({
    Expression<String>? id,
    Expression<String>? defectId,
    Expression<String>? photoPath,
    Expression<String>? photoSha256,
    Expression<String>? caption,
    Expression<int>? sortOrder,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (defectId != null) 'defect_id': defectId,
      if (photoPath != null) 'photo_path': photoPath,
      if (photoSha256 != null) 'photo_sha256': photoSha256,
      if (caption != null) 'caption': caption,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DefectPhotosCompanion copyWith({
    Value<String>? id,
    Value<String>? defectId,
    Value<String>? photoPath,
    Value<String>? photoSha256,
    Value<String>? caption,
    Value<int>? sortOrder,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return DefectPhotosCompanion(
      id: id ?? this.id,
      defectId: defectId ?? this.defectId,
      photoPath: photoPath ?? this.photoPath,
      photoSha256: photoSha256 ?? this.photoSha256,
      caption: caption ?? this.caption,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (defectId.present) {
      map['defect_id'] = Variable<String>(defectId.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (photoSha256.present) {
      map['photo_sha256'] = Variable<String>(photoSha256.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DefectPhotosCompanion(')
          ..write('id: $id, ')
          ..write('defectId: $defectId, ')
          ..write('photoPath: $photoPath, ')
          ..write('photoSha256: $photoSha256, ')
          ..write('caption: $caption, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MeterReadingsTable extends MeterReadings
    with TableInfo<$MeterReadingsTable, MeterReadingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MeterReadingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _handoverIdMeta = const VerificationMeta(
    'handoverId',
  );
  @override
  late final GeneratedColumn<String> handoverId = GeneratedColumn<String>(
    'handover_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _meterNumberMeta = const VerificationMeta(
    'meterNumber',
  );
  @override
  late final GeneratedColumn<String> meterNumber = GeneratedColumn<String>(
    'meter_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _previousValueMeta = const VerificationMeta(
    'previousValue',
  );
  @override
  late final GeneratedColumn<double> previousValue = GeneratedColumn<double>(
    'previous_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentValueMeta = const VerificationMeta(
    'currentValue',
  );
  @override
  late final GeneratedColumn<double> currentValue = GeneratedColumn<double>(
    'current_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('kWh'),
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoSha256Meta = const VerificationMeta(
    'photoSha256',
  );
  @override
  late final GeneratedColumn<String> photoSha256 = GeneratedColumn<String>(
    'photo_sha256',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _warningAcknowledgedMeta =
      const VerificationMeta('warningAcknowledged');
  @override
  late final GeneratedColumn<bool> warningAcknowledged = GeneratedColumn<bool>(
    'warning_acknowledged',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("warning_acknowledged" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    handoverId,
    type,
    meterNumber,
    previousValue,
    currentValue,
    unit,
    photoPath,
    photoSha256,
    warningAcknowledged,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meter_readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<MeterReadingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('handover_id')) {
      context.handle(
        _handoverIdMeta,
        handoverId.isAcceptableOrUnknown(data['handover_id']!, _handoverIdMeta),
      );
    } else if (isInserting) {
      context.missing(_handoverIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('meter_number')) {
      context.handle(
        _meterNumberMeta,
        meterNumber.isAcceptableOrUnknown(
          data['meter_number']!,
          _meterNumberMeta,
        ),
      );
    }
    if (data.containsKey('previous_value')) {
      context.handle(
        _previousValueMeta,
        previousValue.isAcceptableOrUnknown(
          data['previous_value']!,
          _previousValueMeta,
        ),
      );
    }
    if (data.containsKey('current_value')) {
      context.handle(
        _currentValueMeta,
        currentValue.isAcceptableOrUnknown(
          data['current_value']!,
          _currentValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentValueMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('photo_sha256')) {
      context.handle(
        _photoSha256Meta,
        photoSha256.isAcceptableOrUnknown(
          data['photo_sha256']!,
          _photoSha256Meta,
        ),
      );
    }
    if (data.containsKey('warning_acknowledged')) {
      context.handle(
        _warningAcknowledgedMeta,
        warningAcknowledged.isAcceptableOrUnknown(
          data['warning_acknowledged']!,
          _warningAcknowledgedMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MeterReadingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MeterReadingRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      handoverId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}handover_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      meterNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meter_number'],
      )!,
      previousValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}previous_value'],
      ),
      currentValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_value'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      photoSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_sha256'],
      ),
      warningAcknowledged: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}warning_acknowledged'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MeterReadingsTable createAlias(String alias) {
    return $MeterReadingsTable(attachedDatabase, alias);
  }
}

class MeterReadingRow extends DataClass implements Insertable<MeterReadingRow> {
  final String id;
  final String handoverId;

  /// electricity | gas | water_cold | water_warm | heating
  final String type;
  final String meterNumber;
  final double? previousValue;
  final double currentValue;
  final String unit;
  final String? photoPath;
  final String? photoSha256;
  final bool warningAcknowledged;
  final String notes;
  final int createdAt;
  final int updatedAt;
  const MeterReadingRow({
    required this.id,
    required this.handoverId,
    required this.type,
    required this.meterNumber,
    this.previousValue,
    required this.currentValue,
    required this.unit,
    this.photoPath,
    this.photoSha256,
    required this.warningAcknowledged,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['handover_id'] = Variable<String>(handoverId);
    map['type'] = Variable<String>(type);
    map['meter_number'] = Variable<String>(meterNumber);
    if (!nullToAbsent || previousValue != null) {
      map['previous_value'] = Variable<double>(previousValue);
    }
    map['current_value'] = Variable<double>(currentValue);
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    if (!nullToAbsent || photoSha256 != null) {
      map['photo_sha256'] = Variable<String>(photoSha256);
    }
    map['warning_acknowledged'] = Variable<bool>(warningAcknowledged);
    map['notes'] = Variable<String>(notes);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  MeterReadingsCompanion toCompanion(bool nullToAbsent) {
    return MeterReadingsCompanion(
      id: Value(id),
      handoverId: Value(handoverId),
      type: Value(type),
      meterNumber: Value(meterNumber),
      previousValue: previousValue == null && nullToAbsent
          ? const Value.absent()
          : Value(previousValue),
      currentValue: Value(currentValue),
      unit: Value(unit),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      photoSha256: photoSha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(photoSha256),
      warningAcknowledged: Value(warningAcknowledged),
      notes: Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MeterReadingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MeterReadingRow(
      id: serializer.fromJson<String>(json['id']),
      handoverId: serializer.fromJson<String>(json['handoverId']),
      type: serializer.fromJson<String>(json['type']),
      meterNumber: serializer.fromJson<String>(json['meterNumber']),
      previousValue: serializer.fromJson<double?>(json['previousValue']),
      currentValue: serializer.fromJson<double>(json['currentValue']),
      unit: serializer.fromJson<String>(json['unit']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      photoSha256: serializer.fromJson<String?>(json['photoSha256']),
      warningAcknowledged: serializer.fromJson<bool>(
        json['warningAcknowledged'],
      ),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'handoverId': serializer.toJson<String>(handoverId),
      'type': serializer.toJson<String>(type),
      'meterNumber': serializer.toJson<String>(meterNumber),
      'previousValue': serializer.toJson<double?>(previousValue),
      'currentValue': serializer.toJson<double>(currentValue),
      'unit': serializer.toJson<String>(unit),
      'photoPath': serializer.toJson<String?>(photoPath),
      'photoSha256': serializer.toJson<String?>(photoSha256),
      'warningAcknowledged': serializer.toJson<bool>(warningAcknowledged),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  MeterReadingRow copyWith({
    String? id,
    String? handoverId,
    String? type,
    String? meterNumber,
    Value<double?> previousValue = const Value.absent(),
    double? currentValue,
    String? unit,
    Value<String?> photoPath = const Value.absent(),
    Value<String?> photoSha256 = const Value.absent(),
    bool? warningAcknowledged,
    String? notes,
    int? createdAt,
    int? updatedAt,
  }) => MeterReadingRow(
    id: id ?? this.id,
    handoverId: handoverId ?? this.handoverId,
    type: type ?? this.type,
    meterNumber: meterNumber ?? this.meterNumber,
    previousValue: previousValue.present
        ? previousValue.value
        : this.previousValue,
    currentValue: currentValue ?? this.currentValue,
    unit: unit ?? this.unit,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    photoSha256: photoSha256.present ? photoSha256.value : this.photoSha256,
    warningAcknowledged: warningAcknowledged ?? this.warningAcknowledged,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MeterReadingRow copyWithCompanion(MeterReadingsCompanion data) {
    return MeterReadingRow(
      id: data.id.present ? data.id.value : this.id,
      handoverId: data.handoverId.present
          ? data.handoverId.value
          : this.handoverId,
      type: data.type.present ? data.type.value : this.type,
      meterNumber: data.meterNumber.present
          ? data.meterNumber.value
          : this.meterNumber,
      previousValue: data.previousValue.present
          ? data.previousValue.value
          : this.previousValue,
      currentValue: data.currentValue.present
          ? data.currentValue.value
          : this.currentValue,
      unit: data.unit.present ? data.unit.value : this.unit,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      photoSha256: data.photoSha256.present
          ? data.photoSha256.value
          : this.photoSha256,
      warningAcknowledged: data.warningAcknowledged.present
          ? data.warningAcknowledged.value
          : this.warningAcknowledged,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MeterReadingRow(')
          ..write('id: $id, ')
          ..write('handoverId: $handoverId, ')
          ..write('type: $type, ')
          ..write('meterNumber: $meterNumber, ')
          ..write('previousValue: $previousValue, ')
          ..write('currentValue: $currentValue, ')
          ..write('unit: $unit, ')
          ..write('photoPath: $photoPath, ')
          ..write('photoSha256: $photoSha256, ')
          ..write('warningAcknowledged: $warningAcknowledged, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    handoverId,
    type,
    meterNumber,
    previousValue,
    currentValue,
    unit,
    photoPath,
    photoSha256,
    warningAcknowledged,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MeterReadingRow &&
          other.id == this.id &&
          other.handoverId == this.handoverId &&
          other.type == this.type &&
          other.meterNumber == this.meterNumber &&
          other.previousValue == this.previousValue &&
          other.currentValue == this.currentValue &&
          other.unit == this.unit &&
          other.photoPath == this.photoPath &&
          other.photoSha256 == this.photoSha256 &&
          other.warningAcknowledged == this.warningAcknowledged &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MeterReadingsCompanion extends UpdateCompanion<MeterReadingRow> {
  final Value<String> id;
  final Value<String> handoverId;
  final Value<String> type;
  final Value<String> meterNumber;
  final Value<double?> previousValue;
  final Value<double> currentValue;
  final Value<String> unit;
  final Value<String?> photoPath;
  final Value<String?> photoSha256;
  final Value<bool> warningAcknowledged;
  final Value<String> notes;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const MeterReadingsCompanion({
    this.id = const Value.absent(),
    this.handoverId = const Value.absent(),
    this.type = const Value.absent(),
    this.meterNumber = const Value.absent(),
    this.previousValue = const Value.absent(),
    this.currentValue = const Value.absent(),
    this.unit = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.photoSha256 = const Value.absent(),
    this.warningAcknowledged = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MeterReadingsCompanion.insert({
    required String id,
    required String handoverId,
    required String type,
    this.meterNumber = const Value.absent(),
    this.previousValue = const Value.absent(),
    required double currentValue,
    this.unit = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.photoSha256 = const Value.absent(),
    this.warningAcknowledged = const Value.absent(),
    this.notes = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       handoverId = Value(handoverId),
       type = Value(type),
       currentValue = Value(currentValue),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MeterReadingRow> custom({
    Expression<String>? id,
    Expression<String>? handoverId,
    Expression<String>? type,
    Expression<String>? meterNumber,
    Expression<double>? previousValue,
    Expression<double>? currentValue,
    Expression<String>? unit,
    Expression<String>? photoPath,
    Expression<String>? photoSha256,
    Expression<bool>? warningAcknowledged,
    Expression<String>? notes,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (handoverId != null) 'handover_id': handoverId,
      if (type != null) 'type': type,
      if (meterNumber != null) 'meter_number': meterNumber,
      if (previousValue != null) 'previous_value': previousValue,
      if (currentValue != null) 'current_value': currentValue,
      if (unit != null) 'unit': unit,
      if (photoPath != null) 'photo_path': photoPath,
      if (photoSha256 != null) 'photo_sha256': photoSha256,
      if (warningAcknowledged != null)
        'warning_acknowledged': warningAcknowledged,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MeterReadingsCompanion copyWith({
    Value<String>? id,
    Value<String>? handoverId,
    Value<String>? type,
    Value<String>? meterNumber,
    Value<double?>? previousValue,
    Value<double>? currentValue,
    Value<String>? unit,
    Value<String?>? photoPath,
    Value<String?>? photoSha256,
    Value<bool>? warningAcknowledged,
    Value<String>? notes,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return MeterReadingsCompanion(
      id: id ?? this.id,
      handoverId: handoverId ?? this.handoverId,
      type: type ?? this.type,
      meterNumber: meterNumber ?? this.meterNumber,
      previousValue: previousValue ?? this.previousValue,
      currentValue: currentValue ?? this.currentValue,
      unit: unit ?? this.unit,
      photoPath: photoPath ?? this.photoPath,
      photoSha256: photoSha256 ?? this.photoSha256,
      warningAcknowledged: warningAcknowledged ?? this.warningAcknowledged,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (handoverId.present) {
      map['handover_id'] = Variable<String>(handoverId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (meterNumber.present) {
      map['meter_number'] = Variable<String>(meterNumber.value);
    }
    if (previousValue.present) {
      map['previous_value'] = Variable<double>(previousValue.value);
    }
    if (currentValue.present) {
      map['current_value'] = Variable<double>(currentValue.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (photoSha256.present) {
      map['photo_sha256'] = Variable<String>(photoSha256.value);
    }
    if (warningAcknowledged.present) {
      map['warning_acknowledged'] = Variable<bool>(warningAcknowledged.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MeterReadingsCompanion(')
          ..write('id: $id, ')
          ..write('handoverId: $handoverId, ')
          ..write('type: $type, ')
          ..write('meterNumber: $meterNumber, ')
          ..write('previousValue: $previousValue, ')
          ..write('currentValue: $currentValue, ')
          ..write('unit: $unit, ')
          ..write('photoPath: $photoPath, ')
          ..write('photoSha256: $photoSha256, ')
          ..write('warningAcknowledged: $warningAcknowledged, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KeysInventoryTable extends KeysInventory
    with TableInfo<$KeysInventoryTable, KeyInventoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KeysInventoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _handoverIdMeta = const VerificationMeta(
    'handoverId',
  );
  @override
  late final GeneratedColumn<String> handoverId = GeneratedColumn<String>(
    'handover_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keyTypeMeta = const VerificationMeta(
    'keyType',
  );
  @override
  late final GeneratedColumn<String> keyType = GeneratedColumn<String>(
    'key_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _handedOverMeta = const VerificationMeta(
    'handedOver',
  );
  @override
  late final GeneratedColumn<bool> handedOver = GeneratedColumn<bool>(
    'handed_over',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("handed_over" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    handoverId,
    keyType,
    quantity,
    label,
    handedOver,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'keys_inventory';
  @override
  VerificationContext validateIntegrity(
    Insertable<KeyInventoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('handover_id')) {
      context.handle(
        _handoverIdMeta,
        handoverId.isAcceptableOrUnknown(data['handover_id']!, _handoverIdMeta),
      );
    } else if (isInserting) {
      context.missing(_handoverIdMeta);
    }
    if (data.containsKey('key_type')) {
      context.handle(
        _keyTypeMeta,
        keyType.isAcceptableOrUnknown(data['key_type']!, _keyTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_keyTypeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    }
    if (data.containsKey('handed_over')) {
      context.handle(
        _handedOverMeta,
        handedOver.isAcceptableOrUnknown(data['handed_over']!, _handedOverMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KeyInventoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KeyInventoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      handoverId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}handover_id'],
      )!,
      keyType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key_type'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      handedOver: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}handed_over'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $KeysInventoryTable createAlias(String alias) {
    return $KeysInventoryTable(attachedDatabase, alias);
  }
}

class KeyInventoryRow extends DataClass implements Insertable<KeyInventoryRow> {
  final String id;
  final String handoverId;
  final String keyType;
  final int quantity;
  final String label;
  final bool handedOver;
  final int createdAt;
  final int updatedAt;
  const KeyInventoryRow({
    required this.id,
    required this.handoverId,
    required this.keyType,
    required this.quantity,
    required this.label,
    required this.handedOver,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['handover_id'] = Variable<String>(handoverId);
    map['key_type'] = Variable<String>(keyType);
    map['quantity'] = Variable<int>(quantity);
    map['label'] = Variable<String>(label);
    map['handed_over'] = Variable<bool>(handedOver);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  KeysInventoryCompanion toCompanion(bool nullToAbsent) {
    return KeysInventoryCompanion(
      id: Value(id),
      handoverId: Value(handoverId),
      keyType: Value(keyType),
      quantity: Value(quantity),
      label: Value(label),
      handedOver: Value(handedOver),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory KeyInventoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KeyInventoryRow(
      id: serializer.fromJson<String>(json['id']),
      handoverId: serializer.fromJson<String>(json['handoverId']),
      keyType: serializer.fromJson<String>(json['keyType']),
      quantity: serializer.fromJson<int>(json['quantity']),
      label: serializer.fromJson<String>(json['label']),
      handedOver: serializer.fromJson<bool>(json['handedOver']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'handoverId': serializer.toJson<String>(handoverId),
      'keyType': serializer.toJson<String>(keyType),
      'quantity': serializer.toJson<int>(quantity),
      'label': serializer.toJson<String>(label),
      'handedOver': serializer.toJson<bool>(handedOver),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  KeyInventoryRow copyWith({
    String? id,
    String? handoverId,
    String? keyType,
    int? quantity,
    String? label,
    bool? handedOver,
    int? createdAt,
    int? updatedAt,
  }) => KeyInventoryRow(
    id: id ?? this.id,
    handoverId: handoverId ?? this.handoverId,
    keyType: keyType ?? this.keyType,
    quantity: quantity ?? this.quantity,
    label: label ?? this.label,
    handedOver: handedOver ?? this.handedOver,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  KeyInventoryRow copyWithCompanion(KeysInventoryCompanion data) {
    return KeyInventoryRow(
      id: data.id.present ? data.id.value : this.id,
      handoverId: data.handoverId.present
          ? data.handoverId.value
          : this.handoverId,
      keyType: data.keyType.present ? data.keyType.value : this.keyType,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      label: data.label.present ? data.label.value : this.label,
      handedOver: data.handedOver.present
          ? data.handedOver.value
          : this.handedOver,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KeyInventoryRow(')
          ..write('id: $id, ')
          ..write('handoverId: $handoverId, ')
          ..write('keyType: $keyType, ')
          ..write('quantity: $quantity, ')
          ..write('label: $label, ')
          ..write('handedOver: $handedOver, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    handoverId,
    keyType,
    quantity,
    label,
    handedOver,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KeyInventoryRow &&
          other.id == this.id &&
          other.handoverId == this.handoverId &&
          other.keyType == this.keyType &&
          other.quantity == this.quantity &&
          other.label == this.label &&
          other.handedOver == this.handedOver &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class KeysInventoryCompanion extends UpdateCompanion<KeyInventoryRow> {
  final Value<String> id;
  final Value<String> handoverId;
  final Value<String> keyType;
  final Value<int> quantity;
  final Value<String> label;
  final Value<bool> handedOver;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const KeysInventoryCompanion({
    this.id = const Value.absent(),
    this.handoverId = const Value.absent(),
    this.keyType = const Value.absent(),
    this.quantity = const Value.absent(),
    this.label = const Value.absent(),
    this.handedOver = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KeysInventoryCompanion.insert({
    required String id,
    required String handoverId,
    required String keyType,
    this.quantity = const Value.absent(),
    this.label = const Value.absent(),
    this.handedOver = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       handoverId = Value(handoverId),
       keyType = Value(keyType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<KeyInventoryRow> custom({
    Expression<String>? id,
    Expression<String>? handoverId,
    Expression<String>? keyType,
    Expression<int>? quantity,
    Expression<String>? label,
    Expression<bool>? handedOver,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (handoverId != null) 'handover_id': handoverId,
      if (keyType != null) 'key_type': keyType,
      if (quantity != null) 'quantity': quantity,
      if (label != null) 'label': label,
      if (handedOver != null) 'handed_over': handedOver,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KeysInventoryCompanion copyWith({
    Value<String>? id,
    Value<String>? handoverId,
    Value<String>? keyType,
    Value<int>? quantity,
    Value<String>? label,
    Value<bool>? handedOver,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return KeysInventoryCompanion(
      id: id ?? this.id,
      handoverId: handoverId ?? this.handoverId,
      keyType: keyType ?? this.keyType,
      quantity: quantity ?? this.quantity,
      label: label ?? this.label,
      handedOver: handedOver ?? this.handedOver,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (handoverId.present) {
      map['handover_id'] = Variable<String>(handoverId.value);
    }
    if (keyType.present) {
      map['key_type'] = Variable<String>(keyType.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (handedOver.present) {
      map['handed_over'] = Variable<bool>(handedOver.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KeysInventoryCompanion(')
          ..write('id: $id, ')
          ..write('handoverId: $handoverId, ')
          ..write('keyType: $keyType, ')
          ..write('quantity: $quantity, ')
          ..write('label: $label, ')
          ..write('handedOver: $handedOver, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LedgerEntriesTable extends LedgerEntries
    with TableInfo<$LedgerEntriesTable, LedgerEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LedgerEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scopeMeta = const VerificationMeta('scope');
  @override
  late final GeneratedColumn<String> scope = GeneratedColumn<String>(
    'scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refIdMeta = const VerificationMeta('refId');
  @override
  late final GeneratedColumn<String> refId = GeneratedColumn<String>(
    'ref_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entryDateMeta = const VerificationMeta(
    'entryDate',
  );
  @override
  late final GeneratedColumn<int> entryDate = GeneratedColumn<int>(
    'entry_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receiptPathMeta = const VerificationMeta(
    'receiptPath',
  );
  @override
  late final GeneratedColumn<String> receiptPath = GeneratedColumn<String>(
    'receipt_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scope,
    refId,
    title,
    amountCents,
    entryDate,
    receiptPath,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ledger_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<LedgerEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('scope')) {
      context.handle(
        _scopeMeta,
        scope.isAcceptableOrUnknown(data['scope']!, _scopeMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeMeta);
    }
    if (data.containsKey('ref_id')) {
      context.handle(
        _refIdMeta,
        refId.isAcceptableOrUnknown(data['ref_id']!, _refIdMeta),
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
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('entry_date')) {
      context.handle(
        _entryDateMeta,
        entryDate.isAcceptableOrUnknown(data['entry_date']!, _entryDateMeta),
      );
    } else if (isInserting) {
      context.missing(_entryDateMeta);
    }
    if (data.containsKey('receipt_path')) {
      context.handle(
        _receiptPathMeta,
        receiptPath.isAcceptableOrUnknown(
          data['receipt_path']!,
          _receiptPathMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LedgerEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LedgerEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      scope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope'],
      )!,
      refId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
      entryDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}entry_date'],
      )!,
      receiptPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_path'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LedgerEntriesTable createAlias(String alias) {
    return $LedgerEntriesTable(attachedDatabase, alias);
  }
}

class LedgerEntryRow extends DataClass implements Insertable<LedgerEntryRow> {
  final String id;

  /// move | deposit | rent | subscription | other
  final String scope;

  /// Lose Referenz auf das verknüpfte Objekt (polymorph, daher ohne FK).
  final String? refId;
  final String title;
  final int amountCents;
  final int entryDate;
  final String? receiptPath;
  final String notes;
  final int createdAt;
  final int updatedAt;
  const LedgerEntryRow({
    required this.id,
    required this.scope,
    this.refId,
    required this.title,
    required this.amountCents,
    required this.entryDate,
    this.receiptPath,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['scope'] = Variable<String>(scope);
    if (!nullToAbsent || refId != null) {
      map['ref_id'] = Variable<String>(refId);
    }
    map['title'] = Variable<String>(title);
    map['amount_cents'] = Variable<int>(amountCents);
    map['entry_date'] = Variable<int>(entryDate);
    if (!nullToAbsent || receiptPath != null) {
      map['receipt_path'] = Variable<String>(receiptPath);
    }
    map['notes'] = Variable<String>(notes);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  LedgerEntriesCompanion toCompanion(bool nullToAbsent) {
    return LedgerEntriesCompanion(
      id: Value(id),
      scope: Value(scope),
      refId: refId == null && nullToAbsent
          ? const Value.absent()
          : Value(refId),
      title: Value(title),
      amountCents: Value(amountCents),
      entryDate: Value(entryDate),
      receiptPath: receiptPath == null && nullToAbsent
          ? const Value.absent()
          : Value(receiptPath),
      notes: Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LedgerEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LedgerEntryRow(
      id: serializer.fromJson<String>(json['id']),
      scope: serializer.fromJson<String>(json['scope']),
      refId: serializer.fromJson<String?>(json['refId']),
      title: serializer.fromJson<String>(json['title']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      entryDate: serializer.fromJson<int>(json['entryDate']),
      receiptPath: serializer.fromJson<String?>(json['receiptPath']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'scope': serializer.toJson<String>(scope),
      'refId': serializer.toJson<String?>(refId),
      'title': serializer.toJson<String>(title),
      'amountCents': serializer.toJson<int>(amountCents),
      'entryDate': serializer.toJson<int>(entryDate),
      'receiptPath': serializer.toJson<String?>(receiptPath),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  LedgerEntryRow copyWith({
    String? id,
    String? scope,
    Value<String?> refId = const Value.absent(),
    String? title,
    int? amountCents,
    int? entryDate,
    Value<String?> receiptPath = const Value.absent(),
    String? notes,
    int? createdAt,
    int? updatedAt,
  }) => LedgerEntryRow(
    id: id ?? this.id,
    scope: scope ?? this.scope,
    refId: refId.present ? refId.value : this.refId,
    title: title ?? this.title,
    amountCents: amountCents ?? this.amountCents,
    entryDate: entryDate ?? this.entryDate,
    receiptPath: receiptPath.present ? receiptPath.value : this.receiptPath,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LedgerEntryRow copyWithCompanion(LedgerEntriesCompanion data) {
    return LedgerEntryRow(
      id: data.id.present ? data.id.value : this.id,
      scope: data.scope.present ? data.scope.value : this.scope,
      refId: data.refId.present ? data.refId.value : this.refId,
      title: data.title.present ? data.title.value : this.title,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
      entryDate: data.entryDate.present ? data.entryDate.value : this.entryDate,
      receiptPath: data.receiptPath.present
          ? data.receiptPath.value
          : this.receiptPath,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LedgerEntryRow(')
          ..write('id: $id, ')
          ..write('scope: $scope, ')
          ..write('refId: $refId, ')
          ..write('title: $title, ')
          ..write('amountCents: $amountCents, ')
          ..write('entryDate: $entryDate, ')
          ..write('receiptPath: $receiptPath, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    scope,
    refId,
    title,
    amountCents,
    entryDate,
    receiptPath,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LedgerEntryRow &&
          other.id == this.id &&
          other.scope == this.scope &&
          other.refId == this.refId &&
          other.title == this.title &&
          other.amountCents == this.amountCents &&
          other.entryDate == this.entryDate &&
          other.receiptPath == this.receiptPath &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LedgerEntriesCompanion extends UpdateCompanion<LedgerEntryRow> {
  final Value<String> id;
  final Value<String> scope;
  final Value<String?> refId;
  final Value<String> title;
  final Value<int> amountCents;
  final Value<int> entryDate;
  final Value<String?> receiptPath;
  final Value<String> notes;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const LedgerEntriesCompanion({
    this.id = const Value.absent(),
    this.scope = const Value.absent(),
    this.refId = const Value.absent(),
    this.title = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.entryDate = const Value.absent(),
    this.receiptPath = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LedgerEntriesCompanion.insert({
    required String id,
    required String scope,
    this.refId = const Value.absent(),
    required String title,
    required int amountCents,
    required int entryDate,
    this.receiptPath = const Value.absent(),
    this.notes = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       scope = Value(scope),
       title = Value(title),
       amountCents = Value(amountCents),
       entryDate = Value(entryDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LedgerEntryRow> custom({
    Expression<String>? id,
    Expression<String>? scope,
    Expression<String>? refId,
    Expression<String>? title,
    Expression<int>? amountCents,
    Expression<int>? entryDate,
    Expression<String>? receiptPath,
    Expression<String>? notes,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scope != null) 'scope': scope,
      if (refId != null) 'ref_id': refId,
      if (title != null) 'title': title,
      if (amountCents != null) 'amount_cents': amountCents,
      if (entryDate != null) 'entry_date': entryDate,
      if (receiptPath != null) 'receipt_path': receiptPath,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LedgerEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? scope,
    Value<String?>? refId,
    Value<String>? title,
    Value<int>? amountCents,
    Value<int>? entryDate,
    Value<String?>? receiptPath,
    Value<String>? notes,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return LedgerEntriesCompanion(
      id: id ?? this.id,
      scope: scope ?? this.scope,
      refId: refId ?? this.refId,
      title: title ?? this.title,
      amountCents: amountCents ?? this.amountCents,
      entryDate: entryDate ?? this.entryDate,
      receiptPath: receiptPath ?? this.receiptPath,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (scope.present) {
      map['scope'] = Variable<String>(scope.value);
    }
    if (refId.present) {
      map['ref_id'] = Variable<String>(refId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (entryDate.present) {
      map['entry_date'] = Variable<int>(entryDate.value);
    }
    if (receiptPath.present) {
      map['receipt_path'] = Variable<String>(receiptPath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LedgerEntriesCompanion(')
          ..write('id: $id, ')
          ..write('scope: $scope, ')
          ..write('refId: $refId, ')
          ..write('title: $title, ')
          ..write('amountCents: $amountCents, ')
          ..write('entryDate: $entryDate, ')
          ..write('receiptPath: $receiptPath, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VaultDocumentsTable extends VaultDocuments
    with TableInfo<$VaultDocumentsTable, VaultDocumentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VaultDocumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    requiredDuringInsert: false,
    defaultValue: const Constant('other'),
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
  static const VerificationMeta _fileSha256Meta = const VerificationMeta(
    'fileSha256',
  );
  @override
  late final GeneratedColumn<String> fileSha256 = GeneratedColumn<String>(
    'file_sha256',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _fileSizeBytesMeta = const VerificationMeta(
    'fileSizeBytes',
  );
  @override
  late final GeneratedColumn<int> fileSizeBytes = GeneratedColumn<int>(
    'file_size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isEncryptedMeta = const VerificationMeta(
    'isEncrypted',
  );
  @override
  late final GeneratedColumn<bool> isEncrypted = GeneratedColumn<bool>(
    'is_encrypted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_encrypted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _ocrTextMeta = const VerificationMeta(
    'ocrText',
  );
  @override
  late final GeneratedColumn<String> ocrText = GeneratedColumn<String>(
    'ocr_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _cancelledAtMeta = const VerificationMeta(
    'cancelledAt',
  );
  @override
  late final GeneratedColumn<int> cancelledAt = GeneratedColumn<int>(
    'cancelled_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contractEndDateMeta = const VerificationMeta(
    'contractEndDate',
  );
  @override
  late final GeneratedColumn<int> contractEndDate = GeneratedColumn<int>(
    'contract_end_date',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noticePeriodDaysMeta = const VerificationMeta(
    'noticePeriodDays',
  );
  @override
  late final GeneratedColumn<int> noticePeriodDays = GeneratedColumn<int>(
    'notice_period_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noticePeriodUnitMeta = const VerificationMeta(
    'noticePeriodUnit',
  );
  @override
  late final GeneratedColumn<String> noticePeriodUnit = GeneratedColumn<String>(
    'notice_period_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('days'),
  );
  static const VerificationMeta _reminderEnabledMeta = const VerificationMeta(
    'reminderEnabled',
  );
  @override
  late final GeneratedColumn<bool> reminderEnabled = GeneratedColumn<bool>(
    'reminder_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reminder_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    category,
    filePath,
    fileSha256,
    mimeType,
    fileSizeBytes,
    isEncrypted,
    ocrText,
    status,
    cancelledAt,
    contractEndDate,
    noticePeriodDays,
    noticePeriodUnit,
    reminderEnabled,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vault_documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<VaultDocumentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    }
    if (data.containsKey('file_sha256')) {
      context.handle(
        _fileSha256Meta,
        fileSha256.isAcceptableOrUnknown(data['file_sha256']!, _fileSha256Meta),
      );
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    }
    if (data.containsKey('file_size_bytes')) {
      context.handle(
        _fileSizeBytesMeta,
        fileSizeBytes.isAcceptableOrUnknown(
          data['file_size_bytes']!,
          _fileSizeBytesMeta,
        ),
      );
    }
    if (data.containsKey('is_encrypted')) {
      context.handle(
        _isEncryptedMeta,
        isEncrypted.isAcceptableOrUnknown(
          data['is_encrypted']!,
          _isEncryptedMeta,
        ),
      );
    }
    if (data.containsKey('ocr_text')) {
      context.handle(
        _ocrTextMeta,
        ocrText.isAcceptableOrUnknown(data['ocr_text']!, _ocrTextMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('cancelled_at')) {
      context.handle(
        _cancelledAtMeta,
        cancelledAt.isAcceptableOrUnknown(
          data['cancelled_at']!,
          _cancelledAtMeta,
        ),
      );
    }
    if (data.containsKey('contract_end_date')) {
      context.handle(
        _contractEndDateMeta,
        contractEndDate.isAcceptableOrUnknown(
          data['contract_end_date']!,
          _contractEndDateMeta,
        ),
      );
    }
    if (data.containsKey('notice_period_days')) {
      context.handle(
        _noticePeriodDaysMeta,
        noticePeriodDays.isAcceptableOrUnknown(
          data['notice_period_days']!,
          _noticePeriodDaysMeta,
        ),
      );
    }
    if (data.containsKey('notice_period_unit')) {
      context.handle(
        _noticePeriodUnitMeta,
        noticePeriodUnit.isAcceptableOrUnknown(
          data['notice_period_unit']!,
          _noticePeriodUnitMeta,
        ),
      );
    }
    if (data.containsKey('reminder_enabled')) {
      context.handle(
        _reminderEnabledMeta,
        reminderEnabled.isAcceptableOrUnknown(
          data['reminder_enabled']!,
          _reminderEnabledMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VaultDocumentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VaultDocumentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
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
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      ),
      fileSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_sha256'],
      ),
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      )!,
      fileSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}file_size_bytes'],
      )!,
      isEncrypted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_encrypted'],
      )!,
      ocrText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ocr_text'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      cancelledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cancelled_at'],
      ),
      contractEndDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}contract_end_date'],
      ),
      noticePeriodDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}notice_period_days'],
      ),
      noticePeriodUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notice_period_unit'],
      )!,
      reminderEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reminder_enabled'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $VaultDocumentsTable createAlias(String alias) {
    return $VaultDocumentsTable(attachedDatabase, alias);
  }
}

class VaultDocumentRow extends DataClass
    implements Insertable<VaultDocumentRow> {
  final String id;
  final String title;

  /// contract | insurance | id_copy | invoice | warranty | other
  final String category;
  final String? filePath;
  final String? fileSha256;
  final String mimeType;
  final int fileSizeBytes;

  /// v1 immer false; Feld für eine mögliche v2-Verschlüsselung at rest
  /// reserviert. Die UI verspricht daraus nichts (Spezifikation §6.2).
  final bool isEncrypted;
  final String? ocrText;

  /// active | cancelled | archived — nur aktive Dokumente lösen
  /// Erinnerungen aus; gekündigte/archivierte bleiben ohne weitere
  /// Benachrichtigungen (Spezifikation §6.2/§12).
  final String status;

  /// Zeitpunkt der Kündigung (Unix-Millis), nur bei status = cancelled.
  final int? cancelledAt;
  final int? contractEndDate;
  final int? noticePeriodDays;

  /// Einheit zu notice_period_days: days | weeks | months
  /// (v1.2, Spezifikation §12). Default days wie bisheriges Verhalten.
  final String noticePeriodUnit;
  final bool reminderEnabled;
  final String notes;
  final int createdAt;
  final int updatedAt;
  const VaultDocumentRow({
    required this.id,
    required this.title,
    required this.category,
    this.filePath,
    this.fileSha256,
    required this.mimeType,
    required this.fileSizeBytes,
    required this.isEncrypted,
    this.ocrText,
    required this.status,
    this.cancelledAt,
    this.contractEndDate,
    this.noticePeriodDays,
    required this.noticePeriodUnit,
    required this.reminderEnabled,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || filePath != null) {
      map['file_path'] = Variable<String>(filePath);
    }
    if (!nullToAbsent || fileSha256 != null) {
      map['file_sha256'] = Variable<String>(fileSha256);
    }
    map['mime_type'] = Variable<String>(mimeType);
    map['file_size_bytes'] = Variable<int>(fileSizeBytes);
    map['is_encrypted'] = Variable<bool>(isEncrypted);
    if (!nullToAbsent || ocrText != null) {
      map['ocr_text'] = Variable<String>(ocrText);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || cancelledAt != null) {
      map['cancelled_at'] = Variable<int>(cancelledAt);
    }
    if (!nullToAbsent || contractEndDate != null) {
      map['contract_end_date'] = Variable<int>(contractEndDate);
    }
    if (!nullToAbsent || noticePeriodDays != null) {
      map['notice_period_days'] = Variable<int>(noticePeriodDays);
    }
    map['notice_period_unit'] = Variable<String>(noticePeriodUnit);
    map['reminder_enabled'] = Variable<bool>(reminderEnabled);
    map['notes'] = Variable<String>(notes);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  VaultDocumentsCompanion toCompanion(bool nullToAbsent) {
    return VaultDocumentsCompanion(
      id: Value(id),
      title: Value(title),
      category: Value(category),
      filePath: filePath == null && nullToAbsent
          ? const Value.absent()
          : Value(filePath),
      fileSha256: fileSha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(fileSha256),
      mimeType: Value(mimeType),
      fileSizeBytes: Value(fileSizeBytes),
      isEncrypted: Value(isEncrypted),
      ocrText: ocrText == null && nullToAbsent
          ? const Value.absent()
          : Value(ocrText),
      status: Value(status),
      cancelledAt: cancelledAt == null && nullToAbsent
          ? const Value.absent()
          : Value(cancelledAt),
      contractEndDate: contractEndDate == null && nullToAbsent
          ? const Value.absent()
          : Value(contractEndDate),
      noticePeriodDays: noticePeriodDays == null && nullToAbsent
          ? const Value.absent()
          : Value(noticePeriodDays),
      noticePeriodUnit: Value(noticePeriodUnit),
      reminderEnabled: Value(reminderEnabled),
      notes: Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory VaultDocumentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VaultDocumentRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      filePath: serializer.fromJson<String?>(json['filePath']),
      fileSha256: serializer.fromJson<String?>(json['fileSha256']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      fileSizeBytes: serializer.fromJson<int>(json['fileSizeBytes']),
      isEncrypted: serializer.fromJson<bool>(json['isEncrypted']),
      ocrText: serializer.fromJson<String?>(json['ocrText']),
      status: serializer.fromJson<String>(json['status']),
      cancelledAt: serializer.fromJson<int?>(json['cancelledAt']),
      contractEndDate: serializer.fromJson<int?>(json['contractEndDate']),
      noticePeriodDays: serializer.fromJson<int?>(json['noticePeriodDays']),
      noticePeriodUnit: serializer.fromJson<String>(json['noticePeriodUnit']),
      reminderEnabled: serializer.fromJson<bool>(json['reminderEnabled']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'filePath': serializer.toJson<String?>(filePath),
      'fileSha256': serializer.toJson<String?>(fileSha256),
      'mimeType': serializer.toJson<String>(mimeType),
      'fileSizeBytes': serializer.toJson<int>(fileSizeBytes),
      'isEncrypted': serializer.toJson<bool>(isEncrypted),
      'ocrText': serializer.toJson<String?>(ocrText),
      'status': serializer.toJson<String>(status),
      'cancelledAt': serializer.toJson<int?>(cancelledAt),
      'contractEndDate': serializer.toJson<int?>(contractEndDate),
      'noticePeriodDays': serializer.toJson<int?>(noticePeriodDays),
      'noticePeriodUnit': serializer.toJson<String>(noticePeriodUnit),
      'reminderEnabled': serializer.toJson<bool>(reminderEnabled),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  VaultDocumentRow copyWith({
    String? id,
    String? title,
    String? category,
    Value<String?> filePath = const Value.absent(),
    Value<String?> fileSha256 = const Value.absent(),
    String? mimeType,
    int? fileSizeBytes,
    bool? isEncrypted,
    Value<String?> ocrText = const Value.absent(),
    String? status,
    Value<int?> cancelledAt = const Value.absent(),
    Value<int?> contractEndDate = const Value.absent(),
    Value<int?> noticePeriodDays = const Value.absent(),
    String? noticePeriodUnit,
    bool? reminderEnabled,
    String? notes,
    int? createdAt,
    int? updatedAt,
  }) => VaultDocumentRow(
    id: id ?? this.id,
    title: title ?? this.title,
    category: category ?? this.category,
    filePath: filePath.present ? filePath.value : this.filePath,
    fileSha256: fileSha256.present ? fileSha256.value : this.fileSha256,
    mimeType: mimeType ?? this.mimeType,
    fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
    isEncrypted: isEncrypted ?? this.isEncrypted,
    ocrText: ocrText.present ? ocrText.value : this.ocrText,
    status: status ?? this.status,
    cancelledAt: cancelledAt.present ? cancelledAt.value : this.cancelledAt,
    contractEndDate: contractEndDate.present
        ? contractEndDate.value
        : this.contractEndDate,
    noticePeriodDays: noticePeriodDays.present
        ? noticePeriodDays.value
        : this.noticePeriodDays,
    noticePeriodUnit: noticePeriodUnit ?? this.noticePeriodUnit,
    reminderEnabled: reminderEnabled ?? this.reminderEnabled,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  VaultDocumentRow copyWithCompanion(VaultDocumentsCompanion data) {
    return VaultDocumentRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      fileSha256: data.fileSha256.present
          ? data.fileSha256.value
          : this.fileSha256,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      fileSizeBytes: data.fileSizeBytes.present
          ? data.fileSizeBytes.value
          : this.fileSizeBytes,
      isEncrypted: data.isEncrypted.present
          ? data.isEncrypted.value
          : this.isEncrypted,
      ocrText: data.ocrText.present ? data.ocrText.value : this.ocrText,
      status: data.status.present ? data.status.value : this.status,
      cancelledAt: data.cancelledAt.present
          ? data.cancelledAt.value
          : this.cancelledAt,
      contractEndDate: data.contractEndDate.present
          ? data.contractEndDate.value
          : this.contractEndDate,
      noticePeriodDays: data.noticePeriodDays.present
          ? data.noticePeriodDays.value
          : this.noticePeriodDays,
      noticePeriodUnit: data.noticePeriodUnit.present
          ? data.noticePeriodUnit.value
          : this.noticePeriodUnit,
      reminderEnabled: data.reminderEnabled.present
          ? data.reminderEnabled.value
          : this.reminderEnabled,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VaultDocumentRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('filePath: $filePath, ')
          ..write('fileSha256: $fileSha256, ')
          ..write('mimeType: $mimeType, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('isEncrypted: $isEncrypted, ')
          ..write('ocrText: $ocrText, ')
          ..write('status: $status, ')
          ..write('cancelledAt: $cancelledAt, ')
          ..write('contractEndDate: $contractEndDate, ')
          ..write('noticePeriodDays: $noticePeriodDays, ')
          ..write('noticePeriodUnit: $noticePeriodUnit, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    category,
    filePath,
    fileSha256,
    mimeType,
    fileSizeBytes,
    isEncrypted,
    ocrText,
    status,
    cancelledAt,
    contractEndDate,
    noticePeriodDays,
    noticePeriodUnit,
    reminderEnabled,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VaultDocumentRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.category == this.category &&
          other.filePath == this.filePath &&
          other.fileSha256 == this.fileSha256 &&
          other.mimeType == this.mimeType &&
          other.fileSizeBytes == this.fileSizeBytes &&
          other.isEncrypted == this.isEncrypted &&
          other.ocrText == this.ocrText &&
          other.status == this.status &&
          other.cancelledAt == this.cancelledAt &&
          other.contractEndDate == this.contractEndDate &&
          other.noticePeriodDays == this.noticePeriodDays &&
          other.noticePeriodUnit == this.noticePeriodUnit &&
          other.reminderEnabled == this.reminderEnabled &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class VaultDocumentsCompanion extends UpdateCompanion<VaultDocumentRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> category;
  final Value<String?> filePath;
  final Value<String?> fileSha256;
  final Value<String> mimeType;
  final Value<int> fileSizeBytes;
  final Value<bool> isEncrypted;
  final Value<String?> ocrText;
  final Value<String> status;
  final Value<int?> cancelledAt;
  final Value<int?> contractEndDate;
  final Value<int?> noticePeriodDays;
  final Value<String> noticePeriodUnit;
  final Value<bool> reminderEnabled;
  final Value<String> notes;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const VaultDocumentsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.filePath = const Value.absent(),
    this.fileSha256 = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.isEncrypted = const Value.absent(),
    this.ocrText = const Value.absent(),
    this.status = const Value.absent(),
    this.cancelledAt = const Value.absent(),
    this.contractEndDate = const Value.absent(),
    this.noticePeriodDays = const Value.absent(),
    this.noticePeriodUnit = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VaultDocumentsCompanion.insert({
    required String id,
    required String title,
    this.category = const Value.absent(),
    this.filePath = const Value.absent(),
    this.fileSha256 = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.isEncrypted = const Value.absent(),
    this.ocrText = const Value.absent(),
    this.status = const Value.absent(),
    this.cancelledAt = const Value.absent(),
    this.contractEndDate = const Value.absent(),
    this.noticePeriodDays = const Value.absent(),
    this.noticePeriodUnit = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.notes = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<VaultDocumentRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? filePath,
    Expression<String>? fileSha256,
    Expression<String>? mimeType,
    Expression<int>? fileSizeBytes,
    Expression<bool>? isEncrypted,
    Expression<String>? ocrText,
    Expression<String>? status,
    Expression<int>? cancelledAt,
    Expression<int>? contractEndDate,
    Expression<int>? noticePeriodDays,
    Expression<String>? noticePeriodUnit,
    Expression<bool>? reminderEnabled,
    Expression<String>? notes,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (filePath != null) 'file_path': filePath,
      if (fileSha256 != null) 'file_sha256': fileSha256,
      if (mimeType != null) 'mime_type': mimeType,
      if (fileSizeBytes != null) 'file_size_bytes': fileSizeBytes,
      if (isEncrypted != null) 'is_encrypted': isEncrypted,
      if (ocrText != null) 'ocr_text': ocrText,
      if (status != null) 'status': status,
      if (cancelledAt != null) 'cancelled_at': cancelledAt,
      if (contractEndDate != null) 'contract_end_date': contractEndDate,
      if (noticePeriodDays != null) 'notice_period_days': noticePeriodDays,
      if (noticePeriodUnit != null) 'notice_period_unit': noticePeriodUnit,
      if (reminderEnabled != null) 'reminder_enabled': reminderEnabled,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VaultDocumentsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? category,
    Value<String?>? filePath,
    Value<String?>? fileSha256,
    Value<String>? mimeType,
    Value<int>? fileSizeBytes,
    Value<bool>? isEncrypted,
    Value<String?>? ocrText,
    Value<String>? status,
    Value<int?>? cancelledAt,
    Value<int?>? contractEndDate,
    Value<int?>? noticePeriodDays,
    Value<String>? noticePeriodUnit,
    Value<bool>? reminderEnabled,
    Value<String>? notes,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return VaultDocumentsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      filePath: filePath ?? this.filePath,
      fileSha256: fileSha256 ?? this.fileSha256,
      mimeType: mimeType ?? this.mimeType,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      isEncrypted: isEncrypted ?? this.isEncrypted,
      ocrText: ocrText ?? this.ocrText,
      status: status ?? this.status,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      contractEndDate: contractEndDate ?? this.contractEndDate,
      noticePeriodDays: noticePeriodDays ?? this.noticePeriodDays,
      noticePeriodUnit: noticePeriodUnit ?? this.noticePeriodUnit,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (fileSha256.present) {
      map['file_sha256'] = Variable<String>(fileSha256.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (fileSizeBytes.present) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes.value);
    }
    if (isEncrypted.present) {
      map['is_encrypted'] = Variable<bool>(isEncrypted.value);
    }
    if (ocrText.present) {
      map['ocr_text'] = Variable<String>(ocrText.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (cancelledAt.present) {
      map['cancelled_at'] = Variable<int>(cancelledAt.value);
    }
    if (contractEndDate.present) {
      map['contract_end_date'] = Variable<int>(contractEndDate.value);
    }
    if (noticePeriodDays.present) {
      map['notice_period_days'] = Variable<int>(noticePeriodDays.value);
    }
    if (noticePeriodUnit.present) {
      map['notice_period_unit'] = Variable<String>(noticePeriodUnit.value);
    }
    if (reminderEnabled.present) {
      map['reminder_enabled'] = Variable<bool>(reminderEnabled.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VaultDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('filePath: $filePath, ')
          ..write('fileSha256: $fileSha256, ')
          ..write('mimeType: $mimeType, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('isEncrypted: $isEncrypted, ')
          ..write('ocrText: $ocrText, ')
          ..write('status: $status, ')
          ..write('cancelledAt: $cancelledAt, ')
          ..write('contractEndDate: $contractEndDate, ')
          ..write('noticePeriodDays: $noticePeriodDays, ')
          ..write('noticePeriodUnit: $noticePeriodUnit, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SubscriptionsTable extends Subscriptions
    with TableInfo<$SubscriptionsTable, SubscriptionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubscriptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _providerMeta = const VerificationMeta(
    'provider',
  );
  @override
  late final GeneratedColumn<String> provider = GeneratedColumn<String>(
    'provider',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _billingCycleMeta = const VerificationMeta(
    'billingCycle',
  );
  @override
  late final GeneratedColumn<String> billingCycle = GeneratedColumn<String>(
    'billing_cycle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('monthly'),
  );
  static const VerificationMeta _nextRenewalDateMeta = const VerificationMeta(
    'nextRenewalDate',
  );
  @override
  late final GeneratedColumn<int> nextRenewalDate = GeneratedColumn<int>(
    'next_renewal_date',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noticePeriodDaysMeta = const VerificationMeta(
    'noticePeriodDays',
  );
  @override
  late final GeneratedColumn<int> noticePeriodDays = GeneratedColumn<int>(
    'notice_period_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noticePeriodUnitMeta = const VerificationMeta(
    'noticePeriodUnit',
  );
  @override
  late final GeneratedColumn<String> noticePeriodUnit = GeneratedColumn<String>(
    'notice_period_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('days'),
  );
  static const VerificationMeta _linkedDocumentIdMeta = const VerificationMeta(
    'linkedDocumentId',
  );
  @override
  late final GeneratedColumn<String> linkedDocumentId = GeneratedColumn<String>(
    'linked_document_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCancelledMeta = const VerificationMeta(
    'isCancelled',
  );
  @override
  late final GeneratedColumn<bool> isCancelled = GeneratedColumn<bool>(
    'is_cancelled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_cancelled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _cancelledAtMeta = const VerificationMeta(
    'cancelledAt',
  );
  @override
  late final GeneratedColumn<int> cancelledAt = GeneratedColumn<int>(
    'cancelled_at',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    provider,
    title,
    amountCents,
    billingCycle,
    nextRenewalDate,
    noticePeriodDays,
    noticePeriodUnit,
    linkedDocumentId,
    isCancelled,
    cancelledAt,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscriptions';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubscriptionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('provider')) {
      context.handle(
        _providerMeta,
        provider.isAcceptableOrUnknown(data['provider']!, _providerMeta),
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
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('billing_cycle')) {
      context.handle(
        _billingCycleMeta,
        billingCycle.isAcceptableOrUnknown(
          data['billing_cycle']!,
          _billingCycleMeta,
        ),
      );
    }
    if (data.containsKey('next_renewal_date')) {
      context.handle(
        _nextRenewalDateMeta,
        nextRenewalDate.isAcceptableOrUnknown(
          data['next_renewal_date']!,
          _nextRenewalDateMeta,
        ),
      );
    }
    if (data.containsKey('notice_period_days')) {
      context.handle(
        _noticePeriodDaysMeta,
        noticePeriodDays.isAcceptableOrUnknown(
          data['notice_period_days']!,
          _noticePeriodDaysMeta,
        ),
      );
    }
    if (data.containsKey('notice_period_unit')) {
      context.handle(
        _noticePeriodUnitMeta,
        noticePeriodUnit.isAcceptableOrUnknown(
          data['notice_period_unit']!,
          _noticePeriodUnitMeta,
        ),
      );
    }
    if (data.containsKey('linked_document_id')) {
      context.handle(
        _linkedDocumentIdMeta,
        linkedDocumentId.isAcceptableOrUnknown(
          data['linked_document_id']!,
          _linkedDocumentIdMeta,
        ),
      );
    }
    if (data.containsKey('is_cancelled')) {
      context.handle(
        _isCancelledMeta,
        isCancelled.isAcceptableOrUnknown(
          data['is_cancelled']!,
          _isCancelledMeta,
        ),
      );
    }
    if (data.containsKey('cancelled_at')) {
      context.handle(
        _cancelledAtMeta,
        cancelledAt.isAcceptableOrUnknown(
          data['cancelled_at']!,
          _cancelledAtMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubscriptionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubscriptionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      provider: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
      billingCycle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}billing_cycle'],
      )!,
      nextRenewalDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_renewal_date'],
      ),
      noticePeriodDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}notice_period_days'],
      ),
      noticePeriodUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notice_period_unit'],
      )!,
      linkedDocumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_document_id'],
      ),
      isCancelled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_cancelled'],
      )!,
      cancelledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cancelled_at'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SubscriptionsTable createAlias(String alias) {
    return $SubscriptionsTable(attachedDatabase, alias);
  }
}

class SubscriptionRow extends DataClass implements Insertable<SubscriptionRow> {
  final String id;
  final String provider;
  final String title;
  final int amountCents;

  /// monthly | quarterly | yearly
  final String billingCycle;
  final int? nextRenewalDate;
  final int? noticePeriodDays;

  /// Einheit zu notice_period_days: days | weeks | months (v1.2, §12).
  final String noticePeriodUnit;
  final String? linkedDocumentId;
  final bool isCancelled;
  final int? cancelledAt;
  final String notes;
  final int createdAt;
  final int updatedAt;
  const SubscriptionRow({
    required this.id,
    required this.provider,
    required this.title,
    required this.amountCents,
    required this.billingCycle,
    this.nextRenewalDate,
    this.noticePeriodDays,
    required this.noticePeriodUnit,
    this.linkedDocumentId,
    required this.isCancelled,
    this.cancelledAt,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['provider'] = Variable<String>(provider);
    map['title'] = Variable<String>(title);
    map['amount_cents'] = Variable<int>(amountCents);
    map['billing_cycle'] = Variable<String>(billingCycle);
    if (!nullToAbsent || nextRenewalDate != null) {
      map['next_renewal_date'] = Variable<int>(nextRenewalDate);
    }
    if (!nullToAbsent || noticePeriodDays != null) {
      map['notice_period_days'] = Variable<int>(noticePeriodDays);
    }
    map['notice_period_unit'] = Variable<String>(noticePeriodUnit);
    if (!nullToAbsent || linkedDocumentId != null) {
      map['linked_document_id'] = Variable<String>(linkedDocumentId);
    }
    map['is_cancelled'] = Variable<bool>(isCancelled);
    if (!nullToAbsent || cancelledAt != null) {
      map['cancelled_at'] = Variable<int>(cancelledAt);
    }
    map['notes'] = Variable<String>(notes);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  SubscriptionsCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionsCompanion(
      id: Value(id),
      provider: Value(provider),
      title: Value(title),
      amountCents: Value(amountCents),
      billingCycle: Value(billingCycle),
      nextRenewalDate: nextRenewalDate == null && nullToAbsent
          ? const Value.absent()
          : Value(nextRenewalDate),
      noticePeriodDays: noticePeriodDays == null && nullToAbsent
          ? const Value.absent()
          : Value(noticePeriodDays),
      noticePeriodUnit: Value(noticePeriodUnit),
      linkedDocumentId: linkedDocumentId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedDocumentId),
      isCancelled: Value(isCancelled),
      cancelledAt: cancelledAt == null && nullToAbsent
          ? const Value.absent()
          : Value(cancelledAt),
      notes: Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SubscriptionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubscriptionRow(
      id: serializer.fromJson<String>(json['id']),
      provider: serializer.fromJson<String>(json['provider']),
      title: serializer.fromJson<String>(json['title']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      billingCycle: serializer.fromJson<String>(json['billingCycle']),
      nextRenewalDate: serializer.fromJson<int?>(json['nextRenewalDate']),
      noticePeriodDays: serializer.fromJson<int?>(json['noticePeriodDays']),
      noticePeriodUnit: serializer.fromJson<String>(json['noticePeriodUnit']),
      linkedDocumentId: serializer.fromJson<String?>(json['linkedDocumentId']),
      isCancelled: serializer.fromJson<bool>(json['isCancelled']),
      cancelledAt: serializer.fromJson<int?>(json['cancelledAt']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'provider': serializer.toJson<String>(provider),
      'title': serializer.toJson<String>(title),
      'amountCents': serializer.toJson<int>(amountCents),
      'billingCycle': serializer.toJson<String>(billingCycle),
      'nextRenewalDate': serializer.toJson<int?>(nextRenewalDate),
      'noticePeriodDays': serializer.toJson<int?>(noticePeriodDays),
      'noticePeriodUnit': serializer.toJson<String>(noticePeriodUnit),
      'linkedDocumentId': serializer.toJson<String?>(linkedDocumentId),
      'isCancelled': serializer.toJson<bool>(isCancelled),
      'cancelledAt': serializer.toJson<int?>(cancelledAt),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  SubscriptionRow copyWith({
    String? id,
    String? provider,
    String? title,
    int? amountCents,
    String? billingCycle,
    Value<int?> nextRenewalDate = const Value.absent(),
    Value<int?> noticePeriodDays = const Value.absent(),
    String? noticePeriodUnit,
    Value<String?> linkedDocumentId = const Value.absent(),
    bool? isCancelled,
    Value<int?> cancelledAt = const Value.absent(),
    String? notes,
    int? createdAt,
    int? updatedAt,
  }) => SubscriptionRow(
    id: id ?? this.id,
    provider: provider ?? this.provider,
    title: title ?? this.title,
    amountCents: amountCents ?? this.amountCents,
    billingCycle: billingCycle ?? this.billingCycle,
    nextRenewalDate: nextRenewalDate.present
        ? nextRenewalDate.value
        : this.nextRenewalDate,
    noticePeriodDays: noticePeriodDays.present
        ? noticePeriodDays.value
        : this.noticePeriodDays,
    noticePeriodUnit: noticePeriodUnit ?? this.noticePeriodUnit,
    linkedDocumentId: linkedDocumentId.present
        ? linkedDocumentId.value
        : this.linkedDocumentId,
    isCancelled: isCancelled ?? this.isCancelled,
    cancelledAt: cancelledAt.present ? cancelledAt.value : this.cancelledAt,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SubscriptionRow copyWithCompanion(SubscriptionsCompanion data) {
    return SubscriptionRow(
      id: data.id.present ? data.id.value : this.id,
      provider: data.provider.present ? data.provider.value : this.provider,
      title: data.title.present ? data.title.value : this.title,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
      billingCycle: data.billingCycle.present
          ? data.billingCycle.value
          : this.billingCycle,
      nextRenewalDate: data.nextRenewalDate.present
          ? data.nextRenewalDate.value
          : this.nextRenewalDate,
      noticePeriodDays: data.noticePeriodDays.present
          ? data.noticePeriodDays.value
          : this.noticePeriodDays,
      noticePeriodUnit: data.noticePeriodUnit.present
          ? data.noticePeriodUnit.value
          : this.noticePeriodUnit,
      linkedDocumentId: data.linkedDocumentId.present
          ? data.linkedDocumentId.value
          : this.linkedDocumentId,
      isCancelled: data.isCancelled.present
          ? data.isCancelled.value
          : this.isCancelled,
      cancelledAt: data.cancelledAt.present
          ? data.cancelledAt.value
          : this.cancelledAt,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionRow(')
          ..write('id: $id, ')
          ..write('provider: $provider, ')
          ..write('title: $title, ')
          ..write('amountCents: $amountCents, ')
          ..write('billingCycle: $billingCycle, ')
          ..write('nextRenewalDate: $nextRenewalDate, ')
          ..write('noticePeriodDays: $noticePeriodDays, ')
          ..write('noticePeriodUnit: $noticePeriodUnit, ')
          ..write('linkedDocumentId: $linkedDocumentId, ')
          ..write('isCancelled: $isCancelled, ')
          ..write('cancelledAt: $cancelledAt, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    provider,
    title,
    amountCents,
    billingCycle,
    nextRenewalDate,
    noticePeriodDays,
    noticePeriodUnit,
    linkedDocumentId,
    isCancelled,
    cancelledAt,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubscriptionRow &&
          other.id == this.id &&
          other.provider == this.provider &&
          other.title == this.title &&
          other.amountCents == this.amountCents &&
          other.billingCycle == this.billingCycle &&
          other.nextRenewalDate == this.nextRenewalDate &&
          other.noticePeriodDays == this.noticePeriodDays &&
          other.noticePeriodUnit == this.noticePeriodUnit &&
          other.linkedDocumentId == this.linkedDocumentId &&
          other.isCancelled == this.isCancelled &&
          other.cancelledAt == this.cancelledAt &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SubscriptionsCompanion extends UpdateCompanion<SubscriptionRow> {
  final Value<String> id;
  final Value<String> provider;
  final Value<String> title;
  final Value<int> amountCents;
  final Value<String> billingCycle;
  final Value<int?> nextRenewalDate;
  final Value<int?> noticePeriodDays;
  final Value<String> noticePeriodUnit;
  final Value<String?> linkedDocumentId;
  final Value<bool> isCancelled;
  final Value<int?> cancelledAt;
  final Value<String> notes;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const SubscriptionsCompanion({
    this.id = const Value.absent(),
    this.provider = const Value.absent(),
    this.title = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.billingCycle = const Value.absent(),
    this.nextRenewalDate = const Value.absent(),
    this.noticePeriodDays = const Value.absent(),
    this.noticePeriodUnit = const Value.absent(),
    this.linkedDocumentId = const Value.absent(),
    this.isCancelled = const Value.absent(),
    this.cancelledAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubscriptionsCompanion.insert({
    required String id,
    this.provider = const Value.absent(),
    required String title,
    required int amountCents,
    this.billingCycle = const Value.absent(),
    this.nextRenewalDate = const Value.absent(),
    this.noticePeriodDays = const Value.absent(),
    this.noticePeriodUnit = const Value.absent(),
    this.linkedDocumentId = const Value.absent(),
    this.isCancelled = const Value.absent(),
    this.cancelledAt = const Value.absent(),
    this.notes = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       amountCents = Value(amountCents),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SubscriptionRow> custom({
    Expression<String>? id,
    Expression<String>? provider,
    Expression<String>? title,
    Expression<int>? amountCents,
    Expression<String>? billingCycle,
    Expression<int>? nextRenewalDate,
    Expression<int>? noticePeriodDays,
    Expression<String>? noticePeriodUnit,
    Expression<String>? linkedDocumentId,
    Expression<bool>? isCancelled,
    Expression<int>? cancelledAt,
    Expression<String>? notes,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (provider != null) 'provider': provider,
      if (title != null) 'title': title,
      if (amountCents != null) 'amount_cents': amountCents,
      if (billingCycle != null) 'billing_cycle': billingCycle,
      if (nextRenewalDate != null) 'next_renewal_date': nextRenewalDate,
      if (noticePeriodDays != null) 'notice_period_days': noticePeriodDays,
      if (noticePeriodUnit != null) 'notice_period_unit': noticePeriodUnit,
      if (linkedDocumentId != null) 'linked_document_id': linkedDocumentId,
      if (isCancelled != null) 'is_cancelled': isCancelled,
      if (cancelledAt != null) 'cancelled_at': cancelledAt,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubscriptionsCompanion copyWith({
    Value<String>? id,
    Value<String>? provider,
    Value<String>? title,
    Value<int>? amountCents,
    Value<String>? billingCycle,
    Value<int?>? nextRenewalDate,
    Value<int?>? noticePeriodDays,
    Value<String>? noticePeriodUnit,
    Value<String?>? linkedDocumentId,
    Value<bool>? isCancelled,
    Value<int?>? cancelledAt,
    Value<String>? notes,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return SubscriptionsCompanion(
      id: id ?? this.id,
      provider: provider ?? this.provider,
      title: title ?? this.title,
      amountCents: amountCents ?? this.amountCents,
      billingCycle: billingCycle ?? this.billingCycle,
      nextRenewalDate: nextRenewalDate ?? this.nextRenewalDate,
      noticePeriodDays: noticePeriodDays ?? this.noticePeriodDays,
      noticePeriodUnit: noticePeriodUnit ?? this.noticePeriodUnit,
      linkedDocumentId: linkedDocumentId ?? this.linkedDocumentId,
      isCancelled: isCancelled ?? this.isCancelled,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (provider.present) {
      map['provider'] = Variable<String>(provider.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (billingCycle.present) {
      map['billing_cycle'] = Variable<String>(billingCycle.value);
    }
    if (nextRenewalDate.present) {
      map['next_renewal_date'] = Variable<int>(nextRenewalDate.value);
    }
    if (noticePeriodDays.present) {
      map['notice_period_days'] = Variable<int>(noticePeriodDays.value);
    }
    if (noticePeriodUnit.present) {
      map['notice_period_unit'] = Variable<String>(noticePeriodUnit.value);
    }
    if (linkedDocumentId.present) {
      map['linked_document_id'] = Variable<String>(linkedDocumentId.value);
    }
    if (isCancelled.present) {
      map['is_cancelled'] = Variable<bool>(isCancelled.value);
    }
    if (cancelledAt.present) {
      map['cancelled_at'] = Variable<int>(cancelledAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionsCompanion(')
          ..write('id: $id, ')
          ..write('provider: $provider, ')
          ..write('title: $title, ')
          ..write('amountCents: $amountCents, ')
          ..write('billingCycle: $billingCycle, ')
          ..write('nextRenewalDate: $nextRenewalDate, ')
          ..write('noticePeriodDays: $noticePeriodDays, ')
          ..write('noticePeriodUnit: $noticePeriodUnit, ')
          ..write('linkedDocumentId: $linkedDocumentId, ')
          ..write('isCancelled: $isCancelled, ')
          ..write('cancelledAt: $cancelledAt, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SavedSignaturesTable extends SavedSignatures
    with TableInfo<$SavedSignaturesTable, SavedSignatureRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedSignaturesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _svgPathMeta = const VerificationMeta(
    'svgPath',
  );
  @override
  late final GeneratedColumn<String> svgPath = GeneratedColumn<String>(
    'svg_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pngPathMeta = const VerificationMeta(
    'pngPath',
  );
  @override
  late final GeneratedColumn<String> pngPath = GeneratedColumn<String>(
    'png_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sha256Meta = const VerificationMeta('sha256');
  @override
  late final GeneratedColumn<String> sha256 = GeneratedColumn<String>(
    'sha256',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    svgPath,
    pngPath,
    sha256,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_signatures';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedSignatureRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('svg_path')) {
      context.handle(
        _svgPathMeta,
        svgPath.isAcceptableOrUnknown(data['svg_path']!, _svgPathMeta),
      );
    } else if (isInserting) {
      context.missing(_svgPathMeta);
    }
    if (data.containsKey('png_path')) {
      context.handle(
        _pngPathMeta,
        pngPath.isAcceptableOrUnknown(data['png_path']!, _pngPathMeta),
      );
    } else if (isInserting) {
      context.missing(_pngPathMeta);
    }
    if (data.containsKey('sha256')) {
      context.handle(
        _sha256Meta,
        sha256.isAcceptableOrUnknown(data['sha256']!, _sha256Meta),
      );
    } else if (isInserting) {
      context.missing(_sha256Meta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedSignatureRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedSignatureRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      svgPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}svg_path'],
      )!,
      pngPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}png_path'],
      )!,
      sha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sha256'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SavedSignaturesTable createAlias(String alias) {
    return $SavedSignaturesTable(attachedDatabase, alias);
  }
}

class SavedSignatureRow extends DataClass
    implements Insertable<SavedSignatureRow> {
  final String id;
  final String name;
  final String svgPath;
  final String pngPath;
  final String sha256;
  final int createdAt;
  const SavedSignatureRow({
    required this.id,
    required this.name,
    required this.svgPath,
    required this.pngPath,
    required this.sha256,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['svg_path'] = Variable<String>(svgPath);
    map['png_path'] = Variable<String>(pngPath);
    map['sha256'] = Variable<String>(sha256);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  SavedSignaturesCompanion toCompanion(bool nullToAbsent) {
    return SavedSignaturesCompanion(
      id: Value(id),
      name: Value(name),
      svgPath: Value(svgPath),
      pngPath: Value(pngPath),
      sha256: Value(sha256),
      createdAt: Value(createdAt),
    );
  }

  factory SavedSignatureRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedSignatureRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      svgPath: serializer.fromJson<String>(json['svgPath']),
      pngPath: serializer.fromJson<String>(json['pngPath']),
      sha256: serializer.fromJson<String>(json['sha256']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'svgPath': serializer.toJson<String>(svgPath),
      'pngPath': serializer.toJson<String>(pngPath),
      'sha256': serializer.toJson<String>(sha256),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  SavedSignatureRow copyWith({
    String? id,
    String? name,
    String? svgPath,
    String? pngPath,
    String? sha256,
    int? createdAt,
  }) => SavedSignatureRow(
    id: id ?? this.id,
    name: name ?? this.name,
    svgPath: svgPath ?? this.svgPath,
    pngPath: pngPath ?? this.pngPath,
    sha256: sha256 ?? this.sha256,
    createdAt: createdAt ?? this.createdAt,
  );
  SavedSignatureRow copyWithCompanion(SavedSignaturesCompanion data) {
    return SavedSignatureRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      svgPath: data.svgPath.present ? data.svgPath.value : this.svgPath,
      pngPath: data.pngPath.present ? data.pngPath.value : this.pngPath,
      sha256: data.sha256.present ? data.sha256.value : this.sha256,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedSignatureRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('svgPath: $svgPath, ')
          ..write('pngPath: $pngPath, ')
          ..write('sha256: $sha256, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, svgPath, pngPath, sha256, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedSignatureRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.svgPath == this.svgPath &&
          other.pngPath == this.pngPath &&
          other.sha256 == this.sha256 &&
          other.createdAt == this.createdAt);
}

class SavedSignaturesCompanion extends UpdateCompanion<SavedSignatureRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> svgPath;
  final Value<String> pngPath;
  final Value<String> sha256;
  final Value<int> createdAt;
  final Value<int> rowid;
  const SavedSignaturesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.svgPath = const Value.absent(),
    this.pngPath = const Value.absent(),
    this.sha256 = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SavedSignaturesCompanion.insert({
    required String id,
    required String name,
    required String svgPath,
    required String pngPath,
    required String sha256,
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       svgPath = Value(svgPath),
       pngPath = Value(pngPath),
       sha256 = Value(sha256),
       createdAt = Value(createdAt);
  static Insertable<SavedSignatureRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? svgPath,
    Expression<String>? pngPath,
    Expression<String>? sha256,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (svgPath != null) 'svg_path': svgPath,
      if (pngPath != null) 'png_path': pngPath,
      if (sha256 != null) 'sha256': sha256,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SavedSignaturesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? svgPath,
    Value<String>? pngPath,
    Value<String>? sha256,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return SavedSignaturesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      svgPath: svgPath ?? this.svgPath,
      pngPath: pngPath ?? this.pngPath,
      sha256: sha256 ?? this.sha256,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (svgPath.present) {
      map['svg_path'] = Variable<String>(svgPath.value);
    }
    if (pngPath.present) {
      map['png_path'] = Variable<String>(pngPath.value);
    }
    if (sha256.present) {
      map['sha256'] = Variable<String>(sha256.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedSignaturesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('svgPath: $svgPath, ')
          ..write('pngPath: $pngPath, ')
          ..write('sha256: $sha256, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TemplateDocumentsTable extends TemplateDocuments
    with TableInfo<$TemplateDocumentsTable, TemplateDocumentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TemplateDocumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateIdMeta = const VerificationMeta(
    'templateId',
  );
  @override
  late final GeneratedColumn<String> templateId = GeneratedColumn<String>(
    'template_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _designIdMeta = const VerificationMeta(
    'designId',
  );
  @override
  late final GeneratedColumn<String> designId = GeneratedColumn<String>(
    'design_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _dataJsonMeta = const VerificationMeta(
    'dataJson',
  );
  @override
  late final GeneratedColumn<String> dataJson = GeneratedColumn<String>(
    'data_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _vaultDocumentIdMeta = const VerificationMeta(
    'vaultDocumentId',
  );
  @override
  late final GeneratedColumn<String> vaultDocumentId = GeneratedColumn<String>(
    'vault_document_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    templateId,
    designId,
    title,
    dataJson,
    vaultDocumentId,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'template_documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<TemplateDocumentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('template_id')) {
      context.handle(
        _templateIdMeta,
        templateId.isAcceptableOrUnknown(data['template_id']!, _templateIdMeta),
      );
    } else if (isInserting) {
      context.missing(_templateIdMeta);
    }
    if (data.containsKey('design_id')) {
      context.handle(
        _designIdMeta,
        designId.isAcceptableOrUnknown(data['design_id']!, _designIdMeta),
      );
    } else if (isInserting) {
      context.missing(_designIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('data_json')) {
      context.handle(
        _dataJsonMeta,
        dataJson.isAcceptableOrUnknown(data['data_json']!, _dataJsonMeta),
      );
    }
    if (data.containsKey('vault_document_id')) {
      context.handle(
        _vaultDocumentIdMeta,
        vaultDocumentId.isAcceptableOrUnknown(
          data['vault_document_id']!,
          _vaultDocumentIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TemplateDocumentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TemplateDocumentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_id'],
      )!,
      designId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}design_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      dataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_json'],
      )!,
      vaultDocumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vault_document_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TemplateDocumentsTable createAlias(String alias) {
    return $TemplateDocumentsTable(attachedDatabase, alias);
  }
}

class TemplateDocumentRow extends DataClass
    implements Insertable<TemplateDocumentRow> {
  final String id;

  /// Kennung der Vorlage, z. B. cv | kuendigung_wohnung.
  final String templateId;

  /// Gewähltes Design der Vorlage.
  final String designId;
  final String title;
  final String dataJson;
  final String? vaultDocumentId;
  final int createdAt;
  final int updatedAt;
  const TemplateDocumentRow({
    required this.id,
    required this.templateId,
    required this.designId,
    required this.title,
    required this.dataJson,
    this.vaultDocumentId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['template_id'] = Variable<String>(templateId);
    map['design_id'] = Variable<String>(designId);
    map['title'] = Variable<String>(title);
    map['data_json'] = Variable<String>(dataJson);
    if (!nullToAbsent || vaultDocumentId != null) {
      map['vault_document_id'] = Variable<String>(vaultDocumentId);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  TemplateDocumentsCompanion toCompanion(bool nullToAbsent) {
    return TemplateDocumentsCompanion(
      id: Value(id),
      templateId: Value(templateId),
      designId: Value(designId),
      title: Value(title),
      dataJson: Value(dataJson),
      vaultDocumentId: vaultDocumentId == null && nullToAbsent
          ? const Value.absent()
          : Value(vaultDocumentId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TemplateDocumentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TemplateDocumentRow(
      id: serializer.fromJson<String>(json['id']),
      templateId: serializer.fromJson<String>(json['templateId']),
      designId: serializer.fromJson<String>(json['designId']),
      title: serializer.fromJson<String>(json['title']),
      dataJson: serializer.fromJson<String>(json['dataJson']),
      vaultDocumentId: serializer.fromJson<String?>(json['vaultDocumentId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'templateId': serializer.toJson<String>(templateId),
      'designId': serializer.toJson<String>(designId),
      'title': serializer.toJson<String>(title),
      'dataJson': serializer.toJson<String>(dataJson),
      'vaultDocumentId': serializer.toJson<String?>(vaultDocumentId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  TemplateDocumentRow copyWith({
    String? id,
    String? templateId,
    String? designId,
    String? title,
    String? dataJson,
    Value<String?> vaultDocumentId = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => TemplateDocumentRow(
    id: id ?? this.id,
    templateId: templateId ?? this.templateId,
    designId: designId ?? this.designId,
    title: title ?? this.title,
    dataJson: dataJson ?? this.dataJson,
    vaultDocumentId: vaultDocumentId.present
        ? vaultDocumentId.value
        : this.vaultDocumentId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TemplateDocumentRow copyWithCompanion(TemplateDocumentsCompanion data) {
    return TemplateDocumentRow(
      id: data.id.present ? data.id.value : this.id,
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      designId: data.designId.present ? data.designId.value : this.designId,
      title: data.title.present ? data.title.value : this.title,
      dataJson: data.dataJson.present ? data.dataJson.value : this.dataJson,
      vaultDocumentId: data.vaultDocumentId.present
          ? data.vaultDocumentId.value
          : this.vaultDocumentId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TemplateDocumentRow(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('designId: $designId, ')
          ..write('title: $title, ')
          ..write('dataJson: $dataJson, ')
          ..write('vaultDocumentId: $vaultDocumentId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    templateId,
    designId,
    title,
    dataJson,
    vaultDocumentId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TemplateDocumentRow &&
          other.id == this.id &&
          other.templateId == this.templateId &&
          other.designId == this.designId &&
          other.title == this.title &&
          other.dataJson == this.dataJson &&
          other.vaultDocumentId == this.vaultDocumentId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TemplateDocumentsCompanion extends UpdateCompanion<TemplateDocumentRow> {
  final Value<String> id;
  final Value<String> templateId;
  final Value<String> designId;
  final Value<String> title;
  final Value<String> dataJson;
  final Value<String?> vaultDocumentId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const TemplateDocumentsCompanion({
    this.id = const Value.absent(),
    this.templateId = const Value.absent(),
    this.designId = const Value.absent(),
    this.title = const Value.absent(),
    this.dataJson = const Value.absent(),
    this.vaultDocumentId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TemplateDocumentsCompanion.insert({
    required String id,
    required String templateId,
    required String designId,
    required String title,
    this.dataJson = const Value.absent(),
    this.vaultDocumentId = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       templateId = Value(templateId),
       designId = Value(designId),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<TemplateDocumentRow> custom({
    Expression<String>? id,
    Expression<String>? templateId,
    Expression<String>? designId,
    Expression<String>? title,
    Expression<String>? dataJson,
    Expression<String>? vaultDocumentId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (templateId != null) 'template_id': templateId,
      if (designId != null) 'design_id': designId,
      if (title != null) 'title': title,
      if (dataJson != null) 'data_json': dataJson,
      if (vaultDocumentId != null) 'vault_document_id': vaultDocumentId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TemplateDocumentsCompanion copyWith({
    Value<String>? id,
    Value<String>? templateId,
    Value<String>? designId,
    Value<String>? title,
    Value<String>? dataJson,
    Value<String?>? vaultDocumentId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return TemplateDocumentsCompanion(
      id: id ?? this.id,
      templateId: templateId ?? this.templateId,
      designId: designId ?? this.designId,
      title: title ?? this.title,
      dataJson: dataJson ?? this.dataJson,
      vaultDocumentId: vaultDocumentId ?? this.vaultDocumentId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<String>(templateId.value);
    }
    if (designId.present) {
      map['design_id'] = Variable<String>(designId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (dataJson.present) {
      map['data_json'] = Variable<String>(dataJson.value);
    }
    if (vaultDocumentId.present) {
      map['vault_document_id'] = Variable<String>(vaultDocumentId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TemplateDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('designId: $designId, ')
          ..write('title: $title, ')
          ..write('dataJson: $dataJson, ')
          ..write('vaultDocumentId: $vaultDocumentId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomRemindersTable extends CustomReminders
    with TableInfo<$CustomRemindersTable, CustomReminderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomRemindersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetValueMeta = const VerificationMeta(
    'offsetValue',
  );
  @override
  late final GeneratedColumn<int> offsetValue = GeneratedColumn<int>(
    'offset_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetUnitMeta = const VerificationMeta(
    'offsetUnit',
  );
  @override
  late final GeneratedColumn<String> offsetUnit = GeneratedColumn<String>(
    'offset_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('days'),
  );
  static const VerificationMeta _anchorMeta = const VerificationMeta('anchor');
  @override
  late final GeneratedColumn<String> anchor = GeneratedColumn<String>(
    'anchor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('notice_deadline'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entityType,
    entityId,
    offsetValue,
    offsetUnit,
    anchor,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomReminderRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('offset_value')) {
      context.handle(
        _offsetValueMeta,
        offsetValue.isAcceptableOrUnknown(
          data['offset_value']!,
          _offsetValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetValueMeta);
    }
    if (data.containsKey('offset_unit')) {
      context.handle(
        _offsetUnitMeta,
        offsetUnit.isAcceptableOrUnknown(data['offset_unit']!, _offsetUnitMeta),
      );
    }
    if (data.containsKey('anchor')) {
      context.handle(
        _anchorMeta,
        anchor.isAcceptableOrUnknown(data['anchor']!, _anchorMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomReminderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomReminderRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      offsetValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_value'],
      )!,
      offsetUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}offset_unit'],
      )!,
      anchor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}anchor'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CustomRemindersTable createAlias(String alias) {
    return $CustomRemindersTable(attachedDatabase, alias);
  }
}

class CustomReminderRow extends DataClass
    implements Insertable<CustomReminderRow> {
  final String id;

  /// subscription | document
  final String entityType;
  final String entityId;
  final int offsetValue;

  /// days | weeks | months (Einheiten wie notice_period_unit, §12).
  final String offsetUnit;

  /// notice_deadline | contract_end — Bezugspunkt des Offsets:
  /// letzter Kündigungstag oder Vertragsende/Verlängerung.
  final String anchor;
  final int createdAt;
  const CustomReminderRow({
    required this.id,
    required this.entityType,
    required this.entityId,
    required this.offsetValue,
    required this.offsetUnit,
    required this.anchor,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['offset_value'] = Variable<int>(offsetValue);
    map['offset_unit'] = Variable<String>(offsetUnit);
    map['anchor'] = Variable<String>(anchor);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  CustomRemindersCompanion toCompanion(bool nullToAbsent) {
    return CustomRemindersCompanion(
      id: Value(id),
      entityType: Value(entityType),
      entityId: Value(entityId),
      offsetValue: Value(offsetValue),
      offsetUnit: Value(offsetUnit),
      anchor: Value(anchor),
      createdAt: Value(createdAt),
    );
  }

  factory CustomReminderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomReminderRow(
      id: serializer.fromJson<String>(json['id']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      offsetValue: serializer.fromJson<int>(json['offsetValue']),
      offsetUnit: serializer.fromJson<String>(json['offsetUnit']),
      anchor: serializer.fromJson<String>(json['anchor']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'offsetValue': serializer.toJson<int>(offsetValue),
      'offsetUnit': serializer.toJson<String>(offsetUnit),
      'anchor': serializer.toJson<String>(anchor),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  CustomReminderRow copyWith({
    String? id,
    String? entityType,
    String? entityId,
    int? offsetValue,
    String? offsetUnit,
    String? anchor,
    int? createdAt,
  }) => CustomReminderRow(
    id: id ?? this.id,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    offsetValue: offsetValue ?? this.offsetValue,
    offsetUnit: offsetUnit ?? this.offsetUnit,
    anchor: anchor ?? this.anchor,
    createdAt: createdAt ?? this.createdAt,
  );
  CustomReminderRow copyWithCompanion(CustomRemindersCompanion data) {
    return CustomReminderRow(
      id: data.id.present ? data.id.value : this.id,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      offsetValue: data.offsetValue.present
          ? data.offsetValue.value
          : this.offsetValue,
      offsetUnit: data.offsetUnit.present
          ? data.offsetUnit.value
          : this.offsetUnit,
      anchor: data.anchor.present ? data.anchor.value : this.anchor,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomReminderRow(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('offsetValue: $offsetValue, ')
          ..write('offsetUnit: $offsetUnit, ')
          ..write('anchor: $anchor, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entityType,
    entityId,
    offsetValue,
    offsetUnit,
    anchor,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomReminderRow &&
          other.id == this.id &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.offsetValue == this.offsetValue &&
          other.offsetUnit == this.offsetUnit &&
          other.anchor == this.anchor &&
          other.createdAt == this.createdAt);
}

class CustomRemindersCompanion extends UpdateCompanion<CustomReminderRow> {
  final Value<String> id;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<int> offsetValue;
  final Value<String> offsetUnit;
  final Value<String> anchor;
  final Value<int> createdAt;
  final Value<int> rowid;
  const CustomRemindersCompanion({
    this.id = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.offsetValue = const Value.absent(),
    this.offsetUnit = const Value.absent(),
    this.anchor = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomRemindersCompanion.insert({
    required String id,
    required String entityType,
    required String entityId,
    required int offsetValue,
    this.offsetUnit = const Value.absent(),
    this.anchor = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       entityType = Value(entityType),
       entityId = Value(entityId),
       offsetValue = Value(offsetValue),
       createdAt = Value(createdAt);
  static Insertable<CustomReminderRow> custom({
    Expression<String>? id,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<int>? offsetValue,
    Expression<String>? offsetUnit,
    Expression<String>? anchor,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (offsetValue != null) 'offset_value': offsetValue,
      if (offsetUnit != null) 'offset_unit': offsetUnit,
      if (anchor != null) 'anchor': anchor,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomRemindersCompanion copyWith({
    Value<String>? id,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<int>? offsetValue,
    Value<String>? offsetUnit,
    Value<String>? anchor,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return CustomRemindersCompanion(
      id: id ?? this.id,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      offsetValue: offsetValue ?? this.offsetValue,
      offsetUnit: offsetUnit ?? this.offsetUnit,
      anchor: anchor ?? this.anchor,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (offsetValue.present) {
      map['offset_value'] = Variable<int>(offsetValue.value);
    }
    if (offsetUnit.present) {
      map['offset_unit'] = Variable<String>(offsetUnit.value);
    }
    if (anchor.present) {
      map['anchor'] = Variable<String>(anchor.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomRemindersCompanion(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('offsetValue: $offsetValue, ')
          ..write('offsetUnit: $offsetUnit, ')
          ..write('anchor: $anchor, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EmergencyCardsTable extends EmergencyCards
    with TableInfo<$EmergencyCardsTable, EmergencyCardRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmergencyCardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bloodTypeMeta = const VerificationMeta(
    'bloodType',
  );
  @override
  late final GeneratedColumn<String> bloodType = GeneratedColumn<String>(
    'blood_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _allergiesMeta = const VerificationMeta(
    'allergies',
  );
  @override
  late final GeneratedColumn<String> allergies = GeneratedColumn<String>(
    'allergies',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _medicationsMeta = const VerificationMeta(
    'medications',
  );
  @override
  late final GeneratedColumn<String> medications = GeneratedColumn<String>(
    'medications',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _emergencyContact1Meta = const VerificationMeta(
    'emergencyContact1',
  );
  @override
  late final GeneratedColumn<String> emergencyContact1 =
      GeneratedColumn<String>(
        'emergency_contact1',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _emergencyContact2Meta = const VerificationMeta(
    'emergencyContact2',
  );
  @override
  late final GeneratedColumn<String> emergencyContact2 =
      GeneratedColumn<String>(
        'emergency_contact2',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _healthInsuranceMeta = const VerificationMeta(
    'healthInsurance',
  );
  @override
  late final GeneratedColumn<String> healthInsurance = GeneratedColumn<String>(
    'health_insurance',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _policyNumberMeta = const VerificationMeta(
    'policyNumber',
  );
  @override
  late final GeneratedColumn<String> policyNumber = GeneratedColumn<String>(
    'policy_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fullName,
    bloodType,
    allergies,
    medications,
    emergencyContact1,
    emergencyContact2,
    healthInsurance,
    policyNumber,
    notes,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'emergency_cards';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmergencyCardRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    }
    if (data.containsKey('blood_type')) {
      context.handle(
        _bloodTypeMeta,
        bloodType.isAcceptableOrUnknown(data['blood_type']!, _bloodTypeMeta),
      );
    }
    if (data.containsKey('allergies')) {
      context.handle(
        _allergiesMeta,
        allergies.isAcceptableOrUnknown(data['allergies']!, _allergiesMeta),
      );
    }
    if (data.containsKey('medications')) {
      context.handle(
        _medicationsMeta,
        medications.isAcceptableOrUnknown(
          data['medications']!,
          _medicationsMeta,
        ),
      );
    }
    if (data.containsKey('emergency_contact1')) {
      context.handle(
        _emergencyContact1Meta,
        emergencyContact1.isAcceptableOrUnknown(
          data['emergency_contact1']!,
          _emergencyContact1Meta,
        ),
      );
    }
    if (data.containsKey('emergency_contact2')) {
      context.handle(
        _emergencyContact2Meta,
        emergencyContact2.isAcceptableOrUnknown(
          data['emergency_contact2']!,
          _emergencyContact2Meta,
        ),
      );
    }
    if (data.containsKey('health_insurance')) {
      context.handle(
        _healthInsuranceMeta,
        healthInsurance.isAcceptableOrUnknown(
          data['health_insurance']!,
          _healthInsuranceMeta,
        ),
      );
    }
    if (data.containsKey('policy_number')) {
      context.handle(
        _policyNumberMeta,
        policyNumber.isAcceptableOrUnknown(
          data['policy_number']!,
          _policyNumberMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EmergencyCardRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmergencyCardRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      bloodType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blood_type'],
      )!,
      allergies: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergies'],
      )!,
      medications: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medications'],
      )!,
      emergencyContact1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_contact1'],
      )!,
      emergencyContact2: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_contact2'],
      )!,
      healthInsurance: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}health_insurance'],
      )!,
      policyNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}policy_number'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $EmergencyCardsTable createAlias(String alias) {
    return $EmergencyCardsTable(attachedDatabase, alias);
  }
}

class EmergencyCardRow extends DataClass
    implements Insertable<EmergencyCardRow> {
  final String id;
  final String fullName;
  final String bloodType;
  final String allergies;
  final String medications;
  final String emergencyContact1;
  final String emergencyContact2;
  final String healthInsurance;
  final String policyNumber;
  final String notes;
  final int updatedAt;
  const EmergencyCardRow({
    required this.id,
    required this.fullName,
    required this.bloodType,
    required this.allergies,
    required this.medications,
    required this.emergencyContact1,
    required this.emergencyContact2,
    required this.healthInsurance,
    required this.policyNumber,
    required this.notes,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['full_name'] = Variable<String>(fullName);
    map['blood_type'] = Variable<String>(bloodType);
    map['allergies'] = Variable<String>(allergies);
    map['medications'] = Variable<String>(medications);
    map['emergency_contact1'] = Variable<String>(emergencyContact1);
    map['emergency_contact2'] = Variable<String>(emergencyContact2);
    map['health_insurance'] = Variable<String>(healthInsurance);
    map['policy_number'] = Variable<String>(policyNumber);
    map['notes'] = Variable<String>(notes);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  EmergencyCardsCompanion toCompanion(bool nullToAbsent) {
    return EmergencyCardsCompanion(
      id: Value(id),
      fullName: Value(fullName),
      bloodType: Value(bloodType),
      allergies: Value(allergies),
      medications: Value(medications),
      emergencyContact1: Value(emergencyContact1),
      emergencyContact2: Value(emergencyContact2),
      healthInsurance: Value(healthInsurance),
      policyNumber: Value(policyNumber),
      notes: Value(notes),
      updatedAt: Value(updatedAt),
    );
  }

  factory EmergencyCardRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmergencyCardRow(
      id: serializer.fromJson<String>(json['id']),
      fullName: serializer.fromJson<String>(json['fullName']),
      bloodType: serializer.fromJson<String>(json['bloodType']),
      allergies: serializer.fromJson<String>(json['allergies']),
      medications: serializer.fromJson<String>(json['medications']),
      emergencyContact1: serializer.fromJson<String>(json['emergencyContact1']),
      emergencyContact2: serializer.fromJson<String>(json['emergencyContact2']),
      healthInsurance: serializer.fromJson<String>(json['healthInsurance']),
      policyNumber: serializer.fromJson<String>(json['policyNumber']),
      notes: serializer.fromJson<String>(json['notes']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'fullName': serializer.toJson<String>(fullName),
      'bloodType': serializer.toJson<String>(bloodType),
      'allergies': serializer.toJson<String>(allergies),
      'medications': serializer.toJson<String>(medications),
      'emergencyContact1': serializer.toJson<String>(emergencyContact1),
      'emergencyContact2': serializer.toJson<String>(emergencyContact2),
      'healthInsurance': serializer.toJson<String>(healthInsurance),
      'policyNumber': serializer.toJson<String>(policyNumber),
      'notes': serializer.toJson<String>(notes),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  EmergencyCardRow copyWith({
    String? id,
    String? fullName,
    String? bloodType,
    String? allergies,
    String? medications,
    String? emergencyContact1,
    String? emergencyContact2,
    String? healthInsurance,
    String? policyNumber,
    String? notes,
    int? updatedAt,
  }) => EmergencyCardRow(
    id: id ?? this.id,
    fullName: fullName ?? this.fullName,
    bloodType: bloodType ?? this.bloodType,
    allergies: allergies ?? this.allergies,
    medications: medications ?? this.medications,
    emergencyContact1: emergencyContact1 ?? this.emergencyContact1,
    emergencyContact2: emergencyContact2 ?? this.emergencyContact2,
    healthInsurance: healthInsurance ?? this.healthInsurance,
    policyNumber: policyNumber ?? this.policyNumber,
    notes: notes ?? this.notes,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  EmergencyCardRow copyWithCompanion(EmergencyCardsCompanion data) {
    return EmergencyCardRow(
      id: data.id.present ? data.id.value : this.id,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      bloodType: data.bloodType.present ? data.bloodType.value : this.bloodType,
      allergies: data.allergies.present ? data.allergies.value : this.allergies,
      medications: data.medications.present
          ? data.medications.value
          : this.medications,
      emergencyContact1: data.emergencyContact1.present
          ? data.emergencyContact1.value
          : this.emergencyContact1,
      emergencyContact2: data.emergencyContact2.present
          ? data.emergencyContact2.value
          : this.emergencyContact2,
      healthInsurance: data.healthInsurance.present
          ? data.healthInsurance.value
          : this.healthInsurance,
      policyNumber: data.policyNumber.present
          ? data.policyNumber.value
          : this.policyNumber,
      notes: data.notes.present ? data.notes.value : this.notes,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmergencyCardRow(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('bloodType: $bloodType, ')
          ..write('allergies: $allergies, ')
          ..write('medications: $medications, ')
          ..write('emergencyContact1: $emergencyContact1, ')
          ..write('emergencyContact2: $emergencyContact2, ')
          ..write('healthInsurance: $healthInsurance, ')
          ..write('policyNumber: $policyNumber, ')
          ..write('notes: $notes, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fullName,
    bloodType,
    allergies,
    medications,
    emergencyContact1,
    emergencyContact2,
    healthInsurance,
    policyNumber,
    notes,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmergencyCardRow &&
          other.id == this.id &&
          other.fullName == this.fullName &&
          other.bloodType == this.bloodType &&
          other.allergies == this.allergies &&
          other.medications == this.medications &&
          other.emergencyContact1 == this.emergencyContact1 &&
          other.emergencyContact2 == this.emergencyContact2 &&
          other.healthInsurance == this.healthInsurance &&
          other.policyNumber == this.policyNumber &&
          other.notes == this.notes &&
          other.updatedAt == this.updatedAt);
}

class EmergencyCardsCompanion extends UpdateCompanion<EmergencyCardRow> {
  final Value<String> id;
  final Value<String> fullName;
  final Value<String> bloodType;
  final Value<String> allergies;
  final Value<String> medications;
  final Value<String> emergencyContact1;
  final Value<String> emergencyContact2;
  final Value<String> healthInsurance;
  final Value<String> policyNumber;
  final Value<String> notes;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const EmergencyCardsCompanion({
    this.id = const Value.absent(),
    this.fullName = const Value.absent(),
    this.bloodType = const Value.absent(),
    this.allergies = const Value.absent(),
    this.medications = const Value.absent(),
    this.emergencyContact1 = const Value.absent(),
    this.emergencyContact2 = const Value.absent(),
    this.healthInsurance = const Value.absent(),
    this.policyNumber = const Value.absent(),
    this.notes = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EmergencyCardsCompanion.insert({
    required String id,
    this.fullName = const Value.absent(),
    this.bloodType = const Value.absent(),
    this.allergies = const Value.absent(),
    this.medications = const Value.absent(),
    this.emergencyContact1 = const Value.absent(),
    this.emergencyContact2 = const Value.absent(),
    this.healthInsurance = const Value.absent(),
    this.policyNumber = const Value.absent(),
    this.notes = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt);
  static Insertable<EmergencyCardRow> custom({
    Expression<String>? id,
    Expression<String>? fullName,
    Expression<String>? bloodType,
    Expression<String>? allergies,
    Expression<String>? medications,
    Expression<String>? emergencyContact1,
    Expression<String>? emergencyContact2,
    Expression<String>? healthInsurance,
    Expression<String>? policyNumber,
    Expression<String>? notes,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fullName != null) 'full_name': fullName,
      if (bloodType != null) 'blood_type': bloodType,
      if (allergies != null) 'allergies': allergies,
      if (medications != null) 'medications': medications,
      if (emergencyContact1 != null) 'emergency_contact1': emergencyContact1,
      if (emergencyContact2 != null) 'emergency_contact2': emergencyContact2,
      if (healthInsurance != null) 'health_insurance': healthInsurance,
      if (policyNumber != null) 'policy_number': policyNumber,
      if (notes != null) 'notes': notes,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EmergencyCardsCompanion copyWith({
    Value<String>? id,
    Value<String>? fullName,
    Value<String>? bloodType,
    Value<String>? allergies,
    Value<String>? medications,
    Value<String>? emergencyContact1,
    Value<String>? emergencyContact2,
    Value<String>? healthInsurance,
    Value<String>? policyNumber,
    Value<String>? notes,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return EmergencyCardsCompanion(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      bloodType: bloodType ?? this.bloodType,
      allergies: allergies ?? this.allergies,
      medications: medications ?? this.medications,
      emergencyContact1: emergencyContact1 ?? this.emergencyContact1,
      emergencyContact2: emergencyContact2 ?? this.emergencyContact2,
      healthInsurance: healthInsurance ?? this.healthInsurance,
      policyNumber: policyNumber ?? this.policyNumber,
      notes: notes ?? this.notes,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (bloodType.present) {
      map['blood_type'] = Variable<String>(bloodType.value);
    }
    if (allergies.present) {
      map['allergies'] = Variable<String>(allergies.value);
    }
    if (medications.present) {
      map['medications'] = Variable<String>(medications.value);
    }
    if (emergencyContact1.present) {
      map['emergency_contact1'] = Variable<String>(emergencyContact1.value);
    }
    if (emergencyContact2.present) {
      map['emergency_contact2'] = Variable<String>(emergencyContact2.value);
    }
    if (healthInsurance.present) {
      map['health_insurance'] = Variable<String>(healthInsurance.value);
    }
    if (policyNumber.present) {
      map['policy_number'] = Variable<String>(policyNumber.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmergencyCardsCompanion(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('bloodType: $bloodType, ')
          ..write('allergies: $allergies, ')
          ..write('medications: $medications, ')
          ..write('emergencyContact1: $emergencyContact1, ')
          ..write('emergencyContact2: $emergencyContact2, ')
          ..write('healthInsurance: $healthInsurance, ')
          ..write('policyNumber: $policyNumber, ')
          ..write('notes: $notes, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSettingRow extends DataClass implements Insertable<AppSettingRow> {
  final String key;
  final String value;
  const AppSettingRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory AppSettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppSettingRow copyWith({String? key, String? value}) =>
      AppSettingRow(key: key ?? this.key, value: value ?? this.value);
  AppSettingRow copyWithCompanion(AppSettingsCompanion data) {
    return AppSettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingRow &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingsCompanion extends UpdateCompanion<AppSettingRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppSettingRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MovesTable moves = $MovesTable(this);
  late final $BoxesTable boxes = $BoxesTable(this);
  late final $BoxItemsTable boxItems = $BoxItemsTable(this);
  late final $ChecklistItemsTable checklistItems = $ChecklistItemsTable(this);
  late final $HandoversTable handovers = $HandoversTable(this);
  late final $HandoverRoomsTable handoverRooms = $HandoverRoomsTable(this);
  late final $HandoverDefectsTable handoverDefects = $HandoverDefectsTable(
    this,
  );
  late final $DefectPhotosTable defectPhotos = $DefectPhotosTable(this);
  late final $MeterReadingsTable meterReadings = $MeterReadingsTable(this);
  late final $KeysInventoryTable keysInventory = $KeysInventoryTable(this);
  late final $LedgerEntriesTable ledgerEntries = $LedgerEntriesTable(this);
  late final $VaultDocumentsTable vaultDocuments = $VaultDocumentsTable(this);
  late final $SubscriptionsTable subscriptions = $SubscriptionsTable(this);
  late final $SavedSignaturesTable savedSignatures = $SavedSignaturesTable(
    this,
  );
  late final $TemplateDocumentsTable templateDocuments =
      $TemplateDocumentsTable(this);
  late final $CustomRemindersTable customReminders = $CustomRemindersTable(
    this,
  );
  late final $EmergencyCardsTable emergencyCards = $EmergencyCardsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    moves,
    boxes,
    boxItems,
    checklistItems,
    handovers,
    handoverRooms,
    handoverDefects,
    defectPhotos,
    meterReadings,
    keysInventory,
    ledgerEntries,
    vaultDocuments,
    subscriptions,
    savedSignatures,
    templateDocuments,
    customReminders,
    emergencyCards,
    appSettings,
  ];
}

typedef $$MovesTableCreateCompanionBuilder =
    MovesCompanion Function({
      required String id,
      required String title,
      Value<int?> targetDate,
      Value<String> oldAddress,
      Value<String> newAddress,
      Value<int?> budgetCents,
      Value<String> currency,
      Value<String> status,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$MovesTableUpdateCompanionBuilder =
    MovesCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<int?> targetDate,
      Value<String> oldAddress,
      Value<String> newAddress,
      Value<int?> budgetCents,
      Value<String> currency,
      Value<String> status,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$MovesTableFilterComposer extends Composer<_$AppDatabase, $MovesTable> {
  $$MovesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oldAddress => $composableBuilder(
    column: $table.oldAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newAddress => $composableBuilder(
    column: $table.newAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get budgetCents => $composableBuilder(
    column: $table.budgetCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MovesTableOrderingComposer
    extends Composer<_$AppDatabase, $MovesTable> {
  $$MovesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oldAddress => $composableBuilder(
    column: $table.oldAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newAddress => $composableBuilder(
    column: $table.newAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get budgetCents => $composableBuilder(
    column: $table.budgetCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MovesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MovesTable> {
  $$MovesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get oldAddress => $composableBuilder(
    column: $table.oldAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get newAddress => $composableBuilder(
    column: $table.newAddress,
    builder: (column) => column,
  );

  GeneratedColumn<int> get budgetCents => $composableBuilder(
    column: $table.budgetCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MovesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MovesTable,
          MoveRow,
          $$MovesTableFilterComposer,
          $$MovesTableOrderingComposer,
          $$MovesTableAnnotationComposer,
          $$MovesTableCreateCompanionBuilder,
          $$MovesTableUpdateCompanionBuilder,
          (MoveRow, BaseReferences<_$AppDatabase, $MovesTable, MoveRow>),
          MoveRow,
          PrefetchHooks Function()
        > {
  $$MovesTableTableManager(_$AppDatabase db, $MovesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MovesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MovesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MovesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int?> targetDate = const Value.absent(),
                Value<String> oldAddress = const Value.absent(),
                Value<String> newAddress = const Value.absent(),
                Value<int?> budgetCents = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MovesCompanion(
                id: id,
                title: title,
                targetDate: targetDate,
                oldAddress: oldAddress,
                newAddress: newAddress,
                budgetCents: budgetCents,
                currency: currency,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<int?> targetDate = const Value.absent(),
                Value<String> oldAddress = const Value.absent(),
                Value<String> newAddress = const Value.absent(),
                Value<int?> budgetCents = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<String> status = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => MovesCompanion.insert(
                id: id,
                title: title,
                targetDate: targetDate,
                oldAddress: oldAddress,
                newAddress: newAddress,
                budgetCents: budgetCents,
                currency: currency,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MovesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MovesTable,
      MoveRow,
      $$MovesTableFilterComposer,
      $$MovesTableOrderingComposer,
      $$MovesTableAnnotationComposer,
      $$MovesTableCreateCompanionBuilder,
      $$MovesTableUpdateCompanionBuilder,
      (MoveRow, BaseReferences<_$AppDatabase, $MovesTable, MoveRow>),
      MoveRow,
      PrefetchHooks Function()
    >;
typedef $$BoxesTableCreateCompanionBuilder =
    BoxesCompanion Function({
      required String id,
      required String moveId,
      required int boxNumber,
      Value<String> label,
      Value<String> room,
      Value<String> status,
      required String qrPayload,
      Value<String> notes,
      Value<int?> labelPrintedAt,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$BoxesTableUpdateCompanionBuilder =
    BoxesCompanion Function({
      Value<String> id,
      Value<String> moveId,
      Value<int> boxNumber,
      Value<String> label,
      Value<String> room,
      Value<String> status,
      Value<String> qrPayload,
      Value<String> notes,
      Value<int?> labelPrintedAt,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$BoxesTableFilterComposer extends Composer<_$AppDatabase, $BoxesTable> {
  $$BoxesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moveId => $composableBuilder(
    column: $table.moveId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get boxNumber => $composableBuilder(
    column: $table.boxNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get qrPayload => $composableBuilder(
    column: $table.qrPayload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get labelPrintedAt => $composableBuilder(
    column: $table.labelPrintedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BoxesTableOrderingComposer
    extends Composer<_$AppDatabase, $BoxesTable> {
  $$BoxesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moveId => $composableBuilder(
    column: $table.moveId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get boxNumber => $composableBuilder(
    column: $table.boxNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get qrPayload => $composableBuilder(
    column: $table.qrPayload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get labelPrintedAt => $composableBuilder(
    column: $table.labelPrintedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BoxesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BoxesTable> {
  $$BoxesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get moveId =>
      $composableBuilder(column: $table.moveId, builder: (column) => column);

  GeneratedColumn<int> get boxNumber =>
      $composableBuilder(column: $table.boxNumber, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get room =>
      $composableBuilder(column: $table.room, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get qrPayload =>
      $composableBuilder(column: $table.qrPayload, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get labelPrintedAt => $composableBuilder(
    column: $table.labelPrintedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$BoxesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BoxesTable,
          BoxRow,
          $$BoxesTableFilterComposer,
          $$BoxesTableOrderingComposer,
          $$BoxesTableAnnotationComposer,
          $$BoxesTableCreateCompanionBuilder,
          $$BoxesTableUpdateCompanionBuilder,
          (BoxRow, BaseReferences<_$AppDatabase, $BoxesTable, BoxRow>),
          BoxRow,
          PrefetchHooks Function()
        > {
  $$BoxesTableTableManager(_$AppDatabase db, $BoxesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BoxesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BoxesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BoxesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> moveId = const Value.absent(),
                Value<int> boxNumber = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> room = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> qrPayload = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int?> labelPrintedAt = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BoxesCompanion(
                id: id,
                moveId: moveId,
                boxNumber: boxNumber,
                label: label,
                room: room,
                status: status,
                qrPayload: qrPayload,
                notes: notes,
                labelPrintedAt: labelPrintedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String moveId,
                required int boxNumber,
                Value<String> label = const Value.absent(),
                Value<String> room = const Value.absent(),
                Value<String> status = const Value.absent(),
                required String qrPayload,
                Value<String> notes = const Value.absent(),
                Value<int?> labelPrintedAt = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => BoxesCompanion.insert(
                id: id,
                moveId: moveId,
                boxNumber: boxNumber,
                label: label,
                room: room,
                status: status,
                qrPayload: qrPayload,
                notes: notes,
                labelPrintedAt: labelPrintedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BoxesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BoxesTable,
      BoxRow,
      $$BoxesTableFilterComposer,
      $$BoxesTableOrderingComposer,
      $$BoxesTableAnnotationComposer,
      $$BoxesTableCreateCompanionBuilder,
      $$BoxesTableUpdateCompanionBuilder,
      (BoxRow, BaseReferences<_$AppDatabase, $BoxesTable, BoxRow>),
      BoxRow,
      PrefetchHooks Function()
    >;
typedef $$BoxItemsTableCreateCompanionBuilder =
    BoxItemsCompanion Function({
      required String id,
      required String boxId,
      required String name,
      Value<int> quantity,
      Value<int?> estimatedValueCents,
      Value<String?> photoPath,
      Value<String> notes,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$BoxItemsTableUpdateCompanionBuilder =
    BoxItemsCompanion Function({
      Value<String> id,
      Value<String> boxId,
      Value<String> name,
      Value<int> quantity,
      Value<int?> estimatedValueCents,
      Value<String?> photoPath,
      Value<String> notes,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$BoxItemsTableFilterComposer
    extends Composer<_$AppDatabase, $BoxItemsTable> {
  $$BoxItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get boxId => $composableBuilder(
    column: $table.boxId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimatedValueCents => $composableBuilder(
    column: $table.estimatedValueCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BoxItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $BoxItemsTable> {
  $$BoxItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get boxId => $composableBuilder(
    column: $table.boxId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimatedValueCents => $composableBuilder(
    column: $table.estimatedValueCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BoxItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BoxItemsTable> {
  $$BoxItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get boxId =>
      $composableBuilder(column: $table.boxId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get estimatedValueCents => $composableBuilder(
    column: $table.estimatedValueCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$BoxItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BoxItemsTable,
          BoxItemRow,
          $$BoxItemsTableFilterComposer,
          $$BoxItemsTableOrderingComposer,
          $$BoxItemsTableAnnotationComposer,
          $$BoxItemsTableCreateCompanionBuilder,
          $$BoxItemsTableUpdateCompanionBuilder,
          (
            BoxItemRow,
            BaseReferences<_$AppDatabase, $BoxItemsTable, BoxItemRow>,
          ),
          BoxItemRow,
          PrefetchHooks Function()
        > {
  $$BoxItemsTableTableManager(_$AppDatabase db, $BoxItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BoxItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BoxItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BoxItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> boxId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int?> estimatedValueCents = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BoxItemsCompanion(
                id: id,
                boxId: boxId,
                name: name,
                quantity: quantity,
                estimatedValueCents: estimatedValueCents,
                photoPath: photoPath,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String boxId,
                required String name,
                Value<int> quantity = const Value.absent(),
                Value<int?> estimatedValueCents = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String> notes = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => BoxItemsCompanion.insert(
                id: id,
                boxId: boxId,
                name: name,
                quantity: quantity,
                estimatedValueCents: estimatedValueCents,
                photoPath: photoPath,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BoxItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BoxItemsTable,
      BoxItemRow,
      $$BoxItemsTableFilterComposer,
      $$BoxItemsTableOrderingComposer,
      $$BoxItemsTableAnnotationComposer,
      $$BoxItemsTableCreateCompanionBuilder,
      $$BoxItemsTableUpdateCompanionBuilder,
      (BoxItemRow, BaseReferences<_$AppDatabase, $BoxItemsTable, BoxItemRow>),
      BoxItemRow,
      PrefetchHooks Function()
    >;
typedef $$ChecklistItemsTableCreateCompanionBuilder =
    ChecklistItemsCompanion Function({
      required String id,
      required String moveId,
      required String title,
      Value<String> description,
      Value<String> category,
      Value<int> daysOffset,
      Value<int?> dueDateOverride,
      Value<bool> isDone,
      Value<int?> doneAt,
      Value<bool> isCustom,
      Value<int> sortOrder,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$ChecklistItemsTableUpdateCompanionBuilder =
    ChecklistItemsCompanion Function({
      Value<String> id,
      Value<String> moveId,
      Value<String> title,
      Value<String> description,
      Value<String> category,
      Value<int> daysOffset,
      Value<int?> dueDateOverride,
      Value<bool> isDone,
      Value<int?> doneAt,
      Value<bool> isCustom,
      Value<int> sortOrder,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$ChecklistItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ChecklistItemsTable> {
  $$ChecklistItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moveId => $composableBuilder(
    column: $table.moveId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysOffset => $composableBuilder(
    column: $table.daysOffset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dueDateOverride => $composableBuilder(
    column: $table.dueDateOverride,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDone => $composableBuilder(
    column: $table.isDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChecklistItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChecklistItemsTable> {
  $$ChecklistItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moveId => $composableBuilder(
    column: $table.moveId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysOffset => $composableBuilder(
    column: $table.daysOffset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dueDateOverride => $composableBuilder(
    column: $table.dueDateOverride,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDone => $composableBuilder(
    column: $table.isDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChecklistItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChecklistItemsTable> {
  $$ChecklistItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get moveId =>
      $composableBuilder(column: $table.moveId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get daysOffset => $composableBuilder(
    column: $table.daysOffset,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dueDateOverride => $composableBuilder(
    column: $table.dueDateOverride,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDone =>
      $composableBuilder(column: $table.isDone, builder: (column) => column);

  GeneratedColumn<int> get doneAt =>
      $composableBuilder(column: $table.doneAt, builder: (column) => column);

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ChecklistItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChecklistItemsTable,
          ChecklistItemRow,
          $$ChecklistItemsTableFilterComposer,
          $$ChecklistItemsTableOrderingComposer,
          $$ChecklistItemsTableAnnotationComposer,
          $$ChecklistItemsTableCreateCompanionBuilder,
          $$ChecklistItemsTableUpdateCompanionBuilder,
          (
            ChecklistItemRow,
            BaseReferences<
              _$AppDatabase,
              $ChecklistItemsTable,
              ChecklistItemRow
            >,
          ),
          ChecklistItemRow,
          PrefetchHooks Function()
        > {
  $$ChecklistItemsTableTableManager(
    _$AppDatabase db,
    $ChecklistItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChecklistItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChecklistItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChecklistItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> moveId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> daysOffset = const Value.absent(),
                Value<int?> dueDateOverride = const Value.absent(),
                Value<bool> isDone = const Value.absent(),
                Value<int?> doneAt = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChecklistItemsCompanion(
                id: id,
                moveId: moveId,
                title: title,
                description: description,
                category: category,
                daysOffset: daysOffset,
                dueDateOverride: dueDateOverride,
                isDone: isDone,
                doneAt: doneAt,
                isCustom: isCustom,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String moveId,
                required String title,
                Value<String> description = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> daysOffset = const Value.absent(),
                Value<int?> dueDateOverride = const Value.absent(),
                Value<bool> isDone = const Value.absent(),
                Value<int?> doneAt = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ChecklistItemsCompanion.insert(
                id: id,
                moveId: moveId,
                title: title,
                description: description,
                category: category,
                daysOffset: daysOffset,
                dueDateOverride: dueDateOverride,
                isDone: isDone,
                doneAt: doneAt,
                isCustom: isCustom,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChecklistItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChecklistItemsTable,
      ChecklistItemRow,
      $$ChecklistItemsTableFilterComposer,
      $$ChecklistItemsTableOrderingComposer,
      $$ChecklistItemsTableAnnotationComposer,
      $$ChecklistItemsTableCreateCompanionBuilder,
      $$ChecklistItemsTableUpdateCompanionBuilder,
      (
        ChecklistItemRow,
        BaseReferences<_$AppDatabase, $ChecklistItemsTable, ChecklistItemRow>,
      ),
      ChecklistItemRow,
      PrefetchHooks Function()
    >;
typedef $$HandoversTableCreateCompanionBuilder =
    HandoversCompanion Function({
      required String id,
      Value<String?> moveId,
      required String type,
      Value<String> propertyAddress,
      required int handoverDate,
      Value<String> landlordName,
      Value<String> tenantName,
      Value<String?> tenantSigPath,
      Value<String?> landlordSigPath,
      Value<String?> tenantSigSha256,
      Value<String?> landlordSigSha256,
      Value<int?> signedAt,
      Value<String?> prevHash,
      Value<String?> chainHash,
      Value<String?> supersedesHandoverId,
      Value<String> notes,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$HandoversTableUpdateCompanionBuilder =
    HandoversCompanion Function({
      Value<String> id,
      Value<String?> moveId,
      Value<String> type,
      Value<String> propertyAddress,
      Value<int> handoverDate,
      Value<String> landlordName,
      Value<String> tenantName,
      Value<String?> tenantSigPath,
      Value<String?> landlordSigPath,
      Value<String?> tenantSigSha256,
      Value<String?> landlordSigSha256,
      Value<int?> signedAt,
      Value<String?> prevHash,
      Value<String?> chainHash,
      Value<String?> supersedesHandoverId,
      Value<String> notes,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$HandoversTableFilterComposer
    extends Composer<_$AppDatabase, $HandoversTable> {
  $$HandoversTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moveId => $composableBuilder(
    column: $table.moveId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get propertyAddress => $composableBuilder(
    column: $table.propertyAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get handoverDate => $composableBuilder(
    column: $table.handoverDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get landlordName => $composableBuilder(
    column: $table.landlordName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantName => $composableBuilder(
    column: $table.tenantName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantSigPath => $composableBuilder(
    column: $table.tenantSigPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get landlordSigPath => $composableBuilder(
    column: $table.landlordSigPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantSigSha256 => $composableBuilder(
    column: $table.tenantSigSha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get landlordSigSha256 => $composableBuilder(
    column: $table.landlordSigSha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get signedAt => $composableBuilder(
    column: $table.signedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prevHash => $composableBuilder(
    column: $table.prevHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chainHash => $composableBuilder(
    column: $table.chainHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supersedesHandoverId => $composableBuilder(
    column: $table.supersedesHandoverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HandoversTableOrderingComposer
    extends Composer<_$AppDatabase, $HandoversTable> {
  $$HandoversTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moveId => $composableBuilder(
    column: $table.moveId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get propertyAddress => $composableBuilder(
    column: $table.propertyAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get handoverDate => $composableBuilder(
    column: $table.handoverDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get landlordName => $composableBuilder(
    column: $table.landlordName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantName => $composableBuilder(
    column: $table.tenantName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantSigPath => $composableBuilder(
    column: $table.tenantSigPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get landlordSigPath => $composableBuilder(
    column: $table.landlordSigPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantSigSha256 => $composableBuilder(
    column: $table.tenantSigSha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get landlordSigSha256 => $composableBuilder(
    column: $table.landlordSigSha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get signedAt => $composableBuilder(
    column: $table.signedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prevHash => $composableBuilder(
    column: $table.prevHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chainHash => $composableBuilder(
    column: $table.chainHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supersedesHandoverId => $composableBuilder(
    column: $table.supersedesHandoverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HandoversTableAnnotationComposer
    extends Composer<_$AppDatabase, $HandoversTable> {
  $$HandoversTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get moveId =>
      $composableBuilder(column: $table.moveId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get propertyAddress => $composableBuilder(
    column: $table.propertyAddress,
    builder: (column) => column,
  );

  GeneratedColumn<int> get handoverDate => $composableBuilder(
    column: $table.handoverDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get landlordName => $composableBuilder(
    column: $table.landlordName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tenantName => $composableBuilder(
    column: $table.tenantName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tenantSigPath => $composableBuilder(
    column: $table.tenantSigPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get landlordSigPath => $composableBuilder(
    column: $table.landlordSigPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tenantSigSha256 => $composableBuilder(
    column: $table.tenantSigSha256,
    builder: (column) => column,
  );

  GeneratedColumn<String> get landlordSigSha256 => $composableBuilder(
    column: $table.landlordSigSha256,
    builder: (column) => column,
  );

  GeneratedColumn<int> get signedAt =>
      $composableBuilder(column: $table.signedAt, builder: (column) => column);

  GeneratedColumn<String> get prevHash =>
      $composableBuilder(column: $table.prevHash, builder: (column) => column);

  GeneratedColumn<String> get chainHash =>
      $composableBuilder(column: $table.chainHash, builder: (column) => column);

  GeneratedColumn<String> get supersedesHandoverId => $composableBuilder(
    column: $table.supersedesHandoverId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$HandoversTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HandoversTable,
          HandoverRow,
          $$HandoversTableFilterComposer,
          $$HandoversTableOrderingComposer,
          $$HandoversTableAnnotationComposer,
          $$HandoversTableCreateCompanionBuilder,
          $$HandoversTableUpdateCompanionBuilder,
          (
            HandoverRow,
            BaseReferences<_$AppDatabase, $HandoversTable, HandoverRow>,
          ),
          HandoverRow,
          PrefetchHooks Function()
        > {
  $$HandoversTableTableManager(_$AppDatabase db, $HandoversTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HandoversTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HandoversTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HandoversTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> moveId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> propertyAddress = const Value.absent(),
                Value<int> handoverDate = const Value.absent(),
                Value<String> landlordName = const Value.absent(),
                Value<String> tenantName = const Value.absent(),
                Value<String?> tenantSigPath = const Value.absent(),
                Value<String?> landlordSigPath = const Value.absent(),
                Value<String?> tenantSigSha256 = const Value.absent(),
                Value<String?> landlordSigSha256 = const Value.absent(),
                Value<int?> signedAt = const Value.absent(),
                Value<String?> prevHash = const Value.absent(),
                Value<String?> chainHash = const Value.absent(),
                Value<String?> supersedesHandoverId = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HandoversCompanion(
                id: id,
                moveId: moveId,
                type: type,
                propertyAddress: propertyAddress,
                handoverDate: handoverDate,
                landlordName: landlordName,
                tenantName: tenantName,
                tenantSigPath: tenantSigPath,
                landlordSigPath: landlordSigPath,
                tenantSigSha256: tenantSigSha256,
                landlordSigSha256: landlordSigSha256,
                signedAt: signedAt,
                prevHash: prevHash,
                chainHash: chainHash,
                supersedesHandoverId: supersedesHandoverId,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> moveId = const Value.absent(),
                required String type,
                Value<String> propertyAddress = const Value.absent(),
                required int handoverDate,
                Value<String> landlordName = const Value.absent(),
                Value<String> tenantName = const Value.absent(),
                Value<String?> tenantSigPath = const Value.absent(),
                Value<String?> landlordSigPath = const Value.absent(),
                Value<String?> tenantSigSha256 = const Value.absent(),
                Value<String?> landlordSigSha256 = const Value.absent(),
                Value<int?> signedAt = const Value.absent(),
                Value<String?> prevHash = const Value.absent(),
                Value<String?> chainHash = const Value.absent(),
                Value<String?> supersedesHandoverId = const Value.absent(),
                Value<String> notes = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => HandoversCompanion.insert(
                id: id,
                moveId: moveId,
                type: type,
                propertyAddress: propertyAddress,
                handoverDate: handoverDate,
                landlordName: landlordName,
                tenantName: tenantName,
                tenantSigPath: tenantSigPath,
                landlordSigPath: landlordSigPath,
                tenantSigSha256: tenantSigSha256,
                landlordSigSha256: landlordSigSha256,
                signedAt: signedAt,
                prevHash: prevHash,
                chainHash: chainHash,
                supersedesHandoverId: supersedesHandoverId,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HandoversTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HandoversTable,
      HandoverRow,
      $$HandoversTableFilterComposer,
      $$HandoversTableOrderingComposer,
      $$HandoversTableAnnotationComposer,
      $$HandoversTableCreateCompanionBuilder,
      $$HandoversTableUpdateCompanionBuilder,
      (
        HandoverRow,
        BaseReferences<_$AppDatabase, $HandoversTable, HandoverRow>,
      ),
      HandoverRow,
      PrefetchHooks Function()
    >;
typedef $$HandoverRoomsTableCreateCompanionBuilder =
    HandoverRoomsCompanion Function({
      required String id,
      required String handoverId,
      required String name,
      Value<String> condition,
      Value<String> notes,
      Value<int> sortOrder,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$HandoverRoomsTableUpdateCompanionBuilder =
    HandoverRoomsCompanion Function({
      Value<String> id,
      Value<String> handoverId,
      Value<String> name,
      Value<String> condition,
      Value<String> notes,
      Value<int> sortOrder,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$HandoverRoomsTableFilterComposer
    extends Composer<_$AppDatabase, $HandoverRoomsTable> {
  $$HandoverRoomsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get handoverId => $composableBuilder(
    column: $table.handoverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HandoverRoomsTableOrderingComposer
    extends Composer<_$AppDatabase, $HandoverRoomsTable> {
  $$HandoverRoomsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get handoverId => $composableBuilder(
    column: $table.handoverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HandoverRoomsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HandoverRoomsTable> {
  $$HandoverRoomsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get handoverId => $composableBuilder(
    column: $table.handoverId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$HandoverRoomsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HandoverRoomsTable,
          HandoverRoomRow,
          $$HandoverRoomsTableFilterComposer,
          $$HandoverRoomsTableOrderingComposer,
          $$HandoverRoomsTableAnnotationComposer,
          $$HandoverRoomsTableCreateCompanionBuilder,
          $$HandoverRoomsTableUpdateCompanionBuilder,
          (
            HandoverRoomRow,
            BaseReferences<_$AppDatabase, $HandoverRoomsTable, HandoverRoomRow>,
          ),
          HandoverRoomRow,
          PrefetchHooks Function()
        > {
  $$HandoverRoomsTableTableManager(_$AppDatabase db, $HandoverRoomsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HandoverRoomsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HandoverRoomsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HandoverRoomsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> handoverId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> condition = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HandoverRoomsCompanion(
                id: id,
                handoverId: handoverId,
                name: name,
                condition: condition,
                notes: notes,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String handoverId,
                required String name,
                Value<String> condition = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => HandoverRoomsCompanion.insert(
                id: id,
                handoverId: handoverId,
                name: name,
                condition: condition,
                notes: notes,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HandoverRoomsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HandoverRoomsTable,
      HandoverRoomRow,
      $$HandoverRoomsTableFilterComposer,
      $$HandoverRoomsTableOrderingComposer,
      $$HandoverRoomsTableAnnotationComposer,
      $$HandoverRoomsTableCreateCompanionBuilder,
      $$HandoverRoomsTableUpdateCompanionBuilder,
      (
        HandoverRoomRow,
        BaseReferences<_$AppDatabase, $HandoverRoomsTable, HandoverRoomRow>,
      ),
      HandoverRoomRow,
      PrefetchHooks Function()
    >;
typedef $$HandoverDefectsTableCreateCompanionBuilder =
    HandoverDefectsCompanion Function({
      required String id,
      required String roomId,
      required String title,
      Value<String> description,
      Value<String> severity,
      Value<int?> repairCostCents,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$HandoverDefectsTableUpdateCompanionBuilder =
    HandoverDefectsCompanion Function({
      Value<String> id,
      Value<String> roomId,
      Value<String> title,
      Value<String> description,
      Value<String> severity,
      Value<int?> repairCostCents,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$HandoverDefectsTableFilterComposer
    extends Composer<_$AppDatabase, $HandoverDefectsTable> {
  $$HandoverDefectsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomId => $composableBuilder(
    column: $table.roomId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repairCostCents => $composableBuilder(
    column: $table.repairCostCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HandoverDefectsTableOrderingComposer
    extends Composer<_$AppDatabase, $HandoverDefectsTable> {
  $$HandoverDefectsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomId => $composableBuilder(
    column: $table.roomId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repairCostCents => $composableBuilder(
    column: $table.repairCostCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HandoverDefectsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HandoverDefectsTable> {
  $$HandoverDefectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get roomId =>
      $composableBuilder(column: $table.roomId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<int> get repairCostCents => $composableBuilder(
    column: $table.repairCostCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$HandoverDefectsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HandoverDefectsTable,
          HandoverDefectRow,
          $$HandoverDefectsTableFilterComposer,
          $$HandoverDefectsTableOrderingComposer,
          $$HandoverDefectsTableAnnotationComposer,
          $$HandoverDefectsTableCreateCompanionBuilder,
          $$HandoverDefectsTableUpdateCompanionBuilder,
          (
            HandoverDefectRow,
            BaseReferences<
              _$AppDatabase,
              $HandoverDefectsTable,
              HandoverDefectRow
            >,
          ),
          HandoverDefectRow,
          PrefetchHooks Function()
        > {
  $$HandoverDefectsTableTableManager(
    _$AppDatabase db,
    $HandoverDefectsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HandoverDefectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HandoverDefectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HandoverDefectsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> roomId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<int?> repairCostCents = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HandoverDefectsCompanion(
                id: id,
                roomId: roomId,
                title: title,
                description: description,
                severity: severity,
                repairCostCents: repairCostCents,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String roomId,
                required String title,
                Value<String> description = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<int?> repairCostCents = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => HandoverDefectsCompanion.insert(
                id: id,
                roomId: roomId,
                title: title,
                description: description,
                severity: severity,
                repairCostCents: repairCostCents,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HandoverDefectsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HandoverDefectsTable,
      HandoverDefectRow,
      $$HandoverDefectsTableFilterComposer,
      $$HandoverDefectsTableOrderingComposer,
      $$HandoverDefectsTableAnnotationComposer,
      $$HandoverDefectsTableCreateCompanionBuilder,
      $$HandoverDefectsTableUpdateCompanionBuilder,
      (
        HandoverDefectRow,
        BaseReferences<_$AppDatabase, $HandoverDefectsTable, HandoverDefectRow>,
      ),
      HandoverDefectRow,
      PrefetchHooks Function()
    >;
typedef $$DefectPhotosTableCreateCompanionBuilder =
    DefectPhotosCompanion Function({
      required String id,
      required String defectId,
      required String photoPath,
      required String photoSha256,
      Value<String> caption,
      Value<int> sortOrder,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$DefectPhotosTableUpdateCompanionBuilder =
    DefectPhotosCompanion Function({
      Value<String> id,
      Value<String> defectId,
      Value<String> photoPath,
      Value<String> photoSha256,
      Value<String> caption,
      Value<int> sortOrder,
      Value<int> createdAt,
      Value<int> rowid,
    });

class $$DefectPhotosTableFilterComposer
    extends Composer<_$AppDatabase, $DefectPhotosTable> {
  $$DefectPhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defectId => $composableBuilder(
    column: $table.defectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoSha256 => $composableBuilder(
    column: $table.photoSha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DefectPhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $DefectPhotosTable> {
  $$DefectPhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defectId => $composableBuilder(
    column: $table.defectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoSha256 => $composableBuilder(
    column: $table.photoSha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DefectPhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $DefectPhotosTable> {
  $$DefectPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get defectId =>
      $composableBuilder(column: $table.defectId, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get photoSha256 => $composableBuilder(
    column: $table.photoSha256,
    builder: (column) => column,
  );

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$DefectPhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DefectPhotosTable,
          DefectPhotoRow,
          $$DefectPhotosTableFilterComposer,
          $$DefectPhotosTableOrderingComposer,
          $$DefectPhotosTableAnnotationComposer,
          $$DefectPhotosTableCreateCompanionBuilder,
          $$DefectPhotosTableUpdateCompanionBuilder,
          (
            DefectPhotoRow,
            BaseReferences<_$AppDatabase, $DefectPhotosTable, DefectPhotoRow>,
          ),
          DefectPhotoRow,
          PrefetchHooks Function()
        > {
  $$DefectPhotosTableTableManager(_$AppDatabase db, $DefectPhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DefectPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DefectPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DefectPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> defectId = const Value.absent(),
                Value<String> photoPath = const Value.absent(),
                Value<String> photoSha256 = const Value.absent(),
                Value<String> caption = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DefectPhotosCompanion(
                id: id,
                defectId: defectId,
                photoPath: photoPath,
                photoSha256: photoSha256,
                caption: caption,
                sortOrder: sortOrder,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String defectId,
                required String photoPath,
                required String photoSha256,
                Value<String> caption = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => DefectPhotosCompanion.insert(
                id: id,
                defectId: defectId,
                photoPath: photoPath,
                photoSha256: photoSha256,
                caption: caption,
                sortOrder: sortOrder,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DefectPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DefectPhotosTable,
      DefectPhotoRow,
      $$DefectPhotosTableFilterComposer,
      $$DefectPhotosTableOrderingComposer,
      $$DefectPhotosTableAnnotationComposer,
      $$DefectPhotosTableCreateCompanionBuilder,
      $$DefectPhotosTableUpdateCompanionBuilder,
      (
        DefectPhotoRow,
        BaseReferences<_$AppDatabase, $DefectPhotosTable, DefectPhotoRow>,
      ),
      DefectPhotoRow,
      PrefetchHooks Function()
    >;
typedef $$MeterReadingsTableCreateCompanionBuilder =
    MeterReadingsCompanion Function({
      required String id,
      required String handoverId,
      required String type,
      Value<String> meterNumber,
      Value<double?> previousValue,
      required double currentValue,
      Value<String> unit,
      Value<String?> photoPath,
      Value<String?> photoSha256,
      Value<bool> warningAcknowledged,
      Value<String> notes,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$MeterReadingsTableUpdateCompanionBuilder =
    MeterReadingsCompanion Function({
      Value<String> id,
      Value<String> handoverId,
      Value<String> type,
      Value<String> meterNumber,
      Value<double?> previousValue,
      Value<double> currentValue,
      Value<String> unit,
      Value<String?> photoPath,
      Value<String?> photoSha256,
      Value<bool> warningAcknowledged,
      Value<String> notes,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$MeterReadingsTableFilterComposer
    extends Composer<_$AppDatabase, $MeterReadingsTable> {
  $$MeterReadingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get handoverId => $composableBuilder(
    column: $table.handoverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meterNumber => $composableBuilder(
    column: $table.meterNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get previousValue => $composableBuilder(
    column: $table.previousValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoSha256 => $composableBuilder(
    column: $table.photoSha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get warningAcknowledged => $composableBuilder(
    column: $table.warningAcknowledged,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MeterReadingsTableOrderingComposer
    extends Composer<_$AppDatabase, $MeterReadingsTable> {
  $$MeterReadingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get handoverId => $composableBuilder(
    column: $table.handoverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meterNumber => $composableBuilder(
    column: $table.meterNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get previousValue => $composableBuilder(
    column: $table.previousValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoSha256 => $composableBuilder(
    column: $table.photoSha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get warningAcknowledged => $composableBuilder(
    column: $table.warningAcknowledged,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MeterReadingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MeterReadingsTable> {
  $$MeterReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get handoverId => $composableBuilder(
    column: $table.handoverId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get meterNumber => $composableBuilder(
    column: $table.meterNumber,
    builder: (column) => column,
  );

  GeneratedColumn<double> get previousValue => $composableBuilder(
    column: $table.previousValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get photoSha256 => $composableBuilder(
    column: $table.photoSha256,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get warningAcknowledged => $composableBuilder(
    column: $table.warningAcknowledged,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MeterReadingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MeterReadingsTable,
          MeterReadingRow,
          $$MeterReadingsTableFilterComposer,
          $$MeterReadingsTableOrderingComposer,
          $$MeterReadingsTableAnnotationComposer,
          $$MeterReadingsTableCreateCompanionBuilder,
          $$MeterReadingsTableUpdateCompanionBuilder,
          (
            MeterReadingRow,
            BaseReferences<_$AppDatabase, $MeterReadingsTable, MeterReadingRow>,
          ),
          MeterReadingRow,
          PrefetchHooks Function()
        > {
  $$MeterReadingsTableTableManager(_$AppDatabase db, $MeterReadingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MeterReadingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MeterReadingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MeterReadingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> handoverId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> meterNumber = const Value.absent(),
                Value<double?> previousValue = const Value.absent(),
                Value<double> currentValue = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> photoSha256 = const Value.absent(),
                Value<bool> warningAcknowledged = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeterReadingsCompanion(
                id: id,
                handoverId: handoverId,
                type: type,
                meterNumber: meterNumber,
                previousValue: previousValue,
                currentValue: currentValue,
                unit: unit,
                photoPath: photoPath,
                photoSha256: photoSha256,
                warningAcknowledged: warningAcknowledged,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String handoverId,
                required String type,
                Value<String> meterNumber = const Value.absent(),
                Value<double?> previousValue = const Value.absent(),
                required double currentValue,
                Value<String> unit = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> photoSha256 = const Value.absent(),
                Value<bool> warningAcknowledged = const Value.absent(),
                Value<String> notes = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => MeterReadingsCompanion.insert(
                id: id,
                handoverId: handoverId,
                type: type,
                meterNumber: meterNumber,
                previousValue: previousValue,
                currentValue: currentValue,
                unit: unit,
                photoPath: photoPath,
                photoSha256: photoSha256,
                warningAcknowledged: warningAcknowledged,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MeterReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MeterReadingsTable,
      MeterReadingRow,
      $$MeterReadingsTableFilterComposer,
      $$MeterReadingsTableOrderingComposer,
      $$MeterReadingsTableAnnotationComposer,
      $$MeterReadingsTableCreateCompanionBuilder,
      $$MeterReadingsTableUpdateCompanionBuilder,
      (
        MeterReadingRow,
        BaseReferences<_$AppDatabase, $MeterReadingsTable, MeterReadingRow>,
      ),
      MeterReadingRow,
      PrefetchHooks Function()
    >;
typedef $$KeysInventoryTableCreateCompanionBuilder =
    KeysInventoryCompanion Function({
      required String id,
      required String handoverId,
      required String keyType,
      Value<int> quantity,
      Value<String> label,
      Value<bool> handedOver,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$KeysInventoryTableUpdateCompanionBuilder =
    KeysInventoryCompanion Function({
      Value<String> id,
      Value<String> handoverId,
      Value<String> keyType,
      Value<int> quantity,
      Value<String> label,
      Value<bool> handedOver,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$KeysInventoryTableFilterComposer
    extends Composer<_$AppDatabase, $KeysInventoryTable> {
  $$KeysInventoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get handoverId => $composableBuilder(
    column: $table.handoverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keyType => $composableBuilder(
    column: $table.keyType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get handedOver => $composableBuilder(
    column: $table.handedOver,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$KeysInventoryTableOrderingComposer
    extends Composer<_$AppDatabase, $KeysInventoryTable> {
  $$KeysInventoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get handoverId => $composableBuilder(
    column: $table.handoverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keyType => $composableBuilder(
    column: $table.keyType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get handedOver => $composableBuilder(
    column: $table.handedOver,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KeysInventoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $KeysInventoryTable> {
  $$KeysInventoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get handoverId => $composableBuilder(
    column: $table.handoverId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get keyType =>
      $composableBuilder(column: $table.keyType, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<bool> get handedOver => $composableBuilder(
    column: $table.handedOver,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$KeysInventoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KeysInventoryTable,
          KeyInventoryRow,
          $$KeysInventoryTableFilterComposer,
          $$KeysInventoryTableOrderingComposer,
          $$KeysInventoryTableAnnotationComposer,
          $$KeysInventoryTableCreateCompanionBuilder,
          $$KeysInventoryTableUpdateCompanionBuilder,
          (
            KeyInventoryRow,
            BaseReferences<_$AppDatabase, $KeysInventoryTable, KeyInventoryRow>,
          ),
          KeyInventoryRow,
          PrefetchHooks Function()
        > {
  $$KeysInventoryTableTableManager(_$AppDatabase db, $KeysInventoryTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KeysInventoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KeysInventoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KeysInventoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> handoverId = const Value.absent(),
                Value<String> keyType = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<bool> handedOver = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KeysInventoryCompanion(
                id: id,
                handoverId: handoverId,
                keyType: keyType,
                quantity: quantity,
                label: label,
                handedOver: handedOver,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String handoverId,
                required String keyType,
                Value<int> quantity = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<bool> handedOver = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => KeysInventoryCompanion.insert(
                id: id,
                handoverId: handoverId,
                keyType: keyType,
                quantity: quantity,
                label: label,
                handedOver: handedOver,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$KeysInventoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KeysInventoryTable,
      KeyInventoryRow,
      $$KeysInventoryTableFilterComposer,
      $$KeysInventoryTableOrderingComposer,
      $$KeysInventoryTableAnnotationComposer,
      $$KeysInventoryTableCreateCompanionBuilder,
      $$KeysInventoryTableUpdateCompanionBuilder,
      (
        KeyInventoryRow,
        BaseReferences<_$AppDatabase, $KeysInventoryTable, KeyInventoryRow>,
      ),
      KeyInventoryRow,
      PrefetchHooks Function()
    >;
typedef $$LedgerEntriesTableCreateCompanionBuilder =
    LedgerEntriesCompanion Function({
      required String id,
      required String scope,
      Value<String?> refId,
      required String title,
      required int amountCents,
      required int entryDate,
      Value<String?> receiptPath,
      Value<String> notes,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$LedgerEntriesTableUpdateCompanionBuilder =
    LedgerEntriesCompanion Function({
      Value<String> id,
      Value<String> scope,
      Value<String?> refId,
      Value<String> title,
      Value<int> amountCents,
      Value<int> entryDate,
      Value<String?> receiptPath,
      Value<String> notes,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$LedgerEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $LedgerEntriesTable> {
  $$LedgerEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get entryDate => $composableBuilder(
    column: $table.entryDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptPath => $composableBuilder(
    column: $table.receiptPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LedgerEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $LedgerEntriesTable> {
  $$LedgerEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get entryDate => $composableBuilder(
    column: $table.entryDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptPath => $composableBuilder(
    column: $table.receiptPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LedgerEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LedgerEntriesTable> {
  $$LedgerEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get scope =>
      $composableBuilder(column: $table.scope, builder: (column) => column);

  GeneratedColumn<String> get refId =>
      $composableBuilder(column: $table.refId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get entryDate =>
      $composableBuilder(column: $table.entryDate, builder: (column) => column);

  GeneratedColumn<String> get receiptPath => $composableBuilder(
    column: $table.receiptPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LedgerEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LedgerEntriesTable,
          LedgerEntryRow,
          $$LedgerEntriesTableFilterComposer,
          $$LedgerEntriesTableOrderingComposer,
          $$LedgerEntriesTableAnnotationComposer,
          $$LedgerEntriesTableCreateCompanionBuilder,
          $$LedgerEntriesTableUpdateCompanionBuilder,
          (
            LedgerEntryRow,
            BaseReferences<_$AppDatabase, $LedgerEntriesTable, LedgerEntryRow>,
          ),
          LedgerEntryRow,
          PrefetchHooks Function()
        > {
  $$LedgerEntriesTableTableManager(_$AppDatabase db, $LedgerEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LedgerEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LedgerEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LedgerEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> scope = const Value.absent(),
                Value<String?> refId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
                Value<int> entryDate = const Value.absent(),
                Value<String?> receiptPath = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LedgerEntriesCompanion(
                id: id,
                scope: scope,
                refId: refId,
                title: title,
                amountCents: amountCents,
                entryDate: entryDate,
                receiptPath: receiptPath,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String scope,
                Value<String?> refId = const Value.absent(),
                required String title,
                required int amountCents,
                required int entryDate,
                Value<String?> receiptPath = const Value.absent(),
                Value<String> notes = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => LedgerEntriesCompanion.insert(
                id: id,
                scope: scope,
                refId: refId,
                title: title,
                amountCents: amountCents,
                entryDate: entryDate,
                receiptPath: receiptPath,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LedgerEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LedgerEntriesTable,
      LedgerEntryRow,
      $$LedgerEntriesTableFilterComposer,
      $$LedgerEntriesTableOrderingComposer,
      $$LedgerEntriesTableAnnotationComposer,
      $$LedgerEntriesTableCreateCompanionBuilder,
      $$LedgerEntriesTableUpdateCompanionBuilder,
      (
        LedgerEntryRow,
        BaseReferences<_$AppDatabase, $LedgerEntriesTable, LedgerEntryRow>,
      ),
      LedgerEntryRow,
      PrefetchHooks Function()
    >;
typedef $$VaultDocumentsTableCreateCompanionBuilder =
    VaultDocumentsCompanion Function({
      required String id,
      required String title,
      Value<String> category,
      Value<String?> filePath,
      Value<String?> fileSha256,
      Value<String> mimeType,
      Value<int> fileSizeBytes,
      Value<bool> isEncrypted,
      Value<String?> ocrText,
      Value<String> status,
      Value<int?> cancelledAt,
      Value<int?> contractEndDate,
      Value<int?> noticePeriodDays,
      Value<String> noticePeriodUnit,
      Value<bool> reminderEnabled,
      Value<String> notes,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$VaultDocumentsTableUpdateCompanionBuilder =
    VaultDocumentsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> category,
      Value<String?> filePath,
      Value<String?> fileSha256,
      Value<String> mimeType,
      Value<int> fileSizeBytes,
      Value<bool> isEncrypted,
      Value<String?> ocrText,
      Value<String> status,
      Value<int?> cancelledAt,
      Value<int?> contractEndDate,
      Value<int?> noticePeriodDays,
      Value<String> noticePeriodUnit,
      Value<bool> reminderEnabled,
      Value<String> notes,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$VaultDocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $VaultDocumentsTable> {
  $$VaultDocumentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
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

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileSha256 => $composableBuilder(
    column: $table.fileSha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEncrypted => $composableBuilder(
    column: $table.isEncrypted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ocrText => $composableBuilder(
    column: $table.ocrText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cancelledAt => $composableBuilder(
    column: $table.cancelledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contractEndDate => $composableBuilder(
    column: $table.contractEndDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get noticePeriodDays => $composableBuilder(
    column: $table.noticePeriodDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noticePeriodUnit => $composableBuilder(
    column: $table.noticePeriodUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VaultDocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $VaultDocumentsTable> {
  $$VaultDocumentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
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

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileSha256 => $composableBuilder(
    column: $table.fileSha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEncrypted => $composableBuilder(
    column: $table.isEncrypted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ocrText => $composableBuilder(
    column: $table.ocrText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cancelledAt => $composableBuilder(
    column: $table.cancelledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contractEndDate => $composableBuilder(
    column: $table.contractEndDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get noticePeriodDays => $composableBuilder(
    column: $table.noticePeriodDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noticePeriodUnit => $composableBuilder(
    column: $table.noticePeriodUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VaultDocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VaultDocumentsTable> {
  $$VaultDocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<String> get fileSha256 => $composableBuilder(
    column: $table.fileSha256,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isEncrypted => $composableBuilder(
    column: $table.isEncrypted,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ocrText =>
      $composableBuilder(column: $table.ocrText, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get cancelledAt => $composableBuilder(
    column: $table.cancelledAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get contractEndDate => $composableBuilder(
    column: $table.contractEndDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get noticePeriodDays => $composableBuilder(
    column: $table.noticePeriodDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get noticePeriodUnit => $composableBuilder(
    column: $table.noticePeriodUnit,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$VaultDocumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VaultDocumentsTable,
          VaultDocumentRow,
          $$VaultDocumentsTableFilterComposer,
          $$VaultDocumentsTableOrderingComposer,
          $$VaultDocumentsTableAnnotationComposer,
          $$VaultDocumentsTableCreateCompanionBuilder,
          $$VaultDocumentsTableUpdateCompanionBuilder,
          (
            VaultDocumentRow,
            BaseReferences<
              _$AppDatabase,
              $VaultDocumentsTable,
              VaultDocumentRow
            >,
          ),
          VaultDocumentRow,
          PrefetchHooks Function()
        > {
  $$VaultDocumentsTableTableManager(
    _$AppDatabase db,
    $VaultDocumentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VaultDocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VaultDocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VaultDocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> filePath = const Value.absent(),
                Value<String?> fileSha256 = const Value.absent(),
                Value<String> mimeType = const Value.absent(),
                Value<int> fileSizeBytes = const Value.absent(),
                Value<bool> isEncrypted = const Value.absent(),
                Value<String?> ocrText = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> cancelledAt = const Value.absent(),
                Value<int?> contractEndDate = const Value.absent(),
                Value<int?> noticePeriodDays = const Value.absent(),
                Value<String> noticePeriodUnit = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VaultDocumentsCompanion(
                id: id,
                title: title,
                category: category,
                filePath: filePath,
                fileSha256: fileSha256,
                mimeType: mimeType,
                fileSizeBytes: fileSizeBytes,
                isEncrypted: isEncrypted,
                ocrText: ocrText,
                status: status,
                cancelledAt: cancelledAt,
                contractEndDate: contractEndDate,
                noticePeriodDays: noticePeriodDays,
                noticePeriodUnit: noticePeriodUnit,
                reminderEnabled: reminderEnabled,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String> category = const Value.absent(),
                Value<String?> filePath = const Value.absent(),
                Value<String?> fileSha256 = const Value.absent(),
                Value<String> mimeType = const Value.absent(),
                Value<int> fileSizeBytes = const Value.absent(),
                Value<bool> isEncrypted = const Value.absent(),
                Value<String?> ocrText = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> cancelledAt = const Value.absent(),
                Value<int?> contractEndDate = const Value.absent(),
                Value<int?> noticePeriodDays = const Value.absent(),
                Value<String> noticePeriodUnit = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                Value<String> notes = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => VaultDocumentsCompanion.insert(
                id: id,
                title: title,
                category: category,
                filePath: filePath,
                fileSha256: fileSha256,
                mimeType: mimeType,
                fileSizeBytes: fileSizeBytes,
                isEncrypted: isEncrypted,
                ocrText: ocrText,
                status: status,
                cancelledAt: cancelledAt,
                contractEndDate: contractEndDate,
                noticePeriodDays: noticePeriodDays,
                noticePeriodUnit: noticePeriodUnit,
                reminderEnabled: reminderEnabled,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VaultDocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VaultDocumentsTable,
      VaultDocumentRow,
      $$VaultDocumentsTableFilterComposer,
      $$VaultDocumentsTableOrderingComposer,
      $$VaultDocumentsTableAnnotationComposer,
      $$VaultDocumentsTableCreateCompanionBuilder,
      $$VaultDocumentsTableUpdateCompanionBuilder,
      (
        VaultDocumentRow,
        BaseReferences<_$AppDatabase, $VaultDocumentsTable, VaultDocumentRow>,
      ),
      VaultDocumentRow,
      PrefetchHooks Function()
    >;
typedef $$SubscriptionsTableCreateCompanionBuilder =
    SubscriptionsCompanion Function({
      required String id,
      Value<String> provider,
      required String title,
      required int amountCents,
      Value<String> billingCycle,
      Value<int?> nextRenewalDate,
      Value<int?> noticePeriodDays,
      Value<String> noticePeriodUnit,
      Value<String?> linkedDocumentId,
      Value<bool> isCancelled,
      Value<int?> cancelledAt,
      Value<String> notes,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$SubscriptionsTableUpdateCompanionBuilder =
    SubscriptionsCompanion Function({
      Value<String> id,
      Value<String> provider,
      Value<String> title,
      Value<int> amountCents,
      Value<String> billingCycle,
      Value<int?> nextRenewalDate,
      Value<int?> noticePeriodDays,
      Value<String> noticePeriodUnit,
      Value<String?> linkedDocumentId,
      Value<bool> isCancelled,
      Value<int?> cancelledAt,
      Value<String> notes,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$SubscriptionsTableFilterComposer
    extends Composer<_$AppDatabase, $SubscriptionsTable> {
  $$SubscriptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get billingCycle => $composableBuilder(
    column: $table.billingCycle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextRenewalDate => $composableBuilder(
    column: $table.nextRenewalDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get noticePeriodDays => $composableBuilder(
    column: $table.noticePeriodDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noticePeriodUnit => $composableBuilder(
    column: $table.noticePeriodUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedDocumentId => $composableBuilder(
    column: $table.linkedDocumentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCancelled => $composableBuilder(
    column: $table.isCancelled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cancelledAt => $composableBuilder(
    column: $table.cancelledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SubscriptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SubscriptionsTable> {
  $$SubscriptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get billingCycle => $composableBuilder(
    column: $table.billingCycle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextRenewalDate => $composableBuilder(
    column: $table.nextRenewalDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get noticePeriodDays => $composableBuilder(
    column: $table.noticePeriodDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noticePeriodUnit => $composableBuilder(
    column: $table.noticePeriodUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedDocumentId => $composableBuilder(
    column: $table.linkedDocumentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCancelled => $composableBuilder(
    column: $table.isCancelled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cancelledAt => $composableBuilder(
    column: $table.cancelledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SubscriptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubscriptionsTable> {
  $$SubscriptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get provider =>
      $composableBuilder(column: $table.provider, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get billingCycle => $composableBuilder(
    column: $table.billingCycle,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nextRenewalDate => $composableBuilder(
    column: $table.nextRenewalDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get noticePeriodDays => $composableBuilder(
    column: $table.noticePeriodDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get noticePeriodUnit => $composableBuilder(
    column: $table.noticePeriodUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedDocumentId => $composableBuilder(
    column: $table.linkedDocumentId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCancelled => $composableBuilder(
    column: $table.isCancelled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cancelledAt => $composableBuilder(
    column: $table.cancelledAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SubscriptionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SubscriptionsTable,
          SubscriptionRow,
          $$SubscriptionsTableFilterComposer,
          $$SubscriptionsTableOrderingComposer,
          $$SubscriptionsTableAnnotationComposer,
          $$SubscriptionsTableCreateCompanionBuilder,
          $$SubscriptionsTableUpdateCompanionBuilder,
          (
            SubscriptionRow,
            BaseReferences<_$AppDatabase, $SubscriptionsTable, SubscriptionRow>,
          ),
          SubscriptionRow,
          PrefetchHooks Function()
        > {
  $$SubscriptionsTableTableManager(_$AppDatabase db, $SubscriptionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubscriptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubscriptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubscriptionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> provider = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
                Value<String> billingCycle = const Value.absent(),
                Value<int?> nextRenewalDate = const Value.absent(),
                Value<int?> noticePeriodDays = const Value.absent(),
                Value<String> noticePeriodUnit = const Value.absent(),
                Value<String?> linkedDocumentId = const Value.absent(),
                Value<bool> isCancelled = const Value.absent(),
                Value<int?> cancelledAt = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SubscriptionsCompanion(
                id: id,
                provider: provider,
                title: title,
                amountCents: amountCents,
                billingCycle: billingCycle,
                nextRenewalDate: nextRenewalDate,
                noticePeriodDays: noticePeriodDays,
                noticePeriodUnit: noticePeriodUnit,
                linkedDocumentId: linkedDocumentId,
                isCancelled: isCancelled,
                cancelledAt: cancelledAt,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> provider = const Value.absent(),
                required String title,
                required int amountCents,
                Value<String> billingCycle = const Value.absent(),
                Value<int?> nextRenewalDate = const Value.absent(),
                Value<int?> noticePeriodDays = const Value.absent(),
                Value<String> noticePeriodUnit = const Value.absent(),
                Value<String?> linkedDocumentId = const Value.absent(),
                Value<bool> isCancelled = const Value.absent(),
                Value<int?> cancelledAt = const Value.absent(),
                Value<String> notes = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SubscriptionsCompanion.insert(
                id: id,
                provider: provider,
                title: title,
                amountCents: amountCents,
                billingCycle: billingCycle,
                nextRenewalDate: nextRenewalDate,
                noticePeriodDays: noticePeriodDays,
                noticePeriodUnit: noticePeriodUnit,
                linkedDocumentId: linkedDocumentId,
                isCancelled: isCancelled,
                cancelledAt: cancelledAt,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SubscriptionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SubscriptionsTable,
      SubscriptionRow,
      $$SubscriptionsTableFilterComposer,
      $$SubscriptionsTableOrderingComposer,
      $$SubscriptionsTableAnnotationComposer,
      $$SubscriptionsTableCreateCompanionBuilder,
      $$SubscriptionsTableUpdateCompanionBuilder,
      (
        SubscriptionRow,
        BaseReferences<_$AppDatabase, $SubscriptionsTable, SubscriptionRow>,
      ),
      SubscriptionRow,
      PrefetchHooks Function()
    >;
typedef $$SavedSignaturesTableCreateCompanionBuilder =
    SavedSignaturesCompanion Function({
      required String id,
      required String name,
      required String svgPath,
      required String pngPath,
      required String sha256,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$SavedSignaturesTableUpdateCompanionBuilder =
    SavedSignaturesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> svgPath,
      Value<String> pngPath,
      Value<String> sha256,
      Value<int> createdAt,
      Value<int> rowid,
    });

class $$SavedSignaturesTableFilterComposer
    extends Composer<_$AppDatabase, $SavedSignaturesTable> {
  $$SavedSignaturesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get svgPath => $composableBuilder(
    column: $table.svgPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pngPath => $composableBuilder(
    column: $table.pngPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SavedSignaturesTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedSignaturesTable> {
  $$SavedSignaturesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get svgPath => $composableBuilder(
    column: $table.svgPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pngPath => $composableBuilder(
    column: $table.pngPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavedSignaturesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedSignaturesTable> {
  $$SavedSignaturesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get svgPath =>
      $composableBuilder(column: $table.svgPath, builder: (column) => column);

  GeneratedColumn<String> get pngPath =>
      $composableBuilder(column: $table.pngPath, builder: (column) => column);

  GeneratedColumn<String> get sha256 =>
      $composableBuilder(column: $table.sha256, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SavedSignaturesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavedSignaturesTable,
          SavedSignatureRow,
          $$SavedSignaturesTableFilterComposer,
          $$SavedSignaturesTableOrderingComposer,
          $$SavedSignaturesTableAnnotationComposer,
          $$SavedSignaturesTableCreateCompanionBuilder,
          $$SavedSignaturesTableUpdateCompanionBuilder,
          (
            SavedSignatureRow,
            BaseReferences<
              _$AppDatabase,
              $SavedSignaturesTable,
              SavedSignatureRow
            >,
          ),
          SavedSignatureRow,
          PrefetchHooks Function()
        > {
  $$SavedSignaturesTableTableManager(
    _$AppDatabase db,
    $SavedSignaturesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedSignaturesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedSignaturesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedSignaturesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> svgPath = const Value.absent(),
                Value<String> pngPath = const Value.absent(),
                Value<String> sha256 = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SavedSignaturesCompanion(
                id: id,
                name: name,
                svgPath: svgPath,
                pngPath: pngPath,
                sha256: sha256,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String svgPath,
                required String pngPath,
                required String sha256,
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => SavedSignaturesCompanion.insert(
                id: id,
                name: name,
                svgPath: svgPath,
                pngPath: pngPath,
                sha256: sha256,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavedSignaturesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavedSignaturesTable,
      SavedSignatureRow,
      $$SavedSignaturesTableFilterComposer,
      $$SavedSignaturesTableOrderingComposer,
      $$SavedSignaturesTableAnnotationComposer,
      $$SavedSignaturesTableCreateCompanionBuilder,
      $$SavedSignaturesTableUpdateCompanionBuilder,
      (
        SavedSignatureRow,
        BaseReferences<_$AppDatabase, $SavedSignaturesTable, SavedSignatureRow>,
      ),
      SavedSignatureRow,
      PrefetchHooks Function()
    >;
typedef $$TemplateDocumentsTableCreateCompanionBuilder =
    TemplateDocumentsCompanion Function({
      required String id,
      required String templateId,
      required String designId,
      required String title,
      Value<String> dataJson,
      Value<String?> vaultDocumentId,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$TemplateDocumentsTableUpdateCompanionBuilder =
    TemplateDocumentsCompanion Function({
      Value<String> id,
      Value<String> templateId,
      Value<String> designId,
      Value<String> title,
      Value<String> dataJson,
      Value<String?> vaultDocumentId,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$TemplateDocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $TemplateDocumentsTable> {
  $$TemplateDocumentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get designId => $composableBuilder(
    column: $table.designId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataJson => $composableBuilder(
    column: $table.dataJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vaultDocumentId => $composableBuilder(
    column: $table.vaultDocumentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TemplateDocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $TemplateDocumentsTable> {
  $$TemplateDocumentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get designId => $composableBuilder(
    column: $table.designId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataJson => $composableBuilder(
    column: $table.dataJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vaultDocumentId => $composableBuilder(
    column: $table.vaultDocumentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TemplateDocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TemplateDocumentsTable> {
  $$TemplateDocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get designId =>
      $composableBuilder(column: $table.designId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get dataJson =>
      $composableBuilder(column: $table.dataJson, builder: (column) => column);

  GeneratedColumn<String> get vaultDocumentId => $composableBuilder(
    column: $table.vaultDocumentId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$TemplateDocumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TemplateDocumentsTable,
          TemplateDocumentRow,
          $$TemplateDocumentsTableFilterComposer,
          $$TemplateDocumentsTableOrderingComposer,
          $$TemplateDocumentsTableAnnotationComposer,
          $$TemplateDocumentsTableCreateCompanionBuilder,
          $$TemplateDocumentsTableUpdateCompanionBuilder,
          (
            TemplateDocumentRow,
            BaseReferences<
              _$AppDatabase,
              $TemplateDocumentsTable,
              TemplateDocumentRow
            >,
          ),
          TemplateDocumentRow,
          PrefetchHooks Function()
        > {
  $$TemplateDocumentsTableTableManager(
    _$AppDatabase db,
    $TemplateDocumentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TemplateDocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TemplateDocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TemplateDocumentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> templateId = const Value.absent(),
                Value<String> designId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> dataJson = const Value.absent(),
                Value<String?> vaultDocumentId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TemplateDocumentsCompanion(
                id: id,
                templateId: templateId,
                designId: designId,
                title: title,
                dataJson: dataJson,
                vaultDocumentId: vaultDocumentId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String templateId,
                required String designId,
                required String title,
                Value<String> dataJson = const Value.absent(),
                Value<String?> vaultDocumentId = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => TemplateDocumentsCompanion.insert(
                id: id,
                templateId: templateId,
                designId: designId,
                title: title,
                dataJson: dataJson,
                vaultDocumentId: vaultDocumentId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TemplateDocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TemplateDocumentsTable,
      TemplateDocumentRow,
      $$TemplateDocumentsTableFilterComposer,
      $$TemplateDocumentsTableOrderingComposer,
      $$TemplateDocumentsTableAnnotationComposer,
      $$TemplateDocumentsTableCreateCompanionBuilder,
      $$TemplateDocumentsTableUpdateCompanionBuilder,
      (
        TemplateDocumentRow,
        BaseReferences<
          _$AppDatabase,
          $TemplateDocumentsTable,
          TemplateDocumentRow
        >,
      ),
      TemplateDocumentRow,
      PrefetchHooks Function()
    >;
typedef $$CustomRemindersTableCreateCompanionBuilder =
    CustomRemindersCompanion Function({
      required String id,
      required String entityType,
      required String entityId,
      required int offsetValue,
      Value<String> offsetUnit,
      Value<String> anchor,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$CustomRemindersTableUpdateCompanionBuilder =
    CustomRemindersCompanion Function({
      Value<String> id,
      Value<String> entityType,
      Value<String> entityId,
      Value<int> offsetValue,
      Value<String> offsetUnit,
      Value<String> anchor,
      Value<int> createdAt,
      Value<int> rowid,
    });

class $$CustomRemindersTableFilterComposer
    extends Composer<_$AppDatabase, $CustomRemindersTable> {
  $$CustomRemindersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get offsetValue => $composableBuilder(
    column: $table.offsetValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get offsetUnit => $composableBuilder(
    column: $table.offsetUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get anchor => $composableBuilder(
    column: $table.anchor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CustomRemindersTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomRemindersTable> {
  $$CustomRemindersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get offsetValue => $composableBuilder(
    column: $table.offsetValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get offsetUnit => $composableBuilder(
    column: $table.offsetUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get anchor => $composableBuilder(
    column: $table.anchor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomRemindersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomRemindersTable> {
  $$CustomRemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<int> get offsetValue => $composableBuilder(
    column: $table.offsetValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get offsetUnit => $composableBuilder(
    column: $table.offsetUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get anchor =>
      $composableBuilder(column: $table.anchor, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CustomRemindersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomRemindersTable,
          CustomReminderRow,
          $$CustomRemindersTableFilterComposer,
          $$CustomRemindersTableOrderingComposer,
          $$CustomRemindersTableAnnotationComposer,
          $$CustomRemindersTableCreateCompanionBuilder,
          $$CustomRemindersTableUpdateCompanionBuilder,
          (
            CustomReminderRow,
            BaseReferences<
              _$AppDatabase,
              $CustomRemindersTable,
              CustomReminderRow
            >,
          ),
          CustomReminderRow,
          PrefetchHooks Function()
        > {
  $$CustomRemindersTableTableManager(
    _$AppDatabase db,
    $CustomRemindersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomRemindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomRemindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomRemindersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<int> offsetValue = const Value.absent(),
                Value<String> offsetUnit = const Value.absent(),
                Value<String> anchor = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomRemindersCompanion(
                id: id,
                entityType: entityType,
                entityId: entityId,
                offsetValue: offsetValue,
                offsetUnit: offsetUnit,
                anchor: anchor,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String entityType,
                required String entityId,
                required int offsetValue,
                Value<String> offsetUnit = const Value.absent(),
                Value<String> anchor = const Value.absent(),
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => CustomRemindersCompanion.insert(
                id: id,
                entityType: entityType,
                entityId: entityId,
                offsetValue: offsetValue,
                offsetUnit: offsetUnit,
                anchor: anchor,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CustomRemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomRemindersTable,
      CustomReminderRow,
      $$CustomRemindersTableFilterComposer,
      $$CustomRemindersTableOrderingComposer,
      $$CustomRemindersTableAnnotationComposer,
      $$CustomRemindersTableCreateCompanionBuilder,
      $$CustomRemindersTableUpdateCompanionBuilder,
      (
        CustomReminderRow,
        BaseReferences<_$AppDatabase, $CustomRemindersTable, CustomReminderRow>,
      ),
      CustomReminderRow,
      PrefetchHooks Function()
    >;
typedef $$EmergencyCardsTableCreateCompanionBuilder =
    EmergencyCardsCompanion Function({
      required String id,
      Value<String> fullName,
      Value<String> bloodType,
      Value<String> allergies,
      Value<String> medications,
      Value<String> emergencyContact1,
      Value<String> emergencyContact2,
      Value<String> healthInsurance,
      Value<String> policyNumber,
      Value<String> notes,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$EmergencyCardsTableUpdateCompanionBuilder =
    EmergencyCardsCompanion Function({
      Value<String> id,
      Value<String> fullName,
      Value<String> bloodType,
      Value<String> allergies,
      Value<String> medications,
      Value<String> emergencyContact1,
      Value<String> emergencyContact2,
      Value<String> healthInsurance,
      Value<String> policyNumber,
      Value<String> notes,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$EmergencyCardsTableFilterComposer
    extends Composer<_$AppDatabase, $EmergencyCardsTable> {
  $$EmergencyCardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bloodType => $composableBuilder(
    column: $table.bloodType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medications => $composableBuilder(
    column: $table.medications,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emergencyContact1 => $composableBuilder(
    column: $table.emergencyContact1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emergencyContact2 => $composableBuilder(
    column: $table.emergencyContact2,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get healthInsurance => $composableBuilder(
    column: $table.healthInsurance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get policyNumber => $composableBuilder(
    column: $table.policyNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EmergencyCardsTableOrderingComposer
    extends Composer<_$AppDatabase, $EmergencyCardsTable> {
  $$EmergencyCardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bloodType => $composableBuilder(
    column: $table.bloodType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medications => $composableBuilder(
    column: $table.medications,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emergencyContact1 => $composableBuilder(
    column: $table.emergencyContact1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emergencyContact2 => $composableBuilder(
    column: $table.emergencyContact2,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get healthInsurance => $composableBuilder(
    column: $table.healthInsurance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get policyNumber => $composableBuilder(
    column: $table.policyNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EmergencyCardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmergencyCardsTable> {
  $$EmergencyCardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get bloodType =>
      $composableBuilder(column: $table.bloodType, builder: (column) => column);

  GeneratedColumn<String> get allergies =>
      $composableBuilder(column: $table.allergies, builder: (column) => column);

  GeneratedColumn<String> get medications => $composableBuilder(
    column: $table.medications,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emergencyContact1 => $composableBuilder(
    column: $table.emergencyContact1,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emergencyContact2 => $composableBuilder(
    column: $table.emergencyContact2,
    builder: (column) => column,
  );

  GeneratedColumn<String> get healthInsurance => $composableBuilder(
    column: $table.healthInsurance,
    builder: (column) => column,
  );

  GeneratedColumn<String> get policyNumber => $composableBuilder(
    column: $table.policyNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$EmergencyCardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmergencyCardsTable,
          EmergencyCardRow,
          $$EmergencyCardsTableFilterComposer,
          $$EmergencyCardsTableOrderingComposer,
          $$EmergencyCardsTableAnnotationComposer,
          $$EmergencyCardsTableCreateCompanionBuilder,
          $$EmergencyCardsTableUpdateCompanionBuilder,
          (
            EmergencyCardRow,
            BaseReferences<
              _$AppDatabase,
              $EmergencyCardsTable,
              EmergencyCardRow
            >,
          ),
          EmergencyCardRow,
          PrefetchHooks Function()
        > {
  $$EmergencyCardsTableTableManager(
    _$AppDatabase db,
    $EmergencyCardsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmergencyCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmergencyCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EmergencyCardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String> bloodType = const Value.absent(),
                Value<String> allergies = const Value.absent(),
                Value<String> medications = const Value.absent(),
                Value<String> emergencyContact1 = const Value.absent(),
                Value<String> emergencyContact2 = const Value.absent(),
                Value<String> healthInsurance = const Value.absent(),
                Value<String> policyNumber = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EmergencyCardsCompanion(
                id: id,
                fullName: fullName,
                bloodType: bloodType,
                allergies: allergies,
                medications: medications,
                emergencyContact1: emergencyContact1,
                emergencyContact2: emergencyContact2,
                healthInsurance: healthInsurance,
                policyNumber: policyNumber,
                notes: notes,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> fullName = const Value.absent(),
                Value<String> bloodType = const Value.absent(),
                Value<String> allergies = const Value.absent(),
                Value<String> medications = const Value.absent(),
                Value<String> emergencyContact1 = const Value.absent(),
                Value<String> emergencyContact2 = const Value.absent(),
                Value<String> healthInsurance = const Value.absent(),
                Value<String> policyNumber = const Value.absent(),
                Value<String> notes = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => EmergencyCardsCompanion.insert(
                id: id,
                fullName: fullName,
                bloodType: bloodType,
                allergies: allergies,
                medications: medications,
                emergencyContact1: emergencyContact1,
                emergencyContact2: emergencyContact2,
                healthInsurance: healthInsurance,
                policyNumber: policyNumber,
                notes: notes,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EmergencyCardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmergencyCardsTable,
      EmergencyCardRow,
      $$EmergencyCardsTableFilterComposer,
      $$EmergencyCardsTableOrderingComposer,
      $$EmergencyCardsTableAnnotationComposer,
      $$EmergencyCardsTableCreateCompanionBuilder,
      $$EmergencyCardsTableUpdateCompanionBuilder,
      (
        EmergencyCardRow,
        BaseReferences<_$AppDatabase, $EmergencyCardsTable, EmergencyCardRow>,
      ),
      EmergencyCardRow,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSettingRow,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSettingRow,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
          ),
          AppSettingRow,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSettingRow,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSettingRow,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
      ),
      AppSettingRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MovesTableTableManager get moves =>
      $$MovesTableTableManager(_db, _db.moves);
  $$BoxesTableTableManager get boxes =>
      $$BoxesTableTableManager(_db, _db.boxes);
  $$BoxItemsTableTableManager get boxItems =>
      $$BoxItemsTableTableManager(_db, _db.boxItems);
  $$ChecklistItemsTableTableManager get checklistItems =>
      $$ChecklistItemsTableTableManager(_db, _db.checklistItems);
  $$HandoversTableTableManager get handovers =>
      $$HandoversTableTableManager(_db, _db.handovers);
  $$HandoverRoomsTableTableManager get handoverRooms =>
      $$HandoverRoomsTableTableManager(_db, _db.handoverRooms);
  $$HandoverDefectsTableTableManager get handoverDefects =>
      $$HandoverDefectsTableTableManager(_db, _db.handoverDefects);
  $$DefectPhotosTableTableManager get defectPhotos =>
      $$DefectPhotosTableTableManager(_db, _db.defectPhotos);
  $$MeterReadingsTableTableManager get meterReadings =>
      $$MeterReadingsTableTableManager(_db, _db.meterReadings);
  $$KeysInventoryTableTableManager get keysInventory =>
      $$KeysInventoryTableTableManager(_db, _db.keysInventory);
  $$LedgerEntriesTableTableManager get ledgerEntries =>
      $$LedgerEntriesTableTableManager(_db, _db.ledgerEntries);
  $$VaultDocumentsTableTableManager get vaultDocuments =>
      $$VaultDocumentsTableTableManager(_db, _db.vaultDocuments);
  $$SubscriptionsTableTableManager get subscriptions =>
      $$SubscriptionsTableTableManager(_db, _db.subscriptions);
  $$SavedSignaturesTableTableManager get savedSignatures =>
      $$SavedSignaturesTableTableManager(_db, _db.savedSignatures);
  $$TemplateDocumentsTableTableManager get templateDocuments =>
      $$TemplateDocumentsTableTableManager(_db, _db.templateDocuments);
  $$CustomRemindersTableTableManager get customReminders =>
      $$CustomRemindersTableTableManager(_db, _db.customReminders);
  $$EmergencyCardsTableTableManager get emergencyCards =>
      $$EmergencyCardsTableTableManager(_db, _db.emergencyCards);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
