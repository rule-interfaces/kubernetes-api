public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum CertificatesV1CertificateSigningRequestDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case certificatesV1CertificateSigningRequest(Kubernetes.CertificatesV1CertificateSigningRequest)
        case other(JSON)
    }
}

extension Kubernetes.CertificatesV1CertificateSigningRequestDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("CertificateSigningRequest") {
                    return .certificatesV1CertificateSigningRequest(try Kubernetes.CertificatesV1CertificateSigningRequest.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .certificatesV1CertificateSigningRequest(let value): try Kubernetes.CertificatesV1CertificateSigningRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
