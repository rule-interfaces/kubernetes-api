public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1DownwardAPIProjection: Hashable, Sendable, JSON.Coded {
        public var items: [Kubernetes.CoreV1DownwardAPIVolumeFile]?

        public init(items: [Kubernetes.CoreV1DownwardAPIVolumeFile]? = nil) {
            self.items = items
        }
    }
}
