import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1FlockerVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("datasetName")
        public var datasetName: String?
        @Named("datasetUUID")
        public var datasetUuid: String?

        public init(datasetName: String? = nil, datasetUuid: String? = nil) {
            self.datasetName = datasetName
            self.datasetUuid = datasetUuid
        }
    }
}
