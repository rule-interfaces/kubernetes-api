import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1AzureFileVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("secretName")
        public var secretName: String
        @Named("shareName")
        public var shareName: String
        @Named("readOnly")
        public var readOnly: Bool?

        public init(secretName: String, shareName: String, readOnly: Bool? = nil) {
            self.secretName = secretName
            self.shareName = shareName
            self.readOnly = readOnly
        }
    }
}
