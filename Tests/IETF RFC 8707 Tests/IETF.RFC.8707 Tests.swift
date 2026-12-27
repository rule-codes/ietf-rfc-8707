import IETF_RFC_8707
import Testing

enum `IETF.RFC.8707 Tests` {}

extension `IETF.RFC.8707 Tests` {
    @Suite struct `RFC Example` {}
    @Suite struct Unit {}
    @Suite struct `Edge Case` {}
}

extension `IETF.RFC.8707 Tests` {

    typealias Resource = IETF.RFC.`8707`.Resource

    static func uri(_ string: String) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
        try IETF.RFC.`3986`.URI(string)
    }
}

extension `IETF.RFC.8707 Tests`.`RFC Example` {

    @Test
    func `2.1 the authorization request names two resources`() throws {
        let request = try IETF.RFC.`6749`.Authorization.Request(
            query: "response_type=code&client_id=s6BhdRkqt3"
                + "&state=tNwzQ87pC6llebpmac_IDeeq-mCR2wLDYljHUZUAWuI"
                + "&redirect_uri=https%3A%2F%2Fclient.example.org%2Fcb&scope=calendar%20contacts"
                + "&resource=https%3A%2F%2Fcal.example.com%2F&resource=https%3A%2F%2Fcontacts.example.com%2F"
        )
        #expect(try IETF.RFC.`8707`.Authorization.resources(in: request).map(\.uri.value) == ["https://cal.example.com/", "https://contacts.example.com/"])
    }

    @Test
    func `2.2 the token request names one resource`() throws {
        let request = try IETF.RFC.`6749`.Token.Request(
            body: "grant_type=authorization_code&redirect_uri=https%3A%2F%2Fclient.example.org%2Fcb"
                + "&code=10esc29BWC2qZB0acc9v8zAv9ltc2pko105tQauZ&resource=https%3A%2F%2Fcal.example.com%2F"
        )
        #expect(try IETF.RFC.`8707`.Token.resources(in: request).map(\.uri.value) == ["https://cal.example.com/"])
    }
}

extension `IETF.RFC.8707 Tests`.Unit {

    @Test
    func `2 resources are written after the RFC 6749 parameters and before the other extensions`() throws {
        let request = try IETF.RFC.`8707`.Authorization.request(
            clientID: .init("s6BhdRkqt3"),
            resources: [
                .init("https://cal.example.com/"),
                .init("https://contacts.example.com/"),
            ],
            extensions: [.init(name: "prompt", value: "none")]
        )
        #expect(
            request.query
                == "response_type=code&client_id=s6BhdRkqt3"
                + "&resource=https%3A%2F%2Fcal.example.com%2F&resource=https%3A%2F%2Fcontacts.example.com%2F"
                + "&prompt=none"
        )
        #expect(try IETF.RFC.`6749`.Authorization.Request(query: request.query) == request)
    }

    @Test
    func `2 the token request reads back to an equal request`() throws {
        let request = try IETF.RFC.`8707`.Token.request(
            code: .init("10esc29BWC2qZB0acc9v8zAv9ltc2pko105tQauZ"),
            resources: [.init("https://cal.example.com/")]
        )
        let read = try IETF.RFC.`6749`.Token.Request(body: request.body)
        #expect(read == request)
        #expect(try IETF.RFC.`8707`.Token.resources(in: read) == [.init("https://cal.example.com/")])
    }

    @Test
    func `2 a resource is described by the text of its URI`() throws {
        let resource = try IETF.RFC.`8707`.Resource("https://cal.example.com/")
        #expect(resource.description == "https://cal.example.com/")
    }

    @Test
    func `2 a request without resources has none`() throws {
        let request = try IETF.RFC.`6749`.Authorization.Request(query: "response_type=code&client_id=c")
        #expect(try IETF.RFC.`8707`.Authorization.resources(in: request).isEmpty)
    }
}

extension `IETF.RFC.8707 Tests`.`Edge Case` {

    @Test
    func `2 a relative resource is refused`() {
        #expect(throws: IETF.RFC.`6749`.Error.invalidParameter("resource", reason: "must be an absolute URI")) {
            try `IETF.RFC.8707 Tests`.Resource("/api")
        }
    }

    @Test
    func `2 a resource with a fragment is refused`() {
        #expect(throws: IETF.RFC.`6749`.Error.invalidParameter("resource", reason: "must not include a fragment")) {
            try `IETF.RFC.8707 Tests`.Resource("https://api.example.com/#part")
        }
    }

    @Test
    func `2 a resource that is no URI is refused with the reason of RFC 3986`() throws {
        let text = "https://api example"
        let reason = try #require(throws: IETF.RFC.`3986`.Error.self) { try `IETF.RFC.8707 Tests`.uri(text) }
        #expect(throws: IETF.RFC.`6749`.Error.invalidParameter("resource", reason: "\(reason)")) {
            try `IETF.RFC.8707 Tests`.Resource(text)
        }
    }

    @Test
    func `2 a request with a relative resource is refused when read`() throws {
        let request = try IETF.RFC.`6749`.Token.Request(
            body: "grant_type=authorization_code&code=abc&resource=%2Fapi"
        )
        #expect(throws: IETF.RFC.`6749`.Error.invalidParameter("resource", reason: "must be an absolute URI")) {
            try IETF.RFC.`8707`.Token.resources(in: request)
        }
    }

    @Test
    func `2 an extension named resource is refused when the initializer writes resources`() {
        #expect(throws: IETF.RFC.`6749`.Error.repeatedParameter("resource")) {
            try IETF.RFC.`8707`.Authorization.request(
                clientID: .init("c"),
                resources: [],
                extensions: [.init(name: "resource", value: "https://api.example.com/")]
            )
        }
    }
}
