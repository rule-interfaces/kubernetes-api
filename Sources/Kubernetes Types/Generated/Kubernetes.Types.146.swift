public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventsV1Event: Hashable, Sendable, JSON.Coded {
        public var action: String?
        @Named("apiVersion")
        public var apiVersion: String?
        @Named("deprecatedCount")
        public var deprecatedCount: Int32?
        @Named("deprecatedFirstTimestamp")
        public var deprecatedFirstTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deprecatedLastTimestamp")
        public var deprecatedLastTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deprecatedSource")
        public var deprecatedSource: Kubernetes.CoreV1EventSource?
        @Named("eventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var note: String?
        public var reason: String?
        public var regarding: Kubernetes.CoreV1ObjectReference?
        public var related: Kubernetes.CoreV1ObjectReference?
        @Named("reportingController")
        public var reportingController: String?
        @Named("reportingInstance")
        public var reportingInstance: String?
        public var series: Kubernetes.EventsV1EventSeries?
        public var type: String?

        @inline(never)
        public init(
            action: String? = nil,
            apiVersion: String? = nil,
            deprecatedCount: Int32? = nil,
            deprecatedFirstTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deprecatedLastTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deprecatedSource: Kubernetes.CoreV1EventSource? = nil,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            note: String? = nil,
            reason: String? = nil,
            regarding: Kubernetes.CoreV1ObjectReference? = nil,
            related: Kubernetes.CoreV1ObjectReference? = nil,
            reportingController: String? = nil,
            reportingInstance: String? = nil,
            series: Kubernetes.EventsV1EventSeries? = nil,
            type: String? = nil
        ) {
            self.action = action
            self.apiVersion = apiVersion
            self.deprecatedCount = deprecatedCount
            self.deprecatedFirstTimestamp = deprecatedFirstTimestamp
            self.deprecatedLastTimestamp = deprecatedLastTimestamp
            self.deprecatedSource = deprecatedSource
            self.eventTime = eventTime
            self.kind = kind
            self.metadata = metadata
            self.note = note
            self.reason = reason
            self.regarding = regarding
            self.related = related
            self.reportingController = reportingController
            self.reportingInstance = reportingInstance
            self.series = series
            self.type = type
        }
    }
}
