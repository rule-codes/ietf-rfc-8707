public import IETF_RFC_6749

extension IETF.RFC.`8707` {

    @frozen public struct Resource: Hashable, Sendable {

        public let uri: IETF.RFC.`3986`.URI

        public init(_ uri: IETF.RFC.`3986`.URI) throws(IETF.RFC.`6749`.Error) {
            guard uri.scheme != nil else {
                throw .invalidParameter(Self.parameter, reason: "must be an absolute URI")
            }
            guard uri.fragment == nil else {
                throw .invalidParameter(Self.parameter, reason: "must not include a fragment")
            }
            self.uri = uri
        }
    }
}

extension IETF.RFC.`8707`.Resource {

    public static let parameter = "resource"

    public init(_ value: String) throws(IETF.RFC.`6749`.Error) {
        let uri: IETF.RFC.`3986`.URI
        do throws(IETF.RFC.`3986`.Error) {
            uri = try IETF.RFC.`3986`.URI(value)
        } catch {
            throw .invalidParameter(Self.parameter, reason: "\(error)")
        }
        try self.init(uri)
    }

    public var parameter: IETF.RFC.`6749`.Parameter {
        .init(name: Self.parameter, value: uri.value)
    }
}

extension IETF.RFC.`8707`.Resource {

    static func resources(
        in parameters: [IETF.RFC.`6749`.Parameter]
    ) throws(IETF.RFC.`6749`.Error) -> [Self] {
        try parameters
            .filter { parameter in parameter.name == Self.parameter }
            .map { parameter throws(IETF.RFC.`6749`.Error) in try Self(parameter.value) }
    }

    static func parameters(
        _ resources: [Self],
        before extensions: [IETF.RFC.`6749`.Parameter]
    ) throws(IETF.RFC.`6749`.Error) -> [IETF.RFC.`6749`.Parameter] {
        for parameter in extensions where parameter.name == Self.parameter {
            throw .repeatedParameter(parameter.name)
        }
        return resources.map(\.parameter) + extensions
    }
}

extension IETF.RFC.`8707`.Resource: CustomStringConvertible {
    public var description: String { uri.value }
}
