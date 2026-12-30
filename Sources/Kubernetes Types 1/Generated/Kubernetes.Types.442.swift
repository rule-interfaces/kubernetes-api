import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1CgroupOptions: Hashable, Sendable, JSON.Coded {
        @Named("mountMode")
        public var mountMode: String?

        public init(mountMode: String? = nil) {
            self.mountMode = mountMode
        }
    }
}
