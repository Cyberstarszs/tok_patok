import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/user.dart';
import '../../../shared/repositories/profile_repository.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return FakeProfileRepository();
});

final profileControllerProvider =
    StateNotifierProvider<ProfileController, AsyncValue<User>>((ref) {
  final repo = ref.watch(profileRepositoryProvider);
  return ProfileController(repo)..loadProfile();
});

class ProfileController extends StateNotifier<AsyncValue<User>> {
  final ProfileRepository _repository;

  ProfileController(this._repository) : super(const AsyncValue.loading());

  Future<void> loadProfile() async {
    try {
      final user = await _repository.getProfile();
      state = AsyncValue.data(user);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
