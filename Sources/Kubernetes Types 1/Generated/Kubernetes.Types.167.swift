import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1AzureFilePersistentVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("secretName")
        public var secretName: String
        @Named("shareName")
        public var shareName: String
        @Named("readOnly")
        public var readOnly: Bool?
        @Named("secretNamespace")
        public var secretNamespace: String?

        public init(secretName: String, shareName: String, readOnly: Bool? = nil, secretNamespace: String? = nil) {
            self.secretName = secretName
            self.shareName = shareName
            self.readOnly = readOnly
            self.secretNamespace = secretNamespace
        }
    }
}
