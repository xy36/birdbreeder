import 'dart:typed_data';

import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/bird_passport/data/passport_importer.dart';
import 'package:birdbreeder/features/bird_passport/presentation/cubit/passport_import_cubit.dart';
import 'package:birdbreeder/features/bird_passport/presentation/passport_import_view.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_image/entity/bird_image.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:birdbreeder/models/ressources/entity/bird_color.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/services/database/app_database.dart'
    show AppDatabase;
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/images/thumbnails.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/repositories/i_crud_repository.dart';
import 'package:file_picker/file_picker.dart';

/// Imports a bird passport another breeder handed over.
@RoutePage()
class PassportImportPage extends StatelessWidget {
  /// Creates the page; with [package] the preview opens right away, as
  /// after accepting a transfer by link.
  const PassportImportPage({this.package, super.key});

  /// A package that is already downloaded.
  final Uint8List? package;

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) {
          final cubit = _createCubit();
          final bytes = package;
          if (bytes != null) cubit.open(bytes);
          return cubit;
        },
        child: const PassportImportView(),
      );

  static PassportImportCubit _createCubit() {
    final records = s1<BirdBreederCubit>();
    return PassportImportCubit(
      pickFile: _pickFile,
      resources: () => records.state.birdBreederResources,
      ownContactId: () =>
          records.state.birdBreederResources.contacts.appUser?.id,
      hasRoom: () => records.hasRoomFor(
        Bird.create().copyWith(
          ownerId: records.state.birdBreederResources.contacts.appUser?.id,
        ),
      ),
      importer: PassportImporter(
        repositories: PassportRepositories(
          birds: s1<ICrudRepository<Bird>>(),
          species: s1<ICrudRepository<Species>>(),
          colors: s1<ICrudRepository<BirdColor>>(),
          contacts: s1<ICrudRepository<Contact>>(),
          health: s1<ICrudRepository<HealthRecord>>(),
          images: s1<ICrudRepository<BirdImage>>(),
          finances: s1<ICrudRepository<Finance>>(),
        ),
        atomically: s1<AppDatabase>().transaction,
        storePhoto: _storePhoto,
      ),
    );
  }

  /// Messengers rename attachments, so any file is accepted; reading it
  /// tells whether it is a passport.
  static Future<List<int>?> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(withData: true);
    return result?.files.firstOrNull?.bytes;
  }

  /// Stores a passport photo with its preview in the image store.
  static Future<String?> _storePhoto(
    Uint8List original,
    Uint8List? preview,
  ) async {
    final hash = await ImageStore.put(original);
    if (preview != null) {
      await ImageStore.putThumbnail(hash, preview);
    } else {
      await Thumbnails.backfill([hash]);
    }
    return hash;
  }
}
