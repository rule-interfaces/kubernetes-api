public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum StorageV1CSIStorageCapacityDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case storageV1CsiStorageCapacity(Kubernetes.StorageV1CSIStorageCapacity)
        case other(JSON)
    }
}

extension Kubernetes.StorageV1CSIStorageCapacityDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("CSIStorageCapacity") { return .storageV1CsiStorageCapacity(try Kubernetes.StorageV1CSIStorageCapacity.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .storageV1CsiStorageCapacity(let value): try Kubernetes.StorageV1CSIStorageCapacity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
