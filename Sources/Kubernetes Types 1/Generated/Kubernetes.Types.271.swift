public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1alpha3DeviceTaint: Hashable, Sendable, JSON.Coded {
        public var effect: String
        public var key: String
        @Named("timeAdded")
        public var timeAdded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: String?

        public init(effect: String, key: String, timeAdded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: String? = nil) {
            self.effect = effect
            self.key = key
            self.timeAdded = timeAdded
            self.value = value
        }
    }
}
