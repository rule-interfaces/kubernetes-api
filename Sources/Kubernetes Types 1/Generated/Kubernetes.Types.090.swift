import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1IPAddressSpec: Hashable, Sendable, JSON.Coded {
        @Named("parentRef")
        public var parentRef: Kubernetes.NetworkingV1ParentReference

        public init(parentRef: Kubernetes.NetworkingV1ParentReference) {
            self.parentRef = parentRef
        }
    }
}

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1ServiceCIDRSpec: Hashable, Sendable, JSON.Coded {
        public var cidrs: [String]?

        public init(cidrs: [String]? = nil) {
            self.cidrs = cidrs
        }
    }
}
