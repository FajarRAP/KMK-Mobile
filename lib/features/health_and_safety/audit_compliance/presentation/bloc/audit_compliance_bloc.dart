import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'audit_compliance_event.dart';
part 'audit_compliance_state.dart';

class AuditComplianceBloc extends Bloc<AuditComplianceEvent, AuditComplianceState> {
  AuditComplianceBloc() : super(AuditComplianceInitial()) {
    on<AuditComplianceEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
