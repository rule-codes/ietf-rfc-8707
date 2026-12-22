public import IETF_RFC_6749

extension IETF.RFC.`8707` {

    @frozen public enum Authorization {}
}

extension IETF.RFC.`8707`.Authorization {

    public static func request(
        clientID: IETF.RFC.`6749`.Client.Identifier,
        redirectURI: IETF.RFC.`3986`.URI? = nil,
        scope: IETF.RFC.`6749`.Scope? = nil,
        state: IETF.RFC.`6749`.State? = nil,
        resources: [IETF.RFC.`8707`.Resource],
        extensions: [IETF.RFC.`6749`.Parameter] = []
    ) throws(IETF.RFC.`6749`.Error) -> IETF.RFC.`6749`.Authorization.Request {
        try IETF.RFC.`6749`.Authorization.Request(
            clientID: clientID,
            redirectURI: redirectURI,
            scope: scope,
            state: state,
            extensions: IETF.RFC.`8707`.Resource.parameters(resources, before: extensions)
        )
    }

    public static func resources(
        in request: IETF.RFC.`6749`.Authorization.Request
    ) throws(IETF.RFC.`6749`.Error) -> [IETF.RFC.`8707`.Resource] {
        try IETF.RFC.`8707`.Resource.resources(in: request.extensions)
    }
}
