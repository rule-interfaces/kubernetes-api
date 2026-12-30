public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1GitRepoVolumeSource: Hashable, Sendable, JSON.Coded {
        public var repository: String
        public var directory: String?
        public var revision: String?

        public init(repository: String, directory: String? = nil, revision: String? = nil) {
            self.repository = repository
            self.directory = directory
            self.revision = revision
        }
    }
}
