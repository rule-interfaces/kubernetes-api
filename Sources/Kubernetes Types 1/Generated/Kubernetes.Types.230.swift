import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1ResourceAttributes: Hashable, Sendable, JSON.Coded {
        @Named("fieldSelector")
        public var fieldSelector: Kubernetes.AuthorizationV1FieldSelectorAttributes?
        public var group: String?
        @Named("labelSelector")
        public var labelSelector: Kubernetes.AuthorizationV1LabelSelectorAttributes?
        public var name: String?
        public var namespace: String?
        public var resource: String?
        public var subresource: String?
        public var verb: String?
        public var version: String?

        public init(
            fieldSelector: Kubernetes.AuthorizationV1FieldSelectorAttributes? = nil,
            group: String? = nil,
            labelSelector: Kubernetes.AuthorizationV1LabelSelectorAttributes? = nil,
            name: String? = nil,
            namespace: String? = nil,
            resource: String? = nil,
            subresource: String? = nil,
            verb: String? = nil,
            version: String? = nil
        ) {
            self.fieldSelector = fieldSelector
            self.group = group
            self.labelSelector = labelSelector
            self.name = name
            self.namespace = namespace
            self.resource = resource
            self.subresource = subresource
            self.verb = verb
            self.version = version
        }
    }
}
