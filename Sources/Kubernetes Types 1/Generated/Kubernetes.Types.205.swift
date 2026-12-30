import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1alpha1ParamRef: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var namespace: String?
        @Named("parameterNotFoundAction")
        public var parameterNotFoundAction: String?
        public var selector: Kubernetes.MetaV1LabelSelector?

        public init(name: String? = nil, namespace: String? = nil, parameterNotFoundAction: String? = nil, selector: Kubernetes.MetaV1LabelSelector? = nil) {
            self.name = name
            self.namespace = namespace
            self.parameterNotFoundAction = parameterNotFoundAction
            self.selector = selector
        }
    }
}
