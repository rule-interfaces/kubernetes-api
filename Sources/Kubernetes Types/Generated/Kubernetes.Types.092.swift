import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1DaemonSetSpec: Hashable, Sendable, JSON.Coded {
        public var selector: Kubernetes.MetaV1LabelSelector
        public var template: Kubernetes.CoreV1PodTemplateSpec
        @Named("minReadySeconds")
        public var minReadySeconds: Int32?
        @Named("revisionHistoryLimit")
        public var revisionHistoryLimit: Int32?
        @Named("updateStrategy")
        public var updateStrategy: Kubernetes.AppsV1DaemonSetUpdateStrategy?

        @inline(never)
        public init(
            selector: Kubernetes.MetaV1LabelSelector,
            template: Kubernetes.CoreV1PodTemplateSpec,
            minReadySeconds: Int32? = nil,
            revisionHistoryLimit: Int32? = nil,
            updateStrategy: Kubernetes.AppsV1DaemonSetUpdateStrategy? = nil
        ) {
            self.selector = selector
            self.template = template
            self.minReadySeconds = minReadySeconds
            self.revisionHistoryLimit = revisionHistoryLimit
            self.updateStrategy = updateStrategy
        }
    }
}
