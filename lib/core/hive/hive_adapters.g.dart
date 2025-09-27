// // GENERATED CODE - DO NOT MODIFY BY HAND

// part of 'hive_adapters.dart';

// // **************************************************************************
// // AdaptersGenerator
// // **************************************************************************

// class EmployeeDataModelAdapter extends TypeAdapter<EmployeeDataModel> {
//   @override
//   final typeId = 4;

//   @override
//   EmployeeDataModel read(BinaryReader reader) {
//     final numOfFields = reader.readByte();
//     final fields = <int, dynamic>{
//       for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
//     };
//     return EmployeeDataModel(
//       orgId: fields[5] as String?,
//       compType: fields[8] as String?,
//       empNo: fields[4] as String?,
//       empName: fields[1] as String?,
//       sex: fields[7] as String?,
//       deptNm: fields[2] as String?,
//       deptDetail: fields[3] as String?,
//       jobName: fields[9] as String?,
//       levelName: fields[10] as String?,
//       profilePicture: fields[0] as String?,
//     );
//   }

//   @override
//   void write(BinaryWriter writer, EmployeeDataModel obj) {
//     writer
//       ..writeByte(10)
//       ..writeByte(0)
//       ..write(obj.profilePicture)
//       ..writeByte(1)
//       ..write(obj.empName)
//       ..writeByte(2)
//       ..write(obj.deptNm)
//       ..writeByte(3)
//       ..write(obj.deptDetail)
//       ..writeByte(4)
//       ..write(obj.empNo)
//       ..writeByte(5)
//       ..write(obj.orgId)
//       ..writeByte(7)
//       ..write(obj.sex)
//       ..writeByte(8)
//       ..write(obj.compType)
//       ..writeByte(9)
//       ..write(obj.jobName)
//       ..writeByte(10)
//       ..write(obj.levelName);
//   }

//   @override
//   int get hashCode => typeId.hashCode;

//   @override
//   bool operator ==(Object other) =>
//       identical(this, other) ||
//       other is EmployeeDataModelAdapter &&
//           runtimeType == other.runtimeType &&
//           typeId == other.typeId;
// }

// class AccessCredentialsModelAdapter
//     extends TypeAdapter<AccessCredentialsModel> {
//   @override
//   final typeId = 5;

//   @override
//   AccessCredentialsModel read(BinaryReader reader) {
//     final numOfFields = reader.readByte();
//     final fields = <int, dynamic>{
//       for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
//     };
//     return AccessCredentialsModel(
//       production: fields[0] as bool,
//       settingRatio: fields[1] as bool,
//       fotp: fields[2] as bool,
//       ftt: fields[3] as bool,
//       concp: fields[4] as bool,
//       sustainability: fields[5] as bool,
//       miScore: fields[6] as bool,
//       accidents: fields[7] as bool,
//       nearmiss: fields[8] as bool,
//       compliance: fields[9] as bool,
//       costBudget: fields[10] as bool,
//     );
//   }

//   @override
//   void write(BinaryWriter writer, AccessCredentialsModel obj) {
//     writer
//       ..writeByte(11)
//       ..writeByte(0)
//       ..write(obj.production)
//       ..writeByte(1)
//       ..write(obj.settingRatio)
//       ..writeByte(2)
//       ..write(obj.fotp)
//       ..writeByte(3)
//       ..write(obj.ftt)
//       ..writeByte(4)
//       ..write(obj.concp)
//       ..writeByte(5)
//       ..write(obj.sustainability)
//       ..writeByte(6)
//       ..write(obj.miScore)
//       ..writeByte(7)
//       ..write(obj.accidents)
//       ..writeByte(8)
//       ..write(obj.nearmiss)
//       ..writeByte(9)
//       ..write(obj.compliance)
//       ..writeByte(10)
//       ..write(obj.costBudget);
//   }

//   @override
//   int get hashCode => typeId.hashCode;

//   @override
//   bool operator ==(Object other) =>
//       identical(this, other) ||
//       other is AccessCredentialsModelAdapter &&
//           runtimeType == other.runtimeType &&
//           typeId == other.typeId;
// }
