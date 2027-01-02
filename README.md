# kubernetes-api

An unofficial interface for the Kubernetes API. Not affiliated with or endorsed by Kubernetes.

The whole API of Kubernetes, generated as typed Swift.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/kubernetes-api", branch: "main")`
- `.product(name: "Kubernetes", package: "kubernetes-api")`
- `.product(name: "Kubernetes HTTP Client", package: "kubernetes-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Kubernetes Test Support", package: "kubernetes-api")`

## Start

`http` is an `HTTP.Client`:

```swift
let client = try Kubernetes.client(access: .init(token: token), origin: address, over: http)
let kubernetes = Kubernetes.Path(Kubernetes.API(over: client))

let pods = try await kubernetes.core.v1.namespace("shop").pods.list(labelSelector: "app=web")

for try await change in try await kubernetes.core.v1.namespace("shop").pods.watch(resourceVersion: pods.metadata?.resourceVersion) {
    let pod = try Kubernetes.CoreV1Pod.coder.parse(json: change.object)
    print(change.type, pod.metadata?.name ?? "")
}
```

An event of the type `ERROR` holds a `Kubernetes.MetaV1Status` as its `object`, such as when the `resourceVersion` is too old.

A patch names its kind. This one is a server-side apply, whose YAML may be JSON:

```swift
try await kubernetes.apps.v1.namespace("shop").deployment("web").patch(
    .init(fieldManager: "shop"),
    .init(bytes, as: .init("application/apply-patch+yaml"))
)
```

`pods.deleteCollection()` without a selector deletes every pod of the namespace.

`swift run --traits Generator "Kubernetes Generator" generate --description Tests/Fixtures/swagger.json` writes the files again, and `coverage` in the place of `generate` lists what is missing.

## Products

