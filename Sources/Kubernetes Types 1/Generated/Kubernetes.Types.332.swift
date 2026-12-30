import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1EmptyDirVolumeSource: Hashable, Sendable, JSON.Coded {
        public var medium: String?
        public var mode: Int32?
        @Named("sizeLimit")
        public var sizeLimit: String?

        public init(medium: String? = nil, mode: Int32? = nil, sizeLimit: String? = nil) {
            self.medium = medium
            self.mode = mode
            self.sizeLimit = sizeLimit
        }
    }
}
