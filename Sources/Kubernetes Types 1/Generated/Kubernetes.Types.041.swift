import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiregistrationV1APIServiceSpec: Hashable, Sendable, JSON.Coded {
        @Named("groupPriorityMinimum")
        public var groupPriorityMinimum: Int32
        @Named("versionPriority")
        public var versionPriority: Int32
        @Named("caBundle")
        public var caBundle: IETF.RFC.`4648`.Base64.Bytes?
        public var group: String?
        @Named("insecureSkipTLSVerify")
        public var insecureSkipTlsVerify: Bool?
        public var service: Kubernetes.ApiregistrationV1ServiceReference?
        public var version: String?

        public init(
            groupPriorityMinimum: Int32,
            versionPriority: Int32,
            caBundle: IETF.RFC.`4648`.Base64.Bytes? = nil,
            group: String? = nil,
            insecureSkipTlsVerify: Bool? = nil,
            service: Kubernetes.ApiregistrationV1ServiceReference? = nil,
            version: String? = nil
        ) {
            self.groupPriorityMinimum = groupPriorityMinimum
            self.versionPriority = versionPriority
            self.caBundle = caBundle
            self.group = group
            self.insecureSkipTlsVerify = insecureSkipTlsVerify
            self.service = service
            self.version = version
        }
    }
}
