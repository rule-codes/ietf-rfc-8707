public import IETF_RFC_6749

extension IETF.RFC.`6749`.Authorization.Request {

    public init(
        clientID: IETF.RFC.`6749`.Client.Identifier,
        redirectURI: IETF.RFC.`3986`.URI? = nil,
        scope: IETF.RFC.`6749`.Scope? = nil,
        state: IETF.RFC.`6749`.State? = nil,
        resources: [IETF.RFC.`8707`.Resource],
        extensions: [IETF.RFC.`6749`.Parameter] = []
    ) throws(IETF.RFC.`6749`.Error) {
        try self.init(
            clientID: clientID,
            redirectURI: redirectURI,
            scope: scope,
            state: state,
            extensions: IETF.RFC.`8707`.Resource.parameters(resources, before: extensions)
        )
    }

    public var resources: [IETF.RFC.`8707`.Resource] {
        get throws(IETF.RFC.`6749`.Error) {
            try IETF.RFC.`8707`.Resource.resources(in: extensions)
        }
    }
}
