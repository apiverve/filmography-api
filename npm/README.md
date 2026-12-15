# Filmography API

Filmography returns the films a person worked on, newest first, from their name or id: each film's title, year and the person's roles in it, such as director and writer. Filter by role to get only the films someone directed or acted in. When several people share a name, the best-known comes first and the others are listed with a film they are known for. Covers the cast and crew of about 450,000 films.

[![npm version](https://img.shields.io/npm/v/@apiverve/filmography.svg)](https://www.npmjs.com/package/@apiverve/filmography)

This is a JavaScript wrapper for the [Filmography API](https://apiverve.com/marketplace/filmography?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/filmography
```

Using yarn:
```shell
yarn add @apiverve/filmography
```

---

## Configuration

Before using the Filmography API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Filmography API documentation is found here: [https://docs.apiverve.com/ref/filmography](https://docs.apiverve.com/ref/filmography?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const filmographyAPI = require('@apiverve/filmography');
const api = new filmographyAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  name: "Christopher Nolan",
  id: "pr_d1lj5g28",
  role: "any",
  limit: 10
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  name: "Christopher Nolan",
  id: "pr_d1lj5g28",
  role: "any",
  limit: 10
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  name: "Christopher Nolan",
  id: "pr_d1lj5g28",
  role: "any",
  limit: 10
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "name": "Christopher Nolan",
    "id": "pr_d1lj5g28",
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
        "id": "fm_bwi6k0z4"
      },
      {
        "title": "Oppenheimer",
        "year": 2023,
        "roles": [
          "director",
          "writer",
          "producer"
        ],
        "id": "fm_5eor3a07"
      },
      {
        "title": "Tenet",
        "year": 2020,
        "roles": [
          "director",
          "writer",
          "producer"
        ],
        "id": "fm_9j1jnpwa"
      },
      {
        "title": "Dunkirk",
        "year": 2017,
        "roles": [
          "director",
          "writer",
          "producer"
        ],
        "id": "fm_8e6p2efw"
      },
      {
        "title": "Behind the Scenes",
        "year": 2017,
        "roles": [
          "actor"
        ],
        "id": "fm_cyns3jr7"
      },
      {
        "title": "Quay",
        "year": 2015,
        "roles": [
          "director"
        ],
        "id": "fm_1znjpjy0"
      },
      {
        "title": "Interstellar",
        "year": 2014,
        "roles": [
          "director",
          "writer",
          "producer"
        ],
        "id": "fm_37z3b7ee"
      },
      {
        "title": "Transcendence",
        "year": 2014,
        "roles": [
          "producer"
        ],
        "id": "fm_3zws1xd8"
      },
      {
        "title": "Man of Steel",
        "year": 2013,
        "roles": [
          "writer",
          "producer"
        ],
        "id": "fm_1428v4lu"
      },
      {
        "title": "The Dark Knight Rises",
        "year": 2012,
        "roles": [
          "director",
          "writer",
          "producer"
        ],
        "id": "fm_1ejzxl9b"
      }
    ],
    "otherMatches": [],
    "dataAsOf": "2026-11-22"
  }
}
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
