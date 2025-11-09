// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $AppDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $AppDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<AppDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorAppDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract databaseBuilder(String name) =>
      _$AppDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$AppDatabaseBuilder(null);
}

class _$AppDatabaseBuilder implements $AppDatabaseBuilderContract {
  _$AppDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $AppDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<AppDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$AppDatabase();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$AppDatabase extends AppDatabase {
  _$AppDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  EndUserDao? _endUserDaoInstance;

  EndUserRoleDao? _endUserRoleDaoInstance;

  EndUserServiceDao? _endUserServiceDaoInstance;

  StudentDao? _studentDaoInstance;

  EndUserToStudentDao? _endUserToStudentDaoInstance;

  StudentInDivisionDao? _studentInDivisionDaoInstance;

  SchoolBranchDao? _schoolBranchDaoInstance;

  SchoolBranchTypeDao? _schoolBranchTypeDaoInstance;

  BoardOfSchoolBranchDao? _boardOfSchoolBranchDaoInstance;

  SchoolBranchHolidayDao? _schoolBranchHolidayDaoInstance;

  BoardDao? _boardDaoInstance;

  StandardDao? _standardDaoInstance;

  StandardOfSchoolBranchDao? _standardOfSchoolBranchDaoInstance;

  DivisionDao? _divisionDaoInstance;

  DivisionServiceDao? _divisionServiceDaoInstance;

  SubjectDao? _subjectDaoInstance;

  SubjectForDivisionDao? _subjectForDivisionDaoInstance;

  TimetableDao? _timetableDaoInstance;

  AttendanceDao? _attendanceDaoInstance;

  StudentHoursForDivisionDao? _studentHoursForDivisionDaoInstance;

  MessageDao? _messageDaoInstance;

  MessageTypeDao? _messageTypeDaoInstance;

  AttachmentDao? _attachmentDaoInstance;

  MessageToAttachmentDao? _messageToAttachmentDaoInstance;

  DetailsofcctvDao? _detailsofcctvdaoInstance;

  AboutUsDao? _aboutUsDaoInstance;

  InfoForBeDao? _infoForBeDaoInstance;

  SchoolBranchServiceDao? _schoolBranchServiceDaoInstance;

  AppInfoDao? _appInfoDaoInstance;

  AppSettingDao? _appSettingDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
            database, startVersion, endVersion, migrations);

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `EndUser` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `createdOn` INTEGER NOT NULL, `deviceOsType` TEXT NOT NULL, `email` TEXT NOT NULL, `mobileNo` TEXT NOT NULL, `modelNo` TEXT NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `name` TEXT NOT NULL, `password` TEXT NOT NULL, `profilePicUrl` TEXT NOT NULL, `socialIdent` TEXT NOT NULL, `status` TEXT NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `EndUserRole` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `createdOn` TEXT NOT NULL, `modifiedOn` TEXT NOT NULL, `role` TEXT NOT NULL, `status` TEXT NOT NULL, `endUserId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `EndUserService` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `isOnlinepaymentallowed` INTEGER NOT NULL, `isCCtveviewallowed` INTEGER NOT NULL, `isVehicleTrackingAllowed` INTEGER NOT NULL, `isEclassAllowed` INTEGER NOT NULL, `arereportsareallowed` INTEGER NOT NULL, `isResultCardAllowed` INTEGER NOT NULL, `Status` TEXT NOT NULL, `createdon` INTEGER NOT NULL, `createdby` INTEGER NOT NULL, `modifiedby` INTEGER NOT NULL, `modifiedon` INTEGER NOT NULL, `studentid` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `Student` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `name` TEXT NOT NULL, `profilePic` TEXT NOT NULL, `phone` TEXT NOT NULL, `dob` TEXT NOT NULL, `gender` TEXT NOT NULL, `sotgCode` TEXT NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `schoolBranchId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `EndUserToStudent` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `relation` TEXT NOT NULL, `verificationStatus` TEXT NOT NULL, `status` TEXT NOT NULL, `createdon` INTEGER NOT NULL, `createdby` TEXT NOT NULL, `modifiedby` TEXT NOT NULL, `modifiedon` INTEGER NOT NULL, `rejectedby` TEXT NOT NULL, `rejectedon` TEXT NOT NULL, `parentId` INTEGER NOT NULL, `studentId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `StudentInDivision` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `rollNo` INTEGER NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `studentId` INTEGER NOT NULL, `divisionId` INTEGER NOT NULL, `stdOfSbId` INTEGER NOT NULL, `subjectForDivisionId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `SchoolBranch` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `name` TEXT NOT NULL, `otgCode` TEXT NOT NULL, `address` TEXT NOT NULL, `city` TEXT NOT NULL, `state` TEXT NOT NULL, `pinCode` TEXT NOT NULL, `country` TEXT NOT NULL, `phone1` TEXT NOT NULL, `phone2` TEXT NOT NULL, `logo` TEXT NOT NULL, `website` TEXT NOT NULL, `email` TEXT NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `desc` TEXT NOT NULL, `localLogoPath` TEXT NOT NULL, `schoolFranchiseId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `SchoolBranchType` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `type` TEXT NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `schoolBranchId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `BoardOfSchoolBranch` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `schoolBranchId` INTEGER NOT NULL, `boardId` INTEGER NOT NULL, `boardNoOfSchool` TEXT NOT NULL, `oldOrCurrent` TEXT NOT NULL, `educationalYearId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `SchoolBranchHoliday` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `day` TEXT NOT NULL, `dayOfWeek` TEXT NOT NULL, `shortDesc` TEXT NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `schoolBranchId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `Board` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `name` TEXT NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `Standard` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `name` TEXT NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `StandardOfSchoolBranch` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `standardId` INTEGER NOT NULL, `schoolBranchId` INTEGER NOT NULL, `boardOfSbId` INTEGER NOT NULL, `genre` TEXT NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `Division` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `startDate` INTEGER NOT NULL, `endDate` INTEGER NOT NULL, `name` TEXT NOT NULL, `divType` TEXT NOT NULL, `eachPeriodLength` REAL NOT NULL, `firstRecessLength` REAL NOT NULL, `secondRecessLength` REAL NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `standardOfSbId` INTEGER NOT NULL, `sbCctvDetailsId` INTEGER NOT NULL, `educationalYearId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `DivisionService` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `isOnlinePaymentAllowed` INTEGER NOT NULL, `isCCTVViewAllowed` INTEGER NOT NULL, `isVehicleTrackingAllowed` INTEGER NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `divisionId` INTEGER NOT NULL, `isEClassAllowed` INTEGER NOT NULL, `areReportsAllowed` INTEGER NOT NULL, `isResultCardAllowed` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `Subject` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `name` TEXT NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `SubjectForDivision` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `subjectId` INTEGER NOT NULL, `divisionId` INTEGER NOT NULL, `disabledBySchool` INTEGER NOT NULL, `educationalYearId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `Timetable` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `startTime` INTEGER NOT NULL, `endTime` INTEGER NOT NULL, `dayOfWeek` TEXT NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `subjectForDivisionId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `Attendance` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `dayOfWeek` TEXT NOT NULL, `time` TEXT NOT NULL, `attendanceType` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` TEXT NOT NULL, `modifiedBy` TEXT NOT NULL, `modifiedOn` INTEGER NOT NULL, `studentId` INTEGER NOT NULL, `divisionId` INTEGER NOT NULL, `subjectForDivisionId` INTEGER NOT NULL, `serverUpdated` INTEGER NOT NULL, `attendanceHash` TEXT NOT NULL, `periodNumber` TEXT NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `StudentHoursForDivision` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `date` TEXT NOT NULL, `dayOfWeek` TEXT NOT NULL, `numberOfHours` INTEGER NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `studentId` INTEGER NOT NULL, `divisionId` INTEGER NOT NULL, `subjectForDivisionId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `Messages` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `text` TEXT NOT NULL, `postedOn` INTEGER NOT NULL, `scheduledOn` INTEGER NOT NULL, `postedFor` INTEGER NOT NULL, `postedBy` INTEGER NOT NULL, `roleType` TEXT NOT NULL, `genderSpecific` TEXT NOT NULL, `messageHash` TEXT NOT NULL, `schoolBranchId` INTEGER NOT NULL, `divisionId` INTEGER NOT NULL, `subjectForDivisionId` INTEGER NOT NULL, `TypeId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `MessageType` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `name` TEXT NOT NULL, `type` TEXT NOT NULL, `Icon` TEXT NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `Attachment` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `url` TEXT NOT NULL, `attachmentType` TEXT NOT NULL, `attachmentHashValue` TEXT NOT NULL, `postedOn` INTEGER NOT NULL, `attachmentName` TEXT NOT NULL, `flagNDY` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `MessageToAttachment` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `attachmentHash` TEXT NOT NULL, `messageHash` TEXT NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `messageServerId` INTEGER NOT NULL, `attachmentServerId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `DetailsCctvForStreaming` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `url` TEXT NOT NULL, `subjectId` INTEGER NOT NULL, `subjectForDivisionId` INTEGER NOT NULL, `divisionId` INTEGER NOT NULL, `studentId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `AboutUs` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `companyName` TEXT NOT NULL, `contactNo1` TEXT NOT NULL, `contactNo2` TEXT NOT NULL, `email` TEXT NOT NULL, `city` TEXT NOT NULL, `website` TEXT NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `InfoForBe` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `name` TEXT NOT NULL, `value` TEXT NOT NULL, `status` TEXT NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` TEXT NOT NULL, `modifiedBy` TEXT NOT NULL, `modifiedOn` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `SchoolBranchService` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `isCCTVViewAllowed` INTEGER NOT NULL, `isOnlinePaymentAllowed` INTEGER NOT NULL, `isVehicleTrackingAllowed` INTEGER NOT NULL, `isEClassAllowed` INTEGER NOT NULL, `areReportsAllowed` INTEGER NOT NULL, `isResultCardAllowed` INTEGER NOT NULL, `createdOn` INTEGER NOT NULL, `createdBy` INTEGER NOT NULL, `modifiedBy` INTEGER NOT NULL, `modifiedOn` INTEGER NOT NULL, `schoolBranchId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `AppInfo` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `serverId` INTEGER NOT NULL, `message` TEXT NOT NULL, `numberOfTimes` INTEGER NOT NULL, `version` REAL NOT NULL, `status` TEXT NOT NULL, `modifiedOn` INTEGER NOT NULL, `infoMessageType` TEXT NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `AppSetting` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `key` TEXT NOT NULL, `value` TEXT NOT NULL, `userPhone` TEXT NOT NULL)');

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  EndUserDao get endUserDao {
    return _endUserDaoInstance ??= _$EndUserDao(database, changeListener);
  }

  @override
  EndUserRoleDao get endUserRoleDao {
    return _endUserRoleDaoInstance ??=
        _$EndUserRoleDao(database, changeListener);
  }

  @override
  EndUserServiceDao get endUserServiceDao {
    return _endUserServiceDaoInstance ??=
        _$EndUserServiceDao(database, changeListener);
  }

  @override
  StudentDao get studentDao {
    return _studentDaoInstance ??= _$StudentDao(database, changeListener);
  }

  @override
  EndUserToStudentDao get endUserToStudentDao {
    return _endUserToStudentDaoInstance ??=
        _$EndUserToStudentDao(database, changeListener);
  }

  @override
  StudentInDivisionDao get studentInDivisionDao {
    return _studentInDivisionDaoInstance ??=
        _$StudentInDivisionDao(database, changeListener);
  }

  @override
  SchoolBranchDao get schoolBranchDao {
    return _schoolBranchDaoInstance ??=
        _$SchoolBranchDao(database, changeListener);
  }

  @override
  SchoolBranchTypeDao get schoolBranchTypeDao {
    return _schoolBranchTypeDaoInstance ??=
        _$SchoolBranchTypeDao(database, changeListener);
  }

  @override
  BoardOfSchoolBranchDao get boardOfSchoolBranchDao {
    return _boardOfSchoolBranchDaoInstance ??=
        _$BoardOfSchoolBranchDao(database, changeListener);
  }

  @override
  SchoolBranchHolidayDao get schoolBranchHolidayDao {
    return _schoolBranchHolidayDaoInstance ??=
        _$SchoolBranchHolidayDao(database, changeListener);
  }

  @override
  BoardDao get boardDao {
    return _boardDaoInstance ??= _$BoardDao(database, changeListener);
  }

  @override
  StandardDao get standardDao {
    return _standardDaoInstance ??= _$StandardDao(database, changeListener);
  }

  @override
  StandardOfSchoolBranchDao get standardOfSchoolBranchDao {
    return _standardOfSchoolBranchDaoInstance ??=
        _$StandardOfSchoolBranchDao(database, changeListener);
  }

  @override
  DivisionDao get divisionDao {
    return _divisionDaoInstance ??= _$DivisionDao(database, changeListener);
  }

  @override
  DivisionServiceDao get divisionServiceDao {
    return _divisionServiceDaoInstance ??=
        _$DivisionServiceDao(database, changeListener);
  }

  @override
  SubjectDao get subjectDao {
    return _subjectDaoInstance ??= _$SubjectDao(database, changeListener);
  }

  @override
  SubjectForDivisionDao get subjectForDivisionDao {
    return _subjectForDivisionDaoInstance ??=
        _$SubjectForDivisionDao(database, changeListener);
  }

  @override
  TimetableDao get timetableDao {
    return _timetableDaoInstance ??= _$TimetableDao(database, changeListener);
  }

  @override
  AttendanceDao get attendanceDao {
    return _attendanceDaoInstance ??= _$AttendanceDao(database, changeListener);
  }

  @override
  StudentHoursForDivisionDao get studentHoursForDivisionDao {
    return _studentHoursForDivisionDaoInstance ??=
        _$StudentHoursForDivisionDao(database, changeListener);
  }

  @override
  MessageDao get messageDao {
    return _messageDaoInstance ??= _$MessageDao(database, changeListener);
  }

  @override
  MessageTypeDao get messageTypeDao {
    return _messageTypeDaoInstance ??=
        _$MessageTypeDao(database, changeListener);
  }

  @override
  AttachmentDao get attachmentDao {
    return _attachmentDaoInstance ??= _$AttachmentDao(database, changeListener);
  }

  @override
  MessageToAttachmentDao get messageToAttachmentDao {
    return _messageToAttachmentDaoInstance ??=
        _$MessageToAttachmentDao(database, changeListener);
  }

  @override
  DetailsofcctvDao get detailsofcctvdao {
    return _detailsofcctvdaoInstance ??=
        _$DetailsofcctvDao(database, changeListener);
  }

  @override
  AboutUsDao get aboutUsDao {
    return _aboutUsDaoInstance ??= _$AboutUsDao(database, changeListener);
  }

  @override
  InfoForBeDao get infoForBeDao {
    return _infoForBeDaoInstance ??= _$InfoForBeDao(database, changeListener);
  }

  @override
  SchoolBranchServiceDao get schoolBranchServiceDao {
    return _schoolBranchServiceDaoInstance ??=
        _$SchoolBranchServiceDao(database, changeListener);
  }

  @override
  AppInfoDao get appInfoDao {
    return _appInfoDaoInstance ??= _$AppInfoDao(database, changeListener);
  }

  @override
  AppSettingDao get appSettingDao {
    return _appSettingDaoInstance ??= _$AppSettingDao(database, changeListener);
  }
}

