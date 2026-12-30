public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoordinationV1alpha2LeaseCandidateSpec: Hashable, Sendable, JSON.Coded {
        @Named("binaryVersion")
        public var binaryVersion: String
        @Named("leaseName")
        public var leaseName: String
        public var strategy: String
        @Named("emulationVersion")
        public var emulationVersion: String?
        @Named("pingTime")
        public var pingTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("renewTime")
        public var renewTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            binaryVersion: String,
            leaseName: String,
            strategy: String,
            emulationVersion: String? = nil,
            pingTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            renewTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.binaryVersion = binaryVersion
            self.leaseName = leaseName
            self.strategy = strategy
            self.emulationVersion = emulationVersion
            self.pingTime = pingTime
            self.renewTime = renewTime
        }
    }
}
