import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1DeploymentSpec: Hashable, Sendable, JSON.Coded {
        public var selector: Kubernetes.MetaV1LabelSelector
        public var template: Kubernetes.CoreV1PodTemplateSpec
        @Named("minReadySeconds")
        public var minReadySeconds: Int32?
        public var paused: Bool?
        @Named("progressDeadlineSeconds")
        public var progressDeadlineSeconds: Int32?
        public var replicas: Int32?
        @Named("revisionHistoryLimit")
        public var revisionHistoryLimit: Int32?
        public var scheduling: Kubernetes.AppsV1DeploymentSchedulingConfiguration?
        public var strategy: Kubernetes.AppsV1DeploymentStrategy?

        @inline(never)
        public init(
            selector: Kubernetes.MetaV1LabelSelector,
            template: Kubernetes.CoreV1PodTemplateSpec,
            minReadySeconds: Int32? = nil,
            paused: Bool? = nil,
            progressDeadlineSeconds: Int32? = nil,
            replicas: Int32? = nil,
            revisionHistoryLimit: Int32? = nil,
            scheduling: Kubernetes.AppsV1DeploymentSchedulingConfiguration? = nil,
            strategy: Kubernetes.AppsV1DeploymentStrategy? = nil
        ) {
            self.selector = selector
            self.template = template
            self.minReadySeconds = minReadySeconds
            self.paused = paused
            self.progressDeadlineSeconds = progressDeadlineSeconds
            self.replicas = replicas
            self.revisionHistoryLimit = revisionHistoryLimit
            self.scheduling = scheduling
            self.strategy = strategy
        }
    }
}
