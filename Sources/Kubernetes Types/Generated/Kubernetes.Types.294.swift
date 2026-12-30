import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1Volume: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("awsElasticBlockStore")
        public var awsElasticBlockStore: Kubernetes.CoreV1AWSElasticBlockStoreVolumeSource?
        @Named("azureDisk")
        public var azureDisk: Kubernetes.CoreV1AzureDiskVolumeSource?
        @Named("azureFile")
        public var azureFile: Kubernetes.CoreV1AzureFileVolumeSource?
        public var cephfs: Kubernetes.CoreV1CephFSVolumeSource?
        public var cinder: Kubernetes.CoreV1CinderVolumeSource?
        @Named("configMap")
        public var configMap: Kubernetes.CoreV1ConfigMapVolumeSource?
        public var csi: Kubernetes.CoreV1CSIVolumeSource?
        @Named("downwardAPI")
        public var downwardApi: Kubernetes.CoreV1DownwardAPIVolumeSource?
        @Named("emptyDir")
        public var emptyDir: Kubernetes.CoreV1EmptyDirVolumeSource?
        public var ephemeral: Kubernetes.CoreV1EphemeralVolumeSource?
        public var fc: Kubernetes.CoreV1FCVolumeSource?
        @Named("flexVolume")
        public var flexVolume: Kubernetes.CoreV1FlexVolumeSource?
        public var flocker: Kubernetes.CoreV1FlockerVolumeSource?
        @Named("gcePersistentDisk")
        public var gcePersistentDisk: Kubernetes.CoreV1GCEPersistentDiskVolumeSource?
        @Named("gitRepo")
        public var gitRepo: Kubernetes.CoreV1GitRepoVolumeSource?
        public var glusterfs: Kubernetes.CoreV1GlusterfsVolumeSource?
        @Named("hostPath")
        public var hostPath: Kubernetes.CoreV1HostPathVolumeSource?
        public var image: Kubernetes.CoreV1ImageVolumeSource?
        public var iscsi: Kubernetes.CoreV1ISCSIVolumeSource?
        public var nfs: Kubernetes.CoreV1NFSVolumeSource?
        @Named("persistentVolumeClaim")
        public var persistentVolumeClaim: Kubernetes.CoreV1PersistentVolumeClaimVolumeSource?
        @Named("photonPersistentDisk")
        public var photonPersistentDisk: Kubernetes.CoreV1PhotonPersistentDiskVolumeSource?
        @Named("portworxVolume")
        public var portworxVolume: Kubernetes.CoreV1PortworxVolumeSource?
        public var projected: Kubernetes.CoreV1ProjectedVolumeSource?
        public var quobyte: Kubernetes.CoreV1QuobyteVolumeSource?
        public var rbd: Kubernetes.CoreV1RBDVolumeSource?
        @Named("scaleIO")
        public var scaleIo: Kubernetes.CoreV1ScaleIOVolumeSource?
        public var secret: Kubernetes.CoreV1SecretVolumeSource?
        public var storageos: Kubernetes.CoreV1StorageOSVolumeSource?
        @Named("vsphereVolume")
        public var vsphereVolume: Kubernetes.CoreV1VsphereVirtualDiskVolumeSource?

        @inline(never)
        public init(
            name: String,
            awsElasticBlockStore: Kubernetes.CoreV1AWSElasticBlockStoreVolumeSource? = nil,
            azureDisk: Kubernetes.CoreV1AzureDiskVolumeSource? = nil,
            azureFile: Kubernetes.CoreV1AzureFileVolumeSource? = nil,
            cephfs: Kubernetes.CoreV1CephFSVolumeSource? = nil,
            cinder: Kubernetes.CoreV1CinderVolumeSource? = nil,
            configMap: Kubernetes.CoreV1ConfigMapVolumeSource? = nil,
            csi: Kubernetes.CoreV1CSIVolumeSource? = nil,
            downwardApi: Kubernetes.CoreV1DownwardAPIVolumeSource? = nil,
            emptyDir: Kubernetes.CoreV1EmptyDirVolumeSource? = nil,
            ephemeral: Kubernetes.CoreV1EphemeralVolumeSource? = nil,
            fc: Kubernetes.CoreV1FCVolumeSource? = nil,
            flexVolume: Kubernetes.CoreV1FlexVolumeSource? = nil,
            flocker: Kubernetes.CoreV1FlockerVolumeSource? = nil,
            gcePersistentDisk: Kubernetes.CoreV1GCEPersistentDiskVolumeSource? = nil,
            gitRepo: Kubernetes.CoreV1GitRepoVolumeSource? = nil,
            glusterfs: Kubernetes.CoreV1GlusterfsVolumeSource? = nil,
            hostPath: Kubernetes.CoreV1HostPathVolumeSource? = nil,
            image: Kubernetes.CoreV1ImageVolumeSource? = nil,
            iscsi: Kubernetes.CoreV1ISCSIVolumeSource? = nil,
            nfs: Kubernetes.CoreV1NFSVolumeSource? = nil,
            persistentVolumeClaim: Kubernetes.CoreV1PersistentVolumeClaimVolumeSource? = nil,
            photonPersistentDisk: Kubernetes.CoreV1PhotonPersistentDiskVolumeSource? = nil,
            portworxVolume: Kubernetes.CoreV1PortworxVolumeSource? = nil,
            projected: Kubernetes.CoreV1ProjectedVolumeSource? = nil,
            quobyte: Kubernetes.CoreV1QuobyteVolumeSource? = nil,
            rbd: Kubernetes.CoreV1RBDVolumeSource? = nil,
            scaleIo: Kubernetes.CoreV1ScaleIOVolumeSource? = nil,
            secret: Kubernetes.CoreV1SecretVolumeSource? = nil,
            storageos: Kubernetes.CoreV1StorageOSVolumeSource? = nil,
            vsphereVolume: Kubernetes.CoreV1VsphereVirtualDiskVolumeSource? = nil
        ) {
            self.name = name
            self.awsElasticBlockStore = awsElasticBlockStore
            self.azureDisk = azureDisk
            self.azureFile = azureFile
            self.cephfs = cephfs
            self.cinder = cinder
            self.configMap = configMap
            self.csi = csi
            self.downwardApi = downwardApi
            self.emptyDir = emptyDir
            self.ephemeral = ephemeral
            self.fc = fc
            self.flexVolume = flexVolume
            self.flocker = flocker
            self.gcePersistentDisk = gcePersistentDisk
            self.gitRepo = gitRepo
            self.glusterfs = glusterfs
            self.hostPath = hostPath
            self.image = image
            self.iscsi = iscsi
            self.nfs = nfs
            self.persistentVolumeClaim = persistentVolumeClaim
            self.photonPersistentDisk = photonPersistentDisk
            self.portworxVolume = portworxVolume
            self.projected = projected
            self.quobyte = quobyte
            self.rbd = rbd
            self.scaleIo = scaleIo
            self.secret = secret
            self.storageos = storageos
            self.vsphereVolume = vsphereVolume
        }
    }
}
