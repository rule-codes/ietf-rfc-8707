public import IETF_RFC_6749

extension IETF.RFC.`8707` {

    @frozen public enum Token {}
}

extension IETF.RFC.`8707`.Token {

    public static func request(
        code: IETF.RFC.`6749`.Authorization.Code,
        redirectURI: IETF.RFC.`3986`.URI? = nil,
        clientID: IETF.RFC.`6749`.Client.Identifier? = nil,
        resources: [IETF.RFC.`8707`.Resource],
        extensions: [IETF.RFC.`6749`.Parameter] = []
    ) throws(IETF.RFC.`6749`.Error) -> IETF.RFC.`6749`.Token.Request {
        try IETF.RFC.`6749`.Token.Request(
            code: code,
            redirectURI: redirectURI,
            clientID: clientID,
            extensions: IETF.RFC.`8707`.Resource.parameters(resources, before: extensions)
        )
    }

    public static func resources(
        in request: IETF.RFC.`6749`.Token.Request
    ) throws(IETF.RFC.`6749`.Error) -> [IETF.RFC.`8707`.Resource] {
        try IETF.RFC.`8707`.Resource.resources(in: request.extensions)
    }
}
