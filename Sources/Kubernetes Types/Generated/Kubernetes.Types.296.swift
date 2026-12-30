public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1VolumeNodeAffinity: Hashable, Sendable, JSON.Coded {
        public var required: Kubernetes.CoreV1NodeSelector

        public init(required: Kubernetes.CoreV1NodeSelector) {
            self.required = required
        }
    }
}
