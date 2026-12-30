public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum ApiserverinternalV1alpha1StorageVersionDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case apiserverinternalV1alpha1StorageVersion(Kubernetes.ApiserverinternalV1alpha1StorageVersion)
        case other(JSON)
    }
}

extension Kubernetes.ApiserverinternalV1alpha1StorageVersionDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("StorageVersion") {
                    return .apiserverinternalV1alpha1StorageVersion(try Kubernetes.ApiserverinternalV1alpha1StorageVersion.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .apiserverinternalV1alpha1StorageVersion(let value): try Kubernetes.ApiserverinternalV1alpha1StorageVersion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
