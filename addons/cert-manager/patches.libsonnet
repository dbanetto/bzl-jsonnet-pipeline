local patches = import 'lib/patches.libsonnet';

function(config, namespace) (
  {
    additions: {
      name: {
        kind: 'ClusterName',
        metadata: { name: config.clusterName },
      },
    },
    patches: [patches.forKind(
      'Deployment', function(o)
        o { metadata+: { anntations+: { patched: true } } }
    )],
  }
)
