import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ModifyVolumeStatus: Hashable, Sendable, JSON.Coded {
        public var status: String?
        @Named("targetVolumeAttributesClassName")
        public var targetVolumeAttributesClassName: String?

        public init(status: String? = nil, targetVolumeAttributesClassName: String? = nil) {
            self.status = status
            self.targetVolumeAttributesClassName = targetVolumeAttributesClassName
        }
    }
}
