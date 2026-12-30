public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum ApiextensionsV1CustomResourceDefinitionDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case apiextensionsV1CustomResourceDefinition(Kubernetes.ApiextensionsV1CustomResourceDefinition)
        case other(JSON)
    }
}

extension Kubernetes.ApiextensionsV1CustomResourceDefinitionDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("CustomResourceDefinition") {
                    return .apiextensionsV1CustomResourceDefinition(try Kubernetes.ApiextensionsV1CustomResourceDefinition.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .apiextensionsV1CustomResourceDefinition(let value): try Kubernetes.ApiextensionsV1CustomResourceDefinition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
