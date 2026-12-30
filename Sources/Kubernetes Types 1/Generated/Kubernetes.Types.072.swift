import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatesV1beta1PodCertificateRequestSpec: Hashable, Sendable, JSON.Coded {
        @Named("nodeName")
        public var nodeName: String
        @Named("nodeUID")
        public var nodeUid: String
        @Named("podName")
        public var podName: String
        @Named("podUID")
        public var podUid: String
        @Named("serviceAccountName")
        public var serviceAccountName: String
        @Named("serviceAccountUID")
        public var serviceAccountUid: String
        @Named("signerName")
        public var signerName: String
        @Named("maxExpirationSeconds")
        public var maxExpirationSeconds: Int32?
        @Named("pkixPublicKey")
        public var pkixPublicKey: IETF.RFC.`4648`.Base64.Bytes?
        @Named("proofOfPossession")
        public var proofOfPossession: IETF.RFC.`4648`.Base64.Bytes?
        @Named("stubPKCS10Request")
        public var stubPkcs10Request: IETF.RFC.`4648`.Base64.Bytes?
        @Named("unverifiedUserAnnotations")
        public var unverifiedUserAnnotations: [String: String]?

        public init(
            nodeName: String,
            nodeUid: String,
            podName: String,
            podUid: String,
            serviceAccountName: String,
            serviceAccountUid: String,
            signerName: String,
            maxExpirationSeconds: Int32? = nil,
            pkixPublicKey: IETF.RFC.`4648`.Base64.Bytes? = nil,
            proofOfPossession: IETF.RFC.`4648`.Base64.Bytes? = nil,
            stubPkcs10Request: IETF.RFC.`4648`.Base64.Bytes? = nil,
            unverifiedUserAnnotations: [String: String]? = nil
        ) {
            self.nodeName = nodeName
            self.nodeUid = nodeUid
            self.podName = podName
            self.podUid = podUid
            self.serviceAccountName = serviceAccountName
            self.serviceAccountUid = serviceAccountUid
            self.signerName = signerName
            self.maxExpirationSeconds = maxExpirationSeconds
            self.pkixPublicKey = pkixPublicKey
            self.proofOfPossession = proofOfPossession
            self.stubPkcs10Request = stubPkcs10Request
            self.unverifiedUserAnnotations = unverifiedUserAnnotations
        }
    }
}
