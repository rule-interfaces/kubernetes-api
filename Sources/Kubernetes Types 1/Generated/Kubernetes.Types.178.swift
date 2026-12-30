import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1LocalVolumeSource: Hashable, Sendable, JSON.Coded {
        public var path: String
        @Named("fsType")
        public var fsType: String?

        public init(path: String, fsType: String? = nil) {
            self.path = path
            self.fsType = fsType
        }
    }
}
