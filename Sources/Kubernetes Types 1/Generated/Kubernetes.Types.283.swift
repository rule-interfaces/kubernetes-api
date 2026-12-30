import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1alpha3WorkloadReference: Hashable, Sendable, JSON.Coded {
        @Named("templateName")
        public var templateName: String
        @Named("workloadName")
        public var workloadName: String

        public init(templateName: String, workloadName: String) {
            self.templateName = templateName
            self.workloadName = workloadName
        }
    }
}
