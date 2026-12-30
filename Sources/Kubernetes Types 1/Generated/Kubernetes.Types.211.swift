import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1beta1ParamRef: Hashable, Sendable, JSON.Coded {
        @Named("parameterNotFoundAction")
        public var parameterNotFoundAction: String
        public var name: String?
        public var namespace: String?
        public var selector: Kubernetes.MetaV1LabelSelector?

        public init(parameterNotFoundAction: String, name: String? = nil, namespace: String? = nil, selector: Kubernetes.MetaV1LabelSelector? = nil) {
            self.parameterNotFoundAction = parameterNotFoundAction
            self.name = name
            self.namespace = namespace
            self.selector = selector
        }
    }
}
