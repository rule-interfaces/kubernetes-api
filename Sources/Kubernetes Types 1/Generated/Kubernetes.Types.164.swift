import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1AttachedVolume: Hashable, Sendable, JSON.Coded {
        @Named("devicePath")
        public var devicePath: String
        public var name: String

        public init(devicePath: String, name: String) {
            self.devicePath = devicePath
            self.name = name
        }
    }
}
