import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1WebhookClientConfig: Hashable, Sendable, JSON.Coded {
        @Named("caBundle")
        public var caBundle: IETF.RFC.`4648`.Base64.Bytes?
        public var service: Kubernetes.AdmissionregistrationV1ServiceReference?
        public var url: String?

        public init(caBundle: IETF.RFC.`4648`.Base64.Bytes? = nil, service: Kubernetes.AdmissionregistrationV1ServiceReference? = nil, url: String? = nil) {
            self.caBundle = caBundle
            self.service = service
            self.url = url
        }
    }
}
