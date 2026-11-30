# Filmography API - PHP Package

Filmography returns the films a person worked on, newest first, from their name or Wikidata id: each film's title, year and the person's roles in it, such as director and writer. Filter by role to get only the films someone directed or acted in. When several people share a name, the best-known comes first and the others are listed with a film they are known for. Covers the cast and crew of about 450,000 films.

## Installation

Install via Composer:

```bash
composer require apiverve/filmography
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Filmography\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'name' => 'Christopher Nolan',
    'id' => 'Q25191',
    'role' => 'any',
    'limit' => 10
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Filmography\Client;
use APIVerve\Filmography\Exceptions\APIException;
use APIVerve\Filmography\Exceptions\ValidationException;

try {
    $response = $client->execute(['name' => 'Christopher Nolan', 'id' => 'Q25191', 'role' => 'any', 'limit' => 10]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "name": "Christopher Nolan",
    "id": "Q25191",
    "role": "any",
    "count": 10,
    "filmsTotal": 21,
    "roles": {
      "director": 17,
      "writer": 15,
      "producer": 13,
      "actor": 3,
      "cinematographer": 3,
      "editor": 1
    },
    "films": [
      {
        "title": "The Odyssey",
        "year": 2026,
        "roles": [
          "director",
          "writer",
          "producer"
        ],
        "id": "Q131547207"
      },
      {
        "title": "Oppenheimer",
        "year": 2023,
        "roles": [
          "director",
          "writer",
          "producer"
        ],
        "id": "Q108839994"
      },
      {
        "title": "Tenet",
        "year": 2020,
        "roles": [
          "director",
          "writer",
          "producer"
        ],
        "id": "Q63985561"
      },
      {
        "title": "Dunkirk",
        "year": 2017,
        "roles": [
          "director",
          "writer",
          "producer"
        ],
        "id": "Q21935651"
      },
      {
        "title": "Behind the Scenes",
        "year": 2017,
        "roles": [
          "actor"
        ],
        "id": "Q108257926"
      },
      {
        "title": "Quay",
        "year": 2015,
        "roles": [
          "director"
        ],
        "id": "Q21869743"
      },
      {
        "title": "Interstellar",
        "year": 2014,
        "roles": [
          "director",
          "writer",
          "producer"
        ],
        "id": "Q13417189"
      },
      {
        "title": "Transcendence",
        "year": 2014,
        "roles": [
          "producer"
        ],
        "id": "Q10384115"
      },
      {
        "title": "Man of Steel",
        "year": 2013,
        "roles": [
          "writer",
          "producer"
        ],
        "id": "Q622769"
      },
      {
        "title": "The Dark Knight Rises",
        "year": 2012,
        "roles": [
          "director",
          "writer",
          "producer"
        ],
        "id": "Q189330"
      }
    ],
    "otherMatches": [],
    "dataAsOf": "2026-11-22"
  }
}
```

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/filmography?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/filmography?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/filmography?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
