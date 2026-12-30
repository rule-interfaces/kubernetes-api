public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum StoragemigrationV1beta1StorageVersionMigrationDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case storagemigrationV1beta1StorageVersionMigration(Kubernetes.StoragemigrationV1beta1StorageVersionMigration)
        case other(JSON)
    }
}

extension Kubernetes.StoragemigrationV1beta1StorageVersionMigrationDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("StorageVersionMigration") {
                    return .storagemigrationV1beta1StorageVersionMigration(try Kubernetes.StoragemigrationV1beta1StorageVersionMigration.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .storagemigrationV1beta1StorageVersionMigration(let value): try Kubernetes.StoragemigrationV1beta1StorageVersionMigration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
