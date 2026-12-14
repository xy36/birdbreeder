import 'package:auto_mappr_annotation/auto_mappr_annotation.dart';
import 'package:birdbreeder/mapper/local/local_contact_mapper.auto_mappr.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/services/database/app_database.dart' as local_db;

@AutoMappr([
  MapType<Contact, local_db.Contact>(
    fields: [
      Field('title', custom: LocalContactMapper.mapTitle),
    ],
  ),
  MapType<local_db.Contact, Contact>(
    fields: [
      Field('title', custom: LocalContactMapper.mapTitleFromName),
    ],
  ),
])
class LocalContactMapper extends $LocalContactMapper {
  static String? mapTitle(Contact contact) => contact.title?.name;

  /// The stored title; an empty or unknown one, as a synced record may
  /// carry, reads as no title instead of failing the whole contact list.
  static ContactTitle? mapTitleFromName(local_db.Contact contact) =>
      ContactTitle.values.where((t) => t.name == contact.title).firstOrNull;
}
