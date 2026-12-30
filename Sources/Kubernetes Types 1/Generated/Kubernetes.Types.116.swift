import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionInfo: Hashable, Sendable, JSON.Coded {
        @Named("buildDate")
        public var buildDate: String
        public var compiler: String
        @Named("gitCommit")
        public var gitCommit: String
        @Named("gitTreeState")
        public var gitTreeState: String
        @Named("gitVersion")
        public var gitVersion: String
        @Named("goVersion")
        public var goVersion: String
        public var major: String
        public var minor: String
        public var platform: String
        @Named("emulationMajor")
        public var emulationMajor: String?
        @Named("emulationMinor")
        public var emulationMinor: String?
        @Named("minCompatibilityMajor")
        public var minCompatibilityMajor: String?
        @Named("minCompatibilityMinor")
        public var minCompatibilityMinor: String?

        public init(
            buildDate: String,
            compiler: String,
            gitCommit: String,
            gitTreeState: String,
            gitVersion: String,
            goVersion: String,
            major: String,
            minor: String,
            platform: String,
            emulationMajor: String? = nil,
            emulationMinor: String? = nil,
            minCompatibilityMajor: String? = nil,
            minCompatibilityMinor: String? = nil
        ) {
            self.buildDate = buildDate
            self.compiler = compiler
            self.gitCommit = gitCommit
            self.gitTreeState = gitTreeState
            self.gitVersion = gitVersion
            self.goVersion = goVersion
            self.major = major
            self.minor = minor
            self.platform = platform
            self.emulationMajor = emulationMajor
            self.emulationMinor = emulationMinor
            self.minCompatibilityMajor = minCompatibilityMajor
            self.minCompatibilityMinor = minCompatibilityMinor
        }
    }
}
