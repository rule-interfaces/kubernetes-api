import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1StatefulSetPersistentVolumeClaimRetentionPolicy: Hashable, Sendable, JSON.Coded {
        @Named("whenDeleted")
        public var whenDeleted: String?
        @Named("whenScaled")
        public var whenScaled: String?

        public init(whenDeleted: String? = nil, whenScaled: String? = nil) {
            self.whenDeleted = whenDeleted
            self.whenScaled = whenScaled
        }
    }
}