- `Kubernetes` (library)
- `Kubernetes HTTP Client` (library)
- `Kubernetes Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `KubernetesContracts1.Core.V1.Namespaces.ConfigMaps`

- `watch(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/configmaps?watch=true`
- `list(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/configmaps`
- `create(namespace:_:_:)`: `POST /api/v1/namespaces/{namespace}/configmaps`
- `deleteCollection(namespace:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/configmaps`
- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/configmaps/{name}`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/configmaps/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/configmaps/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/configmaps/{name}`

### `KubernetesContracts1.Core.V1.Namespaces.Endpoints`

- `watch(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/endpoints?watch=true`
- `list(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/endpoints`
- `create(namespace:_:_:)`: `POST /api/v1/namespaces/{namespace}/endpoints`
- `deleteCollection(namespace:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/endpoints`
- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/endpoints/{name}`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/endpoints/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/endpoints/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/endpoints/{name}`

### `KubernetesContracts1.Core.V1.Namespaces.Events`

- `watch(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/events?watch=true`
- `list(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/events`
- `create(namespace:_:_:)`: `POST /api/v1/namespaces/{namespace}/events`
- `deleteCollection(namespace:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/events`
- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/events/{name}`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/events/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/events/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/events/{name}`

### `KubernetesContracts1.Core.V1.Namespaces.LimitRanges`

- `watch(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/limitranges?watch=true`
- `list(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/limitranges`
- `create(namespace:_:_:)`: `POST /api/v1/namespaces/{namespace}/limitranges`
- `deleteCollection(namespace:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/limitranges`
- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/limitranges/{name}`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/limitranges/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/limitranges/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/limitranges/{name}`

### `KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims`

- `watch(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/persistentvolumeclaims?watch=true`
- `list(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/persistentvolumeclaims`
- `create(namespace:_:_:)`: `POST /api/v1/namespaces/{namespace}/persistentvolumeclaims`
- `deleteCollection(namespace:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/persistentvolumeclaims`
- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/persistentvolumeclaims/{name}`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/persistentvolumeclaims/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/persistentvolumeclaims/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/persistentvolumeclaims/{name}`

### `KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Status`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/persistentvolumeclaims/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/persistentvolumeclaims/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/persistentvolumeclaims/{name}/status`

### `KubernetesContracts1.Core.V1.Namespaces.PodTemplates`

- `watch(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/podtemplates?watch=true`
- `list(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/podtemplates`
- `create(namespace:_:_:)`: `POST /api/v1/namespaces/{namespace}/podtemplates`
- `deleteCollection(namespace:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/podtemplates`
- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/podtemplates/{name}`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/podtemplates/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/podtemplates/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/podtemplates/{name}`

### `KubernetesContracts1.Core.V1.Namespaces.Pods`

- `watch(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/pods?watch=true`
- `list(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/pods`
- `create(namespace:_:_:)`: `POST /api/v1/namespaces/{namespace}/pods`
- `deleteCollection(namespace:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/pods`
- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/pods/{name}`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/pods/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/pods/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/pods/{name}`
- `binding(namespace:name:_:_:)`: `POST /api/v1/namespaces/{namespace}/pods/{name}/binding`
- `eviction(namespace:name:_:_:)`: `POST /api/v1/namespaces/{namespace}/pods/{name}/eviction`

### `KubernetesContracts1.Core.V1.Namespaces.Pods.Attach`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/pods/{name}/attach`
- `post(namespace:name:_:)`: `POST /api/v1/namespaces/{namespace}/pods/{name}/attach`

### `KubernetesContracts1.Core.V1.Namespaces.Pods.Dynamic`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/pods/{name}/dynamic`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/pods/{name}/dynamic`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/pods/{name}/dynamic`

### `KubernetesContracts1.Core.V1.Namespaces.Pods.EphemeralContainers`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/pods/{name}/ephemeralcontainers`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/pods/{name}/ephemeralcontainers`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/pods/{name}/ephemeralcontainers`

### `KubernetesContracts1.Core.V1.Namespaces.Pods.Exec`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/pods/{name}/exec`
- `post(namespace:name:_:)`: `POST /api/v1/namespaces/{namespace}/pods/{name}/exec`

### `KubernetesContracts1.Core.V1.Namespaces.Pods.Log`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/pods/{name}/log`

### `KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/pods/{name}/portforward`
- `post(namespace:name:_:)`: `POST /api/v1/namespaces/{namespace}/pods/{name}/portforward`

### `KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/pods/{name}/proxy`
- `post(namespace:name:_:_:)`: `POST /api/v1/namespaces/{namespace}/pods/{name}/proxy`
- `put(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/pods/{name}/proxy`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/pods/{name}/proxy`
- `delete(namespace:name:_:)`: `DELETE /api/v1/namespaces/{namespace}/pods/{name}/proxy`
- `head(namespace:name:_:)`: `HEAD /api/v1/namespaces/{namespace}/pods/{name}/proxy`
- `options(namespace:name:_:)`: `OPTIONS /api/v1/namespaces/{namespace}/pods/{name}/proxy`
- `get(namespace:name:path:_:)`: `GET /api/v1/namespaces/{namespace}/pods/{name}/proxy/{path}`
- `post(namespace:name:path:_:_:)`: `POST /api/v1/namespaces/{namespace}/pods/{name}/proxy/{path}`
- `put(namespace:name:path:_:_:)`: `PUT /api/v1/namespaces/{namespace}/pods/{name}/proxy/{path}`
- `patch(namespace:name:path:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/pods/{name}/proxy/{path}`
- `delete(namespace:name:path:_:)`: `DELETE /api/v1/namespaces/{namespace}/pods/{name}/proxy/{path}`
- `head(namespace:name:path:_:)`: `HEAD /api/v1/namespaces/{namespace}/pods/{name}/proxy/{path}`
- `options(namespace:name:path:_:)`: `OPTIONS /api/v1/namespaces/{namespace}/pods/{name}/proxy/{path}`

### `KubernetesContracts1.Core.V1.Namespaces.Pods.Resize`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/pods/{name}/resize`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/pods/{name}/resize`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/pods/{name}/resize`

### `KubernetesContracts1.Core.V1.Namespaces.Pods.Status`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/pods/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/pods/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/pods/{name}/status`

### `KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers`

- `watch(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/replicationcontrollers?watch=true`
- `list(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/replicationcontrollers`
- `create(namespace:_:_:)`: `POST /api/v1/namespaces/{namespace}/replicationcontrollers`
- `deleteCollection(namespace:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/replicationcontrollers`
- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/replicationcontrollers/{name}`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/replicationcontrollers/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/replicationcontrollers/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/replicationcontrollers/{name}`

### `KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Scale`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/replicationcontrollers/{name}/scale`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/replicationcontrollers/{name}/scale`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/replicationcontrollers/{name}/scale`

### `KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Status`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/replicationcontrollers/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/replicationcontrollers/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/replicationcontrollers/{name}/status`

### `KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas`

- `watch(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/resourcequotas?watch=true`
- `list(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/resourcequotas`
- `create(namespace:_:_:)`: `POST /api/v1/namespaces/{namespace}/resourcequotas`
- `deleteCollection(namespace:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/resourcequotas`
- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/resourcequotas/{name}`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/resourcequotas/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/resourcequotas/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/resourcequotas/{name}`

### `KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Status`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/resourcequotas/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/resourcequotas/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/resourcequotas/{name}/status`

### `KubernetesContracts1.Core.V1.Namespaces.Secrets`

- `watch(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/secrets?watch=true`
- `list(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/secrets`
- `create(namespace:_:_:)`: `POST /api/v1/namespaces/{namespace}/secrets`
- `deleteCollection(namespace:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/secrets`
- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/secrets/{name}`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/secrets/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/secrets/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/secrets/{name}`

### `KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts`

- `watch(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/serviceaccounts?watch=true`
- `list(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/serviceaccounts`
- `create(namespace:_:_:)`: `POST /api/v1/namespaces/{namespace}/serviceaccounts`
- `deleteCollection(namespace:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/serviceaccounts`
- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/serviceaccounts/{name}`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/serviceaccounts/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/serviceaccounts/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/serviceaccounts/{name}`
- `token(namespace:name:_:_:)`: `POST /api/v1/namespaces/{namespace}/serviceaccounts/{name}/token`

### `KubernetesContracts10.Core`

- `get()`: `GET /api/`

### `KubernetesContracts10.Core.V1`

- `get()`: `GET /api/v1/`

### `KubernetesContracts10.Core.V1.ComponentStatuses`

- `watch(_:)`: `GET /api/v1/componentstatuses?watch=true`
- `list(_:)`: `GET /api/v1/componentstatuses`
- `get(name:_:)`: `GET /api/v1/componentstatuses/{name}`

### `KubernetesContracts10.Core.V1.ConfigMaps`

- `watch(_:)`: `GET /api/v1/configmaps?watch=true`
- `list(_:)`: `GET /api/v1/configmaps`

### `KubernetesContracts10.Core.V1.Endpoints`

- `watch(_:)`: `GET /api/v1/endpoints?watch=true`
- `list(_:)`: `GET /api/v1/endpoints`

### `KubernetesContracts10.Core.V1.Events`

- `watch(_:)`: `GET /api/v1/events?watch=true`
- `list(_:)`: `GET /api/v1/events`

### `KubernetesContracts10.Core.V1.LimitRanges`

- `watch(_:)`: `GET /api/v1/limitranges?watch=true`
- `list(_:)`: `GET /api/v1/limitranges`

### `KubernetesContracts10.Core.V1.Namespaces`

- `watch(_:)`: `GET /api/v1/namespaces?watch=true`
- `list(_:)`: `GET /api/v1/namespaces`
- `create(_:_:)`: `POST /api/v1/namespaces`
- `bindings(namespace:_:_:)`: `POST /api/v1/namespaces/{namespace}/bindings`
- `get(namespace:_:)`: `GET /api/v1/namespaces/{namespace}`
- `replace(namespace:_:_:)`: `PUT /api/v1/namespaces/{namespace}`
- `patch(namespace:_:_:)`: `PATCH /api/v1/namespaces/{namespace}`
- `delete(namespace:_:_:)`: `DELETE /api/v1/namespaces/{namespace}`

### `KubernetesContracts10.Core.V1.Nodes`

- `watch(_:)`: `GET /api/v1/nodes?watch=true`
- `list(_:)`: `GET /api/v1/nodes`
- `create(_:_:)`: `POST /api/v1/nodes`
- `deleteCollection(_:_:)`: `DELETE /api/v1/nodes`
- `get(name:_:)`: `GET /api/v1/nodes/{name}`
- `replace(name:_:_:)`: `PUT /api/v1/nodes/{name}`
- `patch(name:_:_:)`: `PATCH /api/v1/nodes/{name}`
- `delete(name:_:_:)`: `DELETE /api/v1/nodes/{name}`

### `KubernetesContracts10.Core.V1.Nodes.Proxy`

- `get(name:_:)`: `GET /api/v1/nodes/{name}/proxy`
- `post(name:_:_:)`: `POST /api/v1/nodes/{name}/proxy`
- `put(name:_:_:)`: `PUT /api/v1/nodes/{name}/proxy`
- `patch(name:_:_:)`: `PATCH /api/v1/nodes/{name}/proxy`
- `delete(name:_:)`: `DELETE /api/v1/nodes/{name}/proxy`
- `head(name:_:)`: `HEAD /api/v1/nodes/{name}/proxy`
- `options(name:_:)`: `OPTIONS /api/v1/nodes/{name}/proxy`
- `get(name:path:_:)`: `GET /api/v1/nodes/{name}/proxy/{path}`
- `post(name:path:_:_:)`: `POST /api/v1/nodes/{name}/proxy/{path}`
- `put(name:path:_:_:)`: `PUT /api/v1/nodes/{name}/proxy/{path}`
- `patch(name:path:_:_:)`: `PATCH /api/v1/nodes/{name}/proxy/{path}`
- `delete(name:path:_:)`: `DELETE /api/v1/nodes/{name}/proxy/{path}`
- `head(name:path:_:)`: `HEAD /api/v1/nodes/{name}/proxy/{path}`
- `options(name:path:_:)`: `OPTIONS /api/v1/nodes/{name}/proxy/{path}`

### `KubernetesContracts10.Core.V1.Nodes.Status`

- `get(name:_:)`: `GET /api/v1/nodes/{name}/status`
- `replace(name:_:_:)`: `PUT /api/v1/nodes/{name}/status`
- `patch(name:_:_:)`: `PATCH /api/v1/nodes/{name}/status`

### `KubernetesContracts10.Core.V1.PersistentVolumeClaims`

- `watch(_:)`: `GET /api/v1/persistentvolumeclaims?watch=true`
- `list(_:)`: `GET /api/v1/persistentvolumeclaims`

### `KubernetesContracts10.Core.V1.PersistentVolumes`

- `watch(_:)`: `GET /api/v1/persistentvolumes?watch=true`
- `list(_:)`: `GET /api/v1/persistentvolumes`
- `create(_:_:)`: `POST /api/v1/persistentvolumes`
- `deleteCollection(_:_:)`: `DELETE /api/v1/persistentvolumes`
- `get(name:_:)`: `GET /api/v1/persistentvolumes/{name}`
- `replace(name:_:_:)`: `PUT /api/v1/persistentvolumes/{name}`
- `patch(name:_:_:)`: `PATCH /api/v1/persistentvolumes/{name}`
- `delete(name:_:_:)`: `DELETE /api/v1/persistentvolumes/{name}`

### `KubernetesContracts10.Core.V1.PersistentVolumes.Status`

- `get(name:_:)`: `GET /api/v1/persistentvolumes/{name}/status`
- `replace(name:_:_:)`: `PUT /api/v1/persistentvolumes/{name}/status`
- `patch(name:_:_:)`: `PATCH /api/v1/persistentvolumes/{name}/status`

### `KubernetesContracts10.Core.V1.PodTemplates`

- `watch(_:)`: `GET /api/v1/podtemplates?watch=true`
- `list(_:)`: `GET /api/v1/podtemplates`

### `KubernetesContracts10.Core.V1.Pods`

- `watch(_:)`: `GET /api/v1/pods?watch=true`
- `list(_:)`: `GET /api/v1/pods`

### `KubernetesContracts10.Core.V1.ReplicationControllers`

- `watch(_:)`: `GET /api/v1/replicationcontrollers?watch=true`
- `list(_:)`: `GET /api/v1/replicationcontrollers`

### `KubernetesContracts10.Core.V1.ResourceQuotas`

- `watch(_:)`: `GET /api/v1/resourcequotas?watch=true`
- `list(_:)`: `GET /api/v1/resourcequotas`

### `KubernetesContracts10.Core.V1.Secrets`

- `watch(_:)`: `GET /api/v1/secrets?watch=true`
- `list(_:)`: `GET /api/v1/secrets`

### `KubernetesContracts10.Core.V1.ServiceAccounts`

- `watch(_:)`: `GET /api/v1/serviceaccounts?watch=true`
- `list(_:)`: `GET /api/v1/serviceaccounts`

### `KubernetesContracts10.Core.V1.Services`

- `watch(_:)`: `GET /api/v1/services?watch=true`
- `list(_:)`: `GET /api/v1/services`

### `KubernetesContracts10.Core.V1.Watch.ConfigMaps`

- `get(_:)`: `GET /api/v1/watch/configmaps`

### `KubernetesContracts10.Core.V1.Watch.Endpoints`

- `get(_:)`: `GET /api/v1/watch/endpoints`

### `KubernetesContracts10.Core.V1.Watch.Events`

- `get(_:)`: `GET /api/v1/watch/events`

### `KubernetesContracts10.Core.V1.Watch.LimitRanges`

- `get(_:)`: `GET /api/v1/watch/limitranges`

### `KubernetesContracts10.Core.V1.Watch.Namespaces`

- `get(_:)`: `GET /api/v1/watch/namespaces`
- `get(namespace:_:)`: `GET /api/v1/watch/namespaces/{namespace}`

### `KubernetesContracts10.Core.V1.Watch.Namespaces.ConfigMaps`

- `get(namespace:_:)`: `GET /api/v1/watch/namespaces/{namespace}/configmaps`
- `get(namespace:name:_:)`: `GET /api/v1/watch/namespaces/{namespace}/configmaps/{name}`

### `KubernetesContracts10.Core.V1.Watch.Namespaces.Endpoints`

- `get(namespace:_:)`: `GET /api/v1/watch/namespaces/{namespace}/endpoints`
- `get(namespace:name:_:)`: `GET /api/v1/watch/namespaces/{namespace}/endpoints/{name}`

### `KubernetesContracts10.Core.V1.Watch.Namespaces.Events`

- `get(namespace:_:)`: `GET /api/v1/watch/namespaces/{namespace}/events`
- `get(namespace:name:_:)`: `GET /api/v1/watch/namespaces/{namespace}/events/{name}`

### `KubernetesContracts10.Core.V1.Watch.Namespaces.LimitRanges`

- `get(namespace:_:)`: `GET /api/v1/watch/namespaces/{namespace}/limitranges`
- `get(namespace:name:_:)`: `GET /api/v1/watch/namespaces/{namespace}/limitranges/{name}`

### `KubernetesContracts10.Core.V1.Watch.Namespaces.PersistentVolumeClaims`

- `get(namespace:_:)`: `GET /api/v1/watch/namespaces/{namespace}/persistentvolumeclaims`
- `get(namespace:name:_:)`: `GET /api/v1/watch/namespaces/{namespace}/persistentvolumeclaims/{name}`

### `KubernetesContracts10.Core.V1.Watch.Namespaces.PodTemplates`

- `get(namespace:_:)`: `GET /api/v1/watch/namespaces/{namespace}/podtemplates`
- `get(namespace:name:_:)`: `GET /api/v1/watch/namespaces/{namespace}/podtemplates/{name}`

### `KubernetesContracts10.Core.V1.Watch.Namespaces.Pods`

- `get(namespace:_:)`: `GET /api/v1/watch/namespaces/{namespace}/pods`
- `get(namespace:name:_:)`: `GET /api/v1/watch/namespaces/{namespace}/pods/{name}`

### `KubernetesContracts10.Core.V1.Watch.Namespaces.ReplicationControllers`

- `get(namespace:_:)`: `GET /api/v1/watch/namespaces/{namespace}/replicationcontrollers`
- `get(namespace:name:_:)`: `GET /api/v1/watch/namespaces/{namespace}/replicationcontrollers/{name}`

### `KubernetesContracts10.Core.V1.Watch.Namespaces.ResourceQuotas`

- `get(namespace:_:)`: `GET /api/v1/watch/namespaces/{namespace}/resourcequotas`
- `get(namespace:name:_:)`: `GET /api/v1/watch/namespaces/{namespace}/resourcequotas/{name}`

### `KubernetesContracts10.Core.V1.Watch.Namespaces.Secrets`

- `get(namespace:_:)`: `GET /api/v1/watch/namespaces/{namespace}/secrets`
- `get(namespace:name:_:)`: `GET /api/v1/watch/namespaces/{namespace}/secrets/{name}`

### `KubernetesContracts10.Core.V1.Watch.Namespaces.ServiceAccounts`

- `get(namespace:_:)`: `GET /api/v1/watch/namespaces/{namespace}/serviceaccounts`
- `get(namespace:name:_:)`: `GET /api/v1/watch/namespaces/{namespace}/serviceaccounts/{name}`

### `KubernetesContracts10.Core.V1.Watch.Namespaces.Services`

- `get(namespace:_:)`: `GET /api/v1/watch/namespaces/{namespace}/services`
- `get(namespace:name:_:)`: `GET /api/v1/watch/namespaces/{namespace}/services/{name}`

### `KubernetesContracts10.Core.V1.Watch.Nodes`

- `get(_:)`: `GET /api/v1/watch/nodes`
- `get(name:_:)`: `GET /api/v1/watch/nodes/{name}`

### `KubernetesContracts10.Core.V1.Watch.PersistentVolumeClaims`

- `get(_:)`: `GET /api/v1/watch/persistentvolumeclaims`

### `KubernetesContracts10.Core.V1.Watch.PersistentVolumes`

- `get(_:)`: `GET /api/v1/watch/persistentvolumes`
- `get(name:_:)`: `GET /api/v1/watch/persistentvolumes/{name}`

### `KubernetesContracts10.Core.V1.Watch.PodTemplates`

- `get(_:)`: `GET /api/v1/watch/podtemplates`

### `KubernetesContracts10.Core.V1.Watch.Pods`

- `get(_:)`: `GET /api/v1/watch/pods`

### `KubernetesContracts10.Core.V1.Watch.ReplicationControllers`

- `get(_:)`: `GET /api/v1/watch/replicationcontrollers`

### `KubernetesContracts10.Core.V1.Watch.ResourceQuotas`

- `get(_:)`: `GET /api/v1/watch/resourcequotas`

### `KubernetesContracts10.Core.V1.Watch.Secrets`

- `get(_:)`: `GET /api/v1/watch/secrets`

### `KubernetesContracts10.Core.V1.Watch.ServiceAccounts`

- `get(_:)`: `GET /api/v1/watch/serviceaccounts`

### `KubernetesContracts10.Core.V1.Watch.Services`

- `get(_:)`: `GET /api/v1/watch/services`

### `KubernetesContracts10.Resource`

- `get()`: `GET /apis/resource.k8s.io/`

### `KubernetesContracts2.Core.V1.Namespaces.Finalize`

- `replace(namespace:_:_:)`: `PUT /api/v1/namespaces/{namespace}/finalize`

### `KubernetesContracts2.Core.V1.Namespaces.Services`

- `watch(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/services?watch=true`
- `list(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/services`
- `create(namespace:_:_:)`: `POST /api/v1/namespaces/{namespace}/services`
- `deleteCollection(namespace:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/services`
- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/services/{name}`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/services/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/services/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /api/v1/namespaces/{namespace}/services/{name}`

### `KubernetesContracts2.Core.V1.Namespaces.Services.Proxy`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/services/{name}/proxy`
- `post(namespace:name:_:_:)`: `POST /api/v1/namespaces/{namespace}/services/{name}/proxy`
- `put(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/services/{name}/proxy`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/services/{name}/proxy`
- `delete(namespace:name:_:)`: `DELETE /api/v1/namespaces/{namespace}/services/{name}/proxy`
- `head(namespace:name:_:)`: `HEAD /api/v1/namespaces/{namespace}/services/{name}/proxy`
- `options(namespace:name:_:)`: `OPTIONS /api/v1/namespaces/{namespace}/services/{name}/proxy`
- `get(namespace:name:path:_:)`: `GET /api/v1/namespaces/{namespace}/services/{name}/proxy/{path}`
- `post(namespace:name:path:_:_:)`: `POST /api/v1/namespaces/{namespace}/services/{name}/proxy/{path}`
- `put(namespace:name:path:_:_:)`: `PUT /api/v1/namespaces/{namespace}/services/{name}/proxy/{path}`
- `patch(namespace:name:path:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/services/{name}/proxy/{path}`
- `delete(namespace:name:path:_:)`: `DELETE /api/v1/namespaces/{namespace}/services/{name}/proxy/{path}`
- `head(namespace:name:path:_:)`: `HEAD /api/v1/namespaces/{namespace}/services/{name}/proxy/{path}`
- `options(namespace:name:path:_:)`: `OPTIONS /api/v1/namespaces/{namespace}/services/{name}/proxy/{path}`

### `KubernetesContracts2.Core.V1.Namespaces.Services.Status`

- `get(namespace:name:_:)`: `GET /api/v1/namespaces/{namespace}/services/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /api/v1/namespaces/{namespace}/services/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/services/{name}/status`

### `KubernetesContracts2.Core.V1.Namespaces.Status`

- `get(namespace:_:)`: `GET /api/v1/namespaces/{namespace}/status`
- `replace(namespace:_:_:)`: `PUT /api/v1/namespaces/{namespace}/status`
- `patch(namespace:_:_:)`: `PATCH /api/v1/namespaces/{namespace}/status`

### `KubernetesContracts2.Resource.V1`

- `get()`: `GET /apis/resource.k8s.io/v1/`

### `KubernetesContracts2.Resource.V1.DeviceClasses`

- `watch(_:)`: `GET /apis/resource.k8s.io/v1/deviceclasses?watch=true`
- `list(_:)`: `GET /apis/resource.k8s.io/v1/deviceclasses`
- `create(_:_:)`: `POST /apis/resource.k8s.io/v1/deviceclasses`
- `deleteCollection(_:_:)`: `DELETE /apis/resource.k8s.io/v1/deviceclasses`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1/deviceclasses/{name}`
- `replace(name:_:_:)`: `PUT /apis/resource.k8s.io/v1/deviceclasses/{name}`
- `patch(name:_:_:)`: `PATCH /apis/resource.k8s.io/v1/deviceclasses/{name}`
- `delete(name:_:_:)`: `DELETE /apis/resource.k8s.io/v1/deviceclasses/{name}`

### `KubernetesContracts2.Resource.V1.DeviceTaintRules`

- `watch(_:)`: `GET /apis/resource.k8s.io/v1/devicetaintrules?watch=true`
- `list(_:)`: `GET /apis/resource.k8s.io/v1/devicetaintrules`
- `create(_:_:)`: `POST /apis/resource.k8s.io/v1/devicetaintrules`
- `deleteCollection(_:_:)`: `DELETE /apis/resource.k8s.io/v1/devicetaintrules`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1/devicetaintrules/{name}`
- `replace(name:_:_:)`: `PUT /apis/resource.k8s.io/v1/devicetaintrules/{name}`
- `patch(name:_:_:)`: `PATCH /apis/resource.k8s.io/v1/devicetaintrules/{name}`
- `delete(name:_:_:)`: `DELETE /apis/resource.k8s.io/v1/devicetaintrules/{name}`

### `KubernetesContracts2.Resource.V1.DeviceTaintRules.Status`

- `get(name:_:)`: `GET /apis/resource.k8s.io/v1/devicetaintrules/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/resource.k8s.io/v1/devicetaintrules/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/resource.k8s.io/v1/devicetaintrules/{name}/status`

### `KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates`

- `watch(namespace:_:)`: `GET /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaimtemplates?watch=true`
- `list(namespace:_:)`: `GET /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaimtemplates`
- `create(namespace:_:_:)`: `POST /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaimtemplates`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaimtemplates`
- `get(namespace:name:_:)`: `GET /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaimtemplates/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaimtemplates/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaimtemplates/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaimtemplates/{name}`

### `KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims`

- `watch(namespace:_:)`: `GET /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaims?watch=true`
- `list(namespace:_:)`: `GET /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaims`
- `create(namespace:_:_:)`: `POST /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaims`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaims`
- `get(namespace:name:_:)`: `GET /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaims/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaims/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaims/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaims/{name}`

### `KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Status`

- `get(namespace:name:_:)`: `GET /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaims/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaims/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/resource.k8s.io/v1/namespaces/{namespace}/resourceclaims/{name}/status`

### `KubernetesContracts2.Resource.V1.ResourceClaimTemplates`

- `watch(_:)`: `GET /apis/resource.k8s.io/v1/resourceclaimtemplates?watch=true`
- `list(_:)`: `GET /apis/resource.k8s.io/v1/resourceclaimtemplates`

### `KubernetesContracts2.Resource.V1.ResourceClaims`

- `watch(_:)`: `GET /apis/resource.k8s.io/v1/resourceclaims?watch=true`
- `list(_:)`: `GET /apis/resource.k8s.io/v1/resourceclaims`

### `KubernetesContracts2.Resource.V1.ResourceSlices`

- `watch(_:)`: `GET /apis/resource.k8s.io/v1/resourceslices?watch=true`
- `list(_:)`: `GET /apis/resource.k8s.io/v1/resourceslices`
- `create(_:_:)`: `POST /apis/resource.k8s.io/v1/resourceslices`
- `deleteCollection(_:_:)`: `DELETE /apis/resource.k8s.io/v1/resourceslices`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1/resourceslices/{name}`
- `replace(name:_:_:)`: `PUT /apis/resource.k8s.io/v1/resourceslices/{name}`
- `patch(name:_:_:)`: `PATCH /apis/resource.k8s.io/v1/resourceslices/{name}`
- `delete(name:_:_:)`: `DELETE /apis/resource.k8s.io/v1/resourceslices/{name}`

### `KubernetesContracts2.Resource.V1.Watch.DeviceClasses`

- `get(_:)`: `GET /apis/resource.k8s.io/v1/watch/deviceclasses`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1/watch/deviceclasses/{name}`

### `KubernetesContracts2.Resource.V1.Watch.DeviceTaintRules`

- `get(_:)`: `GET /apis/resource.k8s.io/v1/watch/devicetaintrules`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1/watch/devicetaintrules/{name}`

### `KubernetesContracts2.Resource.V1.Watch.Namespaces.ResourceClaimTemplates`

- `get(namespace:_:)`: `GET /apis/resource.k8s.io/v1/watch/namespaces/{namespace}/resourceclaimtemplates`
- `get(namespace:name:_:)`: `GET /apis/resource.k8s.io/v1/watch/namespaces/{namespace}/resourceclaimtemplates/{name}`

### `KubernetesContracts2.Resource.V1.Watch.Namespaces.ResourceClaims`

- `get(namespace:_:)`: `GET /apis/resource.k8s.io/v1/watch/namespaces/{namespace}/resourceclaims`
- `get(namespace:name:_:)`: `GET /apis/resource.k8s.io/v1/watch/namespaces/{namespace}/resourceclaims/{name}`

### `KubernetesContracts2.Resource.V1.Watch.ResourceClaimTemplates`

- `get(_:)`: `GET /apis/resource.k8s.io/v1/watch/resourceclaimtemplates`

### `KubernetesContracts2.Resource.V1.Watch.ResourceClaims`

- `get(_:)`: `GET /apis/resource.k8s.io/v1/watch/resourceclaims`

### `KubernetesContracts2.Resource.V1.Watch.ResourceSlices`

- `get(_:)`: `GET /apis/resource.k8s.io/v1/watch/resourceslices`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1/watch/resourceslices/{name}`

### `KubernetesContracts2.Resource.V1alpha3`

- `get()`: `GET /apis/resource.k8s.io/v1alpha3/`

### `KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules`

- `watch(_:)`: `GET /apis/resource.k8s.io/v1alpha3/devicetaintrules?watch=true`
- `list(_:)`: `GET /apis/resource.k8s.io/v1alpha3/devicetaintrules`
- `create(_:_:)`: `POST /apis/resource.k8s.io/v1alpha3/devicetaintrules`
- `deleteCollection(_:_:)`: `DELETE /apis/resource.k8s.io/v1alpha3/devicetaintrules`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1alpha3/devicetaintrules/{name}`
- `replace(name:_:_:)`: `PUT /apis/resource.k8s.io/v1alpha3/devicetaintrules/{name}`
- `patch(name:_:_:)`: `PATCH /apis/resource.k8s.io/v1alpha3/devicetaintrules/{name}`
- `delete(name:_:_:)`: `DELETE /apis/resource.k8s.io/v1alpha3/devicetaintrules/{name}`

### `KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status`

- `get(name:_:)`: `GET /apis/resource.k8s.io/v1alpha3/devicetaintrules/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/resource.k8s.io/v1alpha3/devicetaintrules/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/resource.k8s.io/v1alpha3/devicetaintrules/{name}/status`

### `KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests`

- `watch(_:)`: `GET /apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests?watch=true`
- `list(_:)`: `GET /apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests`
- `create(_:_:)`: `POST /apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests`
- `deleteCollection(_:_:)`: `DELETE /apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests/{name}`
- `replace(name:_:_:)`: `PUT /apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests/{name}`
- `patch(name:_:_:)`: `PATCH /apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests/{name}`
- `delete(name:_:_:)`: `DELETE /apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests/{name}`

### `KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status`

- `get(name:_:)`: `GET /apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests/{name}/status`

### `KubernetesContracts2.Resource.V1alpha3.Watch.DeviceTaintRules`

- `get(_:)`: `GET /apis/resource.k8s.io/v1alpha3/watch/devicetaintrules`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1alpha3/watch/devicetaintrules/{name}`

### `KubernetesContracts2.Resource.V1alpha3.Watch.ResourcePoolStatusRequests`

- `get(_:)`: `GET /apis/resource.k8s.io/v1alpha3/watch/resourcepoolstatusrequests`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1alpha3/watch/resourcepoolstatusrequests/{name}`

### `KubernetesContracts3.Admissionregistration`

- `get()`: `GET /apis/admissionregistration.k8s.io/`

### `KubernetesContracts3.Admissionregistration.V1`

- `get()`: `GET /apis/admissionregistration.k8s.io/v1/`

### `KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies`

- `watch(_:)`: `GET /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicies?watch=true`
- `list(_:)`: `GET /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicies`
- `create(_:_:)`: `POST /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicies`
- `deleteCollection(_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicies`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicies/{name}`
- `replace(name:_:_:)`: `PUT /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicies/{name}`
- `patch(name:_:_:)`: `PATCH /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicies/{name}`
- `delete(name:_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicies/{name}`

### `KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings`

- `watch(_:)`: `GET /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicybindings?watch=true`
- `list(_:)`: `GET /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicybindings`
- `create(_:_:)`: `POST /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicybindings`
- `deleteCollection(_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicybindings`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicybindings/{name}`
- `replace(name:_:_:)`: `PUT /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicybindings/{name}`
- `patch(name:_:_:)`: `PATCH /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicybindings/{name}`
- `delete(name:_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1/mutatingadmissionpolicybindings/{name}`

### `KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations`

- `watch(_:)`: `GET /apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations?watch=true`
- `list(_:)`: `GET /apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations`
- `create(_:_:)`: `POST /apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations`
- `deleteCollection(_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations/{name}`
- `replace(name:_:_:)`: `PUT /apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations/{name}`
- `patch(name:_:_:)`: `PATCH /apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations/{name}`
- `delete(name:_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations/{name}`

### `KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies`

- `watch(_:)`: `GET /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicies?watch=true`
- `list(_:)`: `GET /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicies`
- `create(_:_:)`: `POST /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicies`
- `deleteCollection(_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicies`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicies/{name}`
- `replace(name:_:_:)`: `PUT /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicies/{name}`
- `patch(name:_:_:)`: `PATCH /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicies/{name}`
- `delete(name:_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicies/{name}`

### `KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status`

- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicies/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicies/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicies/{name}/status`

### `KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings`

- `watch(_:)`: `GET /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings?watch=true`
- `list(_:)`: `GET /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings`
- `create(_:_:)`: `POST /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings`
- `deleteCollection(_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings/{name}`
- `replace(name:_:_:)`: `PUT /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings/{name}`
- `patch(name:_:_:)`: `PATCH /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings/{name}`
- `delete(name:_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings/{name}`

### `KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations`

- `watch(_:)`: `GET /apis/admissionregistration.k8s.io/v1/validatingwebhookconfigurations?watch=true`
- `list(_:)`: `GET /apis/admissionregistration.k8s.io/v1/validatingwebhookconfigurations`
- `create(_:_:)`: `POST /apis/admissionregistration.k8s.io/v1/validatingwebhookconfigurations`
- `deleteCollection(_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1/validatingwebhookconfigurations`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1/validatingwebhookconfigurations/{name}`
- `replace(name:_:_:)`: `PUT /apis/admissionregistration.k8s.io/v1/validatingwebhookconfigurations/{name}`
- `patch(name:_:_:)`: `PATCH /apis/admissionregistration.k8s.io/v1/validatingwebhookconfigurations/{name}`
- `delete(name:_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1/validatingwebhookconfigurations/{name}`

### `KubernetesContracts3.Admissionregistration.V1.Watch.MutatingAdmissionPolicies`

- `get(_:)`: `GET /apis/admissionregistration.k8s.io/v1/watch/mutatingadmissionpolicies`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1/watch/mutatingadmissionpolicies/{name}`

### `KubernetesContracts3.Admissionregistration.V1.Watch.MutatingAdmissionPolicyBindings`

- `get(_:)`: `GET /apis/admissionregistration.k8s.io/v1/watch/mutatingadmissionpolicybindings`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1/watch/mutatingadmissionpolicybindings/{name}`

### `KubernetesContracts3.Admissionregistration.V1.Watch.MutatingWebhookConfigurations`

- `get(_:)`: `GET /apis/admissionregistration.k8s.io/v1/watch/mutatingwebhookconfigurations`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1/watch/mutatingwebhookconfigurations/{name}`

### `KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingAdmissionPolicies`

- `get(_:)`: `GET /apis/admissionregistration.k8s.io/v1/watch/validatingadmissionpolicies`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1/watch/validatingadmissionpolicies/{name}`

### `KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingAdmissionPolicyBindings`

- `get(_:)`: `GET /apis/admissionregistration.k8s.io/v1/watch/validatingadmissionpolicybindings`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1/watch/validatingadmissionpolicybindings/{name}`

### `KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingWebhookConfigurations`

- `get(_:)`: `GET /apis/admissionregistration.k8s.io/v1/watch/validatingwebhookconfigurations`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1/watch/validatingwebhookconfigurations/{name}`

### `KubernetesContracts3.Admissionregistration.V1alpha1`

- `get()`: `GET /apis/admissionregistration.k8s.io/v1alpha1/`

### `KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies`

- `watch(_:)`: `GET /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicies?watch=true`
- `list(_:)`: `GET /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicies`
- `create(_:_:)`: `POST /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicies`
- `deleteCollection(_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicies`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicies/{name}`
- `replace(name:_:_:)`: `PUT /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicies/{name}`
- `patch(name:_:_:)`: `PATCH /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicies/{name}`
- `delete(name:_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicies/{name}`

### `KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings`

- `watch(_:)`: `GET /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicybindings?watch=true`
- `list(_:)`: `GET /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicybindings`
- `create(_:_:)`: `POST /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicybindings`
- `deleteCollection(_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicybindings`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicybindings/{name}`
- `replace(name:_:_:)`: `PUT /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicybindings/{name}`
- `patch(name:_:_:)`: `PATCH /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicybindings/{name}`
- `delete(name:_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1alpha1/mutatingadmissionpolicybindings/{name}`

### `KubernetesContracts3.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicies`

- `get(_:)`: `GET /apis/admissionregistration.k8s.io/v1alpha1/watch/mutatingadmissionpolicies`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1alpha1/watch/mutatingadmissionpolicies/{name}`

### `KubernetesContracts3.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicyBindings`

- `get(_:)`: `GET /apis/admissionregistration.k8s.io/v1alpha1/watch/mutatingadmissionpolicybindings`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1alpha1/watch/mutatingadmissionpolicybindings/{name}`

### `KubernetesContracts3.Admissionregistration.V1beta1`

- `get()`: `GET /apis/admissionregistration.k8s.io/v1beta1/`

### `KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies`

- `watch(_:)`: `GET /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicies?watch=true`
- `list(_:)`: `GET /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicies`
- `create(_:_:)`: `POST /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicies`
- `deleteCollection(_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicies`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicies/{name}`
- `replace(name:_:_:)`: `PUT /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicies/{name}`
- `patch(name:_:_:)`: `PATCH /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicies/{name}`
- `delete(name:_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicies/{name}`

### `KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings`

- `watch(_:)`: `GET /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicybindings?watch=true`
- `list(_:)`: `GET /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicybindings`
- `create(_:_:)`: `POST /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicybindings`
- `deleteCollection(_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicybindings`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicybindings/{name}`
- `replace(name:_:_:)`: `PUT /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicybindings/{name}`
- `patch(name:_:_:)`: `PATCH /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicybindings/{name}`
- `delete(name:_:_:)`: `DELETE /apis/admissionregistration.k8s.io/v1beta1/mutatingadmissionpolicybindings/{name}`

### `KubernetesContracts3.Admissionregistration.V1beta1.Watch.MutatingAdmissionPolicies`

- `get(_:)`: `GET /apis/admissionregistration.k8s.io/v1beta1/watch/mutatingadmissionpolicies`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1beta1/watch/mutatingadmissionpolicies/{name}`

### `KubernetesContracts3.Admissionregistration.V1beta1.Watch.MutatingAdmissionPolicyBindings`

- `get(_:)`: `GET /apis/admissionregistration.k8s.io/v1beta1/watch/mutatingadmissionpolicybindings`
- `get(name:_:)`: `GET /apis/admissionregistration.k8s.io/v1beta1/watch/mutatingadmissionpolicybindings/{name}`

### `KubernetesContracts3.Apis`

- `get()`: `GET /apis/`

### `KubernetesContracts3.Resource.V1beta2`

- `get()`: `GET /apis/resource.k8s.io/v1beta2/`

### `KubernetesContracts3.Resource.V1beta2.DeviceClasses`

- `watch(_:)`: `GET /apis/resource.k8s.io/v1beta2/deviceclasses?watch=true`
- `list(_:)`: `GET /apis/resource.k8s.io/v1beta2/deviceclasses`
- `create(_:_:)`: `POST /apis/resource.k8s.io/v1beta2/deviceclasses`
- `deleteCollection(_:_:)`: `DELETE /apis/resource.k8s.io/v1beta2/deviceclasses`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1beta2/deviceclasses/{name}`
- `replace(name:_:_:)`: `PUT /apis/resource.k8s.io/v1beta2/deviceclasses/{name}`
- `patch(name:_:_:)`: `PATCH /apis/resource.k8s.io/v1beta2/deviceclasses/{name}`
- `delete(name:_:_:)`: `DELETE /apis/resource.k8s.io/v1beta2/deviceclasses/{name}`

### `KubernetesContracts3.Resource.V1beta2.DeviceTaintRules`

- `watch(_:)`: `GET /apis/resource.k8s.io/v1beta2/devicetaintrules?watch=true`
- `list(_:)`: `GET /apis/resource.k8s.io/v1beta2/devicetaintrules`
- `create(_:_:)`: `POST /apis/resource.k8s.io/v1beta2/devicetaintrules`
- `deleteCollection(_:_:)`: `DELETE /apis/resource.k8s.io/v1beta2/devicetaintrules`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1beta2/devicetaintrules/{name}`
- `replace(name:_:_:)`: `PUT /apis/resource.k8s.io/v1beta2/devicetaintrules/{name}`
- `patch(name:_:_:)`: `PATCH /apis/resource.k8s.io/v1beta2/devicetaintrules/{name}`
- `delete(name:_:_:)`: `DELETE /apis/resource.k8s.io/v1beta2/devicetaintrules/{name}`

### `KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Status`

- `get(name:_:)`: `GET /apis/resource.k8s.io/v1beta2/devicetaintrules/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/resource.k8s.io/v1beta2/devicetaintrules/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/resource.k8s.io/v1beta2/devicetaintrules/{name}/status`

### `KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates`

- `watch(namespace:_:)`: `GET /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaimtemplates?watch=true`
- `list(namespace:_:)`: `GET /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaimtemplates`
- `create(namespace:_:_:)`: `POST /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaimtemplates`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaimtemplates`
- `get(namespace:name:_:)`: `GET /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaimtemplates/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaimtemplates/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaimtemplates/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaimtemplates/{name}`

### `KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims`

- `watch(namespace:_:)`: `GET /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaims?watch=true`
- `list(namespace:_:)`: `GET /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaims`
- `create(namespace:_:_:)`: `POST /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaims`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaims`
- `get(namespace:name:_:)`: `GET /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaims/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaims/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaims/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaims/{name}`

### `KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Status`

- `get(namespace:name:_:)`: `GET /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaims/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaims/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/resource.k8s.io/v1beta2/namespaces/{namespace}/resourceclaims/{name}/status`

### `KubernetesContracts3.Resource.V1beta2.ResourceClaimTemplates`

- `watch(_:)`: `GET /apis/resource.k8s.io/v1beta2/resourceclaimtemplates?watch=true`
- `list(_:)`: `GET /apis/resource.k8s.io/v1beta2/resourceclaimtemplates`

### `KubernetesContracts3.Resource.V1beta2.ResourceClaims`

- `watch(_:)`: `GET /apis/resource.k8s.io/v1beta2/resourceclaims?watch=true`
- `list(_:)`: `GET /apis/resource.k8s.io/v1beta2/resourceclaims`

### `KubernetesContracts3.Resource.V1beta2.ResourceSlices`

- `watch(_:)`: `GET /apis/resource.k8s.io/v1beta2/resourceslices?watch=true`
- `list(_:)`: `GET /apis/resource.k8s.io/v1beta2/resourceslices`
- `create(_:_:)`: `POST /apis/resource.k8s.io/v1beta2/resourceslices`
- `deleteCollection(_:_:)`: `DELETE /apis/resource.k8s.io/v1beta2/resourceslices`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1beta2/resourceslices/{name}`
- `replace(name:_:_:)`: `PUT /apis/resource.k8s.io/v1beta2/resourceslices/{name}`
- `patch(name:_:_:)`: `PATCH /apis/resource.k8s.io/v1beta2/resourceslices/{name}`
- `delete(name:_:_:)`: `DELETE /apis/resource.k8s.io/v1beta2/resourceslices/{name}`

### `KubernetesContracts3.Resource.V1beta2.Watch.DeviceClasses`

- `get(_:)`: `GET /apis/resource.k8s.io/v1beta2/watch/deviceclasses`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1beta2/watch/deviceclasses/{name}`

### `KubernetesContracts3.Resource.V1beta2.Watch.DeviceTaintRules`

- `get(_:)`: `GET /apis/resource.k8s.io/v1beta2/watch/devicetaintrules`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1beta2/watch/devicetaintrules/{name}`

### `KubernetesContracts3.Resource.V1beta2.Watch.Namespaces.ResourceClaimTemplates`

- `get(namespace:_:)`: `GET /apis/resource.k8s.io/v1beta2/watch/namespaces/{namespace}/resourceclaimtemplates`
- `get(namespace:name:_:)`: `GET /apis/resource.k8s.io/v1beta2/watch/namespaces/{namespace}/resourceclaimtemplates/{name}`

### `KubernetesContracts3.Resource.V1beta2.Watch.Namespaces.ResourceClaims`

- `get(namespace:_:)`: `GET /apis/resource.k8s.io/v1beta2/watch/namespaces/{namespace}/resourceclaims`
- `get(namespace:name:_:)`: `GET /apis/resource.k8s.io/v1beta2/watch/namespaces/{namespace}/resourceclaims/{name}`

### `KubernetesContracts3.Resource.V1beta2.Watch.ResourceClaimTemplates`

- `get(_:)`: `GET /apis/resource.k8s.io/v1beta2/watch/resourceclaimtemplates`

### `KubernetesContracts3.Resource.V1beta2.Watch.ResourceClaims`

- `get(_:)`: `GET /apis/resource.k8s.io/v1beta2/watch/resourceclaims`

### `KubernetesContracts3.Resource.V1beta2.Watch.ResourceSlices`

- `get(_:)`: `GET /apis/resource.k8s.io/v1beta2/watch/resourceslices`
- `get(name:_:)`: `GET /apis/resource.k8s.io/v1beta2/watch/resourceslices/{name}`

### `KubernetesContracts3.WellKnown.OpenidConfiguration`

- `get()`: `GET /.well-known/openid-configuration/`

### `KubernetesContracts4.Apiextensions`

- `get()`: `GET /apis/apiextensions.k8s.io/`

### `KubernetesContracts4.Apiextensions.V1`

- `get()`: `GET /apis/apiextensions.k8s.io/v1/`

### `KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions`

- `watch(_:)`: `GET /apis/apiextensions.k8s.io/v1/customresourcedefinitions?watch=true`
- `list(_:)`: `GET /apis/apiextensions.k8s.io/v1/customresourcedefinitions`
- `create(_:_:)`: `POST /apis/apiextensions.k8s.io/v1/customresourcedefinitions`
- `deleteCollection(_:_:)`: `DELETE /apis/apiextensions.k8s.io/v1/customresourcedefinitions`
- `get(name:_:)`: `GET /apis/apiextensions.k8s.io/v1/customresourcedefinitions/{name}`
- `replace(name:_:_:)`: `PUT /apis/apiextensions.k8s.io/v1/customresourcedefinitions/{name}`
- `patch(name:_:_:)`: `PATCH /apis/apiextensions.k8s.io/v1/customresourcedefinitions/{name}`
- `delete(name:_:_:)`: `DELETE /apis/apiextensions.k8s.io/v1/customresourcedefinitions/{name}`

### `KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status`

- `get(name:_:)`: `GET /apis/apiextensions.k8s.io/v1/customresourcedefinitions/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/apiextensions.k8s.io/v1/customresourcedefinitions/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/apiextensions.k8s.io/v1/customresourcedefinitions/{name}/status`

### `KubernetesContracts4.Apiextensions.V1.Watch.CustomResourceDefinitions`

- `get(_:)`: `GET /apis/apiextensions.k8s.io/v1/watch/customresourcedefinitions`
- `get(name:_:)`: `GET /apis/apiextensions.k8s.io/v1/watch/customresourcedefinitions/{name}`

### `KubernetesContracts4.Apiregistration`

- `get()`: `GET /apis/apiregistration.k8s.io/`

### `KubernetesContracts4.Apiregistration.V1`

- `get()`: `GET /apis/apiregistration.k8s.io/v1/`

### `KubernetesContracts4.Apiregistration.V1.ApiServices`

- `watch(_:)`: `GET /apis/apiregistration.k8s.io/v1/apiservices?watch=true`
- `list(_:)`: `GET /apis/apiregistration.k8s.io/v1/apiservices`
- `create(_:_:)`: `POST /apis/apiregistration.k8s.io/v1/apiservices`
- `deleteCollection(_:_:)`: `DELETE /apis/apiregistration.k8s.io/v1/apiservices`
- `get(name:_:)`: `GET /apis/apiregistration.k8s.io/v1/apiservices/{name}`
- `replace(name:_:_:)`: `PUT /apis/apiregistration.k8s.io/v1/apiservices/{name}`
- `patch(name:_:_:)`: `PATCH /apis/apiregistration.k8s.io/v1/apiservices/{name}`
- `delete(name:_:_:)`: `DELETE /apis/apiregistration.k8s.io/v1/apiservices/{name}`

### `KubernetesContracts4.Apiregistration.V1.ApiServices.Status`

- `get(name:_:)`: `GET /apis/apiregistration.k8s.io/v1/apiservices/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/apiregistration.k8s.io/v1/apiservices/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/apiregistration.k8s.io/v1/apiservices/{name}/status`

### `KubernetesContracts4.Apiregistration.V1.Watch.ApiServices`

- `get(_:)`: `GET /apis/apiregistration.k8s.io/v1/watch/apiservices`
- `get(name:_:)`: `GET /apis/apiregistration.k8s.io/v1/watch/apiservices/{name}`

### `KubernetesContracts4.Apps`

- `get()`: `GET /apis/apps/`

### `KubernetesContracts4.Apps.V1`

- `get()`: `GET /apis/apps/v1/`

### `KubernetesContracts4.Apps.V1.ControllerRevisions`

- `watch(_:)`: `GET /apis/apps/v1/controllerrevisions?watch=true`
- `list(_:)`: `GET /apis/apps/v1/controllerrevisions`

### `KubernetesContracts4.Apps.V1.DaemonSets`

- `watch(_:)`: `GET /apis/apps/v1/daemonsets?watch=true`
- `list(_:)`: `GET /apis/apps/v1/daemonsets`

### `KubernetesContracts4.Apps.V1.Deployments`

- `watch(_:)`: `GET /apis/apps/v1/deployments?watch=true`
- `list(_:)`: `GET /apis/apps/v1/deployments`

### `KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions`

- `watch(namespace:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/controllerrevisions?watch=true`
- `list(namespace:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/controllerrevisions`
- `create(namespace:_:_:)`: `POST /apis/apps/v1/namespaces/{namespace}/controllerrevisions`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/apps/v1/namespaces/{namespace}/controllerrevisions`
- `get(namespace:name:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/controllerrevisions/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/apps/v1/namespaces/{namespace}/controllerrevisions/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/apps/v1/namespaces/{namespace}/controllerrevisions/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/apps/v1/namespaces/{namespace}/controllerrevisions/{name}`

### `KubernetesContracts4.Apps.V1.Namespaces.DaemonSets`

- `watch(namespace:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/daemonsets?watch=true`
- `list(namespace:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/daemonsets`
- `create(namespace:_:_:)`: `POST /apis/apps/v1/namespaces/{namespace}/daemonsets`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/apps/v1/namespaces/{namespace}/daemonsets`
- `get(namespace:name:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/daemonsets/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/apps/v1/namespaces/{namespace}/daemonsets/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/apps/v1/namespaces/{namespace}/daemonsets/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/apps/v1/namespaces/{namespace}/daemonsets/{name}`

### `KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Status`

- `get(namespace:name:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/daemonsets/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/apps/v1/namespaces/{namespace}/daemonsets/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/apps/v1/namespaces/{namespace}/daemonsets/{name}/status`

### `KubernetesContracts4.Apps.V1.Namespaces.Deployments`

- `watch(namespace:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/deployments?watch=true`
- `list(namespace:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/deployments`
- `create(namespace:_:_:)`: `POST /apis/apps/v1/namespaces/{namespace}/deployments`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/apps/v1/namespaces/{namespace}/deployments`
- `get(namespace:name:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/deployments/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/apps/v1/namespaces/{namespace}/deployments/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/apps/v1/namespaces/{namespace}/deployments/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/apps/v1/namespaces/{namespace}/deployments/{name}`

### `KubernetesContracts4.Apps.V1.Namespaces.Deployments.Scale`

- `get(namespace:name:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/deployments/{name}/scale`
- `replace(namespace:name:_:_:)`: `PUT /apis/apps/v1/namespaces/{namespace}/deployments/{name}/scale`
- `patch(namespace:name:_:_:)`: `PATCH /apis/apps/v1/namespaces/{namespace}/deployments/{name}/scale`

### `KubernetesContracts4.Apps.V1.Namespaces.Deployments.Status`

- `get(namespace:name:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/deployments/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/apps/v1/namespaces/{namespace}/deployments/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/apps/v1/namespaces/{namespace}/deployments/{name}/status`

### `KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets`

- `watch(namespace:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/replicasets?watch=true`
- `list(namespace:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/replicasets`
- `create(namespace:_:_:)`: `POST /apis/apps/v1/namespaces/{namespace}/replicasets`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/apps/v1/namespaces/{namespace}/replicasets`
- `get(namespace:name:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/replicasets/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/apps/v1/namespaces/{namespace}/replicasets/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/apps/v1/namespaces/{namespace}/replicasets/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/apps/v1/namespaces/{namespace}/replicasets/{name}`

### `KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Scale`

- `get(namespace:name:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/replicasets/{name}/scale`
- `replace(namespace:name:_:_:)`: `PUT /apis/apps/v1/namespaces/{namespace}/replicasets/{name}/scale`
- `patch(namespace:name:_:_:)`: `PATCH /apis/apps/v1/namespaces/{namespace}/replicasets/{name}/scale`

### `KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Status`

- `get(namespace:name:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/replicasets/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/apps/v1/namespaces/{namespace}/replicasets/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/apps/v1/namespaces/{namespace}/replicasets/{name}/status`

### `KubernetesContracts4.Apps.V1.Namespaces.StatefulSets`

- `watch(namespace:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/statefulsets?watch=true`
- `list(namespace:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/statefulsets`
- `create(namespace:_:_:)`: `POST /apis/apps/v1/namespaces/{namespace}/statefulsets`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/apps/v1/namespaces/{namespace}/statefulsets`
- `get(namespace:name:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/statefulsets/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/apps/v1/namespaces/{namespace}/statefulsets/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/apps/v1/namespaces/{namespace}/statefulsets/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/apps/v1/namespaces/{namespace}/statefulsets/{name}`

### `KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Scale`

- `get(namespace:name:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/statefulsets/{name}/scale`
- `replace(namespace:name:_:_:)`: `PUT /apis/apps/v1/namespaces/{namespace}/statefulsets/{name}/scale`
- `patch(namespace:name:_:_:)`: `PATCH /apis/apps/v1/namespaces/{namespace}/statefulsets/{name}/scale`

### `KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status`

- `get(namespace:name:_:)`: `GET /apis/apps/v1/namespaces/{namespace}/statefulsets/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/apps/v1/namespaces/{namespace}/statefulsets/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/apps/v1/namespaces/{namespace}/statefulsets/{name}/status`

### `KubernetesContracts4.Apps.V1.ReplicaSets`

- `watch(_:)`: `GET /apis/apps/v1/replicasets?watch=true`
- `list(_:)`: `GET /apis/apps/v1/replicasets`

### `KubernetesContracts4.Apps.V1.StatefulSets`

- `watch(_:)`: `GET /apis/apps/v1/statefulsets?watch=true`
- `list(_:)`: `GET /apis/apps/v1/statefulsets`

### `KubernetesContracts4.Apps.V1.Watch.ControllerRevisions`

- `get(_:)`: `GET /apis/apps/v1/watch/controllerrevisions`

### `KubernetesContracts4.Apps.V1.Watch.DaemonSets`

- `get(_:)`: `GET /apis/apps/v1/watch/daemonsets`

### `KubernetesContracts4.Apps.V1.Watch.Deployments`

- `get(_:)`: `GET /apis/apps/v1/watch/deployments`

### `KubernetesContracts4.Apps.V1.Watch.Namespaces.ControllerRevisions`

- `get(namespace:_:)`: `GET /apis/apps/v1/watch/namespaces/{namespace}/controllerrevisions`
- `get(namespace:name:_:)`: `GET /apis/apps/v1/watch/namespaces/{namespace}/controllerrevisions/{name}`

### `KubernetesContracts4.Apps.V1.Watch.Namespaces.DaemonSets`

- `get(namespace:_:)`: `GET /apis/apps/v1/watch/namespaces/{namespace}/daemonsets`
- `get(namespace:name:_:)`: `GET /apis/apps/v1/watch/namespaces/{namespace}/daemonsets/{name}`

### `KubernetesContracts4.Apps.V1.Watch.Namespaces.Deployments`

- `get(namespace:_:)`: `GET /apis/apps/v1/watch/namespaces/{namespace}/deployments`
- `get(namespace:name:_:)`: `GET /apis/apps/v1/watch/namespaces/{namespace}/deployments/{name}`

### `KubernetesContracts4.Apps.V1.Watch.Namespaces.ReplicaSets`

- `get(namespace:_:)`: `GET /apis/apps/v1/watch/namespaces/{namespace}/replicasets`
- `get(namespace:name:_:)`: `GET /apis/apps/v1/watch/namespaces/{namespace}/replicasets/{name}`

### `KubernetesContracts4.Apps.V1.Watch.Namespaces.StatefulSets`

- `get(namespace:_:)`: `GET /apis/apps/v1/watch/namespaces/{namespace}/statefulsets`
- `get(namespace:name:_:)`: `GET /apis/apps/v1/watch/namespaces/{namespace}/statefulsets/{name}`

### `KubernetesContracts4.Apps.V1.Watch.ReplicaSets`

- `get(_:)`: `GET /apis/apps/v1/watch/replicasets`

### `KubernetesContracts4.Apps.V1.Watch.StatefulSets`

- `get(_:)`: `GET /apis/apps/v1/watch/statefulsets`

### `KubernetesContracts4.Authentication`

- `get()`: `GET /apis/authentication.k8s.io/`

### `KubernetesContracts4.Authentication.V1`

- `get()`: `GET /apis/authentication.k8s.io/v1/`

### `KubernetesContracts4.Authentication.V1.SelfSubjectReviews`

- `create(_:_:)`: `POST /apis/authentication.k8s.io/v1/selfsubjectreviews`

### `KubernetesContracts4.Authentication.V1.TokenReviews`

- `create(_:_:)`: `POST /apis/authentication.k8s.io/v1/tokenreviews`

### `KubernetesContracts4.Authorization`

- `get()`: `GET /apis/authorization.k8s.io/`

### `KubernetesContracts4.Authorization.V1`

- `get()`: `GET /apis/authorization.k8s.io/v1/`

### `KubernetesContracts4.Authorization.V1.Namespaces`

- `localSubjectAccessReviews(namespace:_:_:)`: `POST /apis/authorization.k8s.io/v1/namespaces/{namespace}/localsubjectaccessreviews`

### `KubernetesContracts4.Authorization.V1.SelfSubjectAccessReviews`

- `create(_:_:)`: `POST /apis/authorization.k8s.io/v1/selfsubjectaccessreviews`

### `KubernetesContracts4.Authorization.V1.SelfSubjectRulesReviews`

- `create(_:_:)`: `POST /apis/authorization.k8s.io/v1/selfsubjectrulesreviews`

### `KubernetesContracts4.Authorization.V1.SubjectAccessReviews`

- `create(_:_:)`: `POST /apis/authorization.k8s.io/v1/subjectaccessreviews`

### `KubernetesContracts5.Autoscaling`

- `get()`: `GET /apis/autoscaling/`

### `KubernetesContracts5.Autoscaling.V1`

- `get()`: `GET /apis/autoscaling/v1/`

### `KubernetesContracts5.Autoscaling.V1.HorizontalPodAutoscalers`

- `watch(_:)`: `GET /apis/autoscaling/v1/horizontalpodautoscalers?watch=true`
- `list(_:)`: `GET /apis/autoscaling/v1/horizontalpodautoscalers`

### `KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers`

- `watch(namespace:_:)`: `GET /apis/autoscaling/v1/namespaces/{namespace}/horizontalpodautoscalers?watch=true`
- `list(namespace:_:)`: `GET /apis/autoscaling/v1/namespaces/{namespace}/horizontalpodautoscalers`
- `create(namespace:_:_:)`: `POST /apis/autoscaling/v1/namespaces/{namespace}/horizontalpodautoscalers`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/autoscaling/v1/namespaces/{namespace}/horizontalpodautoscalers`
- `get(namespace:name:_:)`: `GET /apis/autoscaling/v1/namespaces/{namespace}/horizontalpodautoscalers/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/autoscaling/v1/namespaces/{namespace}/horizontalpodautoscalers/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/autoscaling/v1/namespaces/{namespace}/horizontalpodautoscalers/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/autoscaling/v1/namespaces/{namespace}/horizontalpodautoscalers/{name}`

### `KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Status`

- `get(namespace:name:_:)`: `GET /apis/autoscaling/v1/namespaces/{namespace}/horizontalpodautoscalers/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/autoscaling/v1/namespaces/{namespace}/horizontalpodautoscalers/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/autoscaling/v1/namespaces/{namespace}/horizontalpodautoscalers/{name}/status`

### `KubernetesContracts5.Autoscaling.V1.Watch.HorizontalPodAutoscalers`

- `get(_:)`: `GET /apis/autoscaling/v1/watch/horizontalpodautoscalers`

### `KubernetesContracts5.Autoscaling.V1.Watch.Namespaces.HorizontalPodAutoscalers`

- `get(namespace:_:)`: `GET /apis/autoscaling/v1/watch/namespaces/{namespace}/horizontalpodautoscalers`
- `get(namespace:name:_:)`: `GET /apis/autoscaling/v1/watch/namespaces/{namespace}/horizontalpodautoscalers/{name}`

### `KubernetesContracts5.Autoscaling.V2`

- `get()`: `GET /apis/autoscaling/v2/`

### `KubernetesContracts5.Autoscaling.V2.HorizontalPodAutoscalers`

- `watch(_:)`: `GET /apis/autoscaling/v2/horizontalpodautoscalers?watch=true`
- `list(_:)`: `GET /apis/autoscaling/v2/horizontalpodautoscalers`

### `KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers`

- `watch(namespace:_:)`: `GET /apis/autoscaling/v2/namespaces/{namespace}/horizontalpodautoscalers?watch=true`
- `list(namespace:_:)`: `GET /apis/autoscaling/v2/namespaces/{namespace}/horizontalpodautoscalers`
- `create(namespace:_:_:)`: `POST /apis/autoscaling/v2/namespaces/{namespace}/horizontalpodautoscalers`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/autoscaling/v2/namespaces/{namespace}/horizontalpodautoscalers`
- `get(namespace:name:_:)`: `GET /apis/autoscaling/v2/namespaces/{namespace}/horizontalpodautoscalers/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/autoscaling/v2/namespaces/{namespace}/horizontalpodautoscalers/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/autoscaling/v2/namespaces/{namespace}/horizontalpodautoscalers/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/autoscaling/v2/namespaces/{namespace}/horizontalpodautoscalers/{name}`

### `KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status`

- `get(namespace:name:_:)`: `GET /apis/autoscaling/v2/namespaces/{namespace}/horizontalpodautoscalers/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/autoscaling/v2/namespaces/{namespace}/horizontalpodautoscalers/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/autoscaling/v2/namespaces/{namespace}/horizontalpodautoscalers/{name}/status`

### `KubernetesContracts5.Autoscaling.V2.Watch.HorizontalPodAutoscalers`

- `get(_:)`: `GET /apis/autoscaling/v2/watch/horizontalpodautoscalers`

### `KubernetesContracts5.Autoscaling.V2.Watch.Namespaces.HorizontalPodAutoscalers`

- `get(namespace:_:)`: `GET /apis/autoscaling/v2/watch/namespaces/{namespace}/horizontalpodautoscalers`
- `get(namespace:name:_:)`: `GET /apis/autoscaling/v2/watch/namespaces/{namespace}/horizontalpodautoscalers/{name}`

### `KubernetesContracts5.Batch`

- `get()`: `GET /apis/batch/`

### `KubernetesContracts5.Batch.V1`

- `get()`: `GET /apis/batch/v1/`

### `KubernetesContracts5.Batch.V1.CronJobs`

- `watch(_:)`: `GET /apis/batch/v1/cronjobs?watch=true`
- `list(_:)`: `GET /apis/batch/v1/cronjobs`

### `KubernetesContracts5.Batch.V1.Jobs`

- `watch(_:)`: `GET /apis/batch/v1/jobs?watch=true`
- `list(_:)`: `GET /apis/batch/v1/jobs`

### `KubernetesContracts5.Batch.V1.Namespaces.CronJobs`

- `watch(namespace:_:)`: `GET /apis/batch/v1/namespaces/{namespace}/cronjobs?watch=true`
- `list(namespace:_:)`: `GET /apis/batch/v1/namespaces/{namespace}/cronjobs`
- `create(namespace:_:_:)`: `POST /apis/batch/v1/namespaces/{namespace}/cronjobs`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/batch/v1/namespaces/{namespace}/cronjobs`
- `get(namespace:name:_:)`: `GET /apis/batch/v1/namespaces/{namespace}/cronjobs/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/batch/v1/namespaces/{namespace}/cronjobs/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/batch/v1/namespaces/{namespace}/cronjobs/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/batch/v1/namespaces/{namespace}/cronjobs/{name}`

### `KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Status`

- `get(namespace:name:_:)`: `GET /apis/batch/v1/namespaces/{namespace}/cronjobs/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/batch/v1/namespaces/{namespace}/cronjobs/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/batch/v1/namespaces/{namespace}/cronjobs/{name}/status`

### `KubernetesContracts5.Batch.V1.Namespaces.Jobs`

- `watch(namespace:_:)`: `GET /apis/batch/v1/namespaces/{namespace}/jobs?watch=true`
- `list(namespace:_:)`: `GET /apis/batch/v1/namespaces/{namespace}/jobs`
- `create(namespace:_:_:)`: `POST /apis/batch/v1/namespaces/{namespace}/jobs`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/batch/v1/namespaces/{namespace}/jobs`
- `get(namespace:name:_:)`: `GET /apis/batch/v1/namespaces/{namespace}/jobs/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/batch/v1/namespaces/{namespace}/jobs/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/batch/v1/namespaces/{namespace}/jobs/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/batch/v1/namespaces/{namespace}/jobs/{name}`

### `KubernetesContracts5.Batch.V1.Namespaces.Jobs.Status`

- `get(namespace:name:_:)`: `GET /apis/batch/v1/namespaces/{namespace}/jobs/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/batch/v1/namespaces/{namespace}/jobs/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/batch/v1/namespaces/{namespace}/jobs/{name}/status`

### `KubernetesContracts5.Batch.V1.Watch.CronJobs`

- `get(_:)`: `GET /apis/batch/v1/watch/cronjobs`

### `KubernetesContracts5.Batch.V1.Watch.Jobs`

- `get(_:)`: `GET /apis/batch/v1/watch/jobs`

### `KubernetesContracts5.Batch.V1.Watch.Namespaces.CronJobs`

- `get(namespace:_:)`: `GET /apis/batch/v1/watch/namespaces/{namespace}/cronjobs`
- `get(namespace:name:_:)`: `GET /apis/batch/v1/watch/namespaces/{namespace}/cronjobs/{name}`

### `KubernetesContracts5.Batch.V1.Watch.Namespaces.Jobs`

- `get(namespace:_:)`: `GET /apis/batch/v1/watch/namespaces/{namespace}/jobs`
- `get(namespace:name:_:)`: `GET /apis/batch/v1/watch/namespaces/{namespace}/jobs/{name}`

### `KubernetesContracts5.Certificates`

- `get()`: `GET /apis/certificates.k8s.io/`

### `KubernetesContracts5.Certificates.V1`

- `get()`: `GET /apis/certificates.k8s.io/v1/`

### `KubernetesContracts5.Certificates.V1.CertificateSigningRequests`

- `watch(_:)`: `GET /apis/certificates.k8s.io/v1/certificatesigningrequests?watch=true`
- `list(_:)`: `GET /apis/certificates.k8s.io/v1/certificatesigningrequests`
- `create(_:_:)`: `POST /apis/certificates.k8s.io/v1/certificatesigningrequests`
- `deleteCollection(_:_:)`: `DELETE /apis/certificates.k8s.io/v1/certificatesigningrequests`
- `get(name:_:)`: `GET /apis/certificates.k8s.io/v1/certificatesigningrequests/{name}`
- `replace(name:_:_:)`: `PUT /apis/certificates.k8s.io/v1/certificatesigningrequests/{name}`
- `patch(name:_:_:)`: `PATCH /apis/certificates.k8s.io/v1/certificatesigningrequests/{name}`
- `delete(name:_:_:)`: `DELETE /apis/certificates.k8s.io/v1/certificatesigningrequests/{name}`

### `KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval`

- `get(name:_:)`: `GET /apis/certificates.k8s.io/v1/certificatesigningrequests/{name}/approval`
- `replace(name:_:_:)`: `PUT /apis/certificates.k8s.io/v1/certificatesigningrequests/{name}/approval`
- `patch(name:_:_:)`: `PATCH /apis/certificates.k8s.io/v1/certificatesigningrequests/{name}/approval`

### `KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Status`

- `get(name:_:)`: `GET /apis/certificates.k8s.io/v1/certificatesigningrequests/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/certificates.k8s.io/v1/certificatesigningrequests/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/certificates.k8s.io/v1/certificatesigningrequests/{name}/status`

### `KubernetesContracts5.Certificates.V1.ClusterTrustBundles`

- `watch(_:)`: `GET /apis/certificates.k8s.io/v1/clustertrustbundles?watch=true`
- `list(_:)`: `GET /apis/certificates.k8s.io/v1/clustertrustbundles`
- `create(_:_:)`: `POST /apis/certificates.k8s.io/v1/clustertrustbundles`
- `deleteCollection(_:_:)`: `DELETE /apis/certificates.k8s.io/v1/clustertrustbundles`
- `get(name:_:)`: `GET /apis/certificates.k8s.io/v1/clustertrustbundles/{name}`
- `replace(name:_:_:)`: `PUT /apis/certificates.k8s.io/v1/clustertrustbundles/{name}`
- `patch(name:_:_:)`: `PATCH /apis/certificates.k8s.io/v1/clustertrustbundles/{name}`
- `delete(name:_:_:)`: `DELETE /apis/certificates.k8s.io/v1/clustertrustbundles/{name}`

### `KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests`

- `watch(namespace:_:)`: `GET /apis/certificates.k8s.io/v1/namespaces/{namespace}/podcertificaterequests?watch=true`
- `list(namespace:_:)`: `GET /apis/certificates.k8s.io/v1/namespaces/{namespace}/podcertificaterequests`
- `create(namespace:_:_:)`: `POST /apis/certificates.k8s.io/v1/namespaces/{namespace}/podcertificaterequests`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/certificates.k8s.io/v1/namespaces/{namespace}/podcertificaterequests`
- `get(namespace:name:_:)`: `GET /apis/certificates.k8s.io/v1/namespaces/{namespace}/podcertificaterequests/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/certificates.k8s.io/v1/namespaces/{namespace}/podcertificaterequests/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/certificates.k8s.io/v1/namespaces/{namespace}/podcertificaterequests/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/certificates.k8s.io/v1/namespaces/{namespace}/podcertificaterequests/{name}`

### `KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Status`

- `get(namespace:name:_:)`: `GET /apis/certificates.k8s.io/v1/namespaces/{namespace}/podcertificaterequests/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/certificates.k8s.io/v1/namespaces/{namespace}/podcertificaterequests/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/certificates.k8s.io/v1/namespaces/{namespace}/podcertificaterequests/{name}/status`

### `KubernetesContracts5.Certificates.V1.PodCertificateRequests`

- `watch(_:)`: `GET /apis/certificates.k8s.io/v1/podcertificaterequests?watch=true`
- `list(_:)`: `GET /apis/certificates.k8s.io/v1/podcertificaterequests`

### `KubernetesContracts5.Certificates.V1.Watch.CertificateSigningRequests`

- `get(_:)`: `GET /apis/certificates.k8s.io/v1/watch/certificatesigningrequests`
- `get(name:_:)`: `GET /apis/certificates.k8s.io/v1/watch/certificatesigningrequests/{name}`

### `KubernetesContracts5.Certificates.V1.Watch.ClusterTrustBundles`

- `get(_:)`: `GET /apis/certificates.k8s.io/v1/watch/clustertrustbundles`
- `get(name:_:)`: `GET /apis/certificates.k8s.io/v1/watch/clustertrustbundles/{name}`

### `KubernetesContracts5.Certificates.V1.Watch.Namespaces.PodCertificateRequests`

- `get(namespace:_:)`: `GET /apis/certificates.k8s.io/v1/watch/namespaces/{namespace}/podcertificaterequests`
- `get(namespace:name:_:)`: `GET /apis/certificates.k8s.io/v1/watch/namespaces/{namespace}/podcertificaterequests/{name}`

### `KubernetesContracts5.Certificates.V1.Watch.PodCertificateRequests`

- `get(_:)`: `GET /apis/certificates.k8s.io/v1/watch/podcertificaterequests`

### `KubernetesContracts5.Certificates.V1beta1`

- `get()`: `GET /apis/certificates.k8s.io/v1beta1/`

### `KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles`

- `watch(_:)`: `GET /apis/certificates.k8s.io/v1beta1/clustertrustbundles?watch=true`
- `list(_:)`: `GET /apis/certificates.k8s.io/v1beta1/clustertrustbundles`
- `create(_:_:)`: `POST /apis/certificates.k8s.io/v1beta1/clustertrustbundles`
- `deleteCollection(_:_:)`: `DELETE /apis/certificates.k8s.io/v1beta1/clustertrustbundles`
- `get(name:_:)`: `GET /apis/certificates.k8s.io/v1beta1/clustertrustbundles/{name}`
- `replace(name:_:_:)`: `PUT /apis/certificates.k8s.io/v1beta1/clustertrustbundles/{name}`
- `patch(name:_:_:)`: `PATCH /apis/certificates.k8s.io/v1beta1/clustertrustbundles/{name}`
- `delete(name:_:_:)`: `DELETE /apis/certificates.k8s.io/v1beta1/clustertrustbundles/{name}`

### `KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests`

- `watch(namespace:_:)`: `GET /apis/certificates.k8s.io/v1beta1/namespaces/{namespace}/podcertificaterequests?watch=true`
- `list(namespace:_:)`: `GET /apis/certificates.k8s.io/v1beta1/namespaces/{namespace}/podcertificaterequests`
- `create(namespace:_:_:)`: `POST /apis/certificates.k8s.io/v1beta1/namespaces/{namespace}/podcertificaterequests`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/certificates.k8s.io/v1beta1/namespaces/{namespace}/podcertificaterequests`
- `get(namespace:name:_:)`: `GET /apis/certificates.k8s.io/v1beta1/namespaces/{namespace}/podcertificaterequests/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/certificates.k8s.io/v1beta1/namespaces/{namespace}/podcertificaterequests/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/certificates.k8s.io/v1beta1/namespaces/{namespace}/podcertificaterequests/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/certificates.k8s.io/v1beta1/namespaces/{namespace}/podcertificaterequests/{name}`

### `KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status`

- `get(namespace:name:_:)`: `GET /apis/certificates.k8s.io/v1beta1/namespaces/{namespace}/podcertificaterequests/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/certificates.k8s.io/v1beta1/namespaces/{namespace}/podcertificaterequests/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/certificates.k8s.io/v1beta1/namespaces/{namespace}/podcertificaterequests/{name}/status`

### `KubernetesContracts5.Certificates.V1beta1.PodCertificateRequests`

- `watch(_:)`: `GET /apis/certificates.k8s.io/v1beta1/podcertificaterequests?watch=true`
- `list(_:)`: `GET /apis/certificates.k8s.io/v1beta1/podcertificaterequests`

### `KubernetesContracts5.Certificates.V1beta1.Watch.ClusterTrustBundles`

- `get(_:)`: `GET /apis/certificates.k8s.io/v1beta1/watch/clustertrustbundles`
- `get(name:_:)`: `GET /apis/certificates.k8s.io/v1beta1/watch/clustertrustbundles/{name}`

### `KubernetesContracts5.Certificates.V1beta1.Watch.Namespaces.PodCertificateRequests`

- `get(namespace:_:)`: `GET /apis/certificates.k8s.io/v1beta1/watch/namespaces/{namespace}/podcertificaterequests`
- `get(namespace:name:_:)`: `GET /apis/certificates.k8s.io/v1beta1/watch/namespaces/{namespace}/podcertificaterequests/{name}`

### `KubernetesContracts5.Certificates.V1beta1.Watch.PodCertificateRequests`

- `get(_:)`: `GET /apis/certificates.k8s.io/v1beta1/watch/podcertificaterequests`

### `KubernetesContracts6.Coordination`

- `get()`: `GET /apis/coordination.k8s.io/`

### `KubernetesContracts6.Coordination.V1`

- `get()`: `GET /apis/coordination.k8s.io/v1/`

### `KubernetesContracts6.Coordination.V1.Leases`

- `watch(_:)`: `GET /apis/coordination.k8s.io/v1/leases?watch=true`
- `list(_:)`: `GET /apis/coordination.k8s.io/v1/leases`

### `KubernetesContracts6.Coordination.V1.Namespaces.Leases`

- `watch(namespace:_:)`: `GET /apis/coordination.k8s.io/v1/namespaces/{namespace}/leases?watch=true`
- `list(namespace:_:)`: `GET /apis/coordination.k8s.io/v1/namespaces/{namespace}/leases`
- `create(namespace:_:_:)`: `POST /apis/coordination.k8s.io/v1/namespaces/{namespace}/leases`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/coordination.k8s.io/v1/namespaces/{namespace}/leases`
- `get(namespace:name:_:)`: `GET /apis/coordination.k8s.io/v1/namespaces/{namespace}/leases/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/coordination.k8s.io/v1/namespaces/{namespace}/leases/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/coordination.k8s.io/v1/namespaces/{namespace}/leases/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/coordination.k8s.io/v1/namespaces/{namespace}/leases/{name}`

### `KubernetesContracts6.Coordination.V1.Watch.Leases`

- `get(_:)`: `GET /apis/coordination.k8s.io/v1/watch/leases`

### `KubernetesContracts6.Coordination.V1.Watch.Namespaces.Leases`

- `get(namespace:_:)`: `GET /apis/coordination.k8s.io/v1/watch/namespaces/{namespace}/leases`
- `get(namespace:name:_:)`: `GET /apis/coordination.k8s.io/v1/watch/namespaces/{namespace}/leases/{name}`

### `KubernetesContracts6.Coordination.V1alpha2`

- `get()`: `GET /apis/coordination.k8s.io/v1alpha2/`

### `KubernetesContracts6.Coordination.V1alpha2.LeaseCandidates`

- `watch(_:)`: `GET /apis/coordination.k8s.io/v1alpha2/leasecandidates?watch=true`
- `list(_:)`: `GET /apis/coordination.k8s.io/v1alpha2/leasecandidates`

### `KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates`

- `watch(namespace:_:)`: `GET /apis/coordination.k8s.io/v1alpha2/namespaces/{namespace}/leasecandidates?watch=true`
- `list(namespace:_:)`: `GET /apis/coordination.k8s.io/v1alpha2/namespaces/{namespace}/leasecandidates`
- `create(namespace:_:_:)`: `POST /apis/coordination.k8s.io/v1alpha2/namespaces/{namespace}/leasecandidates`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/coordination.k8s.io/v1alpha2/namespaces/{namespace}/leasecandidates`
- `get(namespace:name:_:)`: `GET /apis/coordination.k8s.io/v1alpha2/namespaces/{namespace}/leasecandidates/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/coordination.k8s.io/v1alpha2/namespaces/{namespace}/leasecandidates/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/coordination.k8s.io/v1alpha2/namespaces/{namespace}/leasecandidates/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/coordination.k8s.io/v1alpha2/namespaces/{namespace}/leasecandidates/{name}`

### `KubernetesContracts6.Coordination.V1alpha2.Watch.LeaseCandidates`

- `get(_:)`: `GET /apis/coordination.k8s.io/v1alpha2/watch/leasecandidates`

### `KubernetesContracts6.Coordination.V1alpha2.Watch.Namespaces.LeaseCandidates`

- `get(namespace:_:)`: `GET /apis/coordination.k8s.io/v1alpha2/watch/namespaces/{namespace}/leasecandidates`
- `get(namespace:name:_:)`: `GET /apis/coordination.k8s.io/v1alpha2/watch/namespaces/{namespace}/leasecandidates/{name}`

### `KubernetesContracts6.Coordination.V1beta1`

- `get()`: `GET /apis/coordination.k8s.io/v1beta1/`

### `KubernetesContracts6.Coordination.V1beta1.LeaseCandidates`

- `watch(_:)`: `GET /apis/coordination.k8s.io/v1beta1/leasecandidates?watch=true`
- `list(_:)`: `GET /apis/coordination.k8s.io/v1beta1/leasecandidates`

### `KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates`

- `watch(namespace:_:)`: `GET /apis/coordination.k8s.io/v1beta1/namespaces/{namespace}/leasecandidates?watch=true`
- `list(namespace:_:)`: `GET /apis/coordination.k8s.io/v1beta1/namespaces/{namespace}/leasecandidates`
- `create(namespace:_:_:)`: `POST /apis/coordination.k8s.io/v1beta1/namespaces/{namespace}/leasecandidates`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/coordination.k8s.io/v1beta1/namespaces/{namespace}/leasecandidates`
- `get(namespace:name:_:)`: `GET /apis/coordination.k8s.io/v1beta1/namespaces/{namespace}/leasecandidates/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/coordination.k8s.io/v1beta1/namespaces/{namespace}/leasecandidates/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/coordination.k8s.io/v1beta1/namespaces/{namespace}/leasecandidates/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/coordination.k8s.io/v1beta1/namespaces/{namespace}/leasecandidates/{name}`

### `KubernetesContracts6.Coordination.V1beta1.Watch.LeaseCandidates`

- `get(_:)`: `GET /apis/coordination.k8s.io/v1beta1/watch/leasecandidates`

### `KubernetesContracts6.Coordination.V1beta1.Watch.Namespaces.LeaseCandidates`

- `get(namespace:_:)`: `GET /apis/coordination.k8s.io/v1beta1/watch/namespaces/{namespace}/leasecandidates`
- `get(namespace:name:_:)`: `GET /apis/coordination.k8s.io/v1beta1/watch/namespaces/{namespace}/leasecandidates/{name}`

### `KubernetesContracts6.Discovery`

- `get()`: `GET /apis/discovery.k8s.io/`

### `KubernetesContracts6.Discovery.V1`

- `get()`: `GET /apis/discovery.k8s.io/v1/`

### `KubernetesContracts6.Discovery.V1.EndpointSlices`

- `watch(_:)`: `GET /apis/discovery.k8s.io/v1/endpointslices?watch=true`
- `list(_:)`: `GET /apis/discovery.k8s.io/v1/endpointslices`

### `KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices`

- `watch(namespace:_:)`: `GET /apis/discovery.k8s.io/v1/namespaces/{namespace}/endpointslices?watch=true`
- `list(namespace:_:)`: `GET /apis/discovery.k8s.io/v1/namespaces/{namespace}/endpointslices`
- `create(namespace:_:_:)`: `POST /apis/discovery.k8s.io/v1/namespaces/{namespace}/endpointslices`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/discovery.k8s.io/v1/namespaces/{namespace}/endpointslices`
- `get(namespace:name:_:)`: `GET /apis/discovery.k8s.io/v1/namespaces/{namespace}/endpointslices/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/discovery.k8s.io/v1/namespaces/{namespace}/endpointslices/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/discovery.k8s.io/v1/namespaces/{namespace}/endpointslices/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/discovery.k8s.io/v1/namespaces/{namespace}/endpointslices/{name}`

### `KubernetesContracts6.Discovery.V1.Watch.EndpointSlices`

- `get(_:)`: `GET /apis/discovery.k8s.io/v1/watch/endpointslices`

### `KubernetesContracts6.Discovery.V1.Watch.Namespaces.EndpointSlices`

- `get(namespace:_:)`: `GET /apis/discovery.k8s.io/v1/watch/namespaces/{namespace}/endpointslices`
- `get(namespace:name:_:)`: `GET /apis/discovery.k8s.io/v1/watch/namespaces/{namespace}/endpointslices/{name}`

### `KubernetesContracts6.Events`

- `get()`: `GET /apis/events.k8s.io/`

### `KubernetesContracts6.Events.V1`

- `get()`: `GET /apis/events.k8s.io/v1/`

### `KubernetesContracts6.Events.V1.Events`

- `watch(_:)`: `GET /apis/events.k8s.io/v1/events?watch=true`
- `list(_:)`: `GET /apis/events.k8s.io/v1/events`

### `KubernetesContracts6.Events.V1.Namespaces.Events`

- `watch(namespace:_:)`: `GET /apis/events.k8s.io/v1/namespaces/{namespace}/events?watch=true`
- `list(namespace:_:)`: `GET /apis/events.k8s.io/v1/namespaces/{namespace}/events`
- `create(namespace:_:_:)`: `POST /apis/events.k8s.io/v1/namespaces/{namespace}/events`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/events.k8s.io/v1/namespaces/{namespace}/events`
- `get(namespace:name:_:)`: `GET /apis/events.k8s.io/v1/namespaces/{namespace}/events/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/events.k8s.io/v1/namespaces/{namespace}/events/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/events.k8s.io/v1/namespaces/{namespace}/events/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/events.k8s.io/v1/namespaces/{namespace}/events/{name}`

### `KubernetesContracts6.Events.V1.Watch.Events`

- `get(_:)`: `GET /apis/events.k8s.io/v1/watch/events`

### `KubernetesContracts6.Events.V1.Watch.Namespaces.Events`

- `get(namespace:_:)`: `GET /apis/events.k8s.io/v1/watch/namespaces/{namespace}/events`
- `get(namespace:name:_:)`: `GET /apis/events.k8s.io/v1/watch/namespaces/{namespace}/events/{name}`

### `KubernetesContracts6.FlowcontrolApiserver`

- `get()`: `GET /apis/flowcontrol.apiserver.k8s.io/`

### `KubernetesContracts6.FlowcontrolApiserver.V1`

- `get()`: `GET /apis/flowcontrol.apiserver.k8s.io/v1/`

### `KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas`

- `watch(_:)`: `GET /apis/flowcontrol.apiserver.k8s.io/v1/flowschemas?watch=true`
- `list(_:)`: `GET /apis/flowcontrol.apiserver.k8s.io/v1/flowschemas`
- `create(_:_:)`: `POST /apis/flowcontrol.apiserver.k8s.io/v1/flowschemas`
- `deleteCollection(_:_:)`: `DELETE /apis/flowcontrol.apiserver.k8s.io/v1/flowschemas`
- `get(name:_:)`: `GET /apis/flowcontrol.apiserver.k8s.io/v1/flowschemas/{name}`
- `replace(name:_:_:)`: `PUT /apis/flowcontrol.apiserver.k8s.io/v1/flowschemas/{name}`
- `patch(name:_:_:)`: `PATCH /apis/flowcontrol.apiserver.k8s.io/v1/flowschemas/{name}`
- `delete(name:_:_:)`: `DELETE /apis/flowcontrol.apiserver.k8s.io/v1/flowschemas/{name}`

### `KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Status`

- `get(name:_:)`: `GET /apis/flowcontrol.apiserver.k8s.io/v1/flowschemas/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/flowcontrol.apiserver.k8s.io/v1/flowschemas/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/flowcontrol.apiserver.k8s.io/v1/flowschemas/{name}/status`

### `KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations`

- `watch(_:)`: `GET /apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations?watch=true`
- `list(_:)`: `GET /apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations`
- `create(_:_:)`: `POST /apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations`
- `deleteCollection(_:_:)`: `DELETE /apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations`
- `get(name:_:)`: `GET /apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations/{name}`
- `replace(name:_:_:)`: `PUT /apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations/{name}`
- `patch(name:_:_:)`: `PATCH /apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations/{name}`
- `delete(name:_:_:)`: `DELETE /apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations/{name}`

### `KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status`

- `get(name:_:)`: `GET /apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations/{name}/status`

### `KubernetesContracts6.FlowcontrolApiserver.V1.Watch.FlowSchemas`

- `get(_:)`: `GET /apis/flowcontrol.apiserver.k8s.io/v1/watch/flowschemas`
- `get(name:_:)`: `GET /apis/flowcontrol.apiserver.k8s.io/v1/watch/flowschemas/{name}`

### `KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations`

- `get(_:)`: `GET /apis/flowcontrol.apiserver.k8s.io/v1/watch/prioritylevelconfigurations`
- `get(name:_:)`: `GET /apis/flowcontrol.apiserver.k8s.io/v1/watch/prioritylevelconfigurations/{name}`

### `KubernetesContracts6.InternalApiserver`

- `get()`: `GET /apis/internal.apiserver.k8s.io/`

### `KubernetesContracts6.InternalApiserver.V1alpha1`

- `get()`: `GET /apis/internal.apiserver.k8s.io/v1alpha1/`

### `KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions`

- `watch(_:)`: `GET /apis/internal.apiserver.k8s.io/v1alpha1/storageversions?watch=true`
- `list(_:)`: `GET /apis/internal.apiserver.k8s.io/v1alpha1/storageversions`
- `create(_:_:)`: `POST /apis/internal.apiserver.k8s.io/v1alpha1/storageversions`
- `deleteCollection(_:_:)`: `DELETE /apis/internal.apiserver.k8s.io/v1alpha1/storageversions`
- `get(name:_:)`: `GET /apis/internal.apiserver.k8s.io/v1alpha1/storageversions/{name}`
- `replace(name:_:_:)`: `PUT /apis/internal.apiserver.k8s.io/v1alpha1/storageversions/{name}`
- `patch(name:_:_:)`: `PATCH /apis/internal.apiserver.k8s.io/v1alpha1/storageversions/{name}`
- `delete(name:_:_:)`: `DELETE /apis/internal.apiserver.k8s.io/v1alpha1/storageversions/{name}`

### `KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status`

- `get(name:_:)`: `GET /apis/internal.apiserver.k8s.io/v1alpha1/storageversions/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/internal.apiserver.k8s.io/v1alpha1/storageversions/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/internal.apiserver.k8s.io/v1alpha1/storageversions/{name}/status`

### `KubernetesContracts6.InternalApiserver.V1alpha1.Watch.StorageVersions`

- `get(_:)`: `GET /apis/internal.apiserver.k8s.io/v1alpha1/watch/storageversions`
- `get(name:_:)`: `GET /apis/internal.apiserver.k8s.io/v1alpha1/watch/storageversions/{name}`

### `KubernetesContracts7.Lifecycle`

- `get()`: `GET /apis/lifecycle.k8s.io/`

### `KubernetesContracts7.Lifecycle.V1alpha1`

- `get()`: `GET /apis/lifecycle.k8s.io/v1alpha1/`

### `KubernetesContracts7.Lifecycle.V1alpha1.EvictionRequests`

- `watch(_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/evictionrequests?watch=true`
- `list(_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/evictionrequests`

### `KubernetesContracts7.Lifecycle.V1alpha1.Evictions`

- `watch(_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/evictions?watch=true`
- `list(_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/evictions`

### `KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests`

- `watch(namespace:_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictionrequests?watch=true`
- `list(namespace:_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictionrequests`
- `create(namespace:_:_:)`: `POST /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictionrequests`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictionrequests`
- `get(namespace:name:_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictionrequests/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictionrequests/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictionrequests/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictionrequests/{name}`

### `KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Status`

- `get(namespace:name:_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictionrequests/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictionrequests/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictionrequests/{name}/status`

### `KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions`

- `watch(namespace:_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictions?watch=true`
- `list(namespace:_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictions`
- `create(namespace:_:_:)`: `POST /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictions`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictions`
- `get(namespace:name:_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictions/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictions/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictions/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictions/{name}`

### `KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Status`

- `get(namespace:name:_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictions/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictions/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/lifecycle.k8s.io/v1alpha1/namespaces/{namespace}/evictions/{name}/status`

### `KubernetesContracts7.Lifecycle.V1alpha1.Watch.EvictionRequests`

- `get(_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/watch/evictionrequests`

### `KubernetesContracts7.Lifecycle.V1alpha1.Watch.Evictions`

- `get(_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/watch/evictions`

### `KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.EvictionRequests`

- `get(namespace:_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/watch/namespaces/{namespace}/evictionrequests`
- `get(namespace:name:_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/watch/namespaces/{namespace}/evictionrequests/{name}`

### `KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions`

- `get(namespace:_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/watch/namespaces/{namespace}/evictions`
- `get(namespace:name:_:)`: `GET /apis/lifecycle.k8s.io/v1alpha1/watch/namespaces/{namespace}/evictions/{name}`

### `KubernetesContracts7.Networking`

- `get()`: `GET /apis/networking.k8s.io/`

### `KubernetesContracts7.Networking.V1`

- `get()`: `GET /apis/networking.k8s.io/v1/`

### `KubernetesContracts7.Networking.V1.IngressClasses`

- `watch(_:)`: `GET /apis/networking.k8s.io/v1/ingressclasses?watch=true`
- `list(_:)`: `GET /apis/networking.k8s.io/v1/ingressclasses`
- `create(_:_:)`: `POST /apis/networking.k8s.io/v1/ingressclasses`
- `deleteCollection(_:_:)`: `DELETE /apis/networking.k8s.io/v1/ingressclasses`
- `get(name:_:)`: `GET /apis/networking.k8s.io/v1/ingressclasses/{name}`
- `replace(name:_:_:)`: `PUT /apis/networking.k8s.io/v1/ingressclasses/{name}`
- `patch(name:_:_:)`: `PATCH /apis/networking.k8s.io/v1/ingressclasses/{name}`
- `delete(name:_:_:)`: `DELETE /apis/networking.k8s.io/v1/ingressclasses/{name}`

### `KubernetesContracts7.Networking.V1.Ingresses`

- `watch(_:)`: `GET /apis/networking.k8s.io/v1/ingresses?watch=true`
- `list(_:)`: `GET /apis/networking.k8s.io/v1/ingresses`

### `KubernetesContracts7.Networking.V1.IpAddresses`

- `watch(_:)`: `GET /apis/networking.k8s.io/v1/ipaddresses?watch=true`
- `list(_:)`: `GET /apis/networking.k8s.io/v1/ipaddresses`
- `create(_:_:)`: `POST /apis/networking.k8s.io/v1/ipaddresses`
- `deleteCollection(_:_:)`: `DELETE /apis/networking.k8s.io/v1/ipaddresses`
- `get(name:_:)`: `GET /apis/networking.k8s.io/v1/ipaddresses/{name}`
- `replace(name:_:_:)`: `PUT /apis/networking.k8s.io/v1/ipaddresses/{name}`
- `patch(name:_:_:)`: `PATCH /apis/networking.k8s.io/v1/ipaddresses/{name}`
- `delete(name:_:_:)`: `DELETE /apis/networking.k8s.io/v1/ipaddresses/{name}`

### `KubernetesContracts7.Networking.V1.Namespaces.Ingresses`

- `watch(namespace:_:)`: `GET /apis/networking.k8s.io/v1/namespaces/{namespace}/ingresses?watch=true`
- `list(namespace:_:)`: `GET /apis/networking.k8s.io/v1/namespaces/{namespace}/ingresses`
- `create(namespace:_:_:)`: `POST /apis/networking.k8s.io/v1/namespaces/{namespace}/ingresses`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/networking.k8s.io/v1/namespaces/{namespace}/ingresses`
- `get(namespace:name:_:)`: `GET /apis/networking.k8s.io/v1/namespaces/{namespace}/ingresses/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/networking.k8s.io/v1/namespaces/{namespace}/ingresses/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/networking.k8s.io/v1/namespaces/{namespace}/ingresses/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/networking.k8s.io/v1/namespaces/{namespace}/ingresses/{name}`

### `KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Status`

- `get(namespace:name:_:)`: `GET /apis/networking.k8s.io/v1/namespaces/{namespace}/ingresses/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/networking.k8s.io/v1/namespaces/{namespace}/ingresses/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/networking.k8s.io/v1/namespaces/{namespace}/ingresses/{name}/status`

### `KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies`

- `watch(namespace:_:)`: `GET /apis/networking.k8s.io/v1/namespaces/{namespace}/networkpolicies?watch=true`
- `list(namespace:_:)`: `GET /apis/networking.k8s.io/v1/namespaces/{namespace}/networkpolicies`
- `create(namespace:_:_:)`: `POST /apis/networking.k8s.io/v1/namespaces/{namespace}/networkpolicies`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/networking.k8s.io/v1/namespaces/{namespace}/networkpolicies`
- `get(namespace:name:_:)`: `GET /apis/networking.k8s.io/v1/namespaces/{namespace}/networkpolicies/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/networking.k8s.io/v1/namespaces/{namespace}/networkpolicies/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/networking.k8s.io/v1/namespaces/{namespace}/networkpolicies/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/networking.k8s.io/v1/namespaces/{namespace}/networkpolicies/{name}`

### `KubernetesContracts7.Networking.V1.NetworkPolicies`

- `watch(_:)`: `GET /apis/networking.k8s.io/v1/networkpolicies?watch=true`
- `list(_:)`: `GET /apis/networking.k8s.io/v1/networkpolicies`

### `KubernetesContracts7.Networking.V1.ServiceCidrs`

- `watch(_:)`: `GET /apis/networking.k8s.io/v1/servicecidrs?watch=true`
- `list(_:)`: `GET /apis/networking.k8s.io/v1/servicecidrs`
- `create(_:_:)`: `POST /apis/networking.k8s.io/v1/servicecidrs`
- `deleteCollection(_:_:)`: `DELETE /apis/networking.k8s.io/v1/servicecidrs`
- `get(name:_:)`: `GET /apis/networking.k8s.io/v1/servicecidrs/{name}`
- `replace(name:_:_:)`: `PUT /apis/networking.k8s.io/v1/servicecidrs/{name}`
- `patch(name:_:_:)`: `PATCH /apis/networking.k8s.io/v1/servicecidrs/{name}`
- `delete(name:_:_:)`: `DELETE /apis/networking.k8s.io/v1/servicecidrs/{name}`

### `KubernetesContracts7.Networking.V1.ServiceCidrs.Status`

- `get(name:_:)`: `GET /apis/networking.k8s.io/v1/servicecidrs/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/networking.k8s.io/v1/servicecidrs/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/networking.k8s.io/v1/servicecidrs/{name}/status`

### `KubernetesContracts7.Networking.V1.Watch.IngressClasses`

- `get(_:)`: `GET /apis/networking.k8s.io/v1/watch/ingressclasses`
- `get(name:_:)`: `GET /apis/networking.k8s.io/v1/watch/ingressclasses/{name}`

### `KubernetesContracts7.Networking.V1.Watch.Ingresses`

- `get(_:)`: `GET /apis/networking.k8s.io/v1/watch/ingresses`

### `KubernetesContracts7.Networking.V1.Watch.IpAddresses`

- `get(_:)`: `GET /apis/networking.k8s.io/v1/watch/ipaddresses`
- `get(name:_:)`: `GET /apis/networking.k8s.io/v1/watch/ipaddresses/{name}`

### `KubernetesContracts7.Networking.V1.Watch.Namespaces.Ingresses`

- `get(namespace:_:)`: `GET /apis/networking.k8s.io/v1/watch/namespaces/{namespace}/ingresses`
- `get(namespace:name:_:)`: `GET /apis/networking.k8s.io/v1/watch/namespaces/{namespace}/ingresses/{name}`

### `KubernetesContracts7.Networking.V1.Watch.Namespaces.NetworkPolicies`

- `get(namespace:_:)`: `GET /apis/networking.k8s.io/v1/watch/namespaces/{namespace}/networkpolicies`
- `get(namespace:name:_:)`: `GET /apis/networking.k8s.io/v1/watch/namespaces/{namespace}/networkpolicies/{name}`

### `KubernetesContracts7.Networking.V1.Watch.NetworkPolicies`

- `get(_:)`: `GET /apis/networking.k8s.io/v1/watch/networkpolicies`

### `KubernetesContracts7.Networking.V1.Watch.ServiceCidrs`

- `get(_:)`: `GET /apis/networking.k8s.io/v1/watch/servicecidrs`
- `get(name:_:)`: `GET /apis/networking.k8s.io/v1/watch/servicecidrs/{name}`

### `KubernetesContracts7.Node`

- `get()`: `GET /apis/node.k8s.io/`

### `KubernetesContracts7.Node.V1`

- `get()`: `GET /apis/node.k8s.io/v1/`

### `KubernetesContracts7.Node.V1.RuntimeClasses`

- `watch(_:)`: `GET /apis/node.k8s.io/v1/runtimeclasses?watch=true`
- `list(_:)`: `GET /apis/node.k8s.io/v1/runtimeclasses`
- `create(_:_:)`: `POST /apis/node.k8s.io/v1/runtimeclasses`
- `deleteCollection(_:_:)`: `DELETE /apis/node.k8s.io/v1/runtimeclasses`
- `get(name:_:)`: `GET /apis/node.k8s.io/v1/runtimeclasses/{name}`
- `replace(name:_:_:)`: `PUT /apis/node.k8s.io/v1/runtimeclasses/{name}`
- `patch(name:_:_:)`: `PATCH /apis/node.k8s.io/v1/runtimeclasses/{name}`
- `delete(name:_:_:)`: `DELETE /apis/node.k8s.io/v1/runtimeclasses/{name}`

### `KubernetesContracts7.Node.V1.Watch.RuntimeClasses`

- `get(_:)`: `GET /apis/node.k8s.io/v1/watch/runtimeclasses`
- `get(name:_:)`: `GET /apis/node.k8s.io/v1/watch/runtimeclasses/{name}`

### `KubernetesContracts7.Policy`

- `get()`: `GET /apis/policy/`

### `KubernetesContracts7.Policy.V1`

- `get()`: `GET /apis/policy/v1/`

### `KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets`

- `watch(namespace:_:)`: `GET /apis/policy/v1/namespaces/{namespace}/poddisruptionbudgets?watch=true`
- `list(namespace:_:)`: `GET /apis/policy/v1/namespaces/{namespace}/poddisruptionbudgets`
- `create(namespace:_:_:)`: `POST /apis/policy/v1/namespaces/{namespace}/poddisruptionbudgets`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/policy/v1/namespaces/{namespace}/poddisruptionbudgets`
- `get(namespace:name:_:)`: `GET /apis/policy/v1/namespaces/{namespace}/poddisruptionbudgets/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/policy/v1/namespaces/{namespace}/poddisruptionbudgets/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/policy/v1/namespaces/{namespace}/poddisruptionbudgets/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/policy/v1/namespaces/{namespace}/poddisruptionbudgets/{name}`

### `KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Status`

- `get(namespace:name:_:)`: `GET /apis/policy/v1/namespaces/{namespace}/poddisruptionbudgets/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/policy/v1/namespaces/{namespace}/poddisruptionbudgets/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/policy/v1/namespaces/{namespace}/poddisruptionbudgets/{name}/status`

### `KubernetesContracts7.Policy.V1.PodDisruptionBudgets`

- `watch(_:)`: `GET /apis/policy/v1/poddisruptionbudgets?watch=true`
- `list(_:)`: `GET /apis/policy/v1/poddisruptionbudgets`

### `KubernetesContracts7.Policy.V1.Watch.Namespaces.PodDisruptionBudgets`

- `get(namespace:_:)`: `GET /apis/policy/v1/watch/namespaces/{namespace}/poddisruptionbudgets`
- `get(namespace:name:_:)`: `GET /apis/policy/v1/watch/namespaces/{namespace}/poddisruptionbudgets/{name}`

### `KubernetesContracts7.Policy.V1.Watch.PodDisruptionBudgets`

- `get(_:)`: `GET /apis/policy/v1/watch/poddisruptionbudgets`

### `KubernetesContracts8.RbacAuthorization`

- `get()`: `GET /apis/rbac.authorization.k8s.io/`

### `KubernetesContracts8.RbacAuthorization.V1`

- `get()`: `GET /apis/rbac.authorization.k8s.io/v1/`

### `KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings`

- `watch(_:)`: `GET /apis/rbac.authorization.k8s.io/v1/clusterrolebindings?watch=true`
- `list(_:)`: `GET /apis/rbac.authorization.k8s.io/v1/clusterrolebindings`
- `create(_:_:)`: `POST /apis/rbac.authorization.k8s.io/v1/clusterrolebindings`
- `deleteCollection(_:_:)`: `DELETE /apis/rbac.authorization.k8s.io/v1/clusterrolebindings`
- `get(name:_:)`: `GET /apis/rbac.authorization.k8s.io/v1/clusterrolebindings/{name}`
- `replace(name:_:_:)`: `PUT /apis/rbac.authorization.k8s.io/v1/clusterrolebindings/{name}`
- `patch(name:_:_:)`: `PATCH /apis/rbac.authorization.k8s.io/v1/clusterrolebindings/{name}`
- `delete(name:_:_:)`: `DELETE /apis/rbac.authorization.k8s.io/v1/clusterrolebindings/{name}`

### `KubernetesContracts8.RbacAuthorization.V1.ClusterRoles`

- `watch(_:)`: `GET /apis/rbac.authorization.k8s.io/v1/clusterroles?watch=true`
- `list(_:)`: `GET /apis/rbac.authorization.k8s.io/v1/clusterroles`
- `create(_:_:)`: `POST /apis/rbac.authorization.k8s.io/v1/clusterroles`
- `deleteCollection(_:_:)`: `DELETE /apis/rbac.authorization.k8s.io/v1/clusterroles`
- `get(name:_:)`: `GET /apis/rbac.authorization.k8s.io/v1/clusterroles/{name}`
- `replace(name:_:_:)`: `PUT /apis/rbac.authorization.k8s.io/v1/clusterroles/{name}`
- `patch(name:_:_:)`: `PATCH /apis/rbac.authorization.k8s.io/v1/clusterroles/{name}`
- `delete(name:_:_:)`: `DELETE /apis/rbac.authorization.k8s.io/v1/clusterroles/{name}`

### `KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings`

- `watch(namespace:_:)`: `GET /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/rolebindings?watch=true`
- `list(namespace:_:)`: `GET /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/rolebindings`
- `create(namespace:_:_:)`: `POST /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/rolebindings`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/rolebindings`
- `get(namespace:name:_:)`: `GET /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/rolebindings/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/rolebindings/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/rolebindings/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/rolebindings/{name}`

### `KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles`

- `watch(namespace:_:)`: `GET /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/roles?watch=true`
- `list(namespace:_:)`: `GET /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/roles`
- `create(namespace:_:_:)`: `POST /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/roles`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/roles`
- `get(namespace:name:_:)`: `GET /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/roles/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/roles/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/roles/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/rbac.authorization.k8s.io/v1/namespaces/{namespace}/roles/{name}`

### `KubernetesContracts8.RbacAuthorization.V1.RoleBindings`

- `watch(_:)`: `GET /apis/rbac.authorization.k8s.io/v1/rolebindings?watch=true`
- `list(_:)`: `GET /apis/rbac.authorization.k8s.io/v1/rolebindings`

### `KubernetesContracts8.RbacAuthorization.V1.Roles`

- `watch(_:)`: `GET /apis/rbac.authorization.k8s.io/v1/roles?watch=true`
- `list(_:)`: `GET /apis/rbac.authorization.k8s.io/v1/roles`

### `KubernetesContracts8.RbacAuthorization.V1.Watch.ClusterRoleBindings`

- `get(_:)`: `GET /apis/rbac.authorization.k8s.io/v1/watch/clusterrolebindings`
- `get(name:_:)`: `GET /apis/rbac.authorization.k8s.io/v1/watch/clusterrolebindings/{name}`

### `KubernetesContracts8.RbacAuthorization.V1.Watch.ClusterRoles`

- `get(_:)`: `GET /apis/rbac.authorization.k8s.io/v1/watch/clusterroles`
- `get(name:_:)`: `GET /apis/rbac.authorization.k8s.io/v1/watch/clusterroles/{name}`

### `KubernetesContracts8.RbacAuthorization.V1.Watch.Namespaces.RoleBindings`

- `get(namespace:_:)`: `GET /apis/rbac.authorization.k8s.io/v1/watch/namespaces/{namespace}/rolebindings`
- `get(namespace:name:_:)`: `GET /apis/rbac.authorization.k8s.io/v1/watch/namespaces/{namespace}/rolebindings/{name}`

### `KubernetesContracts8.RbacAuthorization.V1.Watch.Namespaces.Roles`

- `get(namespace:_:)`: `GET /apis/rbac.authorization.k8s.io/v1/watch/namespaces/{namespace}/roles`
- `get(namespace:name:_:)`: `GET /apis/rbac.authorization.k8s.io/v1/watch/namespaces/{namespace}/roles/{name}`

### `KubernetesContracts8.RbacAuthorization.V1.Watch.RoleBindings`

- `get(_:)`: `GET /apis/rbac.authorization.k8s.io/v1/watch/rolebindings`

### `KubernetesContracts8.RbacAuthorization.V1.Watch.Roles`

- `get(_:)`: `GET /apis/rbac.authorization.k8s.io/v1/watch/roles`

### `KubernetesContracts8.Scheduling`

- `get()`: `GET /apis/scheduling.k8s.io/`

### `KubernetesContracts8.Scheduling.V1`

- `get()`: `GET /apis/scheduling.k8s.io/v1/`

### `KubernetesContracts8.Scheduling.V1.PriorityClasses`

- `watch(_:)`: `GET /apis/scheduling.k8s.io/v1/priorityclasses?watch=true`
- `list(_:)`: `GET /apis/scheduling.k8s.io/v1/priorityclasses`
- `create(_:_:)`: `POST /apis/scheduling.k8s.io/v1/priorityclasses`
- `deleteCollection(_:_:)`: `DELETE /apis/scheduling.k8s.io/v1/priorityclasses`
- `get(name:_:)`: `GET /apis/scheduling.k8s.io/v1/priorityclasses/{name}`
- `replace(name:_:_:)`: `PUT /apis/scheduling.k8s.io/v1/priorityclasses/{name}`
- `patch(name:_:_:)`: `PATCH /apis/scheduling.k8s.io/v1/priorityclasses/{name}`
- `delete(name:_:_:)`: `DELETE /apis/scheduling.k8s.io/v1/priorityclasses/{name}`

### `KubernetesContracts8.Scheduling.V1.Watch.PriorityClasses`

- `get(_:)`: `GET /apis/scheduling.k8s.io/v1/watch/priorityclasses`
- `get(name:_:)`: `GET /apis/scheduling.k8s.io/v1/watch/priorityclasses/{name}`

### `KubernetesContracts8.Scheduling.V1alpha3`

- `get()`: `GET /apis/scheduling.k8s.io/v1alpha3/`

### `KubernetesContracts8.Scheduling.V1alpha3.CompositePodGroups`

- `watch(_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/compositepodgroups?watch=true`
- `list(_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/compositepodgroups`

### `KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups`

- `watch(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/compositepodgroups?watch=true`
- `list(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/compositepodgroups`
- `create(namespace:_:_:)`: `POST /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/compositepodgroups`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/compositepodgroups`
- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/compositepodgroups/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/compositepodgroups/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/compositepodgroups/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/compositepodgroups/{name}`

### `KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status`

- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/compositepodgroups/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/compositepodgroups/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/compositepodgroups/{name}/status`

### `KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups`

- `watch(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/podgroups?watch=true`
- `list(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/podgroups`
- `create(namespace:_:_:)`: `POST /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/podgroups`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/podgroups`
- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/podgroups/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/podgroups/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/podgroups/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/podgroups/{name}`

### `KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Status`

- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/podgroups/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/podgroups/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/podgroups/{name}/status`

### `KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads`

- `watch(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/workloads?watch=true`
- `list(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/workloads`
- `create(namespace:_:_:)`: `POST /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/workloads`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/workloads`
- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/workloads/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/workloads/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/workloads/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/scheduling.k8s.io/v1alpha3/namespaces/{namespace}/workloads/{name}`

### `KubernetesContracts8.Scheduling.V1alpha3.PodGroups`

- `watch(_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/podgroups?watch=true`
- `list(_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/podgroups`

### `KubernetesContracts8.Scheduling.V1alpha3.Watch.CompositePodGroups`

- `get(_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/watch/compositepodgroups`

### `KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.CompositePodGroups`

- `get(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/watch/namespaces/{namespace}/compositepodgroups`
- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/watch/namespaces/{namespace}/compositepodgroups/{name}`

### `KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.PodGroups`

- `get(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/watch/namespaces/{namespace}/podgroups`
- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/watch/namespaces/{namespace}/podgroups/{name}`

### `KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.Workloads`

- `get(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/watch/namespaces/{namespace}/workloads`
- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/watch/namespaces/{namespace}/workloads/{name}`

### `KubernetesContracts8.Scheduling.V1alpha3.Watch.PodGroups`

- `get(_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/watch/podgroups`

### `KubernetesContracts8.Scheduling.V1alpha3.Watch.Workloads`

- `get(_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/watch/workloads`

### `KubernetesContracts8.Scheduling.V1alpha3.Workloads`

- `watch(_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/workloads?watch=true`
- `list(_:)`: `GET /apis/scheduling.k8s.io/v1alpha3/workloads`

### `KubernetesContracts8.Scheduling.V1beta1`

- `get()`: `GET /apis/scheduling.k8s.io/v1beta1/`

### `KubernetesContracts8.Scheduling.V1beta1.CompositePodGroups`

- `watch(_:)`: `GET /apis/scheduling.k8s.io/v1beta1/compositepodgroups?watch=true`
- `list(_:)`: `GET /apis/scheduling.k8s.io/v1beta1/compositepodgroups`

### `KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups`

- `watch(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/compositepodgroups?watch=true`
- `list(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/compositepodgroups`
- `create(namespace:_:_:)`: `POST /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/compositepodgroups`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/compositepodgroups`
- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/compositepodgroups/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/compositepodgroups/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/compositepodgroups/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/compositepodgroups/{name}`

### `KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Status`

- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/compositepodgroups/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/compositepodgroups/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/compositepodgroups/{name}/status`

### `KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups`

- `watch(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/podgroups?watch=true`
- `list(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/podgroups`
- `create(namespace:_:_:)`: `POST /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/podgroups`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/podgroups`
- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/podgroups/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/podgroups/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/podgroups/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/podgroups/{name}`

### `KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status`

- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/podgroups/{name}/status`
- `replace(namespace:name:_:_:)`: `PUT /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/podgroups/{name}/status`
- `patch(namespace:name:_:_:)`: `PATCH /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/podgroups/{name}/status`

### `KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads`

- `watch(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/workloads?watch=true`
- `list(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/workloads`
- `create(namespace:_:_:)`: `POST /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/workloads`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/workloads`
- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/workloads/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/workloads/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/workloads/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/scheduling.k8s.io/v1beta1/namespaces/{namespace}/workloads/{name}`

### `KubernetesContracts8.Scheduling.V1beta1.PodGroups`

- `watch(_:)`: `GET /apis/scheduling.k8s.io/v1beta1/podgroups?watch=true`
- `list(_:)`: `GET /apis/scheduling.k8s.io/v1beta1/podgroups`

### `KubernetesContracts8.Scheduling.V1beta1.Watch.CompositePodGroups`

- `get(_:)`: `GET /apis/scheduling.k8s.io/v1beta1/watch/compositepodgroups`

### `KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.CompositePodGroups`

- `get(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/watch/namespaces/{namespace}/compositepodgroups`
- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/watch/namespaces/{namespace}/compositepodgroups/{name}`

### `KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.PodGroups`

- `get(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/watch/namespaces/{namespace}/podgroups`
- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/watch/namespaces/{namespace}/podgroups/{name}`

### `KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.Workloads`

- `get(namespace:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/watch/namespaces/{namespace}/workloads`
- `get(namespace:name:_:)`: `GET /apis/scheduling.k8s.io/v1beta1/watch/namespaces/{namespace}/workloads/{name}`

### `KubernetesContracts8.Scheduling.V1beta1.Watch.PodGroups`

- `get(_:)`: `GET /apis/scheduling.k8s.io/v1beta1/watch/podgroups`

### `KubernetesContracts8.Scheduling.V1beta1.Watch.Workloads`

- `get(_:)`: `GET /apis/scheduling.k8s.io/v1beta1/watch/workloads`

### `KubernetesContracts8.Scheduling.V1beta1.Workloads`

- `watch(_:)`: `GET /apis/scheduling.k8s.io/v1beta1/workloads?watch=true`
- `list(_:)`: `GET /apis/scheduling.k8s.io/v1beta1/workloads`

### `KubernetesContracts9.Logs`

- `get()`: `GET /logs/`
- `get(logpath:)`: `GET /logs/{logpath}`

### `KubernetesContracts9.Openid.V1.Jwks`

- `get()`: `GET /openid/v1/jwks/`

### `KubernetesContracts9.Storage`

- `get()`: `GET /apis/storage.k8s.io/`

### `KubernetesContracts9.Storage.V1`

- `get()`: `GET /apis/storage.k8s.io/v1/`

### `KubernetesContracts9.Storage.V1.CsiDrivers`

- `watch(_:)`: `GET /apis/storage.k8s.io/v1/csidrivers?watch=true`
- `list(_:)`: `GET /apis/storage.k8s.io/v1/csidrivers`
- `create(_:_:)`: `POST /apis/storage.k8s.io/v1/csidrivers`
- `deleteCollection(_:_:)`: `DELETE /apis/storage.k8s.io/v1/csidrivers`
- `get(name:_:)`: `GET /apis/storage.k8s.io/v1/csidrivers/{name}`
- `replace(name:_:_:)`: `PUT /apis/storage.k8s.io/v1/csidrivers/{name}`
- `patch(name:_:_:)`: `PATCH /apis/storage.k8s.io/v1/csidrivers/{name}`
- `delete(name:_:_:)`: `DELETE /apis/storage.k8s.io/v1/csidrivers/{name}`

### `KubernetesContracts9.Storage.V1.CsiNodes`

- `watch(_:)`: `GET /apis/storage.k8s.io/v1/csinodes?watch=true`
- `list(_:)`: `GET /apis/storage.k8s.io/v1/csinodes`
- `create(_:_:)`: `POST /apis/storage.k8s.io/v1/csinodes`
- `deleteCollection(_:_:)`: `DELETE /apis/storage.k8s.io/v1/csinodes`
- `get(name:_:)`: `GET /apis/storage.k8s.io/v1/csinodes/{name}`
- `replace(name:_:_:)`: `PUT /apis/storage.k8s.io/v1/csinodes/{name}`
- `patch(name:_:_:)`: `PATCH /apis/storage.k8s.io/v1/csinodes/{name}`
- `delete(name:_:_:)`: `DELETE /apis/storage.k8s.io/v1/csinodes/{name}`

### `KubernetesContracts9.Storage.V1.CsiNodes.Status`

- `get(name:_:)`: `GET /apis/storage.k8s.io/v1/csinodes/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/storage.k8s.io/v1/csinodes/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/storage.k8s.io/v1/csinodes/{name}/status`

### `KubernetesContracts9.Storage.V1.CsiStorageCapacities`

- `watch(_:)`: `GET /apis/storage.k8s.io/v1/csistoragecapacities?watch=true`
- `list(_:)`: `GET /apis/storage.k8s.io/v1/csistoragecapacities`

### `KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities`

- `watch(namespace:_:)`: `GET /apis/storage.k8s.io/v1/namespaces/{namespace}/csistoragecapacities?watch=true`
- `list(namespace:_:)`: `GET /apis/storage.k8s.io/v1/namespaces/{namespace}/csistoragecapacities`
- `create(namespace:_:_:)`: `POST /apis/storage.k8s.io/v1/namespaces/{namespace}/csistoragecapacities`
- `deleteCollection(namespace:_:_:)`: `DELETE /apis/storage.k8s.io/v1/namespaces/{namespace}/csistoragecapacities`
- `get(namespace:name:_:)`: `GET /apis/storage.k8s.io/v1/namespaces/{namespace}/csistoragecapacities/{name}`
- `replace(namespace:name:_:_:)`: `PUT /apis/storage.k8s.io/v1/namespaces/{namespace}/csistoragecapacities/{name}`
- `patch(namespace:name:_:_:)`: `PATCH /apis/storage.k8s.io/v1/namespaces/{namespace}/csistoragecapacities/{name}`
- `delete(namespace:name:_:_:)`: `DELETE /apis/storage.k8s.io/v1/namespaces/{namespace}/csistoragecapacities/{name}`

### `KubernetesContracts9.Storage.V1.StorageClasses`

- `watch(_:)`: `GET /apis/storage.k8s.io/v1/storageclasses?watch=true`
- `list(_:)`: `GET /apis/storage.k8s.io/v1/storageclasses`
- `create(_:_:)`: `POST /apis/storage.k8s.io/v1/storageclasses`
- `deleteCollection(_:_:)`: `DELETE /apis/storage.k8s.io/v1/storageclasses`
- `get(name:_:)`: `GET /apis/storage.k8s.io/v1/storageclasses/{name}`
- `replace(name:_:_:)`: `PUT /apis/storage.k8s.io/v1/storageclasses/{name}`
- `patch(name:_:_:)`: `PATCH /apis/storage.k8s.io/v1/storageclasses/{name}`
- `delete(name:_:_:)`: `DELETE /apis/storage.k8s.io/v1/storageclasses/{name}`

### `KubernetesContracts9.Storage.V1.VolumeAttachments`

- `watch(_:)`: `GET /apis/storage.k8s.io/v1/volumeattachments?watch=true`
- `list(_:)`: `GET /apis/storage.k8s.io/v1/volumeattachments`
- `create(_:_:)`: `POST /apis/storage.k8s.io/v1/volumeattachments`
- `deleteCollection(_:_:)`: `DELETE /apis/storage.k8s.io/v1/volumeattachments`
- `get(name:_:)`: `GET /apis/storage.k8s.io/v1/volumeattachments/{name}`
- `replace(name:_:_:)`: `PUT /apis/storage.k8s.io/v1/volumeattachments/{name}`
- `patch(name:_:_:)`: `PATCH /apis/storage.k8s.io/v1/volumeattachments/{name}`
- `delete(name:_:_:)`: `DELETE /apis/storage.k8s.io/v1/volumeattachments/{name}`

### `KubernetesContracts9.Storage.V1.VolumeAttachments.Status`

- `get(name:_:)`: `GET /apis/storage.k8s.io/v1/volumeattachments/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/storage.k8s.io/v1/volumeattachments/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/storage.k8s.io/v1/volumeattachments/{name}/status`

### `KubernetesContracts9.Storage.V1.VolumeAttributesClasses`

- `watch(_:)`: `GET /apis/storage.k8s.io/v1/volumeattributesclasses?watch=true`
- `list(_:)`: `GET /apis/storage.k8s.io/v1/volumeattributesclasses`
- `create(_:_:)`: `POST /apis/storage.k8s.io/v1/volumeattributesclasses`
- `deleteCollection(_:_:)`: `DELETE /apis/storage.k8s.io/v1/volumeattributesclasses`
- `get(name:_:)`: `GET /apis/storage.k8s.io/v1/volumeattributesclasses/{name}`
- `replace(name:_:_:)`: `PUT /apis/storage.k8s.io/v1/volumeattributesclasses/{name}`
- `patch(name:_:_:)`: `PATCH /apis/storage.k8s.io/v1/volumeattributesclasses/{name}`
- `delete(name:_:_:)`: `DELETE /apis/storage.k8s.io/v1/volumeattributesclasses/{name}`

### `KubernetesContracts9.Storage.V1.Watch.CsiDrivers`

- `get(_:)`: `GET /apis/storage.k8s.io/v1/watch/csidrivers`
- `get(name:_:)`: `GET /apis/storage.k8s.io/v1/watch/csidrivers/{name}`

### `KubernetesContracts9.Storage.V1.Watch.CsiNodes`

- `get(_:)`: `GET /apis/storage.k8s.io/v1/watch/csinodes`
- `get(name:_:)`: `GET /apis/storage.k8s.io/v1/watch/csinodes/{name}`

### `KubernetesContracts9.Storage.V1.Watch.CsiStorageCapacities`

- `get(_:)`: `GET /apis/storage.k8s.io/v1/watch/csistoragecapacities`

### `KubernetesContracts9.Storage.V1.Watch.Namespaces.CsiStorageCapacities`

- `get(namespace:_:)`: `GET /apis/storage.k8s.io/v1/watch/namespaces/{namespace}/csistoragecapacities`
- `get(namespace:name:_:)`: `GET /apis/storage.k8s.io/v1/watch/namespaces/{namespace}/csistoragecapacities/{name}`

### `KubernetesContracts9.Storage.V1.Watch.StorageClasses`

- `get(_:)`: `GET /apis/storage.k8s.io/v1/watch/storageclasses`
- `get(name:_:)`: `GET /apis/storage.k8s.io/v1/watch/storageclasses/{name}`

### `KubernetesContracts9.Storage.V1.Watch.VolumeAttachments`

- `get(_:)`: `GET /apis/storage.k8s.io/v1/watch/volumeattachments`
- `get(name:_:)`: `GET /apis/storage.k8s.io/v1/watch/volumeattachments/{name}`

### `KubernetesContracts9.Storage.V1.Watch.VolumeAttributesClasses`

- `get(_:)`: `GET /apis/storage.k8s.io/v1/watch/volumeattributesclasses`
- `get(name:_:)`: `GET /apis/storage.k8s.io/v1/watch/volumeattributesclasses/{name}`

### `KubernetesContracts9.Storagemigration`

- `get()`: `GET /apis/storagemigration.k8s.io/`

### `KubernetesContracts9.Storagemigration.V1`

- `get()`: `GET /apis/storagemigration.k8s.io/v1/`

### `KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations`

- `watch(_:)`: `GET /apis/storagemigration.k8s.io/v1/storageversionmigrations?watch=true`
- `list(_:)`: `GET /apis/storagemigration.k8s.io/v1/storageversionmigrations`
- `create(_:_:)`: `POST /apis/storagemigration.k8s.io/v1/storageversionmigrations`
- `deleteCollection(_:_:)`: `DELETE /apis/storagemigration.k8s.io/v1/storageversionmigrations`
- `get(name:_:)`: `GET /apis/storagemigration.k8s.io/v1/storageversionmigrations/{name}`
- `replace(name:_:_:)`: `PUT /apis/storagemigration.k8s.io/v1/storageversionmigrations/{name}`
- `patch(name:_:_:)`: `PATCH /apis/storagemigration.k8s.io/v1/storageversionmigrations/{name}`
- `delete(name:_:_:)`: `DELETE /apis/storagemigration.k8s.io/v1/storageversionmigrations/{name}`

### `KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Status`

- `get(name:_:)`: `GET /apis/storagemigration.k8s.io/v1/storageversionmigrations/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/storagemigration.k8s.io/v1/storageversionmigrations/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/storagemigration.k8s.io/v1/storageversionmigrations/{name}/status`

### `KubernetesContracts9.Storagemigration.V1.Watch.StorageVersionMigrations`

- `get(_:)`: `GET /apis/storagemigration.k8s.io/v1/watch/storageversionmigrations`
- `get(name:_:)`: `GET /apis/storagemigration.k8s.io/v1/watch/storageversionmigrations/{name}`

### `KubernetesContracts9.Storagemigration.V1beta1`

- `get()`: `GET /apis/storagemigration.k8s.io/v1beta1/`

### `KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations`

- `watch(_:)`: `GET /apis/storagemigration.k8s.io/v1beta1/storageversionmigrations?watch=true`
- `list(_:)`: `GET /apis/storagemigration.k8s.io/v1beta1/storageversionmigrations`
- `create(_:_:)`: `POST /apis/storagemigration.k8s.io/v1beta1/storageversionmigrations`
- `deleteCollection(_:_:)`: `DELETE /apis/storagemigration.k8s.io/v1beta1/storageversionmigrations`
- `get(name:_:)`: `GET /apis/storagemigration.k8s.io/v1beta1/storageversionmigrations/{name}`
- `replace(name:_:_:)`: `PUT /apis/storagemigration.k8s.io/v1beta1/storageversionmigrations/{name}`
- `patch(name:_:_:)`: `PATCH /apis/storagemigration.k8s.io/v1beta1/storageversionmigrations/{name}`
- `delete(name:_:_:)`: `DELETE /apis/storagemigration.k8s.io/v1beta1/storageversionmigrations/{name}`

### `KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Status`

- `get(name:_:)`: `GET /apis/storagemigration.k8s.io/v1beta1/storageversionmigrations/{name}/status`
- `replace(name:_:_:)`: `PUT /apis/storagemigration.k8s.io/v1beta1/storageversionmigrations/{name}/status`
- `patch(name:_:_:)`: `PATCH /apis/storagemigration.k8s.io/v1beta1/storageversionmigrations/{name}/status`

### `KubernetesContracts9.Storagemigration.V1beta1.Watch.StorageVersionMigrations`

- `get(_:)`: `GET /apis/storagemigration.k8s.io/v1beta1/watch/storageversionmigrations`
- `get(name:_:)`: `GET /apis/storagemigration.k8s.io/v1beta1/watch/storageversionmigrations/{name}`

### `KubernetesContracts9.Version`

- `get()`: `GET /version/`

## Laws

- `Kubernetes.API.Laws.reads(_:)`

## Left out

- `exec`, `attach` and `portforward` of a pod need a connection that is upgraded to WebSocket or SPDY. The calls are there, as the description has them, but an HTTP client does not hold such a connection.
- Reading a kubeconfig file, signing in at a cloud's cluster and trusting a cluster's own certificate: the address, the certificate and the token are yours. The certificates belong to the transport of the `HTTP.Client` you give; without `access` no token is sent.
- YAML, CBOR and Protocol Buffers: every body and reply is JSON, except the body of a patch, which is bytes of the kind you name.
- The query of a request to a proxied server: `proxy("orders")` holds a path alone.
- Your own resources (those of a `CustomResourceDefinition`): the description holds the definition, not what it defines.
- A mark at the end of a watch: Kubernetes states none, so a watch ends where the server closes it, and one that is cut between two changes is not told apart from a whole one. One that is cut within a change throws. Go on from the last `resourceVersion` you read.

`http` is an `HTTP.Client`:

```swift
let client = try Kubernetes.client(access: .init(token: token), origin: address, over: http)
let kubernetes = Kubernetes.Path(Kubernetes.API(over: client))

let pods = try await kubernetes.core.v1.namespace("shop").pods.list(labelSelector: "app=web")

for try await change in try await kubernetes.core.v1.namespace("shop").pods.watch(resourceVersion: pods.metadata?.resourceVersion) {
    let pod = try Kubernetes.CoreV1Pod.coder.parse(json: change.object)
    print(change.type, pod.metadata?.name ?? "")
}
```

An event of the type `ERROR` holds a `Kubernetes.MetaV1Status` as its `object`, such as when the `resourceVersion` is too old.

A patch names its kind. This one is a server-side apply, whose YAML may be JSON:

```swift
try await kubernetes.apps.v1.namespace("shop").deployment("web").patch(
    .init(fieldManager: "shop"),
    .init(bytes, as: .init("application/apply-patch+yaml"))
)
```

`pods.deleteCollection()` without a selector deletes every pod of the namespace.

## Notice

This package is independent of Kubernetes: it is not made, checked or endorsed by the project, the Cloud Native Computing Foundation or The Linux Foundation.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from the project's own description of its API, `Tests/Fixtures/swagger.json`: [`api/openapi-spec/swagger.json`](https://github.com/kubernetes/kubernetes/blob/master/api/openapi-spec/swagger.json) of the newest stable release of Kubernetes, unchanged. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add. `Tests/Fixtures/NOTICE.md` names what is corrected in it, and from which source.

`swift run --traits Generator "Kubernetes Generator" generate --description Tests/Fixtures/swagger.json` writes the files again, and `coverage` in the place of `generate` lists what is missing.
