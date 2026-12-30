import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PersistentVolumeSpec: Hashable, Sendable, JSON.Coded {
        @Named("accessModes")
        public var accessModes: [String]?
        @Named("awsElasticBlockStore")
        public var awsElasticBlockStore: Kubernetes.CoreV1AWSElasticBlockStoreVolumeSource?
        @Named("azureDisk")
        public var azureDisk: Kubernetes.CoreV1AzureDiskVolumeSource?
        @Named("azureFile")
        public var azureFile: Kubernetes.CoreV1AzureFilePersistentVolumeSource?
        public var capacity: [String: String]?
        public var cephfs: Kubernetes.CoreV1CephFSPersistentVolumeSource?
        public var cinder: Kubernetes.CoreV1CinderPersistentVolumeSource?
        @Named("claimRef")
        public var claimRef: Kubernetes.CoreV1ObjectReference?
        public var csi: Kubernetes.CoreV1CSIPersistentVolumeSource?
        public var fc: Kubernetes.CoreV1FCVolumeSource?
        @Named("flexVolume")
        public var flexVolume: Kubernetes.CoreV1FlexPersistentVolumeSource?
        public var flocker: Kubernetes.CoreV1FlockerVolumeSource?
        @Named("gcePersistentDisk")
        public var gcePersistentDisk: Kubernetes.CoreV1GCEPersistentDiskVolumeSource?
        public var glusterfs: Kubernetes.CoreV1GlusterfsPersistentVolumeSource?
        @Named("hostPath")
        public var hostPath: Kubernetes.CoreV1HostPathVolumeSource?
        public var iscsi: Kubernetes.CoreV1ISCSIPersistentVolumeSource?
        public var local: Kubernetes.CoreV1LocalVolumeSource?
        @Named("mountOptions")
        public var mountOptions: [String]?
        public var nfs: Kubernetes.CoreV1NFSVolumeSource?
        @Named("nodeAffinity")
        public var nodeAffinity: Kubernetes.CoreV1VolumeNodeAffinity?
        @Named("persistentVolumeReclaimPolicy")
        public var persistentVolumeReclaimPolicy: String?
        @Named("photonPersistentDisk")
        public var photonPersistentDisk: Kubernetes.CoreV1PhotonPersistentDiskVolumeSource?
        @Named("portworxVolume")
        public var portworxVolume: Kubernetes.CoreV1PortworxVolumeSource?
        public var quobyte: Kubernetes.CoreV1QuobyteVolumeSource?
        public var rbd: Kubernetes.CoreV1RBDPersistentVolumeSource?
        @Named("scaleIO")
        public var scaleIo: Kubernetes.CoreV1ScaleIOPersistentVolumeSource?
        @Named("storageClassName")
        public var storageClassName: String?
        public var storageos: Kubernetes.CoreV1StorageOSPersistentVolumeSource?
        @Named("volumeAttributesClassName")
        public var volumeAttributesClassName: String?
        @Named("volumeMode")
        public var volumeMode: String?
        @Named("vsphereVolume")
        public var vsphereVolume: Kubernetes.CoreV1VsphereVirtualDiskVolumeSource?

        @inline(never)
        public init(
            accessModes: [String]? = nil,
            awsElasticBlockStore: Kubernetes.CoreV1AWSElasticBlockStoreVolumeSource? = nil,
            azureDisk: Kubernetes.CoreV1AzureDiskVolumeSource? = nil,
            azureFile: Kubernetes.CoreV1AzureFilePersistentVolumeSource? = nil,
            capacity: [String: String]? = nil,
            cephfs: Kubernetes.CoreV1CephFSPersistentVolumeSource? = nil,
            cinder: Kubernetes.CoreV1CinderPersistentVolumeSource? = nil,
            claimRef: Kubernetes.CoreV1ObjectReference? = nil,
            csi: Kubernetes.CoreV1CSIPersistentVolumeSource? = nil,
            fc: Kubernetes.CoreV1FCVolumeSource? = nil,
            flexVolume: Kubernetes.CoreV1FlexPersistentVolumeSource? = nil,
            flocker: Kubernetes.CoreV1FlockerVolumeSource? = nil,
            gcePersistentDisk: Kubernetes.CoreV1GCEPersistentDiskVolumeSource? = nil,
            glusterfs: Kubernetes.CoreV1GlusterfsPersistentVolumeSource? = nil,
            hostPath: Kubernetes.CoreV1HostPathVolumeSource? = nil,
            iscsi: Kubernetes.CoreV1ISCSIPersistentVolumeSource? = nil,
            local: Kubernetes.CoreV1LocalVolumeSource? = nil,
            mountOptions: [String]? = nil,
            nfs: Kubernetes.CoreV1NFSVolumeSource? = nil,
            nodeAffinity: Kubernetes.CoreV1VolumeNodeAffinity? = nil,
            persistentVolumeReclaimPolicy: String? = nil,
            photonPersistentDisk: Kubernetes.CoreV1PhotonPersistentDiskVolumeSource? = nil,
            portworxVolume: Kubernetes.CoreV1PortworxVolumeSource? = nil,
            quobyte: Kubernetes.CoreV1QuobyteVolumeSource? = nil,
            rbd: Kubernetes.CoreV1RBDPersistentVolumeSource? = nil,
            scaleIo: Kubernetes.CoreV1ScaleIOPersistentVolumeSource? = nil,
            storageClassName: String? = nil,
            storageos: Kubernetes.CoreV1StorageOSPersistentVolumeSource? = nil,
            volumeAttributesClassName: String? = nil,
            volumeMode: String? = nil,
            vsphereVolume: Kubernetes.CoreV1VsphereVirtualDiskVolumeSource? = nil
        ) {
            self.accessModes = accessModes
            self.awsElasticBlockStore = awsElasticBlockStore
            self.azureDisk = azureDisk
            self.azureFile = azureFile
            self.capacity = capacity
            self.cephfs = cephfs
            self.cinder = cinder
            self.claimRef = claimRef
            self.csi = csi
            self.fc = fc
            self.flexVolume = flexVolume
            self.flocker = flocker
            self.gcePersistentDisk = gcePersistentDisk
            self.glusterfs = glusterfs
            self.hostPath = hostPath
            self.iscsi = iscsi
            self.local = local
            self.mountOptions = mountOptions
            self.nfs = nfs
            self.nodeAffinity = nodeAffinity
            self.persistentVolumeReclaimPolicy = persistentVolumeReclaimPolicy
            self.photonPersistentDisk = photonPersistentDisk
            self.portworxVolume = portworxVolume
            self.quobyte = quobyte
            self.rbd = rbd
            self.scaleIo = scaleIo
            self.storageClassName = storageClassName
            self.storageos = storageos
            self.volumeAttributesClassName = volumeAttributesClassName
            self.volumeMode = volumeMode
            self.vsphereVolume = vsphereVolume
        }
    }
}
