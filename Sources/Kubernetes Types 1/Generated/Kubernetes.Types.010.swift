public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1Event: Hashable, Sendable, JSON.Coded {
        @Named("involvedObject")
        public var involvedObject: Kubernetes.CoreV1ObjectReference
        public var metadata: Kubernetes.MetaV1ObjectMeta
        public var action: String?
        @Named("apiVersion")
        public var apiVersion: String?
        public var count: Int32?
        @Named("eventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("firstTimestamp")
        public var firstTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var kind: String?
        @Named("lastTimestamp")
        public var lastTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        public var reason: String?
        public var related: Kubernetes.CoreV1ObjectReference?
        @Named("reportingComponent")
        public var reportingComponent: String?
        @Named("reportingInstance")
        public var reportingInstance: String?
        public var series: Kubernetes.CoreV1EventSeries?
        public var source: Kubernetes.CoreV1EventSource?
        public var type: String?

        @inline(never)
        public init(
            involvedObject: Kubernetes.CoreV1ObjectReference,
            metadata: Kubernetes.MetaV1ObjectMeta,
            action: String? = nil,
            apiVersion: String? = nil,
            count: Int32? = nil,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            firstTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            kind: String? = nil,
            lastTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: String? = nil,
            reason: String? = nil,
            related: Kubernetes.CoreV1ObjectReference? = nil,
            reportingComponent: String? = nil,
            reportingInstance: String? = nil,
            series: Kubernetes.CoreV1EventSeries? = nil,
            source: Kubernetes.CoreV1EventSource? = nil,
            type: String? = nil
        ) {
            self.involvedObject = involvedObject
            self.metadata = metadata
            self.action = action
            self.apiVersion = apiVersion
            self.count = count
            self.eventTime = eventTime
            self.firstTimestamp = firstTimestamp
            self.kind = kind
            self.lastTimestamp = lastTimestamp
            self.message = message
            self.reason = reason
            self.related = related
            self.reportingComponent = reportingComponent
            self.reportingInstance = reportingInstance
            self.series = series
            self.source = source
            self.type = type
        }
    }
}
