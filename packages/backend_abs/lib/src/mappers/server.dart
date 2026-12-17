import 'package:shelfsdk/shelfsdk.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

import '../capabilities.dart';
import 'common.dart';

ServerInfo mapServerInfo(AbsUrls urls, abs.ServerStatus status) {
  final version = checkAbsVersion(status.serverVersion);
  final capabilities = absCapabilities(version);
  return ServerInfo(
    backendKind: BackendKind.audiobookshelf,
    url: urls.base,
    version: '$version',
    authMethods: {
      // Servers that predate the list only had local sign-in.
      for (final method in status.authMethods ?? const ['local'])
        ?_authMethods[method],
      if (capabilities.contains(Capability.apiKeyLogin)) AuthMethod.apiKey,
    },
    oidcButtonText: switch (status.openIdButtonText) {
      final text? when text.trim().isNotEmpty => text.trim(),
      _ => null,
    },
    capabilities: capabilities,
  );
}

const _authMethods = {'local': AuthMethod.password, 'openid': AuthMethod.oidc};

User mapUser(abs.User user) {
  final permissions = user.permissions;
  return User(
    id: user.id,
    username: user.username,
    type: switch (user.type) {
      abs.UserType.root => UserType.root,
      abs.UserType.admin => UserType.admin,
      abs.UserType.user => UserType.user,
      // An unknown kind of user gets the least a server grants.
      abs.UserType.guest || abs.UserType.unknown => UserType.guest,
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
    libraryIds: [for (final id in user.librariesAccessible) LibraryId(id)],
  );
}

/// Null for a library of a media type this app does not know.
Library? mapLibrary(abs.Library library) =>
    switch (mapMediaKind(library.mediaType)) {
      final kind? => Library(
        id: LibraryId(library.id),
        name: library.name,
        mediaKind: kind,
        icon: nonEmpty(library.icon),
        displayOrder: library.displayOrder,
      ),
      null => null,
    };

MediaKind? mapMediaKind(abs.MediaType type) => switch (type) {
  abs.MediaType.book => MediaKind.book,
  abs.MediaType.podcast => MediaKind.podcast,
  abs.MediaType.unknown => null,
};

LibraryFilterValues mapFilterValues(abs.FilterData data) => LibraryFilterValues(
  authors: [for (final author in data.authors) author.name],
  series: [for (final series in data.series) series.name],
  narrators: data.narrators,
  genres: data.genres,
  tags: data.tags,
  languages: data.languages,
);
