public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum CertificatesV1beta1PodCertificateRequestDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case certificatesV1beta1PodCertificateRequest(Kubernetes.CertificatesV1beta1PodCertificateRequest)
        case other(JSON)
    }
}

extension Kubernetes.CertificatesV1beta1PodCertificateRequestDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("PodCertificateRequest") {
                    return .certificatesV1beta1PodCertificateRequest(try Kubernetes.CertificatesV1beta1PodCertificateRequest.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .certificatesV1beta1PodCertificateRequest(let value): try Kubernetes.CertificatesV1beta1PodCertificateRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
