public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoordinationV1LeaseSpec: Hashable, Sendable, JSON.Coded {
        @Named("acquireTime")
        public var acquireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("holderIdentity")
        public var holderIdentity: String?
        @Named("leaseDurationSeconds")
        public var leaseDurationSeconds: Int32?
        @Named("leaseTransitions")
        public var leaseTransitions: Int32?
        @Named("preferredHolder")
        public var preferredHolder: String?
        @Named("renewTime")
        public var renewTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var strategy: String?

        public init(
            acquireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            holderIdentity: String? = nil,
            leaseDurationSeconds: Int32? = nil,
            leaseTransitions: Int32? = nil,
            preferredHolder: String? = nil,
            renewTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            strategy: String? = nil
        ) {
            self.acquireTime = acquireTime
            self.holderIdentity = holderIdentity
            self.leaseDurationSeconds = leaseDurationSeconds
            self.leaseTransitions = leaseTransitions
            self.preferredHolder = preferredHolder
            self.renewTime = renewTime
            self.strategy = strategy
        }
    }
}
