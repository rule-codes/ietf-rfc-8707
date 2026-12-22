# ietf-rfc-8707

Use this package when an OAuth 2.0 client names the protected resources it wants a token for, or when a server reads them. Make an `IETF.RFC.`8707`.Resource` from an absolute URI; send it with `IETF.RFC.`8707`.Authorization.request(resources:)` or `IETF.RFC.`8707`.Token.request(resources:)`. A server reads them back with `IETF.RFC.`8707`.Authorization.resources(in:)` or `IETF.RFC.`8707`.Token.resources(in:)`. To combine resources with other extensions, such as PKCE of ietf-rfc-7636, pass each resource's `parameter` in `extensions`. Malformed input throws `IETF.RFC.`6749`.Error`. The package makes no HTTP requests; the authorization code grant itself is ietf-rfc-6749.

Class: standard.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-8707", branch: "main")`
- `.product(name: "IETF RFC 8707", package: "ietf-rfc-8707")`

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
- `IETF.RFC.8707.Resource` (struct)

## Laws

- A resource is an absolute URI without a fragment (section 2). A relative URI or a fragment is refused as `invalidParameter`. A query is kept; the RFC advises against it but allows it.
- A request may name any number of resources. They are written as `resource` parameters after the RFC 6749 parameters and before the other `extensions`, in the order given, and read back in that order.
- An extension named `resource` is refused as `repeatedParameter` when the initializer already writes resources.
- A request without `resource` has no resources.
- Writing a request and reading it back gives an equal request, with the same resources.
