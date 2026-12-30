public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum CertificatesV1beta1ClusterTrustBundleDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case certificatesV1beta1ClusterTrustBundle(Kubernetes.CertificatesV1beta1ClusterTrustBundle)
        case other(JSON)
    }
}

extension Kubernetes.CertificatesV1beta1ClusterTrustBundleDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("ClusterTrustBundle") {
                    return .certificatesV1beta1ClusterTrustBundle(try Kubernetes.CertificatesV1beta1ClusterTrustBundle.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .certificatesV1beta1ClusterTrustBundle(let value): try Kubernetes.CertificatesV1beta1ClusterTrustBundle.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
