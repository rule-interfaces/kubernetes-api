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
