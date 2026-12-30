public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum AppsV1DeploymentDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case appsV1Deployment(Kubernetes.AppsV1Deployment)
        case other(JSON)
    }
}

extension Kubernetes.AppsV1DeploymentDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Deployment") { return .appsV1Deployment(try Kubernetes.AppsV1Deployment.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .appsV1Deployment(let value): try Kubernetes.AppsV1Deployment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
