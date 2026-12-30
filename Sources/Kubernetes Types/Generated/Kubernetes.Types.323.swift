import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodeAffinity: Hashable, Sendable, JSON.Coded {
        @Named("preferredDuringSchedulingIgnoredDuringExecution")
        public var preferredDuringSchedulingIgnoredDuringExecution: [Kubernetes.CoreV1PreferredSchedulingTerm]?
        @Named("requiredDuringSchedulingIgnoredDuringExecution")
        public var requiredDuringSchedulingIgnoredDuringExecution: Kubernetes.CoreV1NodeSelector?

        public init(
            preferredDuringSchedulingIgnoredDuringExecution: [Kubernetes.CoreV1PreferredSchedulingTerm]? = nil,
            requiredDuringSchedulingIgnoredDuringExecution: Kubernetes.CoreV1NodeSelector? = nil
        ) {
            self.preferredDuringSchedulingIgnoredDuringExecution = preferredDuringSchedulingIgnoredDuringExecution
            self.requiredDuringSchedulingIgnoredDuringExecution = requiredDuringSchedulingIgnoredDuringExecution
        }
    }
}
