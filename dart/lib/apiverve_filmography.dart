/// Filmography API client for Dart/Flutter
///
/// Filmography returns the films a person worked on, newest first, from their name or Wikidata id: each film's title, year and the person's roles in it, such as director and writer. Filter by role to get only the films someone directed or acted in. When several people share a name, the best-known comes first and the others are listed with a film they are known for. Covers the cast and crew of about 450,000 films.
///
/// For more information, visit: https://apiverve.com/marketplace/filmography?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_filmography;

export 'src/client.dart';
export 'src/models.dart';
