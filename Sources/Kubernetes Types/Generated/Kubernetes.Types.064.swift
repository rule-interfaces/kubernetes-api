public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum AdmissionregistrationV1ValidatingWebhookConfigurationDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case admissionregistrationV1ValidatingWebhookConfiguration(Kubernetes.AdmissionregistrationV1ValidatingWebhookConfiguration)
        case other(JSON)
    }
}

extension Kubernetes.AdmissionregistrationV1ValidatingWebhookConfigurationDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("ValidatingWebhookConfiguration") {
                    return .admissionregistrationV1ValidatingWebhookConfiguration(try Kubernetes.AdmissionregistrationV1ValidatingWebhookConfiguration.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .admissionregistrationV1ValidatingWebhookConfiguration(let value): try Kubernetes.AdmissionregistrationV1ValidatingWebhookConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
