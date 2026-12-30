import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatesV1PodCertificateRequestSpec: Hashable, Sendable, JSON.Coded {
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
        @Named("stubPKCS10Request")
        public var stubPkcs10Request: IETF.RFC.`4648`.Base64.Bytes
        @Named("maxExpirationSeconds")
        public var maxExpirationSeconds: Int32?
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
            stubPkcs10Request: IETF.RFC.`4648`.Base64.Bytes,
            maxExpirationSeconds: Int32? = nil,
            unverifiedUserAnnotations: [String: String]? = nil
        ) {
            self.nodeName = nodeName
            self.nodeUid = nodeUid
            self.podName = podName
            self.podUid = podUid
            self.serviceAccountName = serviceAccountName
            self.serviceAccountUid = serviceAccountUid
            self.signerName = signerName
            self.stubPkcs10Request = stubPkcs10Request
            self.maxExpirationSeconds = maxExpirationSeconds
            self.unverifiedUserAnnotations = unverifiedUserAnnotations
        }
    }
}
