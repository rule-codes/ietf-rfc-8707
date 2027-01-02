# ietf-rfc-8707

An independent implementation of IETF RFC 8707. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you send or read the resource parameter of RFC 8707, which names the resource an OAuth 2.0 token is for.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-8707", branch: "main")`
- `.product(name: "IETF RFC 8707", package: "ietf-rfc-8707")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 8707` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_8707

- `IETF.RFC.8707` (enum)
- `IETF.RFC.8707.Authorization` (enum)
- `IETF.RFC.8707.Resource` (struct)
- `IETF.RFC.8707.Token` (enum)

## Notice

The notices of third-party material are in [NOTICE.md](NOTICE.md).
