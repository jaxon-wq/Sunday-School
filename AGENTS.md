<!-- BEGIN:nextjs-agent-rules -->
# Next.js version

This app runs Next.js 16, which changed APIs, conventions and file layout compared with older versions. Read the matching guide in `node_modules/next/dist/docs/` before writing Next.js code and follow its deprecation notices, because older patterns from memory may no longer work.
<!-- END:nextjs-agent-rules -->

# Sunday School

Done means `scripts/check.sh` passes.

- Check features against `GOSPEL.md`, because it is the project's agreed principles and changes that conflict with it get rejected.
- This repo and its GitHub Pages site are public. Use made-up names and numbers in code, fixtures and examples, because real ward data must only ever live on the presidency's devices.
- Presidency sync (`lib/sync.ts`) must only send ciphertext from `lib/crypto.ts`, because the sync bucket credentials are public and the presidency code is the only protection.
- The site is a static export (`output: "export"` in `next.config.ts`) deployed to GitHub Pages, so there are no API routes or server code. Plain `<img>`/`<a>` paths into `public/` need the `NEXT_PUBLIC_BASE_PATH` prefix, because Pages serves the site under `/Sunday-School/`.
- Keep it working offline with no external fonts, images or scripts required at runtime, because it is used in a chapel with unreliable Wi-Fi.
- When changing the saved data shape in `lib/store.ts`, keep loading the existing `sunday-school-v1` data (plain and passcode-encrypted), because each device's copy is the only copy.
