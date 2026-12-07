import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

import '../capabilities.dart';
import 'common.dart';

ServerInfo mapServerInfo(AbsUrls urls, abs.ServerStatusResponse status) {
  final version = checkAbsVersion(status.serverVersion);
  final capabilities = absCapabilities(version);
  return ServerInfo(
    backendKind: BackendKind.audiobookshelf,
    url: urls.base,
    version: '$version',
    authMethods: {
      for (final method in status.authMethods ?? [abs.AuthMethod.local])
        switch (method) {
          abs.AuthMethod.local => AuthMethod.password,
          abs.AuthMethod.openid => AuthMethod.oidc,
        },
      if (capabilities.contains(Capability.apiKeyLogin)) AuthMethod.apiKey,
    },
    oidcButtonText: switch (status.authFormData?.authOpenIDButtonText) {
      final text? when text.trim().isNotEmpty => text.trim(),
      _ => null,
    },
    capabilities: capabilities,
  );
}

User mapUser(abs.User user) {
  final full = user.mapOrNull((full) => full);
  final permissions = full?.permissions;
  return User(
    id: user.id,
    username: user.username,
    type: switch (user.type) {
      abs.UserType.root => UserType.root,
      abs.UserType.admin => UserType.admin,
      abs.UserType.user => UserType.user,
      abs.UserType.guest => UserType.guest,
    },
    permissions: permissions == null
        ? const UserPermissions()
        : UserPermissions(
            download: permissions.download,
            update: permissions.update,
            delete: permissions.delete,
            upload: permissions.upload,
            accessExplicitContent: permissions.accessExplicitContent,
            accessAllLibraries: permissions.accessAllLibraries,
            accessAllTags: permissions.accessAllTags,
          ),
    libraryIds: [
      for (final id in full?.librariesAccessible ?? const <String>[])
        LibraryId(id),
    ],
  );
}

Library mapLibrary(abs.Library library) => Library(
  id: LibraryId(library.id),
  name: library.name,
  mediaKind: mapMediaKind(library.mediaType),
  icon: nonEmpty(library.icon),
  displayOrder: library.displayOrder,
);

MediaKind mapMediaKind(abs.MediaType type) => switch (type) {
  abs.MediaType.book => MediaKind.book,
  abs.MediaType.podcast => MediaKind.podcast,
};

LibraryFilterValues mapFilterValues(abs.LibraryFilterData data) =>
    LibraryFilterValues(
      authors: [for (final author in data.authors) author.name],
      series: [for (final series in data.series) series.name],
      narrators: data.narrators,
      genres: data.genres,
      tags: data.tags,
      languages: data.languages,
    );
