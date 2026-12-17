---
name: verify
description: Build the Sunday School static site and serve it locally to check every page loads, with no real ward data.
---

The app keeps all data in the browser, so a fresh browser starts with no saved data. Never enter real names or phone numbers while testing.

1. `npm ci`
2. `npm run build` (static export to `out/`).
3. `python3 -m http.server 8765 -d out &` and wait a second.
4. Check each page returns 200: `for p in / /schedule/ /teachers/ /presidency/ /month/ /meeting/ /councils/; do curl -s -o /dev/null -w "$p %{http_code}\n" localhost:8765$p; done`
5. Check the page you changed contains what you expect, for example `curl -s localhost:8765/schedule/ | grep -o '<title>[^<]*'`. Pages render client-side from localStorage, so data-driven content may only show in a browser; say so if your change depends on it.
6. For logic in `lib/` (dates, lessons, import parsing), run it directly with Node 22.18+ on made-up input, e.g. `node --input-type=module -e "import('./lib/lessons.ts').then(m => console.log(Object.keys(m)))"`.
7. Stop the server (`kill %1`).

Report the commands and output.
