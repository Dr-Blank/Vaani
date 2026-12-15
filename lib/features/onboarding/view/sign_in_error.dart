import 'package:vaani/features/onboarding/providers/sign_in.dart'
    show BrowserSignInLostException;
import 'package:vaani_domain/vaani_domain.dart';

/// What to tell the user when finding or signing in to a server fails.
String signInErrorText(Object error) => switch (error) {
  BrowserSignInLostException() =>
    'This sign-in expired, for example because Vaani was closed while the '
        'browser was open. Start it again.',
  TooOldException(:final version, :final minimum) =>
    'This server runs Audiobookshelf $version. Vaani needs $minimum or newer.',
  UnauthorizedException() =>
    'The server refused the sign-in. Check what you entered and try again.',
  ForbiddenException() => 'This account may not sign in here.',
  RedirectUriNotAllowedException(:final redirectUri) =>
    "The server doesn't allow Vaani's sign-in address. An admin has to add "
        '$redirectUri to the allowed mobile redirect URIs in the server '
        'authentication settings.',
  NetworkException() =>
    "Can't reach the server. Check the address and your connection.",
  ServerException(:final status) =>
    'The server answered with an error ($status).',
  // The raw error can hold the server address and username, and screenshots
  // of this screen end up in public issues.
  _ => 'Sign-in failed. Try again.',
};
