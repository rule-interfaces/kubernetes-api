import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodeRuntimeHandlerFeatures: Hashable, Sendable, JSON.Coded {
        @Named("cgroupNamespaces")
        public var cgroupNamespaces: Bool?
        @Named("recursiveReadOnlyMounts")
        public var recursiveReadOnlyMounts: Bool?
        @Named("userNamespaces")
        public var userNamespaces: Bool?

        public init(cgroupNamespaces: Bool? = nil, recursiveReadOnlyMounts: Bool? = nil, userNamespaces: Bool? = nil) {
            self.cgroupNamespaces = cgroupNamespaces
            self.recursiveReadOnlyMounts = recursiveReadOnlyMounts
            self.userNamespaces = userNamespaces
        }
    }
}
