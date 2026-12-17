# Review guide

Sunday School is a public, static (GitHub Pages) tool for a ward Sunday School presidency. Ward data lives only in each device's browser storage, optionally encrypted, and syncs between presidency devices as ciphertext.

Blocking problems (flag these):
- Personal data exposure: real names or contact details committed to the repo or site, plaintext ward data sent off the device (sync, analytics, logging, any new third party), or weakened encryption in `lib/crypto.ts` / `lib/sync.ts`.
- Data loss: changes in `lib/store.ts` or `lib/sync.ts` that stop loading existing saved data, let an older or empty remote copy overwrite newer local data, or make import/export drop fields.
- Wrong Sunday: date logic that puts a lesson, teacher or schedule change on the wrong week.
- Breaking the static export or GitHub Pages paths (server-only features, asset paths missing the base path).
- New hard dependency on the network at runtime.
- Broken build or failing `scripts/check.sh`.

Rules for the review:
- Every claim needs file:line evidence.
- At most 5 nits, clearly labelled as nits.
- Ignore formatting and style that ESLint already reports.
