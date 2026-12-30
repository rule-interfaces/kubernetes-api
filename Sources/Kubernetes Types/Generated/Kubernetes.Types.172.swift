public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum NetworkingV1IPAddressDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case networkingV1IpAddress(Kubernetes.NetworkingV1IPAddress)
        case other(JSON)
    }
}

extension Kubernetes.NetworkingV1IPAddressDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("IPAddress") { return .networkingV1IpAddress(try Kubernetes.NetworkingV1IPAddress.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .networkingV1IpAddress(let value): try Kubernetes.NetworkingV1IPAddress.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
