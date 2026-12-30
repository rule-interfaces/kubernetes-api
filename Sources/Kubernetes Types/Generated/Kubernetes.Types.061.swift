public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum AdmissionregistrationV1ValidatingAdmissionPolicyBindingDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case admissionregistrationV1ValidatingAdmissionPolicyBinding(Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding)
        case other(JSON)
    }
}

extension Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("ValidatingAdmissionPolicyBinding") {
                    return .admissionregistrationV1ValidatingAdmissionPolicyBinding(try Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .admissionregistrationV1ValidatingAdmissionPolicyBinding(let value): try Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
