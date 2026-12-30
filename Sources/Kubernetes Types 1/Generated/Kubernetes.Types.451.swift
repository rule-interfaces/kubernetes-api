public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1VolumeStatus: Hashable, Sendable, JSON.Coded {
        public var image: Kubernetes.CoreV1ImageVolumeStatus?

        public init(image: Kubernetes.CoreV1ImageVolumeStatus? = nil) {
            self.image = image
        }
    }
}
