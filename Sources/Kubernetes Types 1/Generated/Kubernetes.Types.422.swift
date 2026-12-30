import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1alpha3CompositeGangSchedulingPolicy: Hashable, Sendable, JSON.Coded {
        @Named("minGroupCount")
        public var minGroupCount: Int32

        public init(minGroupCount: Int32) {
            self.minGroupCount = minGroupCount
        }
    }
}
