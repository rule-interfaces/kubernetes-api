import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1WindowsSecurityContextOptions: Hashable, Sendable, JSON.Coded {
        @Named("gmsaCredentialSpec")
        public var gmsaCredentialSpec: String?
        @Named("gmsaCredentialSpecName")
        public var gmsaCredentialSpecName: String?
        @Named("hostProcess")
        public var hostProcess: Bool?
        @Named("runAsUserName")
        public var runAsUserName: String?

        public init(gmsaCredentialSpec: String? = nil, gmsaCredentialSpecName: String? = nil, hostProcess: Bool? = nil, runAsUserName: String? = nil) {
            self.gmsaCredentialSpec = gmsaCredentialSpec
            self.gmsaCredentialSpecName = gmsaCredentialSpecName
            self.hostProcess = hostProcess
            self.runAsUserName = runAsUserName
        }
    }
}
