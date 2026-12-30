import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchV1JobSpec: Hashable, Sendable, JSON.Coded {
        public var template: Kubernetes.CoreV1PodTemplateSpec
        @Named("activeDeadlineSeconds")
        public var activeDeadlineSeconds: Int64?
        @Named("backoffLimit")
        public var backoffLimit: Int32?
        @Named("backoffLimitPerIndex")
        public var backoffLimitPerIndex: Int32?
        @Named("completionMode")
        public var completionMode: String?
        public var completions: Int32?
        @Named("managedBy")
        public var managedBy: String?
        @Named("manualSelector")
        public var manualSelector: Bool?
        @Named("maxFailedIndexes")
        public var maxFailedIndexes: Int32?
        public var parallelism: Int32?
        @Named("podFailurePolicy")
        public var podFailurePolicy: Kubernetes.BatchV1PodFailurePolicy?
        @Named("podReplacementPolicy")
        public var podReplacementPolicy: String?
        public var scheduling: Kubernetes.BatchV1JobSchedulingConfiguration?
        public var selector: Kubernetes.MetaV1LabelSelector?
        @Named("successPolicy")
        public var successPolicy: Kubernetes.BatchV1SuccessPolicy?
        public var suspend: Bool?
        @Named("ttlSecondsAfterFinished")
        public var ttlSecondsAfterFinished: Int32?

        @inline(never)
        public init(
            template: Kubernetes.CoreV1PodTemplateSpec,
            activeDeadlineSeconds: Int64? = nil,
            backoffLimit: Int32? = nil,
            backoffLimitPerIndex: Int32? = nil,
            completionMode: String? = nil,
            completions: Int32? = nil,
            managedBy: String? = nil,
            manualSelector: Bool? = nil,
            maxFailedIndexes: Int32? = nil,
            parallelism: Int32? = nil,
            podFailurePolicy: Kubernetes.BatchV1PodFailurePolicy? = nil,
            podReplacementPolicy: String? = nil,
            scheduling: Kubernetes.BatchV1JobSchedulingConfiguration? = nil,
            selector: Kubernetes.MetaV1LabelSelector? = nil,
            successPolicy: Kubernetes.BatchV1SuccessPolicy? = nil,
            suspend: Bool? = nil,
            ttlSecondsAfterFinished: Int32? = nil
        ) {
            self.template = template
            self.activeDeadlineSeconds = activeDeadlineSeconds
            self.backoffLimit = backoffLimit
            self.backoffLimitPerIndex = backoffLimitPerIndex
            self.completionMode = completionMode
            self.completions = completions
            self.managedBy = managedBy
            self.manualSelector = manualSelector
            self.maxFailedIndexes = maxFailedIndexes
            self.parallelism = parallelism
            self.podFailurePolicy = podFailurePolicy
            self.podReplacementPolicy = podReplacementPolicy
            self.scheduling = scheduling
            self.selector = selector
            self.successPolicy = successPolicy
            self.suspend = suspend
            self.ttlSecondsAfterFinished = ttlSecondsAfterFinished
        }
    }
}
