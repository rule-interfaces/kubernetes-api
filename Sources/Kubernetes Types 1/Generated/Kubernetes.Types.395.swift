import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowcontrolV1Subject: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var group: Kubernetes.FlowcontrolV1GroupSubject?
        @Named("serviceAccount")
        public var serviceAccount: Kubernetes.FlowcontrolV1ServiceAccountSubject?
        public var user: Kubernetes.FlowcontrolV1UserSubject?

        public init(
            kind: String,
            group: Kubernetes.FlowcontrolV1GroupSubject? = nil,
            serviceAccount: Kubernetes.FlowcontrolV1ServiceAccountSubject? = nil,
            user: Kubernetes.FlowcontrolV1UserSubject? = nil
        ) {
            self.kind = kind
            self.group = group
            self.serviceAccount = serviceAccount
            self.user = user
        }
    }
}
