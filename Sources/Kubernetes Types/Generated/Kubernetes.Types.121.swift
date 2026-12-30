import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchV1CronJobSpec: Hashable, Sendable, JSON.Coded {
        @Named("jobTemplate")
        public var jobTemplate: Kubernetes.BatchV1JobTemplateSpec
        public var schedule: String
        @Named("concurrencyPolicy")
        public var concurrencyPolicy: String?
        @Named("failedJobsHistoryLimit")
        public var failedJobsHistoryLimit: Int32?
        @Named("startingDeadlineSeconds")
        public var startingDeadlineSeconds: Int64?
        @Named("successfulJobsHistoryLimit")
        public var successfulJobsHistoryLimit: Int32?
        public var suspend: Bool?
        @Named("timeZone")
        public var timeZone: String?

        @inline(never)
        public init(
            jobTemplate: Kubernetes.BatchV1JobTemplateSpec,
            schedule: String,
            concurrencyPolicy: String? = nil,
            failedJobsHistoryLimit: Int32? = nil,
            startingDeadlineSeconds: Int64? = nil,
            successfulJobsHistoryLimit: Int32? = nil,
            suspend: Bool? = nil,
            timeZone: String? = nil
        ) {
            self.jobTemplate = jobTemplate
            self.schedule = schedule
            self.concurrencyPolicy = concurrencyPolicy
            self.failedJobsHistoryLimit = failedJobsHistoryLimit
            self.startingDeadlineSeconds = startingDeadlineSeconds
            self.successfulJobsHistoryLimit = successfulJobsHistoryLimit
            self.suspend = suspend
            self.timeZone = timeZone
        }
    }
}