class _$EndUserDao extends EndUserDao {
  _$EndUserDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _endUserInsertionAdapter = InsertionAdapter(
            database,
            'EndUser',
            (EndUser item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'createdBy': item.createdBy,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'deviceOsType': item.deviceOsType,
                  'email': item.email,
                  'mobileNo': item.mobileNo,
                  'modelNo': item.modelNo,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'name': item.name,
                  'password': item.password,
                  'profilePicUrl': item.profilePicUrl,
                  'socialIdent': item.socialIdent,
                  'status': item.status
                }),
        _endUserUpdateAdapter = UpdateAdapter(
            database,
            'EndUser',
            ['id'],
            (EndUser item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'createdBy': item.createdBy,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'deviceOsType': item.deviceOsType,
                  'email': item.email,
                  'mobileNo': item.mobileNo,
                  'modelNo': item.modelNo,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'name': item.name,
                  'password': item.password,
                  'profilePicUrl': item.profilePicUrl,
                  'socialIdent': item.socialIdent,
                  'status': item.status
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<EndUser> _endUserInsertionAdapter;

  final UpdateAdapter<EndUser> _endUserUpdateAdapter;

  @override
  Future<List<EndUser?>> getAllUsers() async {
    return _queryAdapter.queryList('select * from EndUser',
        mapper: (Map<String, Object?> row) => EndUser(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            createdBy: row['createdBy'] as int,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            deviceOsType: row['deviceOsType'] as String,
            email: row['email'] as String,
            mobileNo: row['mobileNo'] as String,
            modelNo: row['modelNo'] as String,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            name: row['name'] as String,
            password: row['password'] as String,
            profilePicUrl: row['profilePicUrl'] as String,
            socialIdent: row['socialIdent'] as String,
            status: row['status'] as String));
  }

  @override
  Future<EndUser?> loadUserById(int user_id) async {
    return _queryAdapter.query('select * from EndUser where id = ?1',
        mapper: (Map<String, Object?> row) => EndUser(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            createdBy: row['createdBy'] as int,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            deviceOsType: row['deviceOsType'] as String,
            email: row['email'] as String,
            mobileNo: row['mobileNo'] as String,
            modelNo: row['modelNo'] as String,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            name: row['name'] as String,
            password: row['password'] as String,
            profilePicUrl: row['profilePicUrl'] as String,
            socialIdent: row['socialIdent'] as String,
            status: row['status'] as String),
        arguments: [user_id]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM EndUser');
  }

  @override
  Future<EndUser?> getUserByServerUserId(int serverUserId) async {
    return _queryAdapter.query('select * from EndUser where serverId = ?1',
        mapper: (Map<String, Object?> row) => EndUser(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            createdBy: row['createdBy'] as int,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            deviceOsType: row['deviceOsType'] as String,
            email: row['email'] as String,
            mobileNo: row['mobileNo'] as String,
            modelNo: row['modelNo'] as String,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            name: row['name'] as String,
            password: row['password'] as String,
            profilePicUrl: row['profilePicUrl'] as String,
            socialIdent: row['socialIdent'] as String,
            status: row['status'] as String),
        arguments: [serverUserId]);
  }

  @override
  Future<void> insertUser(EndUser user) async {
    await _endUserInsertionAdapter.insert(user, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateEndUser(EndUser user) async {
    await _endUserUpdateAdapter.update(user, OnConflictStrategy.abort);
  }
}

class _$EndUserRoleDao extends EndUserRoleDao {
  _$EndUserRoleDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _endUserRoleInsertionAdapter = InsertionAdapter(
            database,
            'EndUserRole',
            (EndUserRole item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'createdOn': item.createdOn,
                  'modifiedOn': item.modifiedOn,
                  'role': item.role,
                  'status': item.status,
                  'endUserId': item.endUserId
                }),
        _endUserRoleUpdateAdapter = UpdateAdapter(
            database,
            'EndUserRole',
            ['id'],
            (EndUserRole item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'createdOn': item.createdOn,
                  'modifiedOn': item.modifiedOn,
                  'role': item.role,
                  'status': item.status,
                  'endUserId': item.endUserId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<EndUserRole> _endUserRoleInsertionAdapter;

  final UpdateAdapter<EndUserRole> _endUserRoleUpdateAdapter;

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM EndUserRole');
  }

  @override
  Future<EndUserRole?> getUserRoleByServerId(int serverId) async {
    return _queryAdapter.query('select * from EndUserRole where serverId = ?1',
        mapper: (Map<String, Object?> row) => EndUserRole(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            createdBy: row['createdBy'] as int,
            createdOn: row['createdOn'] as String,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: row['modifiedOn'] as String,
            role: row['role'] as String,
            status: row['status'] as String,
            endUserId: row['endUserId'] as int),
        arguments: [serverId]);
  }

  @override
  Future<List<EndUserRole?>> getUserRoleByEndUserId(int endUserId) async {
    return _queryAdapter.queryList(
        'select * from EndUserRole where endUserId = ?1',
        mapper: (Map<String, Object?> row) => EndUserRole(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            createdBy: row['createdBy'] as int,
            createdOn: row['createdOn'] as String,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: row['modifiedOn'] as String,
            role: row['role'] as String,
            status: row['status'] as String,
            endUserId: row['endUserId'] as int),
        arguments: [endUserId]);
  }

  @override
  Future<EndUserRole?> getUserRoleByUserIdAndRole(
    int userId,
    String role,
  ) async {
    return _queryAdapter.query(
        'select * from EndUserRole where role = ?2 and endUserId = ?1',
        mapper: (Map<String, Object?> row) => EndUserRole(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            createdBy: row['createdBy'] as int,
            createdOn: row['createdOn'] as String,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: row['modifiedOn'] as String,
            role: row['role'] as String,
            status: row['status'] as String,
            endUserId: row['endUserId'] as int),
        arguments: [userId, role]);
  }

  @override
  Future<void> insertUserRole(EndUserRole endUserRole) async {
    await _endUserRoleInsertionAdapter.insert(
        endUserRole, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateUserRole(EndUserRole endUserRole) async {
    await _endUserRoleUpdateAdapter.update(
        endUserRole, OnConflictStrategy.abort);
  }
}

class _$EndUserServiceDao extends EndUserServiceDao {
  _$EndUserServiceDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _endUserServiceInsertionAdapter = InsertionAdapter(
            database,
            'EndUserService',
            (EndUserService item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'isOnlinepaymentallowed': item.isOnlinepaymentallowed ? 1 : 0,
                  'isCCtveviewallowed': item.isCCtveviewallowed ? 1 : 0,
                  'isVehicleTrackingAllowed':
                      item.isVehicleTrackingAllowed ? 1 : 0,
                  'isEclassAllowed': item.isEclassAllowed ? 1 : 0,
                  'arereportsareallowed': item.arereportsareallowed ? 1 : 0,
                  'isResultCardAllowed': item.isResultCardAllowed ? 1 : 0,
                  'Status': item.Status,
                  'createdon': _dateTimeConverter.encode(item.createdon),
                  'createdby': item.createdby,
                  'modifiedby': item.modifiedby,
                  'modifiedon': _dateTimeConverter.encode(item.modifiedon),
                  'studentid': item.studentid
                }),
        _endUserServiceUpdateAdapter = UpdateAdapter(
            database,
            'EndUserService',
            ['id'],
            (EndUserService item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'isOnlinepaymentallowed': item.isOnlinepaymentallowed ? 1 : 0,
                  'isCCtveviewallowed': item.isCCtveviewallowed ? 1 : 0,
                  'isVehicleTrackingAllowed':
                      item.isVehicleTrackingAllowed ? 1 : 0,
                  'isEclassAllowed': item.isEclassAllowed ? 1 : 0,
                  'arereportsareallowed': item.arereportsareallowed ? 1 : 0,
                  'isResultCardAllowed': item.isResultCardAllowed ? 1 : 0,
                  'Status': item.Status,
                  'createdon': _dateTimeConverter.encode(item.createdon),
                  'createdby': item.createdby,
                  'modifiedby': item.modifiedby,
                  'modifiedon': _dateTimeConverter.encode(item.modifiedon),
                  'studentid': item.studentid
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<EndUserService> _endUserServiceInsertionAdapter;

  final UpdateAdapter<EndUserService> _endUserServiceUpdateAdapter;

  @override
  Future<EndUserService?> getUserRoleByServerId(int serverId) async {
    return _queryAdapter.query(
        'select * from EndUserService where serverId = ?1',
        mapper: (Map<String, Object?> row) => EndUserService(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            isOnlinepaymentallowed: (row['isOnlinepaymentallowed'] as int) != 0,
            isCCtveviewallowed: (row['isCCtveviewallowed'] as int) != 0,
            isVehicleTrackingAllowed:
                (row['isVehicleTrackingAllowed'] as int) != 0,
            isEclassAllowed: (row['isEclassAllowed'] as int) != 0,
            arereportsareallowed: (row['arereportsareallowed'] as int) != 0,
            isResultCardAllowed: (row['isResultCardAllowed'] as int) != 0,
            Status: row['Status'] as String,
            createdon: _dateTimeConverter.decode(row['createdon'] as int),
            createdby: row['createdby'] as int,
            modifiedby: row['modifiedby'] as int,
            modifiedon: _dateTimeConverter.decode(row['modifiedon'] as int),
            studentid: row['studentid'] as int),
        arguments: [serverId]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM EndUserService');
  }

  @override
  Future<EndUserService?> getEndUserServiceByStudent(int studentId) async {
    return _queryAdapter.query(
        'select * from EndUserService where studentId = ?1',
        mapper: (Map<String, Object?> row) => EndUserService(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            isOnlinepaymentallowed: (row['isOnlinepaymentallowed'] as int) != 0,
            isCCtveviewallowed: (row['isCCtveviewallowed'] as int) != 0,
            isVehicleTrackingAllowed:
                (row['isVehicleTrackingAllowed'] as int) != 0,
            isEclassAllowed: (row['isEclassAllowed'] as int) != 0,
            arereportsareallowed: (row['arereportsareallowed'] as int) != 0,
            isResultCardAllowed: (row['isResultCardAllowed'] as int) != 0,
            Status: row['Status'] as String,
            createdon: _dateTimeConverter.decode(row['createdon'] as int),
            createdby: row['createdby'] as int,
            modifiedby: row['modifiedby'] as int,
            modifiedon: _dateTimeConverter.decode(row['modifiedon'] as int),
            studentid: row['studentid'] as int),
        arguments: [studentId]);
  }

  @override
  Future<bool?> checkCCTVAvaibalilityByStudent(int studentId) async {
    return _queryAdapter.query(
        'select isCCtveviewallowed from EndUserService where studentId = ?1',
        mapper: (Map<String, Object?> row) => (row.values.first as int) != 0,
        arguments: [studentId]);
  }

  @override
  Future<bool?> checkOnlinePaymentAvaibalilityByStudent(int studentId) async {
    return _queryAdapter.query(
        'select isOnlinePaymentAllowed from EndUserService where studentId = ?1',
        mapper: (Map<String, Object?> row) => (row.values.first as int) != 0,
        arguments: [studentId]);
  }

  @override
  Future<void> deleteEndUserServiceByStudentId(int studentId) async {
    await _queryAdapter.queryNoReturn(
        'DELETE from EndUserService where studentid = ?1',
        arguments: [studentId]);
  }

  @override
  Future<void> insertEndUserService(EndUserService endUserService) async {
    await _endUserServiceInsertionAdapter.insert(
        endUserService, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateEndUserService(EndUserService endUserService) async {
    await _endUserServiceUpdateAdapter.update(
        endUserService, OnConflictStrategy.abort);
  }
}

class _$StudentDao extends StudentDao {
  _$StudentDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _studentInsertionAdapter = InsertionAdapter(
            database,
            'Student',
            (Student item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'name': item.name,
                  'profilePic': item.profilePic,
                  'phone': item.phone,
                  'dob': item.dob,
                  'gender': item.gender,
                  'sotgCode': item.sotgCode,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'schoolBranchId': item.schoolBranchId
                }),
        _studentUpdateAdapter = UpdateAdapter(
            database,
            'Student',
            ['id'],
            (Student item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'name': item.name,
                  'profilePic': item.profilePic,
                  'phone': item.phone,
                  'dob': item.dob,
                  'gender': item.gender,
                  'sotgCode': item.sotgCode,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'schoolBranchId': item.schoolBranchId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Student> _studentInsertionAdapter;

  final UpdateAdapter<Student> _studentUpdateAdapter;

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM Student');
  }

  @override
  Future<Student?> getChildbyServerChildId(int serverChildId) async {
    return _queryAdapter.query('select * from Student where serverId = ?1',
        mapper: (Map<String, Object?> row) => Student(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            name: row['name'] as String,
            profilePic: row['profilePic'] as String,
            phone: row['phone'] as String,
            dob: row['dob'] as String,
            gender: row['gender'] as String,
            sotgCode: row['sotgCode'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            schoolBranchId: row['schoolBranchId'] as int),
        arguments: [serverChildId]);
  }

  @override
  Future<List<Student?>> getAllChild() async {
    return _queryAdapter.queryList('select * from Student',
        mapper: (Map<String, Object?> row) => Student(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            name: row['name'] as String,
            profilePic: row['profilePic'] as String,
            phone: row['phone'] as String,
            dob: row['dob'] as String,
            gender: row['gender'] as String,
            sotgCode: row['sotgCode'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            schoolBranchId: row['schoolBranchId'] as int));
  }

  @override
  Future<void> deleteStudentByServerId(int studentId) async {
    await _queryAdapter.queryNoReturn('DELETE from Student where serverId = ?1',
        arguments: [studentId]);
  }

  @override
  Future<void> insertChild(Student student) async {
    await _studentInsertionAdapter.insert(student, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateChild(Student student) async {
    await _studentUpdateAdapter.update(student, OnConflictStrategy.abort);
  }
}

class _$EndUserToStudentDao extends EndUserToStudentDao {
  _$EndUserToStudentDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _endUserToStudentInsertionAdapter = InsertionAdapter(
            database,
            'EndUserToStudent',
            (EndUserToStudent item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'relation': item.relation,
                  'verificationStatus': item.verificationStatus,
                  'status': item.status,
                  'createdon': _dateTimeConverter.encode(item.createdon),
                  'createdby': item.createdby,
                  'modifiedby': item.modifiedby,
                  'modifiedon': _dateTimeConverter.encode(item.modifiedon),
                  'rejectedby': item.rejectedby,
                  'rejectedon': item.rejectedon,
                  'parentId': item.parentId,
                  'studentId': item.studentId
                }),
        _endUserToStudentUpdateAdapter = UpdateAdapter(
            database,
            'EndUserToStudent',
            ['id'],
            (EndUserToStudent item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'relation': item.relation,
                  'verificationStatus': item.verificationStatus,
                  'status': item.status,
                  'createdon': _dateTimeConverter.encode(item.createdon),
                  'createdby': item.createdby,
                  'modifiedby': item.modifiedby,
                  'modifiedon': _dateTimeConverter.encode(item.modifiedon),
                  'rejectedby': item.rejectedby,
                  'rejectedon': item.rejectedon,
                  'parentId': item.parentId,
                  'studentId': item.studentId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<EndUserToStudent> _endUserToStudentInsertionAdapter;

  final UpdateAdapter<EndUserToStudent> _endUserToStudentUpdateAdapter;

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM EndUserToStudent');
  }

  @override
  Future<EndUserToStudent?> getUserChildByServerId(int serverId) async {
    return _queryAdapter.query(
        'select * from EndUserToStudent where serverId  = ?1',
        mapper: (Map<String, Object?> row) => EndUserToStudent(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            relation: row['relation'] as String,
            verificationStatus: row['verificationStatus'] as String,
            status: row['status'] as String,
            createdon: _dateTimeConverter.decode(row['createdon'] as int),
            createdby: row['createdby'] as String,
            modifiedby: row['modifiedby'] as String,
            modifiedon: _dateTimeConverter.decode(row['modifiedon'] as int),
            rejectedby: row['rejectedby'] as String,
            rejectedon: row['rejectedon'] as String,
            parentId: row['parentId'] as int,
            studentId: row['studentId'] as int),
        arguments: [serverId]);
  }

  @override
  Future<List<Student>> getStudentsByEndUserId(int endUserId) async {
    return _queryAdapter.queryList(
        'select * from Student INNER JOIN EndUserToStudent ON Student.serverId = EndUserToStudent.studentId WHERE EndUserToStudent.parentId = ?1',
        mapper: (Map<String, Object?> row) => Student(id: row['id'] as int?, serverId: row['serverId'] as int, name: row['name'] as String, profilePic: row['profilePic'] as String, phone: row['phone'] as String, dob: row['dob'] as String, gender: row['gender'] as String, sotgCode: row['sotgCode'] as String, status: row['status'] as String, createdOn: _dateTimeConverter.decode(row['createdOn'] as int), createdBy: row['createdBy'] as int, modifiedBy: row['modifiedBy'] as int, modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int), schoolBranchId: row['schoolBranchId'] as int),
        arguments: [endUserId]);
  }

  @override
  Future<List<EndUserToStudent?>> getChildrenByParentId(int parentid) async {
    return _queryAdapter.queryList(
        'SELECT * FROM EndUserToStudent WHERE parentId = ?1',
        mapper: (Map<String, Object?> row) => EndUserToStudent(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            relation: row['relation'] as String,
            verificationStatus: row['verificationStatus'] as String,
            status: row['status'] as String,
            createdon: _dateTimeConverter.decode(row['createdon'] as int),
            createdby: row['createdby'] as String,
            modifiedby: row['modifiedby'] as String,
            modifiedon: _dateTimeConverter.decode(row['modifiedon'] as int),
            rejectedby: row['rejectedby'] as String,
            rejectedon: row['rejectedon'] as String,
            parentId: row['parentId'] as int,
            studentId: row['studentId'] as int),
        arguments: [parentid]);
  }

  @override
  Future<void> deleteEnduserToStudentByParentIdAndStudentId(
    int parentId,
    int studentId,
  ) async {
    await _queryAdapter.queryNoReturn(
        'delete from EndUserToStudent where parentId = ?1 and studentId = ?2',
        arguments: [parentId, studentId]);
  }

  @override
  Future<EndUserToStudent?> getUserChildByChildIdndParentId(
    int serverChildId,
    int serverUserId,
  ) async {
    return _queryAdapter.query(
        'select * from EndUserToStudent where parentId = ?2 and studentId = ?1',
        mapper: (Map<String, Object?> row) => EndUserToStudent(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            relation: row['relation'] as String,
            verificationStatus: row['verificationStatus'] as String,
            status: row['status'] as String,
            createdon: _dateTimeConverter.decode(row['createdon'] as int),
            createdby: row['createdby'] as String,
            modifiedby: row['modifiedby'] as String,
            modifiedon: _dateTimeConverter.decode(row['modifiedon'] as int),
            rejectedby: row['rejectedby'] as String,
            rejectedon: row['rejectedon'] as String,
            parentId: row['parentId'] as int,
            studentId: row['studentId'] as int),
        arguments: [serverChildId, serverUserId]);
  }

  @override
  Future<void> insertUserChild(EndUserToStudent endUserToStudent) async {
    await _endUserToStudentInsertionAdapter.insert(
        endUserToStudent, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateUserChild(EndUserToStudent endUserToStudent) async {
    await _endUserToStudentUpdateAdapter.update(
        endUserToStudent, OnConflictStrategy.abort);
  }
}

class _$StudentInDivisionDao extends StudentInDivisionDao {
  _$StudentInDivisionDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _studentInDivisionInsertionAdapter = InsertionAdapter(
            database,
            'StudentInDivision',
            (StudentInDivision item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'rollNo': item.rollNo,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'studentId': item.studentId,
                  'divisionId': item.divisionId,
                  'stdOfSbId': item.stdOfSbId,
                  'subjectForDivisionId': item.subjectForDivisionId
                }),
        _studentInDivisionUpdateAdapter = UpdateAdapter(
            database,
            'StudentInDivision',
            ['id'],
            (StudentInDivision item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'rollNo': item.rollNo,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'studentId': item.studentId,
                  'divisionId': item.divisionId,
                  'stdOfSbId': item.stdOfSbId,
                  'subjectForDivisionId': item.subjectForDivisionId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<StudentInDivision> _studentInDivisionInsertionAdapter;

  final UpdateAdapter<StudentInDivision> _studentInDivisionUpdateAdapter;

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM StudentInDivision');
  }

  @override
  Future<List<StudentInDivision?>> getAllStudentInDivisionList() async {
    return _queryAdapter.queryList('select * from StudentInDivision',
        mapper: (Map<String, Object?> row) => StudentInDivision(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            rollNo: row['rollNo'] as int,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            studentId: row['studentId'] as int,
            divisionId: row['divisionId'] as int,
            stdOfSbId: row['stdOfSbId'] as int,
            subjectForDivisionId: row['subjectForDivisionId'] as int));
  }

  @override
  Future<StudentInDivision?> getBatchTransactionByServerId(int serverId) async {
    return _queryAdapter.query(
        'select * from StudentInDivision where serverId = ?1',
        mapper: (Map<String, Object?> row) => StudentInDivision(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            rollNo: row['rollNo'] as int,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            studentId: row['studentId'] as int,
            divisionId: row['divisionId'] as int,
            stdOfSbId: row['stdOfSbId'] as int,
            subjectForDivisionId: row['subjectForDivisionId'] as int),
        arguments: [serverId]);
  }

  @override
  Future<List<StudentInDivision?>> getStudentInDivisionByStudentId(
      int studentId) async {
    return _queryAdapter.queryList(
        'select * from StudentInDivision where studentId = ?1',
        mapper: (Map<String, Object?> row) => StudentInDivision(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            rollNo: row['rollNo'] as int,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            studentId: row['studentId'] as int,
            divisionId: row['divisionId'] as int,
            stdOfSbId: row['stdOfSbId'] as int,
            subjectForDivisionId: row['subjectForDivisionId'] as int),
        arguments: [studentId]);
  }

  @override
  Future<StudentInDivision?> getSingleStudentInDivisionByStudentId(
      int studentId) async {
    return _queryAdapter.query(
        'SELECT * FROM StudentInDivision WHERE studentId = ?1 LIMIT 1',
        mapper: (Map<String, Object?> row) => StudentInDivision(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            rollNo: row['rollNo'] as int,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            studentId: row['studentId'] as int,
            divisionId: row['divisionId'] as int,
            stdOfSbId: row['stdOfSbId'] as int,
            subjectForDivisionId: row['subjectForDivisionId'] as int),
        arguments: [studentId]);
  }

  @override
  Future<void> deleteStudentInDivisionByStudentIdAndDivisionId(
    int studentId,
    int divisionId,
  ) async {
    await _queryAdapter.queryNoReturn(
        'DELETE from StudentInDivision where studentId = ?1 and divisionId=?2',
        arguments: [studentId, divisionId]);
  }

  @override
  Future<void> insertBatchTransaction(
      StudentInDivision studentInDivision) async {
    await _studentInDivisionInsertionAdapter.insert(
        studentInDivision, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateBatchTransaction(
      StudentInDivision studentInDivision) async {
    await _studentInDivisionUpdateAdapter.update(
        studentInDivision, OnConflictStrategy.abort);
  }
}

class _$SchoolBranchDao extends SchoolBranchDao {
  _$SchoolBranchDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _schoolBranchInsertionAdapter = InsertionAdapter(
            database,
            'SchoolBranch',
            (SchoolBranch item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'name': item.name,
                  'otgCode': item.otgCode,
                  'address': item.address,
                  'city': item.city,
                  'state': item.state,
                  'pinCode': item.pinCode,
                  'country': item.country,
                  'phone1': item.phone1,
                  'phone2': item.phone2,
                  'logo': item.logo,
                  'website': item.website,
                  'email': item.email,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'desc': item.desc,
                  'localLogoPath': item.localLogoPath,
                  'schoolFranchiseId': item.schoolFranchiseId
                }),
        _schoolBranchUpdateAdapter = UpdateAdapter(
            database,
            'SchoolBranch',
            ['id'],
            (SchoolBranch item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'name': item.name,
                  'otgCode': item.otgCode,
                  'address': item.address,
                  'city': item.city,
                  'state': item.state,
                  'pinCode': item.pinCode,
                  'country': item.country,
                  'phone1': item.phone1,
                  'phone2': item.phone2,
                  'logo': item.logo,
                  'website': item.website,
                  'email': item.email,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'desc': item.desc,
                  'localLogoPath': item.localLogoPath,
                  'schoolFranchiseId': item.schoolFranchiseId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<SchoolBranch> _schoolBranchInsertionAdapter;

  final UpdateAdapter<SchoolBranch> _schoolBranchUpdateAdapter;

  @override
  Future<List<SchoolBranch?>> getAllUsers() async {
    return _queryAdapter.queryList('select * from SchoolBranch',
        mapper: (Map<String, Object?> row) => SchoolBranch(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            name: row['name'] as String,
            otgCode: row['otgCode'] as String,
            address: row['address'] as String,
            city: row['city'] as String,
            state: row['state'] as String,
            pinCode: row['pinCode'] as String,
            country: row['country'] as String,
            phone1: row['phone1'] as String,
            phone2: row['phone2'] as String,
            logo: row['logo'] as String,
            website: row['website'] as String,
            email: row['email'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            desc: row['desc'] as String,
            localLogoPath: row['localLogoPath'] as String,
            schoolFranchiseId: row['schoolFranchiseId'] as int));
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM SchoolBranch');
  }

  @override
  Future<SchoolBranch?> getSchoolByServerSchoolId(int id) async {
    return _queryAdapter.query('select * from SchoolBranch where serverId = ?1',
        mapper: (Map<String, Object?> row) => SchoolBranch(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            name: row['name'] as String,
            otgCode: row['otgCode'] as String,
            address: row['address'] as String,
            city: row['city'] as String,
            state: row['state'] as String,
            pinCode: row['pinCode'] as String,
            country: row['country'] as String,
            phone1: row['phone1'] as String,
            phone2: row['phone2'] as String,
            logo: row['logo'] as String,
            website: row['website'] as String,
            email: row['email'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            desc: row['desc'] as String,
            localLogoPath: row['localLogoPath'] as String,
            schoolFranchiseId: row['schoolFranchiseId'] as int),
        arguments: [id]);
  }

  @override
  Future<List<SchoolBranch?>> getAllSchool() async {
    return _queryAdapter.queryList('select * from SchoolBranch',
        mapper: (Map<String, Object?> row) => SchoolBranch(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            name: row['name'] as String,
            otgCode: row['otgCode'] as String,
            address: row['address'] as String,
            city: row['city'] as String,
            state: row['state'] as String,
            pinCode: row['pinCode'] as String,
            country: row['country'] as String,
            phone1: row['phone1'] as String,
            phone2: row['phone2'] as String,
            logo: row['logo'] as String,
            website: row['website'] as String,
            email: row['email'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            desc: row['desc'] as String,
            localLogoPath: row['localLogoPath'] as String,
            schoolFranchiseId: row['schoolFranchiseId'] as int));
  }

  @override
  Future<void> insertSchool(SchoolBranch schoolBranch) async {
    await _schoolBranchInsertionAdapter.insert(
        schoolBranch, OnConflictStrategy.ignore);
  }

  @override
  Future<int> updateSchool(SchoolBranch schoolBranch) {
    return _schoolBranchUpdateAdapter.updateAndReturnChangedRows(
        schoolBranch, OnConflictStrategy.abort);
  }
}

class _$SchoolBranchTypeDao extends SchoolBranchTypeDao {
  _$SchoolBranchTypeDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _schoolBranchTypeInsertionAdapter = InsertionAdapter(
            database,
            'SchoolBranchType',
            (SchoolBranchType item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'type': item.type,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'schoolBranchId': item.schoolBranchId
                }),
        _schoolBranchTypeUpdateAdapter = UpdateAdapter(
            database,
            'SchoolBranchType',
            ['id'],
            (SchoolBranchType item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'type': item.type,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'schoolBranchId': item.schoolBranchId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<SchoolBranchType> _schoolBranchTypeInsertionAdapter;

  final UpdateAdapter<SchoolBranchType> _schoolBranchTypeUpdateAdapter;

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM SchoolBranchType');
  }

  @override
  Future<SchoolBranchType?> getSchoolTypeByServerId(int serverId) async {
    return _queryAdapter.query(
        'select * from SchoolBranchType where serverId = ?1',
        mapper: (Map<String, Object?> row) => SchoolBranchType(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            type: row['type'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            schoolBranchId: row['schoolBranchId'] as int),
        arguments: [serverId]);
  }

  @override
  Future<SchoolBranchType?> getSchoolTypeBySchoolId(int schoolId) async {
    return _queryAdapter.query(
        'select * from SchoolBranchType where schoolBranchId = ?1',
        mapper: (Map<String, Object?> row) => SchoolBranchType(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            type: row['type'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            schoolBranchId: row['schoolBranchId'] as int),
        arguments: [schoolId]);
  }

  @override
  Future<void> insertSchoolType(SchoolBranchType schoolBranchType) async {
    await _schoolBranchTypeInsertionAdapter.insert(
        schoolBranchType, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateSchoolType(SchoolBranchType schoolBranchType) async {
    await _schoolBranchTypeUpdateAdapter.update(
        schoolBranchType, OnConflictStrategy.abort);
  }
}

class _$BoardOfSchoolBranchDao extends BoardOfSchoolBranchDao {
  _$BoardOfSchoolBranchDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _boardOfSchoolBranchInsertionAdapter = InsertionAdapter(
            database,
            'BoardOfSchoolBranch',
            (BoardOfSchoolBranch item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'schoolBranchId': item.schoolBranchId,
                  'boardId': item.boardId,
                  'boardNoOfSchool': item.boardNoOfSchool,
                  'oldOrCurrent': item.oldOrCurrent,
                  'educationalYearId': item.educationalYearId
                }),
        _boardOfSchoolBranchUpdateAdapter = UpdateAdapter(
            database,
            'BoardOfSchoolBranch',
            ['id'],
            (BoardOfSchoolBranch item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'schoolBranchId': item.schoolBranchId,
                  'boardId': item.boardId,
                  'boardNoOfSchool': item.boardNoOfSchool,
                  'oldOrCurrent': item.oldOrCurrent,
                  'educationalYearId': item.educationalYearId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<BoardOfSchoolBranch>
      _boardOfSchoolBranchInsertionAdapter;

  final UpdateAdapter<BoardOfSchoolBranch> _boardOfSchoolBranchUpdateAdapter;

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM BoardOfSchoolBranch');
  }

  @override
  Future<BoardOfSchoolBranch?> getBoardOfSchoolBranchByServerId(
      int serverId) async {
    return _queryAdapter.query(
        'select * from BoardOfSchoolBranch where serverId = ?1',
        mapper: (Map<String, Object?> row) => BoardOfSchoolBranch(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            schoolBranchId: row['schoolBranchId'] as int,
            boardId: row['boardId'] as int,
            boardNoOfSchool: row['boardNoOfSchool'] as String,
            oldOrCurrent: row['oldOrCurrent'] as String,
            educationalYearId: row['educationalYearId'] as int),
        arguments: [serverId]);
  }

  @override
  Future<List<BoardOfSchoolBranch?>> getAllBoardOfSchoolBranch() async {
    return _queryAdapter.queryList('select * from BoardOfSchoolBranch',
        mapper: (Map<String, Object?> row) => BoardOfSchoolBranch(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            schoolBranchId: row['schoolBranchId'] as int,
            boardId: row['boardId'] as int,
            boardNoOfSchool: row['boardNoOfSchool'] as String,
            oldOrCurrent: row['oldOrCurrent'] as String,
            educationalYearId: row['educationalYearId'] as int));
  }

  @override
  Future<void> insertBoardOfSchoolBranch(
      BoardOfSchoolBranch boardOfSchoolBranch) async {
    await _boardOfSchoolBranchInsertionAdapter.insert(
        boardOfSchoolBranch, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateBoardOfSchoolBranch(
      BoardOfSchoolBranch schoolToBoard) async {
    await _boardOfSchoolBranchUpdateAdapter.update(
        schoolToBoard, OnConflictStrategy.abort);
  }
}

class _$SchoolBranchHolidayDao extends SchoolBranchHolidayDao {
  _$SchoolBranchHolidayDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _schoolBranchHolidayInsertionAdapter = InsertionAdapter(
            database,
            'SchoolBranchHoliday',
            (SchoolBranchHoliday item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'day': item.day,
                  'dayOfWeek': item.dayOfWeek,
                  'shortDesc': item.shortDesc,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'schoolBranchId': item.schoolBranchId
                }),
        _schoolBranchHolidayUpdateAdapter = UpdateAdapter(
            database,
            'SchoolBranchHoliday',
            ['id'],
            (SchoolBranchHoliday item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'day': item.day,
                  'dayOfWeek': item.dayOfWeek,
                  'shortDesc': item.shortDesc,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'schoolBranchId': item.schoolBranchId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<SchoolBranchHoliday>
      _schoolBranchHolidayInsertionAdapter;

  final UpdateAdapter<SchoolBranchHoliday> _schoolBranchHolidayUpdateAdapter;

  @override
  Future<SchoolBranchHoliday?> getHolidayByServerId(int serverHolidayId) async {
    return _queryAdapter.query(
        'select * from SchoolBranchHoliday where serverId = ?1',
        mapper: (Map<String, Object?> row) => SchoolBranchHoliday(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            day: row['day'] as String,
            dayOfWeek: row['dayOfWeek'] as String,
            shortDesc: row['shortDesc'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            schoolBranchId: row['schoolBranchId'] as int),
        arguments: [serverHolidayId]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM SchoolBranchHoliday');
  }

  @override
  Future<List<SchoolBranchHoliday?>> getAllHolidays() async {
    return _queryAdapter.queryList('select * from SchoolBranchHoliday',
        mapper: (Map<String, Object?> row) => SchoolBranchHoliday(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            day: row['day'] as String,
            dayOfWeek: row['dayOfWeek'] as String,
            shortDesc: row['shortDesc'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            schoolBranchId: row['schoolBranchId'] as int));
  }

  @override
  Future<List<SchoolBranchHoliday?>> getHolidaysBySchoolId(int schoolId) async {
    return _queryAdapter.queryList(
        'select * from SchoolBranchHoliday where schoolBranchId = ?1',
        mapper: (Map<String, Object?> row) => SchoolBranchHoliday(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            day: row['day'] as String,
            dayOfWeek: row['dayOfWeek'] as String,
            shortDesc: row['shortDesc'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            schoolBranchId: row['schoolBranchId'] as int),
        arguments: [schoolId]);
  }

  @override
  Future<void> insertHoliday(SchoolBranchHoliday schoolBranchHoliday) async {
    await _schoolBranchHolidayInsertionAdapter.insert(
        schoolBranchHoliday, OnConflictStrategy.ignore);
  }

  @override
  Future<int> updateHoliday(SchoolBranchHoliday schoolBranchHoliday) {
    return _schoolBranchHolidayUpdateAdapter.updateAndReturnChangedRows(
        schoolBranchHoliday, OnConflictStrategy.abort);
  }
}

class _$BoardDao extends BoardDao {
  _$BoardDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _boardInsertionAdapter = InsertionAdapter(
            database,
            'Board',
            (Board item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'name': item.name,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn)
                }),
        _boardUpdateAdapter = UpdateAdapter(
            database,
            'Board',
            ['id'],
            (Board item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'name': item.name,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn)
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Board> _boardInsertionAdapter;

  final UpdateAdapter<Board> _boardUpdateAdapter;

  @override
  Future<Board?> getBoardByServerId(int serverId) async {
    return _queryAdapter.query('Select * from Board where serverId = ?1',
        mapper: (Map<String, Object?> row) => Board(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            name: row['name'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int)),
        arguments: [serverId]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM Board');
  }

  @override
  Future<void> insertBoard(Board board) async {
    await _boardInsertionAdapter.insert(board, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateBoard(Board board) async {
    await _boardUpdateAdapter.update(board, OnConflictStrategy.abort);
  }
}

class _$StandardDao extends StandardDao {
  _$StandardDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _standardInsertionAdapter = InsertionAdapter(
            database,
            'Standard',
            (Standard item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'name': item.name,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn)
                }),
        _standardUpdateAdapter = UpdateAdapter(
            database,
            'Standard',
            ['id'],
            (Standard item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'name': item.name,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn)
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Standard> _standardInsertionAdapter;

  final UpdateAdapter<Standard> _standardUpdateAdapter;

  @override
  Future<Standard?> getGradeByServerId(int server_id) async {
    return _queryAdapter.query('select * from Standard where serverId = ?1',
        mapper: (Map<String, Object?> row) => Standard(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            name: row['name'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int)),
        arguments: [server_id]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM Standard');
  }

  @override
  Future<List<Standard?>> getAllGrades() async {
    return _queryAdapter.queryList('select * from Standard',
        mapper: (Map<String, Object?> row) => Standard(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            name: row['name'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int)));
  }

  @override
  Future<void> insertGrades(Standard standard) async {
    await _standardInsertionAdapter.insert(standard, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateGrade(Standard standard) async {
    await _standardUpdateAdapter.update(standard, OnConflictStrategy.abort);
  }
}

class _$StandardOfSchoolBranchDao extends StandardOfSchoolBranchDao {
  _$StandardOfSchoolBranchDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _standardOfSchoolBranchInsertionAdapter = InsertionAdapter(
            database,
            'StandardOfSchoolBranch',
            (StandardOfSchoolBranch item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'standardId': item.standardId,
                  'schoolBranchId': item.schoolBranchId,
                  'boardOfSbId': item.boardOfSbId,
                  'genre': item.genre
                }),
        _standardOfSchoolBranchUpdateAdapter = UpdateAdapter(
            database,
            'StandardOfSchoolBranch',
            ['id'],
            (StandardOfSchoolBranch item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'standardId': item.standardId,
                  'schoolBranchId': item.schoolBranchId,
                  'boardOfSbId': item.boardOfSbId,
                  'genre': item.genre
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<StandardOfSchoolBranch>
      _standardOfSchoolBranchInsertionAdapter;

  final UpdateAdapter<StandardOfSchoolBranch>
      _standardOfSchoolBranchUpdateAdapter;

  @override
  Future<StandardOfSchoolBranch?> getStandardOfScoolBranchByServerId(
      int serverId) async {
    return _queryAdapter.query(
        'select * from StandardOfSchoolBranch where serverId = ?1',
        mapper: (Map<String, Object?> row) => StandardOfSchoolBranch(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            standardId: row['standardId'] as int,
            schoolBranchId: row['schoolBranchId'] as int,
            boardOfSbId: row['boardOfSbId'] as int,
            genre: row['genre'] as String),
        arguments: [serverId]);
  }

  @override
  Future<List<StandardOfSchoolBranch?>> getAllSchoolGrades() async {
    return _queryAdapter.queryList('select * from StandardOfSchoolBranch',
        mapper: (Map<String, Object?> row) => StandardOfSchoolBranch(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            standardId: row['standardId'] as int,
            schoolBranchId: row['schoolBranchId'] as int,
            boardOfSbId: row['boardOfSbId'] as int,
            genre: row['genre'] as String));
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM StandardOfSchoolBranch');
  }

  @override
  Future<void> insertSchoolGrade(
      StandardOfSchoolBranch standardOfSchoolBranch) async {
    await _standardOfSchoolBranchInsertionAdapter.insert(
        standardOfSchoolBranch, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateSchoolGrade(
      StandardOfSchoolBranch standardOfSchoolBranch) async {
    await _standardOfSchoolBranchUpdateAdapter.update(
        standardOfSchoolBranch, OnConflictStrategy.abort);
  }
}

class _$DivisionDao extends DivisionDao {
  _$DivisionDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _divisionInsertionAdapter = InsertionAdapter(
            database,
            'Division',
            (Division item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'startDate': _dateTimeConverter.encode(item.startDate),
                  'endDate': _dateTimeConverter.encode(item.endDate),
                  'name': item.name,
                  'divType': item.divType,
                  'eachPeriodLength': item.eachPeriodLength,
                  'firstRecessLength': item.firstRecessLength,
                  'secondRecessLength': item.secondRecessLength,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'standardOfSbId': item.standardOfSbId,
                  'sbCctvDetailsId': item.sbCctvDetailsId,
                  'educationalYearId': item.educationalYearId
                }),
        _divisionUpdateAdapter = UpdateAdapter(
            database,
            'Division',
            ['id'],
            (Division item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'startDate': _dateTimeConverter.encode(item.startDate),
                  'endDate': _dateTimeConverter.encode(item.endDate),
                  'name': item.name,
                  'divType': item.divType,
                  'eachPeriodLength': item.eachPeriodLength,
                  'firstRecessLength': item.firstRecessLength,
                  'secondRecessLength': item.secondRecessLength,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'standardOfSbId': item.standardOfSbId,
                  'sbCctvDetailsId': item.sbCctvDetailsId,
                  'educationalYearId': item.educationalYearId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Division> _divisionInsertionAdapter;

  final UpdateAdapter<Division> _divisionUpdateAdapter;

  @override
  Future<List<Division?>> getAllDivision() async {
    return _queryAdapter.queryList('select * from Division',
        mapper: (Map<String, Object?> row) => Division(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            startDate: _dateTimeConverter.decode(row['startDate'] as int),
            endDate: _dateTimeConverter.decode(row['endDate'] as int),
            name: row['name'] as String,
            divType: row['divType'] as String,
            eachPeriodLength: row['eachPeriodLength'] as double,
            firstRecessLength: row['firstRecessLength'] as double,
            secondRecessLength: row['secondRecessLength'] as double,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            standardOfSbId: row['standardOfSbId'] as int,
            sbCctvDetailsId: row['sbCctvDetailsId'] as int,
            educationalYearId: row['educationalYearId'] as int));
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM Division');
  }

  @override
  Future<Division?> getGradeBatchByServerId(int serverId) async {
    return _queryAdapter.query('select * from Division where serverId = ?1',
        mapper: (Map<String, Object?> row) => Division(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            startDate: _dateTimeConverter.decode(row['startDate'] as int),
            endDate: _dateTimeConverter.decode(row['endDate'] as int),
            name: row['name'] as String,
            divType: row['divType'] as String,
            eachPeriodLength: row['eachPeriodLength'] as double,
            firstRecessLength: row['firstRecessLength'] as double,
            secondRecessLength: row['secondRecessLength'] as double,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            standardOfSbId: row['standardOfSbId'] as int,
            sbCctvDetailsId: row['sbCctvDetailsId'] as int,
            educationalYearId: row['educationalYearId'] as int),
        arguments: [serverId]);
  }

  @override
  Future<void> insertgradeBatch(Division division) async {
    await _divisionInsertionAdapter.insert(division, OnConflictStrategy.ignore);
  }

  @override
  Future<int> updateGradeBatch(Division division) {
    return _divisionUpdateAdapter.updateAndReturnChangedRows(
        division, OnConflictStrategy.abort);
  }
}

class _$DivisionServiceDao extends DivisionServiceDao {
  _$DivisionServiceDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _divisionServiceInsertionAdapter = InsertionAdapter(
            database,
            'DivisionService',
            (DivisionService item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'isOnlinePaymentAllowed': item.isOnlinePaymentAllowed ? 1 : 0,
                  'isCCTVViewAllowed': item.isCCTVViewAllowed ? 1 : 0,
                  'isVehicleTrackingAllowed':
                      item.isVehicleTrackingAllowed ? 1 : 0,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'divisionId': item.divisionId,
                  'isEClassAllowed': item.isEClassAllowed ? 1 : 0,
                  'areReportsAllowed': item.areReportsAllowed ? 1 : 0,
                  'isResultCardAllowed': item.isResultCardAllowed ? 1 : 0
                }),
        _divisionServiceUpdateAdapter = UpdateAdapter(
            database,
            'DivisionService',
            ['id'],
            (DivisionService item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'isOnlinePaymentAllowed': item.isOnlinePaymentAllowed ? 1 : 0,
                  'isCCTVViewAllowed': item.isCCTVViewAllowed ? 1 : 0,
                  'isVehicleTrackingAllowed':
                      item.isVehicleTrackingAllowed ? 1 : 0,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'divisionId': item.divisionId,
                  'isEClassAllowed': item.isEClassAllowed ? 1 : 0,
                  'areReportsAllowed': item.areReportsAllowed ? 1 : 0,
                  'isResultCardAllowed': item.isResultCardAllowed ? 1 : 0
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<DivisionService> _divisionServiceInsertionAdapter;

  final UpdateAdapter<DivisionService> _divisionServiceUpdateAdapter;

  @override
  Future<DivisionService?> getDivisionServiceByServerId(int serverId) async {
    return _queryAdapter.query(
        'select * from DivisionService where serverId = ?1',
        mapper: (Map<String, Object?> row) => DivisionService(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            isOnlinePaymentAllowed: (row['isOnlinePaymentAllowed'] as int) != 0,
            isCCTVViewAllowed: (row['isCCTVViewAllowed'] as int) != 0,
            isVehicleTrackingAllowed:
                (row['isVehicleTrackingAllowed'] as int) != 0,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            divisionId: row['divisionId'] as int,
            isEClassAllowed: (row['isEClassAllowed'] as int) != 0,
            areReportsAllowed: (row['areReportsAllowed'] as int) != 0,
            isResultCardAllowed: (row['isResultCardAllowed'] as int) != 0),
        arguments: [serverId]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM DivisionService');
  }

  @override
  Future<bool?> checkOnlinePaymentAvaibalilityById(int divisionId) async {
    return _queryAdapter.query(
        'select isOnlinePaymentAllowed from DivisionService where divisionId = ?1',
        mapper: (Map<String, Object?> row) => (row.values.first as int) != 0,
        arguments: [divisionId]);
  }

  @override
  Future<bool?> checkCCTVtAvaibalilityById(int divisionId) async {
    return _queryAdapter.query(
        'select isCCTVViewAllowed from DivisionService where divisionId = ?1',
        mapper: (Map<String, Object?> row) => (row.values.first as int) != 0,
        arguments: [divisionId]);
  }

  @override
  Future<bool?> checkVehicleTrackingAvaibalilityById(int divisionId) async {
    return _queryAdapter.query(
        'select isVehicleTrackingAllowed from DivisionService where divisionId = ?1',
        mapper: (Map<String, Object?> row) => (row.values.first as int) != 0,
        arguments: [divisionId]);
  }

  @override
  Future<void> insertDivisionService(DivisionService divisionService) async {
    await _divisionServiceInsertionAdapter.insert(
        divisionService, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateDivisionService(DivisionService divisionService) async {
    await _divisionServiceUpdateAdapter.update(
        divisionService, OnConflictStrategy.abort);
  }
}

class _$SubjectDao extends SubjectDao {
  _$SubjectDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _subjectInsertionAdapter = InsertionAdapter(
            database,
            'Subject',
            (Subject item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'name': item.name,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn)
                }),
        _subjectUpdateAdapter = UpdateAdapter(
            database,
            'Subject',
            ['id'],
            (Subject item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'name': item.name,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn)
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Subject> _subjectInsertionAdapter;

  final UpdateAdapter<Subject> _subjectUpdateAdapter;

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM Subject');
  }

  @override
  Future<Subject?> getSubjectByServerId(int serverId) async {
    return _queryAdapter.query('select * from Subject where serverId = ?1',
        mapper: (Map<String, Object?> row) => Subject(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            name: row['name'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int)),
        arguments: [serverId]);
  }

  @override
  Future<List<Subject?>> getAllSubjects() async {
    return _queryAdapter.queryList('select * from Subject',
        mapper: (Map<String, Object?> row) => Subject(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            name: row['name'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int)));
  }

  @override
  Future<void> insertSubject(Subject subject) async {
    await _subjectInsertionAdapter.insert(subject, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateSubject(Subject subject) async {
    await _subjectUpdateAdapter.update(subject, OnConflictStrategy.abort);
  }
}

class _$SubjectForDivisionDao extends SubjectForDivisionDao {
  _$SubjectForDivisionDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _subjectForDivisionInsertionAdapter = InsertionAdapter(
            database,
            'SubjectForDivision',
            (SubjectForDivision item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'subjectId': item.subjectId,
                  'divisionId': item.divisionId,
                  'disabledBySchool': item.disabledBySchool ? 1 : 0,
                  'educationalYearId': item.educationalYearId
                }),
        _subjectForDivisionUpdateAdapter = UpdateAdapter(
            database,
            'SubjectForDivision',
            ['id'],
            (SubjectForDivision item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'subjectId': item.subjectId,
                  'divisionId': item.divisionId,
                  'disabledBySchool': item.disabledBySchool ? 1 : 0,
                  'educationalYearId': item.educationalYearId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<SubjectForDivision>
      _subjectForDivisionInsertionAdapter;

  final UpdateAdapter<SubjectForDivision> _subjectForDivisionUpdateAdapter;

  @override
  Future<SubjectForDivision?> getSubjectForDivisionByServerId(
      int serverId) async {
    return _queryAdapter.query(
        'select * from SubjectForDivision where serverId = ?1',
        mapper: (Map<String, Object?> row) => SubjectForDivision(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            subjectId: row['subjectId'] as int,
            divisionId: row['divisionId'] as int,
            disabledBySchool: (row['disabledBySchool'] as int) != 0,
            educationalYearId: row['educationalYearId'] as int),
        arguments: [serverId]);
  }

  @override
  Future<List<SubjectForDivision?>> getListOfSubjectFromDivisionId(
      int divisionId) async {
    return _queryAdapter.queryList(
        'select * from SubjectForDivision where divisionId = ?1',
        mapper: (Map<String, Object?> row) => SubjectForDivision(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            subjectId: row['subjectId'] as int,
            divisionId: row['divisionId'] as int,
            disabledBySchool: (row['disabledBySchool'] as int) != 0,
            educationalYearId: row['educationalYearId'] as int),
        arguments: [divisionId]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM SubjectForDivision');
  }

  @override
  Future<void> insertSubjectForDivision(
      SubjectForDivision subjectForDivision) async {
    await _subjectForDivisionInsertionAdapter.insert(
        subjectForDivision, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateSubjectForDivision(
      SubjectForDivision subjectForDivision) async {
    await _subjectForDivisionUpdateAdapter.update(
        subjectForDivision, OnConflictStrategy.abort);
  }
}

class _$TimetableDao extends TimetableDao {
  _$TimetableDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _timetableInsertionAdapter = InsertionAdapter(
            database,
            'Timetable',
            (Timetable item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'startTime': _dateTimeConverter.encode(item.startTime),
                  'endTime': _dateTimeConverter.encode(item.endTime),
                  'dayOfWeek': item.dayOfWeek,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'subjectForDivisionId': item.subjectForDivisionId
                }),
        _timetableUpdateAdapter = UpdateAdapter(
            database,
            'Timetable',
            ['id'],
            (Timetable item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'startTime': _dateTimeConverter.encode(item.startTime),
                  'endTime': _dateTimeConverter.encode(item.endTime),
                  'dayOfWeek': item.dayOfWeek,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'subjectForDivisionId': item.subjectForDivisionId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Timetable> _timetableInsertionAdapter;

  final UpdateAdapter<Timetable> _timetableUpdateAdapter;

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM Timetable');
  }

  @override
  Future<Timetable?> getDayWiseSubToGBByServerId(int serverId) async {
    return _queryAdapter.query('select * from Timetable where serverId= ?1',
        mapper: (Map<String, Object?> row) => Timetable(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            startTime: _dateTimeConverter.decode(row['startTime'] as int),
            endTime: _dateTimeConverter.decode(row['endTime'] as int),
            dayOfWeek: row['dayOfWeek'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            subjectForDivisionId: row['subjectForDivisionId'] as int),
        arguments: [serverId]);
  }

  @override
  Future<List<Timetable?>> getAllDayWiseSubToGB() async {
    return _queryAdapter.queryList('select * from Timetable',
        mapper: (Map<String, Object?> row) => Timetable(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            startTime: _dateTimeConverter.decode(row['startTime'] as int),
            endTime: _dateTimeConverter.decode(row['endTime'] as int),
            dayOfWeek: row['dayOfWeek'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            subjectForDivisionId: row['subjectForDivisionId'] as int));
  }

  @override
  Future<List<Timetable?>> getActiveDayWiseSubToGBBySubToGBAndDay(
    int subjectToGbId,
    String dayOfWeek,
  ) async {
    return _queryAdapter.queryList(
        'select * from Timetable where subjectForDivisionId = ?1 and dayOfWeek = ?2 and status = \'ACTIVE\'',
        mapper: (Map<String, Object?> row) => Timetable(id: row['id'] as int?, serverId: row['serverId'] as int, startTime: _dateTimeConverter.decode(row['startTime'] as int), endTime: _dateTimeConverter.decode(row['endTime'] as int), dayOfWeek: row['dayOfWeek'] as String, status: row['status'] as String, createdOn: _dateTimeConverter.decode(row['createdOn'] as int), createdBy: row['createdBy'] as int, modifiedBy: row['modifiedBy'] as int, modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int), subjectForDivisionId: row['subjectForDivisionId'] as int),
        arguments: [subjectToGbId, dayOfWeek]);
  }

  @override
  Future<int> insertDayWiseSubToGB(Timetable timetable) {
    return _timetableInsertionAdapter.insertAndReturnId(
        timetable, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateDayWiseSubToGB(Timetable timetable) async {
    await _timetableUpdateAdapter.update(timetable, OnConflictStrategy.abort);
  }
}

class _$AttendanceDao extends AttendanceDao {
  _$AttendanceDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _attendanceInsertionAdapter = InsertionAdapter(
            database,
            'Attendance',
            (Attendance item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'dayOfWeek': item.dayOfWeek,
                  'time': item.time,
                  'attendanceType': item.attendanceType,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'studentId': item.studentId,
                  'divisionId': item.divisionId,
                  'subjectForDivisionId': item.subjectForDivisionId,
                  'serverUpdated': item.serverUpdated ? 1 : 0,
                  'attendanceHash': item.attendanceHash,
                  'periodNumber': item.periodNumber
                }),
        _attendanceUpdateAdapter = UpdateAdapter(
            database,
            'Attendance',
            ['id'],
            (Attendance item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'dayOfWeek': item.dayOfWeek,
                  'time': item.time,
                  'attendanceType': item.attendanceType,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'studentId': item.studentId,
                  'divisionId': item.divisionId,
                  'subjectForDivisionId': item.subjectForDivisionId,
                  'serverUpdated': item.serverUpdated ? 1 : 0,
                  'attendanceHash': item.attendanceHash,
                  'periodNumber': item.periodNumber
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Attendance> _attendanceInsertionAdapter;

  final UpdateAdapter<Attendance> _attendanceUpdateAdapter;

  @override
  Future<Attendance?> getAttendanceByServerAttendId(
      int serverAttendanceId) async {
    return _queryAdapter.query('select * from Attendance where serverId = ?1',
        mapper: (Map<String, Object?> row) => Attendance(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            dayOfWeek: row['dayOfWeek'] as String,
            time: row['time'] as String,
            attendanceType: row['attendanceType'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as String,
            modifiedBy: row['modifiedBy'] as String,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            studentId: row['studentId'] as int,
            divisionId: row['divisionId'] as int,
            subjectForDivisionId: row['subjectForDivisionId'] as int,
            serverUpdated: (row['serverUpdated'] as int) != 0,
            attendanceHash: row['attendanceHash'] as String,
            periodNumber: row['periodNumber'] as String),
        arguments: [serverAttendanceId]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM Attendance');
  }

  @override
  Future<List<Attendance>> getAllAtttendance() async {
    return _queryAdapter.queryList('select * from Attendance',
        mapper: (Map<String, Object?> row) => Attendance(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            dayOfWeek: row['dayOfWeek'] as String,
            time: row['time'] as String,
            attendanceType: row['attendanceType'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as String,
            modifiedBy: row['modifiedBy'] as String,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            studentId: row['studentId'] as int,
            divisionId: row['divisionId'] as int,
            subjectForDivisionId: row['subjectForDivisionId'] as int,
            serverUpdated: (row['serverUpdated'] as int) != 0,
            attendanceHash: row['attendanceHash'] as String,
            periodNumber: row['periodNumber'] as String));
  }

  @override
  Future<List<Attendance?>> getAttendanceByStudentIdAndDivisionId(
    int studentId,
    int divisionId,
  ) async {
    return _queryAdapter.queryList(
        'select * from Attendance where studentId =?1 and divisionId=?2',
        mapper: (Map<String, Object?> row) => Attendance(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            dayOfWeek: row['dayOfWeek'] as String,
            time: row['time'] as String,
            attendanceType: row['attendanceType'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as String,
            modifiedBy: row['modifiedBy'] as String,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            studentId: row['studentId'] as int,
            divisionId: row['divisionId'] as int,
            subjectForDivisionId: row['subjectForDivisionId'] as int,
            serverUpdated: (row['serverUpdated'] as int) != 0,
            attendanceHash: row['attendanceHash'] as String,
            periodNumber: row['periodNumber'] as String),
        arguments: [studentId, divisionId]);
  }

  @override
  Future<Attendance?>
      getLastAttendanceRecordsBySelectedDateStuIdAndDivIdAndSubToDivId(
    String selectedDate,
    int studentId,
    int divisionId,
    int subjectForDivisionId,
  ) async {
    return _queryAdapter.query(
        'SELECT * FROM Attendance WHERE SUBSTR(time, 1, 10) = ?1 AND studentId = ?2 AND divisionId = ?3 AND subjectForDivisionId = ?4 AND serverId IS NOT NULL ORDER BY serverId DESC LIMIT 1',
        mapper: (Map<String, Object?> row) => Attendance(id: row['id'] as int?, serverId: row['serverId'] as int, dayOfWeek: row['dayOfWeek'] as String, time: row['time'] as String, attendanceType: row['attendanceType'] as String, createdOn: _dateTimeConverter.decode(row['createdOn'] as int), createdBy: row['createdBy'] as String, modifiedBy: row['modifiedBy'] as String, modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int), studentId: row['studentId'] as int, divisionId: row['divisionId'] as int, subjectForDivisionId: row['subjectForDivisionId'] as int, serverUpdated: (row['serverUpdated'] as int) != 0, attendanceHash: row['attendanceHash'] as String, periodNumber: row['periodNumber'] as String),
        arguments: [selectedDate, studentId, divisionId, subjectForDivisionId]);
  }

  @override
  Future<List<Attendance?>> getAttendanceOfSelectedDate(
    int studId,
    int divId,
    String date,
  ) async {
    return _queryAdapter.queryList(
        'select * from Attendance where strftime(\'%Y-%m-%d\', time) = ?3 and studentId = ?1 and divisionId = ?2',
        mapper: (Map<String, Object?> row) => Attendance(id: row['id'] as int?, serverId: row['serverId'] as int, dayOfWeek: row['dayOfWeek'] as String, time: row['time'] as String, attendanceType: row['attendanceType'] as String, createdOn: _dateTimeConverter.decode(row['createdOn'] as int), createdBy: row['createdBy'] as String, modifiedBy: row['modifiedBy'] as String, modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int), studentId: row['studentId'] as int, divisionId: row['divisionId'] as int, subjectForDivisionId: row['subjectForDivisionId'] as int, serverUpdated: (row['serverUpdated'] as int) != 0, attendanceHash: row['attendanceHash'] as String, periodNumber: row['periodNumber'] as String),
        arguments: [studId, divId, date]);
  }

  @override
  Future<void> insertAttendance(Attendance attendance) async {
    await _attendanceInsertionAdapter.insert(
        attendance, OnConflictStrategy.ignore);
  }

  @override
  Future<int> updateAttendance(Attendance attendance) {
    return _attendanceUpdateAdapter.updateAndReturnChangedRows(
        attendance, OnConflictStrategy.abort);
  }
}

class _$StudentHoursForDivisionDao extends StudentHoursForDivisionDao {
  _$StudentHoursForDivisionDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _studentHoursForDivisionInsertionAdapter = InsertionAdapter(
            database,
            'StudentHoursForDivision',
            (StudentHoursForDivision item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'date': item.date,
                  'dayOfWeek': item.dayOfWeek,
                  'numberOfHours': item.numberOfHours,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'studentId': item.studentId,
                  'divisionId': item.divisionId,
                  'subjectForDivisionId': item.subjectForDivisionId
                }),
        _studentHoursForDivisionUpdateAdapter = UpdateAdapter(
            database,
            'StudentHoursForDivision',
            ['id'],
            (StudentHoursForDivision item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'date': item.date,
                  'dayOfWeek': item.dayOfWeek,
                  'numberOfHours': item.numberOfHours,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'studentId': item.studentId,
                  'divisionId': item.divisionId,
                  'subjectForDivisionId': item.subjectForDivisionId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<StudentHoursForDivision>
      _studentHoursForDivisionInsertionAdapter;

  final UpdateAdapter<StudentHoursForDivision>
      _studentHoursForDivisionUpdateAdapter;

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM StudentHoursForDivision');
  }

  @override
  Future<StudentHoursForDivision?> getStudentHoursForSubjBatchByServerId(
      int serverId) async {
    return _queryAdapter.query(
        'select * from StudentHoursForDivision where serverId = ?1',
        mapper: (Map<String, Object?> row) => StudentHoursForDivision(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            date: row['date'] as String,
            dayOfWeek: row['dayOfWeek'] as String,
            numberOfHours: row['numberOfHours'] as int,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            studentId: row['studentId'] as int,
            divisionId: row['divisionId'] as int,
            subjectForDivisionId: row['subjectForDivisionId'] as int),
        arguments: [serverId]);
  }

  @override
  Future<StudentHoursForDivision?> getStuHoursForDivByDateAndStuIdDivId(
    String selectedDate,
    int divisionId,
    int studentId,
  ) async {
    return _queryAdapter.query(
        'SELECT * FROM StudentHoursForDivision WHERE SUBSTR(date, 1, 10) = ?1 AND studentId=?3 AND divisionId=?2',
        mapper: (Map<String, Object?> row) => StudentHoursForDivision(id: row['id'] as int?, serverId: row['serverId'] as int, date: row['date'] as String, dayOfWeek: row['dayOfWeek'] as String, numberOfHours: row['numberOfHours'] as int, status: row['status'] as String, createdOn: _dateTimeConverter.decode(row['createdOn'] as int), createdBy: row['createdBy'] as int, modifiedBy: row['modifiedBy'] as int, modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int), studentId: row['studentId'] as int, divisionId: row['divisionId'] as int, subjectForDivisionId: row['subjectForDivisionId'] as int),
        arguments: [selectedDate, divisionId, studentId]);
  }

  @override
  Future<void> insertStudentHoursForSubjBatch(
      StudentHoursForDivision studentHoursForDivision) async {
    await _studentHoursForDivisionInsertionAdapter.insert(
        studentHoursForDivision, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateStudentHoursForSubjBatch(
      StudentHoursForDivision studentHoursForDivision) async {
    await _studentHoursForDivisionUpdateAdapter.update(
        studentHoursForDivision, OnConflictStrategy.abort);
  }
}

class _$MessageDao extends MessageDao {
  _$MessageDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _messagesInsertionAdapter = InsertionAdapter(
            database,
            'Messages',
            (Messages item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'text': item.text,
                  'postedOn': _dateTimeConverter.encode(item.postedOn),
                  'scheduledOn': _dateTimeConverter.encode(item.scheduledOn),
                  'postedFor': item.postedFor,
                  'postedBy': item.postedBy,
                  'roleType': item.roleType,
                  'genderSpecific': item.genderSpecific,
                  'messageHash': item.messageHash,
                  'schoolBranchId': item.schoolBranchId,
                  'divisionId': item.divisionId,
                  'subjectForDivisionId': item.subjectForDivisionId,
                  'TypeId': item.TypeId
                }),
        _messagesUpdateAdapter = UpdateAdapter(
            database,
            'Messages',
            ['id'],
            (Messages item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'text': item.text,
                  'postedOn': _dateTimeConverter.encode(item.postedOn),
                  'scheduledOn': _dateTimeConverter.encode(item.scheduledOn),
                  'postedFor': item.postedFor,
                  'postedBy': item.postedBy,
                  'roleType': item.roleType,
                  'genderSpecific': item.genderSpecific,
                  'messageHash': item.messageHash,
                  'schoolBranchId': item.schoolBranchId,
                  'divisionId': item.divisionId,
                  'subjectForDivisionId': item.subjectForDivisionId,
                  'TypeId': item.TypeId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Messages> _messagesInsertionAdapter;

  final UpdateAdapter<Messages> _messagesUpdateAdapter;

  @override
  Future<Messages?> getMessagesByServerMessageId(int serverMessagesId) async {
    return _queryAdapter.query('select * from Messages where serverId = ?1',
        mapper: (Map<String, Object?> row) => Messages(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            text: row['text'] as String,
            postedOn: _dateTimeConverter.decode(row['postedOn'] as int),
            scheduledOn: _dateTimeConverter.decode(row['scheduledOn'] as int),
            postedFor: row['postedFor'] as int,
            postedBy: row['postedBy'] as int,
            roleType: row['roleType'] as String,
            genderSpecific: row['genderSpecific'] as String,
            messageHash: row['messageHash'] as String,
            schoolBranchId: row['schoolBranchId'] as int,
            divisionId: row['divisionId'] as int,
            subjectForDivisionId: row['subjectForDivisionId'] as int,
            TypeId: row['TypeId'] as int),
        arguments: [serverMessagesId]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM Messages');
  }

  @override
  Future<List<Messages?>> getListOfMessagesByDivIdSBId(
    int divisionId,
    int schoolBranchId,
  ) async {
    return _queryAdapter.queryList(
        'select * from Messages where divisionId =?1 AND schoolBranchId=?2 ORDER BY postedOn DESC',
        mapper: (Map<String, Object?> row) => Messages(id: row['id'] as int?, serverId: row['serverId'] as int, text: row['text'] as String, postedOn: _dateTimeConverter.decode(row['postedOn'] as int), scheduledOn: _dateTimeConverter.decode(row['scheduledOn'] as int), postedFor: row['postedFor'] as int, postedBy: row['postedBy'] as int, roleType: row['roleType'] as String, genderSpecific: row['genderSpecific'] as String, messageHash: row['messageHash'] as String, schoolBranchId: row['schoolBranchId'] as int, divisionId: row['divisionId'] as int, subjectForDivisionId: row['subjectForDivisionId'] as int, TypeId: row['TypeId'] as int),
        arguments: [divisionId, schoolBranchId]);
  }

  @override
  Future<List<Messages?>> getListOfMessagesByDivIdSBIdAndOrderByServerId(
    int divisionId,
    int schoolBranchId,
  ) async {
    return _queryAdapter.queryList(
        'SELECT DISTINCT * FROM Messages WHERE divisionId = ?1 AND schoolBranchId = ?2 ORDER BY serverId DESC',
        mapper: (Map<String, Object?> row) => Messages(id: row['id'] as int?, serverId: row['serverId'] as int, text: row['text'] as String, postedOn: _dateTimeConverter.decode(row['postedOn'] as int), scheduledOn: _dateTimeConverter.decode(row['scheduledOn'] as int), postedFor: row['postedFor'] as int, postedBy: row['postedBy'] as int, roleType: row['roleType'] as String, genderSpecific: row['genderSpecific'] as String, messageHash: row['messageHash'] as String, schoolBranchId: row['schoolBranchId'] as int, divisionId: row['divisionId'] as int, subjectForDivisionId: row['subjectForDivisionId'] as int, TypeId: row['TypeId'] as int),
        arguments: [divisionId, schoolBranchId]);
  }

  @override
  Future<int> insertMessages(Messages m) {
    return _messagesInsertionAdapter.insertAndReturnId(
        m, OnConflictStrategy.ignore);
  }

  @override
  Future<int> updateMessages(Messages messages) {
    return _messagesUpdateAdapter.updateAndReturnChangedRows(
        messages, OnConflictStrategy.abort);
  }
}

class _$MessageTypeDao extends MessageTypeDao {
  _$MessageTypeDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _messageTypeInsertionAdapter = InsertionAdapter(
            database,
            'MessageType',
            (MessageType item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'name': item.name,
                  'type': item.type,
                  'Icon': item.Icon
                }),
        _messageTypeUpdateAdapter = UpdateAdapter(
            database,
            'MessageType',
            ['id'],
            (MessageType item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'name': item.name,
                  'type': item.type,
                  'Icon': item.Icon
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<MessageType> _messageTypeInsertionAdapter;

  final UpdateAdapter<MessageType> _messageTypeUpdateAdapter;

  @override
  Future<List<MessageType?>> getAllMessageType() async {
    return _queryAdapter.queryList('select * from MessageType',
        mapper: (Map<String, Object?> row) => MessageType(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            name: row['name'] as String,
            type: row['type'] as String,
            Icon: row['Icon'] as String));
  }

  @override
  Future<MessageType?> getMessagesByServerMessagTypeId(
      int serverMessageTypeId) async {
    return _queryAdapter.query('select * from MessageType where serverId = ?1',
        mapper: (Map<String, Object?> row) => MessageType(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            name: row['name'] as String,
            type: row['type'] as String,
            Icon: row['Icon'] as String),
        arguments: [serverMessageTypeId]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM MessageType');
  }

  @override
  Future<void> insertMessageType(MessageType m) async {
    await _messageTypeInsertionAdapter.insert(m, OnConflictStrategy.ignore);
  }

  @override
  Future<int> updateMessageType(MessageType messages) {
    return _messageTypeUpdateAdapter.updateAndReturnChangedRows(
        messages, OnConflictStrategy.abort);
  }
}

class _$AttachmentDao extends AttachmentDao {
  _$AttachmentDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _attachmentInsertionAdapter = InsertionAdapter(
            database,
            'Attachment',
            (Attachment item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'url': item.url,
                  'attachmentType': item.attachmentType,
                  'attachmentHashValue': item.attachmentHashValue,
                  'postedOn': _dateTimeConverter.encode(item.postedOn),
                  'attachmentName': item.attachmentName,
                  'flagNDY': item.flagNDY
                }),
        _attachmentUpdateAdapter = UpdateAdapter(
            database,
            'Attachment',
            ['id'],
            (Attachment item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'url': item.url,
                  'attachmentType': item.attachmentType,
                  'attachmentHashValue': item.attachmentHashValue,
                  'postedOn': _dateTimeConverter.encode(item.postedOn),
                  'attachmentName': item.attachmentName,
                  'flagNDY': item.flagNDY
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Attachment> _attachmentInsertionAdapter;

  final UpdateAdapter<Attachment> _attachmentUpdateAdapter;

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM Attachment');
  }

  @override
  Future<Attachment?> getAttachmentByServerId(int serverId) async {
    return _queryAdapter.query('select * from Attachment where serverId =?1',
        mapper: (Map<String, Object?> row) => Attachment(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            url: row['url'] as String,
            attachmentType: row['attachmentType'] as String,
            attachmentHashValue: row['attachmentHashValue'] as String,
            postedOn: _dateTimeConverter.decode(row['postedOn'] as int),
            attachmentName: row['attachmentName'] as String,
            flagNDY: row['flagNDY'] as int),
        arguments: [serverId]);
  }

  @override
  Future<int> insertAttachment(Attachment attachment) {
    return _attachmentInsertionAdapter.insertAndReturnId(
        attachment, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateAttachment(Attachment appSetting) async {
    await _attachmentUpdateAdapter.update(appSetting, OnConflictStrategy.abort);
  }
}

class _$MessageToAttachmentDao extends MessageToAttachmentDao {
  _$MessageToAttachmentDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _messageToAttachmentInsertionAdapter = InsertionAdapter(
            database,
            'MessageToAttachment',
            (MessageToAttachment item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'attachmentHash': item.attachmentHash,
                  'messageHash': item.messageHash,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'messageServerId': item.messageServerId,
                  'attachmentServerId': item.attachmentServerId
                }),
        _messageToAttachmentUpdateAdapter = UpdateAdapter(
            database,
            'MessageToAttachment',
            ['id'],
            (MessageToAttachment item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'attachmentHash': item.attachmentHash,
                  'messageHash': item.messageHash,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'messageServerId': item.messageServerId,
                  'attachmentServerId': item.attachmentServerId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<MessageToAttachment>
      _messageToAttachmentInsertionAdapter;

  final UpdateAdapter<MessageToAttachment> _messageToAttachmentUpdateAdapter;

  @override
  Future<MessageToAttachment?> getMessageToAttachmentByServerId(
      int serverId) async {
    return _queryAdapter.query(
        'Select * from MessageToAttachment where serverId = ?1',
        mapper: (Map<String, Object?> row) => MessageToAttachment(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            attachmentHash: row['attachmentHash'] as String,
            messageHash: row['messageHash'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            messageServerId: row['messageServerId'] as int,
            attachmentServerId: row['attachmentServerId'] as int),
        arguments: [serverId]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM MessageToAttachment');
  }

  @override
  Future<List<MessageToAttachment?>> getMessageToAttachmentByMessageServerId(
      int messageServerId) async {
    return _queryAdapter.queryList(
        'Select * from MessageToAttachment where messageServerId = ?1',
        mapper: (Map<String, Object?> row) => MessageToAttachment(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            attachmentHash: row['attachmentHash'] as String,
            messageHash: row['messageHash'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            messageServerId: row['messageServerId'] as int,
            attachmentServerId: row['attachmentServerId'] as int),
        arguments: [messageServerId]);
  }

  @override
  Future<int> insertMessageToAttachment(
      MessageToAttachment messageToAttachment) {
    return _messageToAttachmentInsertionAdapter.insertAndReturnId(
        messageToAttachment, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateMessageToAttachment(
      MessageToAttachment messageToAttachment) async {
    await _messageToAttachmentUpdateAdapter.update(
        messageToAttachment, OnConflictStrategy.abort);
  }
}

class _$DetailsofcctvDao extends DetailsofcctvDao {
  _$DetailsofcctvDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _detailsCctvForStreamingInsertionAdapter = InsertionAdapter(
            database,
            'DetailsCctvForStreaming',
            (DetailsCctvForStreaming item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'url': item.url,
                  'subjectId': item.subjectId,
                  'subjectForDivisionId': item.subjectForDivisionId,
                  'divisionId': item.divisionId,
                  'studentId': item.studentId
                }),
        _detailsCctvForStreamingUpdateAdapter = UpdateAdapter(
            database,
            'DetailsCctvForStreaming',
            ['id'],
            (DetailsCctvForStreaming item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'url': item.url,
                  'subjectId': item.subjectId,
                  'subjectForDivisionId': item.subjectForDivisionId,
                  'divisionId': item.divisionId,
                  'studentId': item.studentId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<DetailsCctvForStreaming>
      _detailsCctvForStreamingInsertionAdapter;

  final UpdateAdapter<DetailsCctvForStreaming>
      _detailsCctvForStreamingUpdateAdapter;

  @override
  Future<DetailsCctvForStreaming?> getByChildAndSubjectAndLocation(
    int childId,
    int subjectForDivisionId,
    String location,
  ) async {
    return _queryAdapter.query(
        'select * from DetailsCctvForStreaming where studentId = ?1 AND subjectForDivisionId =?2 AND url = ?3',
        mapper: (Map<String, Object?> row) => DetailsCctvForStreaming(id: row['id'] as int?, serverId: row['serverId'] as int, url: row['url'] as String, subjectId: row['subjectId'] as int, subjectForDivisionId: row['subjectForDivisionId'] as int, divisionId: row['divisionId'] as int, studentId: row['studentId'] as int),
        arguments: [childId, subjectForDivisionId, location]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM DetailsCctvForStreaming');
  }

  @override
  Future<List<DetailsCctvForStreaming?>> getByChild(int childId) async {
    return _queryAdapter.queryList(
        'select * from DetailsCctvForStreaming where studentId = ?1',
        mapper: (Map<String, Object?> row) => DetailsCctvForStreaming(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            url: row['url'] as String,
            subjectId: row['subjectId'] as int,
            subjectForDivisionId: row['subjectForDivisionId'] as int,
            divisionId: row['divisionId'] as int,
            studentId: row['studentId'] as int),
        arguments: [childId]);
  }

  @override
  Future<DetailsCctvForStreaming?> getDetailsCctvForStreamingByServerId(
      int serverId) async {
    return _queryAdapter.query(
        'select * from DetailsCctvForStreaming where serverId = ?1',
        mapper: (Map<String, Object?> row) => DetailsCctvForStreaming(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            url: row['url'] as String,
            subjectId: row['subjectId'] as int,
            subjectForDivisionId: row['subjectForDivisionId'] as int,
            divisionId: row['divisionId'] as int,
            studentId: row['studentId'] as int),
        arguments: [serverId]);
  }

  @override
  Future<List<DetailsCctvForStreaming?>> getAllDetailsCctvForStreaming() async {
    return _queryAdapter.queryList('select * from DetailsCctvForStreaming',
        mapper: (Map<String, Object?> row) => DetailsCctvForStreaming(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            url: row['url'] as String,
            subjectId: row['subjectId'] as int,
            subjectForDivisionId: row['subjectForDivisionId'] as int,
            divisionId: row['divisionId'] as int,
            studentId: row['studentId'] as int));
  }

  @override
  Future<List<DetailsCctvForStreaming?>> getCCTVDetailsByStudentAndSubForDiv(
    int studentId,
    int subForDivId,
  ) async {
    return _queryAdapter.queryList(
        'select * from DetailsCctvForStreaming where studentId = ?1 and subjectForDivisionId = ?2',
        mapper: (Map<String, Object?> row) => DetailsCctvForStreaming(id: row['id'] as int?, serverId: row['serverId'] as int, url: row['url'] as String, subjectId: row['subjectId'] as int, subjectForDivisionId: row['subjectForDivisionId'] as int, divisionId: row['divisionId'] as int, studentId: row['studentId'] as int),
        arguments: [studentId, subForDivId]);
  }

  @override
  Future<void> insertDetailsCctvForStreaming(
      DetailsCctvForStreaming detailsCctvForStreaming) async {
    await _detailsCctvForStreamingInsertionAdapter.insert(
        detailsCctvForStreaming, OnConflictStrategy.ignore);
  }

  @override
  Future<int> updateDetailsCctvForStreaming(
      DetailsCctvForStreaming detailsCctvForStreaming) {
    return _detailsCctvForStreamingUpdateAdapter.updateAndReturnChangedRows(
        detailsCctvForStreaming, OnConflictStrategy.abort);
  }
}

class _$AboutUsDao extends AboutUsDao {
  _$AboutUsDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _aboutUsInsertionAdapter = InsertionAdapter(
            database,
            'AboutUs',
            (AboutUs item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'companyName': item.companyName,
                  'contactNo1': item.contactNo1,
                  'contactNo2': item.contactNo2,
                  'email': item.email,
                  'city': item.city,
                  'website': item.website
                }),
        _aboutUsUpdateAdapter = UpdateAdapter(
            database,
            'AboutUs',
            ['id'],
            (AboutUs item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'companyName': item.companyName,
                  'contactNo1': item.contactNo1,
                  'contactNo2': item.contactNo2,
                  'email': item.email,
                  'city': item.city,
                  'website': item.website
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<AboutUs> _aboutUsInsertionAdapter;

  final UpdateAdapter<AboutUs> _aboutUsUpdateAdapter;

  @override
  Future<AboutUs?> getAboutUsByServerId(int serverAboutUsId) async {
    return _queryAdapter.query('SELECT * FROM AboutUs WHERE serverId = ?1',
        mapper: (Map<String, Object?> row) => AboutUs(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            companyName: row['companyName'] as String,
            contactNo1: row['contactNo1'] as String,
            contactNo2: row['contactNo2'] as String,
            email: row['email'] as String,
            city: row['city'] as String,
            website: row['website'] as String),
        arguments: [serverAboutUsId]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM AboutUs');
  }

  @override
  Future<List<AboutUs>> getAllAboutUs() async {
    return _queryAdapter.queryList('SELECT * FROM AboutUs',
        mapper: (Map<String, Object?> row) => AboutUs(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            companyName: row['companyName'] as String,
            contactNo1: row['contactNo1'] as String,
            contactNo2: row['contactNo2'] as String,
            email: row['email'] as String,
            city: row['city'] as String,
            website: row['website'] as String));
  }

  @override
  Future<void> insertAboutUs(AboutUs aboutUs) async {
    await _aboutUsInsertionAdapter.insert(aboutUs, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateAboutUs(AboutUs aboutUs) async {
    await _aboutUsUpdateAdapter.update(aboutUs, OnConflictStrategy.abort);
  }
}

class _$InfoForBeDao extends InfoForBeDao {
  _$InfoForBeDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _infoForBeInsertionAdapter = InsertionAdapter(
            database,
            'InfoForBe',
            (InfoForBe item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'name': item.name,
                  'value': item.value,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn)
                }),
        _infoForBeUpdateAdapter = UpdateAdapter(
            database,
            'InfoForBe',
            ['id'],
            (InfoForBe item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'name': item.name,
                  'value': item.value,
                  'status': item.status,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn)
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<InfoForBe> _infoForBeInsertionAdapter;

  final UpdateAdapter<InfoForBe> _infoForBeUpdateAdapter;

  @override
  Future<InfoForBe?> getInfoForBeByServerId(int serverId) async {
    return _queryAdapter.query('select * from InfoForBe where serverId = ?1',
        mapper: (Map<String, Object?> row) => InfoForBe(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            name: row['name'] as String,
            value: row['value'] as String,
            status: row['status'] as String,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as String,
            modifiedBy: row['modifiedBy'] as String,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int)),
        arguments: [serverId]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM InfoForBe');
  }

  @override
  Future<String?> getAllBatchIdByName(String name) async {
    return _queryAdapter.query('select value from InfoForBe where name = ?1',
        mapper: (Map<String, Object?> row) => row.values.first as String,
        arguments: [name]);
  }

  @override
  Future<void> insertInfoForBe(InfoForBe infoForBe) async {
    await _infoForBeInsertionAdapter.insert(
        infoForBe, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateInfoForBe(InfoForBe infoForBe) async {
    await _infoForBeUpdateAdapter.update(infoForBe, OnConflictStrategy.abort);
  }
}

class _$SchoolBranchServiceDao extends SchoolBranchServiceDao {
  _$SchoolBranchServiceDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _schoolBranchServiceInsertionAdapter = InsertionAdapter(
            database,
            'SchoolBranchService',
            (SchoolBranchService item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'isCCTVViewAllowed': item.isCCTVViewAllowed ? 1 : 0,
                  'isOnlinePaymentAllowed': item.isOnlinePaymentAllowed ? 1 : 0,
                  'isVehicleTrackingAllowed':
                      item.isVehicleTrackingAllowed ? 1 : 0,
                  'isEClassAllowed': item.isEClassAllowed ? 1 : 0,
                  'areReportsAllowed': item.areReportsAllowed ? 1 : 0,
                  'isResultCardAllowed': item.isResultCardAllowed ? 1 : 0,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'schoolBranchId': item.schoolBranchId
                }),
        _schoolBranchServiceUpdateAdapter = UpdateAdapter(
            database,
            'SchoolBranchService',
            ['id'],
            (SchoolBranchService item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'isCCTVViewAllowed': item.isCCTVViewAllowed ? 1 : 0,
                  'isOnlinePaymentAllowed': item.isOnlinePaymentAllowed ? 1 : 0,
                  'isVehicleTrackingAllowed':
                      item.isVehicleTrackingAllowed ? 1 : 0,
                  'isEClassAllowed': item.isEClassAllowed ? 1 : 0,
                  'areReportsAllowed': item.areReportsAllowed ? 1 : 0,
                  'isResultCardAllowed': item.isResultCardAllowed ? 1 : 0,
                  'createdOn': _dateTimeConverter.encode(item.createdOn),
                  'createdBy': item.createdBy,
                  'modifiedBy': item.modifiedBy,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'schoolBranchId': item.schoolBranchId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<SchoolBranchService>
      _schoolBranchServiceInsertionAdapter;

  final UpdateAdapter<SchoolBranchService> _schoolBranchServiceUpdateAdapter;

  @override
  Future<SchoolBranchService?> getSchoolBranchServiceByServerId(
      int serverId) async {
    return _queryAdapter.query(
        'select * from SchoolBranchService where serverId = ?1',
        mapper: (Map<String, Object?> row) => SchoolBranchService(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            isCCTVViewAllowed: (row['isCCTVViewAllowed'] as int) != 0,
            isOnlinePaymentAllowed: (row['isOnlinePaymentAllowed'] as int) != 0,
            isVehicleTrackingAllowed:
                (row['isVehicleTrackingAllowed'] as int) != 0,
            isEClassAllowed: (row['isEClassAllowed'] as int) != 0,
            areReportsAllowed: (row['areReportsAllowed'] as int) != 0,
            isResultCardAllowed: (row['isResultCardAllowed'] as int) != 0,
            createdOn: _dateTimeConverter.decode(row['createdOn'] as int),
            createdBy: row['createdBy'] as int,
            modifiedBy: row['modifiedBy'] as int,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            schoolBranchId: row['schoolBranchId'] as int),
        arguments: [serverId]);
  }

  @override
  Future<bool?> checkOnlinePaymentAvaibalilityBySchoolId(
      int schoolBranchId) async {
    return _queryAdapter.query(
        'select isOnlinePaymentAllowed from SchoolBranchService where schoolBranchId = ?1',
        mapper: (Map<String, Object?> row) => (row.values.first as int) != 0,
        arguments: [schoolBranchId]);
  }

  @override
  Future<bool?> checkCCTVAvaibalilityBySchoolId(int schoolId) async {
    return _queryAdapter.query(
        'select isCCTVViewAllowed from SchoolBranchService where schoolBranchId = ?1',
        mapper: (Map<String, Object?> row) => (row.values.first as int) != 0,
        arguments: [schoolId]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM SchoolBranchService');
  }

  @override
  Future<void> insertSchoolBranchService(
      SchoolBranchService schoolBranchService) async {
    await _schoolBranchServiceInsertionAdapter.insert(
        schoolBranchService, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateSchoolBranchService(
      SchoolBranchService schoolBranchService) async {
    await _schoolBranchServiceUpdateAdapter.update(
        schoolBranchService, OnConflictStrategy.abort);
  }
}

class _$AppInfoDao extends AppInfoDao {
  _$AppInfoDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _appInfoInsertionAdapter = InsertionAdapter(
            database,
            'AppInfo',
            (AppInfo item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'message': item.message,
                  'numberOfTimes': item.numberOfTimes,
                  'version': item.version,
                  'status': item.status,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'infoMessageType': item.infoMessageType
                }),
        _appInfoUpdateAdapter = UpdateAdapter(
            database,
            'AppInfo',
            ['id'],
            (AppInfo item) => <String, Object?>{
                  'id': item.id,
                  'serverId': item.serverId,
                  'message': item.message,
                  'numberOfTimes': item.numberOfTimes,
                  'version': item.version,
                  'status': item.status,
                  'modifiedOn': _dateTimeConverter.encode(item.modifiedOn),
                  'infoMessageType': item.infoMessageType
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<AppInfo> _appInfoInsertionAdapter;

  final UpdateAdapter<AppInfo> _appInfoUpdateAdapter;

  @override
  Future<AppInfo?> getAppInfoByServerId(int serverAppInfoId) async {
    return _queryAdapter.query('SELECT * FROM AppInfo WHERE serverId = ?1',
        mapper: (Map<String, Object?> row) => AppInfo(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            message: row['message'] as String,
            numberOfTimes: row['numberOfTimes'] as int,
            version: row['version'] as double,
            status: row['status'] as String,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            infoMessageType: row['infoMessageType'] as String),
        arguments: [serverAppInfoId]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM AppInfo');
  }

  @override
  Future<List<AppInfo>> getAllAppInfo() async {
    return _queryAdapter.queryList('SELECT * FROM AppInfo',
        mapper: (Map<String, Object?> row) => AppInfo(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            message: row['message'] as String,
            numberOfTimes: row['numberOfTimes'] as int,
            version: row['version'] as double,
            status: row['status'] as String,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            infoMessageType: row['infoMessageType'] as String));
  }

  @override
  Future<void> insertAppInfo(AppInfo appInfo) async {
    await _appInfoInsertionAdapter.insert(appInfo, OnConflictStrategy.ignore);
  }

  @override
  Future<int> updateAppInfo(AppInfo appInfo) {
    return _appInfoUpdateAdapter.updateAndReturnChangedRows(
        appInfo, OnConflictStrategy.abort);
  }
}

class _$AppSettingDao extends AppSettingDao {
  _$AppSettingDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _appSettingInsertionAdapter = InsertionAdapter(
            database,
            'AppSetting',
            (AppSetting item) => <String, Object?>{
                  'id': item.id,
                  'key': item.key,
                  'value': item.value,
                  'userPhone': item.userPhone
                }),
        _appSettingUpdateAdapter = UpdateAdapter(
            database,
            'AppSetting',
            ['id'],
            (AppSetting item) => <String, Object?>{
                  'id': item.id,
                  'key': item.key,
                  'value': item.value,
                  'userPhone': item.userPhone
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<AppSetting> _appSettingInsertionAdapter;

  final UpdateAdapter<AppSetting> _appSettingUpdateAdapter;

  @override
  Future<AppSetting?> getAppSetting() async {
    return _queryAdapter.query('select * from AppSetting',
        mapper: (Map<String, Object?> row) => AppSetting(
            id: row['id'] as int?,
            key: row['key'] as String,
            value: row['value'] as String,
            userPhone: row['userPhone'] as String));
  }

  @override
  Future<AppInfo?> getAppInfoByServerId(int serverAppInfoId) async {
    return _queryAdapter.query('SELECT * FROM AppInfo WHERE serverId = ?1',
        mapper: (Map<String, Object?> row) => AppInfo(
            id: row['id'] as int?,
            serverId: row['serverId'] as int,
            message: row['message'] as String,
            numberOfTimes: row['numberOfTimes'] as int,
            version: row['version'] as double,
            status: row['status'] as String,
            modifiedOn: _dateTimeConverter.decode(row['modifiedOn'] as int),
            infoMessageType: row['infoMessageType'] as String),
        arguments: [serverAppInfoId]);
  }

  @override
  Future<void> deleteAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM AppSetting');
  }

  @override
  Future<void> insertAppSetting(AppSetting appSetting) async {
    await _appSettingInsertionAdapter.insert(
        appSetting, OnConflictStrategy.ignore);
  }

  @override
  Future<void> updateAppSetting(AppSetting appSetting) async {
    await _appSettingUpdateAdapter.update(appSetting, OnConflictStrategy.abort);
  }
}

// ignore_for_file: unused_element
final _dateTimeConverter = DateTimeConverter();
