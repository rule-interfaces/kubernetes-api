public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum ApiregistrationV1APIServiceDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case apiregistrationV1ApiService(Kubernetes.ApiregistrationV1APIService)
        case other(JSON)
    }
}

extension Kubernetes.ApiregistrationV1APIServiceDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("APIService") { return .apiregistrationV1ApiService(try Kubernetes.ApiregistrationV1APIService.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .apiregistrationV1ApiService(let value): try Kubernetes.ApiregistrationV1APIService.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
