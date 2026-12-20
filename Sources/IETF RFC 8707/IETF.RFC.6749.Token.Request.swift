public import IETF_RFC_6749

extension IETF.RFC.`6749`.Token.Request {

    public init(
        code: IETF.RFC.`6749`.Authorization.Code,
        redirectURI: IETF.RFC.`3986`.URI? = nil,
        clientID: IETF.RFC.`6749`.Client.Identifier? = nil,
        resources: [IETF.RFC.`8707`.Resource],
        extensions: [IETF.RFC.`6749`.Parameter] = []
    ) throws(IETF.RFC.`6749`.Error) {
        try self.init(
            code: code,
            redirectURI: redirectURI,
            clientID: clientID,
            extensions: IETF.RFC.`8707`.Resource.parameters(resources, before: extensions)
        )
    }

    public var resources: [IETF.RFC.`8707`.Resource] {
        get throws(IETF.RFC.`6749`.Error) {
            try IETF.RFC.`8707`.Resource.resources(in: extensions)
        }
    }
}
