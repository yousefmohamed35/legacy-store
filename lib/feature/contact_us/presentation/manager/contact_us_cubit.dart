import 'package:bloc/bloc.dart';
import 'package:legacy_store/feature/contact_us/data/models/contact_us_request_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../data/repos/contact_us_repo.dart';
part 'contact_us_state.dart';
part 'contact_us_cubit.freezed.dart';

@injectable
class ContactUsCubit extends Cubit<ContactUsState> {
  final ContactUsRepo _contactUsRepo;
  ContactUsCubit(this._contactUsRepo) : super(ContactUsState.initial());

  Future<void> sendContactUsMessage({
    required ContactUsRequestModel contactUsRequest,
  }) async {
    emit(ContactUsState.loading());
    final result = await _contactUsRepo.sendContactUsMessage(contactUsRequest);
    result.fold(
      (failure) {
        emit(ContactUsState.error(message: failure.message));
      },
      (_) {
        emit(ContactUsState.success());
      },
    );
  }
}
