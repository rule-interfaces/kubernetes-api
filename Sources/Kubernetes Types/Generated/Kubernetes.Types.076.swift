public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum AdmissionregistrationV1beta1MutatingAdmissionPolicyDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case admissionregistrationV1beta1MutatingAdmissionPolicy(Kubernetes.AdmissionregistrationV1beta1MutatingAdmissionPolicy)
        case other(JSON)
    }
}

extension Kubernetes.AdmissionregistrationV1beta1MutatingAdmissionPolicyDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("MutatingAdmissionPolicy") {
                    return .admissionregistrationV1beta1MutatingAdmissionPolicy(try Kubernetes.AdmissionregistrationV1beta1MutatingAdmissionPolicy.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .admissionregistrationV1beta1MutatingAdmissionPolicy(let value): try Kubernetes.AdmissionregistrationV1beta1MutatingAdmissionPolicy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
