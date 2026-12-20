import 'package:freezed_annotation/freezed_annotation.dart';

part 'shared_bestand_service.freezed.dart';

/// Why a call about shared Bestände failed.
enum SharedBestandError {
  /// No invitation has this code.
  unknownCode,

  /// The invitation was used or has expired.
  notOpen,

  /// The code belongs to the own Bestand.
  own,

  /// Only the owner may do this.
  notOwner,

  /// Too many attempts in a short time.
  rateLimited,

  /// The server could not be reached.
  network,

  /// Anything else; the details are logged.
  unknown,
}

/// A failed call about shared Bestände.
class SharedBestandException implements Exception {
  /// Creates an exception for [error], keeping the server's [message].
  const SharedBestandException(this.error, [this.message]);

  /// What went wrong.
  final SharedBestandError error;

  /// The server's own words, for the log.
  final String? message;

  @override
  String toString() => 'SharedBestandException($error, $message)';
}

/// A Bestand the signed-in account belongs to.
@freezed
abstract class BestandSummary with _$BestandSummary {
  /// Creates the summary.
  const factory BestandSummary({
    required String id,
    required bool isOwner,
    String? ownerName,
    @Default(1) int memberCount,
  }) = _BestandSummary;

  /// Reads the server's answer.
  factory BestandSummary.fromServer(Map<String, dynamic> json) =>
      BestandSummary(
        id: json['id'] as String,
        isOwner: json['role'] == 'owner',
        ownerName: json['owner_name'] as String?,
        memberCount: (json['member_count'] as num?)?.toInt() ?? 1,
      );
}

/// An account in a Bestand.
@freezed
abstract class BestandMember with _$BestandMember {
  /// Creates the member.
  const factory BestandMember({
    required String userId,
    required bool isOwner,
    required bool isMe,
    String? name,
    String? breederNumber,
  }) = _BestandMember;

  /// Reads the server's answer.
  factory BestandMember.fromServer(Map<String, dynamic> json) => BestandMember(
        userId: json['user_id'] as String,
        isOwner: json['role'] == 'owner',
        isMe: json['is_me'] as bool? ?? false,
        name: json['name'] as String?,
        breederNumber: json['breeder_number'] as String?,
      );
}

/// A code that lets someone join a Bestand.
typedef BestandInvite = ({String code, DateTime expiresAt});

/// Members and invitations of shared Bestände (B-89 to B-92).
abstract interface class SharedBestandService {
  /// Every Bestand of the signed-in account, the own ones first.
  Future<List<BestandSummary>> mine();

  /// A new invitation to Bestand [id]; replaces an open one.
  Future<BestandInvite> invite(String id);

  /// Withdraws the open invitation of Bestand [id].
  Future<void> revokeInvite(String id);

  /// Joins the Bestand behind [code] and returns it.
  Future<BestandSummary> join(String code);

  /// The members of Bestand [id], the owner first.
  Future<List<BestandMember>> members(String id);

  /// Removes [userId] from Bestand [id]; only its owner may.
  Future<void> remove(String id, String userId);

  /// Leaves the shared Bestand [id].
  Future<void> leave(String id);
}
