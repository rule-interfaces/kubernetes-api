public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum DiscoveryV1EndpointSliceDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case discoveryV1EndpointSlice(Kubernetes.DiscoveryV1EndpointSlice)
        case other(JSON)
    }
}

extension Kubernetes.DiscoveryV1EndpointSliceDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("EndpointSlice") { return .discoveryV1EndpointSlice(try Kubernetes.DiscoveryV1EndpointSlice.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .discoveryV1EndpointSlice(let value): try Kubernetes.DiscoveryV1EndpointSlice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
