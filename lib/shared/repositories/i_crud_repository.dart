import 'package:async/async.dart';

abstract class ICrudRepository<TModel> {
  /// Create new
  Future<Result<TModel>> create(TModel obj);

  /// Returns a [TModel] with the given id.
  Future<Result<TModel>> getById(String id);

  /// Returns a list of all []s.
  Future<Result<List<TModel>>> getAll();

  /// Updates the [TModel].
  Future<Result<TModel>> update(String id, TModel obj);

  /// Delete the [TModel] with the given id.
  Future<Result<void>> delete(String id);

  /// Emits all records now and again after every change to them.
  ///
  /// A change counts whoever made it: this app, a restore or, later, the
  /// sync. Listeners therefore never need to reload by hand.
  Stream<List<TModel>> watchAll();

  /// Emits the record with [id] now and after every change to it, or `null`
  /// while no such record exists.
  Stream<TModel?> watchById(String id);
}
