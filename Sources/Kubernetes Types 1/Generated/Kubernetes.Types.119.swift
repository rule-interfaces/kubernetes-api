public import Coder
import Coder_Macros
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1ManagedFieldsEntry: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        @Named("fieldsType")
        public var fieldsType: String?
        @Named("fieldsV1")
        public var fieldsV1: JSON?
        public var manager: String?
        public var operation: String?
        public var subresource: String?
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            apiVersion: String? = nil,
            fieldsType: String? = nil,
            fieldsV1: JSON? = nil,
            manager: String? = nil,
            operation: String? = nil,
            subresource: String? = nil,
            time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.apiVersion = apiVersion
            self.fieldsType = fieldsType
            self.fieldsV1 = fieldsV1
            self.manager = manager
            self.operation = operation
            self.subresource = subresource
            self.time = time
        }
    }
}
