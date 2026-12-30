{
  autoDiscovery: {
    // Transforms each element using the function f.
    mapLabels(f): { autoDiscovery+: { labels: std.map(f, super.labels) } },
    // Transforms each element using the function f.
    mapRoles(f): { autoDiscovery+: { roles: std.map(f, super.roles) } },
    // Transforms each element using the function f.
    mapTags(f): { autoDiscovery+: { tags: std.map(f, super.tags) } },
    // autoDiscovery.clusterName -- Enable autodiscovery for `cloudProvider=aws`, for groups matching `autoDiscovery.tags`. autoDiscovery.clusterName -- Enable autodiscovery for `cloudProvider=azure`, using tags defined in https://github.com/kubernetes/autoscaler/blob/master/cluster-autoscaler/cloudprovider/azure/README.md#auto-discovery-setup. Enable autodiscovery for `cloudProvider=clusterapi`, for groups matching `autoDiscovery.labels`. Enable autodiscovery for `cloudProvider=gce`, but no MIG tagging required. Enable autodiscovery for `cloudProvider=magnum`, for groups matching `autoDiscovery.roles`.
    withClusterName(clusterName): { autoDiscovery+: { clusterName: clusterName } },
    // autoDiscovery.labels -- Cluster-API labels to match  https://github.com/kubernetes/autoscaler/blob/master/cluster-autoscaler/cloudprovider/clusterapi/README.md#configuring-node-group-auto-discovery
    withLabels(labels): { autoDiscovery+: { labels: if std.isArray(v=labels) then labels else [labels] } },
    // autoDiscovery.labels -- Cluster-API labels to match  https://github.com/kubernetes/autoscaler/blob/master/cluster-autoscaler/cloudprovider/clusterapi/README.md#configuring-node-group-auto-discovery
    //
    // **Note:** This function appends passed data to existing values
    withLabelsMixin(labels): { autoDiscovery+: { labels+: if std.isArray(v=labels) then labels else [labels] } },
    // autoDiscovery.namespace -- Enable autodiscovery via cluster namespace for for `cloudProvider=clusterapi`
    withNamespace(namespace): { autoDiscovery+: { namespace: namespace } },
    // autoDiscovery.roles -- Magnum node group roles to match.
    withRoles(roles): { autoDiscovery+: { roles: if std.isArray(v=roles) then roles else [roles] } },
    // autoDiscovery.roles -- Magnum node group roles to match.
    //
    // **Note:** This function appends passed data to existing values
    withRolesMixin(roles): { autoDiscovery+: { roles+: if std.isArray(v=roles) then roles else [roles] } },
    // autoDiscovery.tags -- ASG tags to match, run through `tpl`.
    withTags(tags): { autoDiscovery+: { tags: if std.isArray(v=tags) then tags else [tags] } },
    // autoDiscovery.tags -- ASG tags to match, run through `tpl`.
    //
    // **Note:** This function appends passed data to existing values
    withTagsMixin(tags): { autoDiscovery+: { tags+: if std.isArray(v=tags) then tags else [tags] } },
  },
  deployment: {
    // deployment.annotations -- Annotations to add to the Deployment object.
    withAnnotations(annotations): { deployment+: { annotations: annotations } },
    // deployment.annotations -- Annotations to add to the Deployment object.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { deployment+: { annotations+: annotations } },
    // deployment.selector -- Labels for Deployment `spec.selector.matchLabels`.
    withSelector(selector): { deployment+: { selector: selector } },
    // deployment.selector -- Labels for Deployment `spec.selector.matchLabels`.
    //
    // **Note:** This function merges passed data with existing values
    withSelectorMixin(selector): { deployment+: { selector+: selector } },
  },
  // extraArgs -- Additional container arguments. Refer to https://github.com/kubernetes/autoscaler/blob/master/cluster-autoscaler/FAQ.md#what-are-the-parameters-to-ca for the full list of cluster autoscaler parameters and their default values. Everything after the first _ will be ignored allowing the use of multi-string arguments.
  extraArgs: {
    // Default: `true`
    withLogtostderr(logtostderr): { extraArgs+: { logtostderr: logtostderr } },
    // Default: `"info"`
    withStderrthreshold(stderrthreshold): { extraArgs+: { stderrthreshold: stderrthreshold } },
    // Default: `4`
    withV(v): { extraArgs+: { v: v } },
  },
  image: {
    // Transforms each element using the function f.
    mapPullSecrets(f): { image+: { pullSecrets: std.map(f, super.pullSecrets) } },
    // image.pullPolicy -- Image pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // image.pullSecrets -- Image pull secrets
    withPullSecrets(pullSecrets): { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // image.pullSecrets -- Image pull secrets
    //
    // **Note:** This function appends passed data to existing values
    withPullSecretsMixin(pullSecrets): { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // image.repository -- Image repository
    //
    // Default: `"registry.k8s.io/autoscaling/cluster-autoscaler"`
    withRepository(repository): { image+: { repository: repository } },
    // image.tag -- Image tag
    //
    // Default: `"v1.35.0"`
    withTag(tag): { image+: { tag: tag } },
  },
  // Transforms each element using the function f.
  mapAutoscalingGroups(f): { autoscalingGroups: std.map(f, super.autoscalingGroups) },
  // Transforms each element using the function f.
  mapAutoscalingGroupsnamePrefix(f): { autoscalingGroupsnamePrefix: std.map(f, super.autoscalingGroupsnamePrefix) },
  // Transforms each element using the function f.
  mapCustomArgs(f): { customArgs: std.map(f, super.customArgs) },
  // Transforms each element using the function f.
  mapExtraObjects(f): { extraObjects: std.map(f, super.extraObjects) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapInitContainers(f): { initContainers: std.map(f, super.initContainers) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  // podDisruptionBudget -- Pod disruption budget.
  podDisruptionBudget: {
    // podDisruptionBudget.annotations -- Annotations to add to the PodDisruptionBudget.
    withAnnotations(annotations): { podDisruptionBudget+: { annotations: annotations } },
    // podDisruptionBudget.annotations -- Annotations to add to the PodDisruptionBudget.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { podDisruptionBudget+: { annotations+: annotations } },
    // Default: `1`
    withMaxUnavailable(maxUnavailable): { podDisruptionBudget+: { maxUnavailable: maxUnavailable } },
    // podDisruptionBudget.selector -- Override labels for PodDisruptionBudget `spec.selector.matchLabels`.
    withSelector(selector): { podDisruptionBudget+: { selector: selector } },
    // podDisruptionBudget.selector -- Override labels for PodDisruptionBudget `spec.selector.matchLabels`.
    //
    // **Note:** This function merges passed data with existing values
    withSelectorMixin(selector): { podDisruptionBudget+: { selector+: selector } },
  },
  // Custom PrometheusRule to be defined The value is evaluated as a template, so, for example, the value can depend on .Release or .Chart
  prometheusRule: {
    // Transforms each element using the function f.
    mapRules(f): { prometheusRule+: { rules: std.map(f, super.rules) } },
    // prometheusRule.additionalLabels -- Additional labels to be set in metadata.
    withAdditionalLabels(additionalLabels): { prometheusRule+: { additionalLabels: additionalLabels } },
    // prometheusRule.additionalLabels -- Additional labels to be set in metadata.
    //
    // **Note:** This function merges passed data with existing values
    withAdditionalLabelsMixin(additionalLabels): { prometheusRule+: { additionalLabels+: additionalLabels } },
    // prometheusRule.enabled -- If true, creates a Prometheus Operator PrometheusRule.
    //
    // Default: `false`
    withEnabled(enabled): { prometheusRule+: { enabled: enabled } },
    // prometheusRule.interval -- How often rules in the group are evaluated (falls back to `global.evaluation_interval` if not set).
    withInterval(interval): { prometheusRule+: { interval: interval } },
    // prometheusRule.namespace -- Namespace which Prometheus is running in.
    //
    // Default: `"monitoring"`
    withNamespace(namespace): { prometheusRule+: { namespace: namespace } },
    // prometheusRule.rules -- Rules spec template (see https://github.com/prometheus-operator/prometheus-operator/blob/master/Documentation/api.md#rule).
    withRules(rules): { prometheusRule+: { rules: if std.isArray(v=rules) then rules else [rules] } },
    // prometheusRule.rules -- Rules spec template (see https://github.com/prometheus-operator/prometheus-operator/blob/master/Documentation/api.md#rule).
    //
    // **Note:** This function appends passed data to existing values
    withRulesMixin(rules): { prometheusRule+: { rules+: if std.isArray(v=rules) then rules else [rules] } },
  },
  rbac: {
    // Transforms each element using the function f.
    mapAdditionalRules(f): { rbac+: { additionalRules: std.map(f, super.additionalRules) } },
    serviceAccount: {
      // rbac.serviceAccount.annotations -- Additional Service Account annotations.
      withAnnotations(annotations): { rbac+: { serviceAccount+: { annotations: annotations } } },
      // rbac.serviceAccount.annotations -- Additional Service Account annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { rbac+: { serviceAccount+: { annotations+: annotations } } },
      // rbac.serviceAccount.automountServiceAccountToken -- Automount API credentials for a Service Account.
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { rbac+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // rbac.serviceAccount.create -- If `true` and `rbac.create` is also true, a Service Account will be created.
      //
      // Default: `true`
      withCreate(create): { rbac+: { serviceAccount+: { create: create } } },
      // rbac.serviceAccount.name -- The name of the ServiceAccount to use. If not set and create is `true`, a name is generated using the fullname template.
      //
      // Default: `""`
      withName(name): { rbac+: { serviceAccount+: { name: name } } },
    },
    // rbac.additionalRules -- Additional rules for role/clusterrole
    withAdditionalRules(additionalRules): { rbac+: { additionalRules: if std.isArray(v=additionalRules) then additionalRules else [additionalRules] } },
    // rbac.additionalRules -- Additional rules for role/clusterrole
    //
    // **Note:** This function appends passed data to existing values
    withAdditionalRulesMixin(additionalRules): { rbac+: { additionalRules+: if std.isArray(v=additionalRules) then additionalRules else [additionalRules] } },
    // rbac.annotations -- Additional annotations to add to RBAC resources (Role/RoleBinding/ClusterRole/ClusterRoleBinding).
    withAnnotations(annotations): { rbac+: { annotations: annotations } },
    // rbac.annotations -- Additional annotations to add to RBAC resources (Role/RoleBinding/ClusterRole/ClusterRoleBinding).
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { rbac+: { annotations+: annotations } },
    // rbac.clusterScoped -- if set to false will only provision RBAC to alter resources in the current namespace. Most useful for Cluster-API
    //
    // Default: `true`
    withClusterScoped(clusterScoped): { rbac+: { clusterScoped: clusterScoped } },
    // rbac.create -- If `true`, create and use RBAC resources.
    //
    // Default: `true`
    withCreate(create): { rbac+: { create: create } },
    // rbac.pspEnabled -- If `true`, creates and uses RBAC resources required in the cluster with [Pod Security Policies](https://kubernetes.io/docs/concepts/policy/pod-security-policy/) enabled. Must be used with `rbac.create` set to `true`.
    //
    // Default: `false`
    withPspEnabled(pspEnabled): { rbac+: { pspEnabled: pspEnabled } },
    withServiceAccount(serviceAccount): { rbac+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { rbac+: { serviceAccount+: serviceAccount } },
  },
  service: {
    // Transforms each element using the function f.
    mapExternalIPs(f): { service+: { externalIPs: std.map(f, super.externalIPs) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    // service.annotations -- Annotations to add to service
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // service.annotations -- Annotations to add to service
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // service.clusterIP -- IP address to assign to service
    //
    // Default: `""`
    withClusterIP(clusterIP): { service+: { clusterIP: clusterIP } },
    // service.create -- If `true`, a Service will be created.
    //
    // Default: `true`
    withCreate(create): { service+: { create: create } },
    // service.externalIPs -- List of IP addresses at which the service is available. Ref: https://kubernetes.io/docs/concepts/services-networking/service/#external-ips.
    withExternalIPs(externalIPs): { service+: { externalIPs: if std.isArray(v=externalIPs) then externalIPs else [externalIPs] } },
    // service.externalIPs -- List of IP addresses at which the service is available. Ref: https://kubernetes.io/docs/concepts/services-networking/service/#external-ips.
    //
    // **Note:** This function appends passed data to existing values
    withExternalIPsMixin(externalIPs): { service+: { externalIPs+: if std.isArray(v=externalIPs) then externalIPs else [externalIPs] } },
    // service.labels -- Labels to add to service
    withLabels(labels): { service+: { labels: labels } },
    // service.labels -- Labels to add to service
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { service+: { labels+: labels } },
    // service.loadBalancerIP -- IP address to assign to load balancer (if supported).
    //
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    // service.loadBalancerSourceRanges -- List of IP CIDRs allowed access to load balancer (if supported).
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // service.loadBalancerSourceRanges -- List of IP CIDRs allowed access to load balancer (if supported).
    //
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // service.portName -- Name for service port.
    //
    // Default: `"http"`
    withPortName(portName): { service+: { portName: portName } },
    // service.selector -- Override labels for Service `spec.selector`.
    withSelector(selector): { service+: { selector: selector } },
    // service.selector -- Override labels for Service `spec.selector`.
    //
    // **Note:** This function merges passed data with existing values
    withSelectorMixin(selector): { service+: { selector+: selector } },
    // service.servicePort -- Service port to expose.
    //
    // Default: `8085`
    withServicePort(servicePort): { service+: { servicePort: servicePort } },
    // service.type -- Type of service to create.
    //
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  // Are you using Prometheus Operator?
  serviceMonitor: {
    // [Prometheus Selector Label](https://github.com/helm/charts/tree/master/stable/prometheus-operator#prometheus-operator-1) [Kube Prometheus Selector Label](https://github.com/helm/charts/tree/master/stable/prometheus-operator#exporters) serviceMonitor.selector -- Default to kube-prometheus install (CoreOS recommended), but should be set according to Prometheus install.
    selector: {
      // Default: `"prometheus-operator"`
      withRelease(release): { serviceMonitor+: { selector+: { release: release } } },
    },
    // serviceMonitor.annotations -- Annotations to add to service monitor
    withAnnotations(annotations): { serviceMonitor+: { annotations: annotations } },
    // serviceMonitor.annotations -- Annotations to add to service monitor
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceMonitor+: { annotations+: annotations } },
    // serviceMonitor.enabled -- If true, creates a Prometheus Operator ServiceMonitor.
    //
    // Default: `false`
    withEnabled(enabled): { serviceMonitor+: { enabled: enabled } },
    // serviceMonitor.interval -- Interval that Prometheus scrapes Cluster Autoscaler metrics.
    //
    // Default: `"10s"`
    withInterval(interval): { serviceMonitor+: { interval: interval } },
    // [RelabelConfig](https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#monitoring.coreos.com/v1.RelabelConfig) serviceMonitor.metricRelabelings -- MetricRelabelConfigs to apply to samples before ingestion.
    withMetricRelabelings(metricRelabelings): { serviceMonitor+: { metricRelabelings: metricRelabelings } },
    // [RelabelConfig](https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#monitoring.coreos.com/v1.RelabelConfig) serviceMonitor.metricRelabelings -- MetricRelabelConfigs to apply to samples before ingestion.
    //
    // **Note:** This function merges passed data with existing values
    withMetricRelabelingsMixin(metricRelabelings): { serviceMonitor+: { metricRelabelings+: metricRelabelings } },
    // serviceMonitor.namespace -- Namespace which Prometheus is running in.
    //
    // Default: `"monitoring"`
    withNamespace(namespace): { serviceMonitor+: { namespace: namespace } },
    // serviceMonitor.path -- The path to scrape for metrics; autoscaler exposes `/metrics` (this is standard)
    //
    // Default: `"/metrics"`
    withPath(path): { serviceMonitor+: { path: path } },
    // [RelabelConfig](https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#monitoring.coreos.com/v1.RelabelConfig) serviceMonitor.relabelings -- RelabelConfigs to apply to metrics before scraping.
    withRelabelings(relabelings): { serviceMonitor+: { relabelings: relabelings } },
    // [RelabelConfig](https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#monitoring.coreos.com/v1.RelabelConfig) serviceMonitor.relabelings -- RelabelConfigs to apply to metrics before scraping.
    //
    // **Note:** This function merges passed data with existing values
    withRelabelingsMixin(relabelings): { serviceMonitor+: { relabelings+: relabelings } },
    // [Prometheus Selector Label](https://github.com/helm/charts/tree/master/stable/prometheus-operator#prometheus-operator-1) [Kube Prometheus Selector Label](https://github.com/helm/charts/tree/master/stable/prometheus-operator#exporters) serviceMonitor.selector -- Default to kube-prometheus install (CoreOS recommended), but should be set according to Prometheus install.
    withSelector(selector): { serviceMonitor+: { selector: selector } },
    // [Prometheus Selector Label](https://github.com/helm/charts/tree/master/stable/prometheus-operator#prometheus-operator-1) [Kube Prometheus Selector Label](https://github.com/helm/charts/tree/master/stable/prometheus-operator#exporters) serviceMonitor.selector -- Default to kube-prometheus install (CoreOS recommended), but should be set according to Prometheus install.
    //
    // **Note:** This function merges passed data with existing values
    withSelectorMixin(selector): { serviceMonitor+: { selector+: selector } },
  },
  // vpa -- Configure a VerticalPodAutoscaler for the cluster-autoscaler Deployment.
  vpa: {
    // vpa.containerPolicy -- [ContainerResourcePolicy](https://github.com/kubernetes/autoscaler/blob/vertical-pod-autoscaler/v0.13.0/vertical-pod-autoscaler/pkg/apis/autoscaling.k8s.io/v1/types.go#L159). The containerName is always set to the deployment's container name. This value is required if VPA is enabled.
    withContainerPolicy(containerPolicy): { vpa+: { containerPolicy: containerPolicy } },
    // vpa.containerPolicy -- [ContainerResourcePolicy](https://github.com/kubernetes/autoscaler/blob/vertical-pod-autoscaler/v0.13.0/vertical-pod-autoscaler/pkg/apis/autoscaling.k8s.io/v1/types.go#L159). The containerName is always set to the deployment's container name. This value is required if VPA is enabled.
    //
    // **Note:** This function merges passed data with existing values
    withContainerPolicyMixin(containerPolicy): { vpa+: { containerPolicy+: containerPolicy } },
    // vpa.enabled -- If true, creates a VerticalPodAutoscaler.
    //
    // Default: `false`
    withEnabled(enabled): { vpa+: { enabled: enabled } },
    // vpa.recommender -- Name of the VPA recommender that will provide recommendations for vertical scaling.
    //
    // Default: `"default"`
    withRecommender(recommender): { vpa+: { recommender: recommender } },
    // vpa.updateMode -- [UpdateMode](https://github.com/kubernetes/autoscaler/blob/vertical-pod-autoscaler/v0.13.0/vertical-pod-autoscaler/pkg/apis/autoscaling.k8s.io/v1/types.go#L124)
    //
    // Default: `"Auto"`
    withUpdateMode(updateMode): { vpa+: { updateMode: updateMode } },
  },
  // additionalLabels -- Labels to add to each object of the chart.
  withAdditionalLabels(additionalLabels): { additionalLabels: additionalLabels },
  // additionalLabels -- Labels to add to each object of the chart.
  //
  // **Note:** This function merges passed data with existing values
  withAdditionalLabelsMixin(additionalLabels): { additionalLabels+: additionalLabels },
  // affinity -- Affinity for pod assignment
  withAffinity(affinity): { affinity: affinity },
  // affinity -- Affinity for pod assignment
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  withAutoDiscovery(autoDiscovery): { autoDiscovery: autoDiscovery },
  // **Note:** This function merges passed data with existing values
  withAutoDiscoveryMixin(autoDiscovery): { autoDiscovery+: autoDiscovery },
  // autoscalingGroups -- For AWS, Azure AKS, Exoscale or Magnum. At least one element is required if not using `autoDiscovery`. For example: <pre> </pre> For Hetzner Cloud, the `instanceType` and `region` keys are also required. <pre> </pre>
  withAutoscalingGroups(autoscalingGroups): { autoscalingGroups: if std.isArray(v=autoscalingGroups) then autoscalingGroups else [autoscalingGroups] },
  // autoscalingGroups -- For AWS, Azure AKS, Exoscale or Magnum. At least one element is required if not using `autoDiscovery`. For example: <pre> </pre> For Hetzner Cloud, the `instanceType` and `region` keys are also required. <pre> </pre>
  //
  // **Note:** This function appends passed data to existing values
  withAutoscalingGroupsMixin(autoscalingGroups): { autoscalingGroups+: if std.isArray(v=autoscalingGroups) then autoscalingGroups else [autoscalingGroups] },
  // autoscalingGroupsnamePrefix -- For GCE. At least one element is required if not using `autoDiscovery`. For example: <pre> </pre>
  withAutoscalingGroupsnamePrefix(autoscalingGroupsnamePrefix): { autoscalingGroupsnamePrefix: if std.isArray(v=autoscalingGroupsnamePrefix) then autoscalingGroupsnamePrefix else [autoscalingGroupsnamePrefix] },
  // autoscalingGroupsnamePrefix -- For GCE. At least one element is required if not using `autoDiscovery`. For example: <pre> </pre>
  //
  // **Note:** This function appends passed data to existing values
  withAutoscalingGroupsnamePrefixMixin(autoscalingGroupsnamePrefix): { autoscalingGroupsnamePrefix+: if std.isArray(v=autoscalingGroupsnamePrefix) then autoscalingGroupsnamePrefix else [autoscalingGroupsnamePrefix] },
  // awsAccessKeyID -- AWS access key ID ([if AWS user keys used](https://github.com/kubernetes/autoscaler/blob/master/cluster-autoscaler/cloudprovider/aws/README.md#using-aws-credentials))
  //
  // Default: `""`
  withAwsAccessKeyID(awsAccessKeyID): { awsAccessKeyID: awsAccessKeyID },
  // awsRegion -- AWS region (required if `cloudProvider=aws`)
  //
  // Default: `""`
  withAwsRegion(awsRegion): { awsRegion: awsRegion },
  // awsSecretAccessKey -- AWS access secret key ([if AWS user keys used](https://github.com/kubernetes/autoscaler/blob/master/cluster-autoscaler/cloudprovider/aws/README.md#using-aws-credentials))
  //
  // Default: `""`
  withAwsSecretAccessKey(awsSecretAccessKey): { awsSecretAccessKey: awsSecretAccessKey },
  // azureClientID -- Service Principal ClientID with contributor permission to Cluster and Node ResourceGroup. Required if `cloudProvider=azure`
  //
  // Default: `""`
  withAzureClientID(azureClientID): { azureClientID: azureClientID },
  // azureClientSecret -- Service Principal ClientSecret with contributor permission to Cluster and Node ResourceGroup. Required if `cloudProvider=azure`
  //
  // Default: `""`
  withAzureClientSecret(azureClientSecret): { azureClientSecret: azureClientSecret },
  // azureEnableForceDelete -- Whether to force delete VMs or VMSS instances when scaling down.
  //
  // Default: `false`
  withAzureEnableForceDelete(azureEnableForceDelete): { azureEnableForceDelete: azureEnableForceDelete },
  // azureEnableVMSSEtag -- Whether to send the cached VMSS ETag as an `If-Match` header on capacity updates, so concurrent modifications are rejected (HTTP 412) and retried instead of silently overwritten.
  //
  // Default: `false`
  withAzureEnableVMSSEtag(azureEnableVMSSEtag): { azureEnableVMSSEtag: azureEnableVMSSEtag },
  // azureResourceGroup -- Azure resource group that the cluster is located. Required if `cloudProvider=azure`
  //
  // Default: `""`
  withAzureResourceGroup(azureResourceGroup): { azureResourceGroup: azureResourceGroup },
  // azureSubscriptionID -- Azure subscription where the resources are located. Required if `cloudProvider=azure`
  //
  // Default: `""`
  withAzureSubscriptionID(azureSubscriptionID): { azureSubscriptionID: azureSubscriptionID },
  // azureTenantID -- Azure tenant where the resources are located. Required if `cloudProvider=azure`
  //
  // Default: `""`
  withAzureTenantID(azureTenantID): { azureTenantID: azureTenantID },
  // azureUseManagedIdentityExtension -- Whether to use Azure's managed identity extension for credentials. If using MSI, ensure subscription ID, resource group, and azure AKS cluster name are set. You can only use one authentication method at a time, either azureUseWorkloadIdentityExtension or azureUseManagedIdentityExtension should be set.
  //
  // Default: `false`
  withAzureUseManagedIdentityExtension(azureUseManagedIdentityExtension): { azureUseManagedIdentityExtension: azureUseManagedIdentityExtension },
  // azureUseWorkloadIdentityExtension -- Whether to use Azure's workload identity extension for credentials. See the project here: https://github.com/Azure/azure-workload-identity for more details. You can only use one authentication method at a time, either azureUseWorkloadIdentityExtension or azureUseManagedIdentityExtension should be set.
  //
  // Default: `false`
  withAzureUseWorkloadIdentityExtension(azureUseWorkloadIdentityExtension): { azureUseWorkloadIdentityExtension: azureUseWorkloadIdentityExtension },
  // azureUserAssignedIdentityID -- When vmss has multiple user assigned identity assigned, azureUserAssignedIdentityID specifies which identity to be used
  //
  // Default: `""`
  withAzureUserAssignedIdentityID(azureUserAssignedIdentityID): { azureUserAssignedIdentityID: azureUserAssignedIdentityID },
  // azureVMType -- Azure VM type.
  //
  // Default: `"vmss"`
  withAzureVMType(azureVMType): { azureVMType: azureVMType },
  // civoApiKey -- API key for the Civo API. Required if `cloudProvider=civo`
  //
  // Default: `""`
  withCivoApiKey(civoApiKey): { civoApiKey: civoApiKey },
  // civoApiUrl -- URL for the Civo API. Required if `cloudProvider=civo`
  //
  // Default: `"https://api.civo.com"`
  withCivoApiUrl(civoApiUrl): { civoApiUrl: civoApiUrl },
  // civoClusterID -- Cluster ID for the Civo cluster. Required if `cloudProvider=civo`
  //
  // Default: `""`
  withCivoClusterID(civoClusterID): { civoClusterID: civoClusterID },
  // civoRegion -- Region for the Civo cluster. Required if `cloudProvider=civo`
  //
  // Default: `""`
  withCivoRegion(civoRegion): { civoRegion: civoRegion },
  // cloudConfigPath -- Configuration file for cloud provider.
  //
  // Default: `""`
  withCloudConfigPath(cloudConfigPath): { cloudConfigPath: cloudConfigPath },
  // cloudProvider -- The cloud provider where the autoscaler runs. Currently only `gce`, `aws`, `azure`, `magnum`, `clusterapi`, `civo` and `coreweave` are supported. `aws` supported for AWS. `gce` for GCE. `azure` for Azure AKS. `magnum` for OpenStack Magnum, `clusterapi` for Cluster API. `civo` for Civo Cloud. `coreweave` for CoreWeave.
  //
  // Default: `"aws"`
  withCloudProvider(cloudProvider): { cloudProvider: cloudProvider },
  // clusterAPICloudConfigPath -- Path to kubeconfig for connecting to Cluster API Management Cluster, only used if `clusterAPIMode=kubeconfig-kubeconfig or incluster-kubeconfig`
  //
  // Default: `"/etc/kubernetes/mgmt-kubeconfig"`
  withClusterAPICloudConfigPath(clusterAPICloudConfigPath): { clusterAPICloudConfigPath: clusterAPICloudConfigPath },
  // clusterAPIConfigMapsNamespace -- Namespace on the workload cluster to store Leader election and status configmaps
  //
  // Default: `""`
  withClusterAPIConfigMapsNamespace(clusterAPIConfigMapsNamespace): { clusterAPIConfigMapsNamespace: clusterAPIConfigMapsNamespace },
  // clusterAPIKubeconfigSecret -- Secret containing kubeconfig for connecting to Cluster API managed workloadcluster Required if `cloudProvider=clusterapi` and `clusterAPIMode=kubeconfig-kubeconfig,kubeconfig-incluster or incluster-kubeconfig`
  //
  // Default: `""`
  withClusterAPIKubeconfigSecret(clusterAPIKubeconfigSecret): { clusterAPIKubeconfigSecret: clusterAPIKubeconfigSecret },
  // clusterAPIMode --  Cluster API mode, see https://github.com/kubernetes/autoscaler/blob/master/cluster-autoscaler/cloudprovider/clusterapi/README.md#connecting-cluster-autoscaler-to-cluster-api-management-and-workload-clusters for `kubeconfig-kubeconfig`, `incluster-kubeconfig` and `single-kubeconfig` you always must mount the external kubeconfig using either `extraVolumeSecrets` or `extraMounts` and `extraVolumes` if you dont set `clusterAPIKubeconfigSecret`and thus use an in-cluster config or want to use a non capi generated kubeconfig you must do so for the workload kubeconfig as well
  //
  // Default: `"incluster-incluster"`
  withClusterAPIMode(clusterAPIMode): { clusterAPIMode: clusterAPIMode },
  // clusterAPIWorkloadKubeconfigPath -- Path to kubeconfig for connecting to Cluster API managed workloadcluster, only used if `clusterAPIMode=kubeconfig-kubeconfig or kubeconfig-incluster`
  //
  // Default: `"/etc/kubernetes/value"`
  withClusterAPIWorkloadKubeconfigPath(clusterAPIWorkloadKubeconfigPath): { clusterAPIWorkloadKubeconfigPath: clusterAPIWorkloadKubeconfigPath },
  // containerSecurityContext -- [Security context for container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/)
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // containerSecurityContext -- [Security context for container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/)
  //
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  // customArgs -- Additional custom container arguments. Refer to https://github.com/kubernetes/autoscaler/blob/master/cluster-autoscaler/FAQ.md#what-are-the-parameters-to-ca for the full list of cluster autoscaler parameters and their default values. List of arguments as strings.
  withCustomArgs(customArgs): { customArgs: if std.isArray(v=customArgs) then customArgs else [customArgs] },
  // customArgs -- Additional custom container arguments. Refer to https://github.com/kubernetes/autoscaler/blob/master/cluster-autoscaler/FAQ.md#what-are-the-parameters-to-ca for the full list of cluster autoscaler parameters and their default values. List of arguments as strings.
  //
  // **Note:** This function appends passed data to existing values
  withCustomArgsMixin(customArgs): { customArgs+: if std.isArray(v=customArgs) then customArgs else [customArgs] },
  withDeployment(deployment): { deployment: deployment },
  // **Note:** This function merges passed data with existing values
  withDeploymentMixin(deployment): { deployment+: deployment },
  // dnsConfig -- [Pod's DNS Config](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config)
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // dnsConfig -- [Pod's DNS Config](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config)
  //
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  // dnsPolicy -- Defaults to `ClusterFirst`. Valid values are: `ClusterFirstWithHostNet`, `ClusterFirst`, `Default` or `None`. If autoscaler does not depend on cluster DNS, recommended to set this to `Default`.
  //
  // Default: `"ClusterFirst"`
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  // envFromConfigMap -- ConfigMap name to use as envFrom.
  //
  // Default: `""`
  withEnvFromConfigMap(envFromConfigMap): { envFromConfigMap: envFromConfigMap },
  // envFromSecret -- Secret name to use as envFrom.
  //
  // Default: `""`
  withEnvFromSecret(envFromSecret): { envFromSecret: envFromSecret },
  // Priorities Expander expanderPriorities -- The expanderPriorities is used if `extraArgs.expander` contains `priority` and expanderPriorities is also set with the priorities. If `extraArgs.expander` contains `priority`, then expanderPriorities is used to define cluster-autoscaler-priority-expander priorities.
  withExpanderPriorities(expanderPriorities): { expanderPriorities: expanderPriorities },
  // Priorities Expander expanderPriorities -- The expanderPriorities is used if `extraArgs.expander` contains `priority` and expanderPriorities is also set with the priorities. If `extraArgs.expander` contains `priority`, then expanderPriorities is used to define cluster-autoscaler-priority-expander priorities.
  //
  // **Note:** This function merges passed data with existing values
  withExpanderPrioritiesMixin(expanderPriorities): { expanderPriorities+: expanderPriorities },
  // extraArgs -- Additional container arguments. Refer to https://github.com/kubernetes/autoscaler/blob/master/cluster-autoscaler/FAQ.md#what-are-the-parameters-to-ca for the full list of cluster autoscaler parameters and their default values. Everything after the first _ will be ignored allowing the use of multi-string arguments.
  withExtraArgs(extraArgs): { extraArgs: extraArgs },
  // extraArgs -- Additional container arguments. Refer to https://github.com/kubernetes/autoscaler/blob/master/cluster-autoscaler/FAQ.md#what-are-the-parameters-to-ca for the full list of cluster autoscaler parameters and their default values. Everything after the first _ will be ignored allowing the use of multi-string arguments.
  //
  // **Note:** This function merges passed data with existing values
  withExtraArgsMixin(extraArgs): { extraArgs+: extraArgs },
  // extraEnv -- Additional container environment variables.
  withExtraEnv(extraEnv): { extraEnv: extraEnv },
  // extraEnvConfigMaps -- Additional container environment variables from ConfigMaps.
  withExtraEnvConfigMaps(extraEnvConfigMaps): { extraEnvConfigMaps: extraEnvConfigMaps },
  // extraEnvConfigMaps -- Additional container environment variables from ConfigMaps.
  //
  // **Note:** This function merges passed data with existing values
  withExtraEnvConfigMapsMixin(extraEnvConfigMaps): { extraEnvConfigMaps+: extraEnvConfigMaps },
  // extraEnv -- Additional container environment variables.
  //
  // **Note:** This function merges passed data with existing values
  withExtraEnvMixin(extraEnv): { extraEnv+: extraEnv },
  // extraEnvSecrets -- Additional container environment variables from Secrets.
  withExtraEnvSecrets(extraEnvSecrets): { extraEnvSecrets: extraEnvSecrets },
  // extraEnvSecrets -- Additional container environment variables from Secrets.
  //
  // **Note:** This function merges passed data with existing values
  withExtraEnvSecretsMixin(extraEnvSecrets): { extraEnvSecrets+: extraEnvSecrets },
  // extraObjects -- Extra K8s manifests to deploy
  withExtraObjects(extraObjects): { extraObjects: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // extraObjects -- Extra K8s manifests to deploy
  //
  // **Note:** This function appends passed data to existing values
  withExtraObjectsMixin(extraObjects): { extraObjects+: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // extraVolumeMounts -- Additional volumes to mount.
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // extraVolumeMounts -- Additional volumes to mount.
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // extraVolumeSecrets -- Additional volumes to mount from Secrets.
  withExtraVolumeSecrets(extraVolumeSecrets): { extraVolumeSecrets: extraVolumeSecrets },
  // extraVolumeSecrets -- Additional volumes to mount from Secrets.
  //
  // **Note:** This function merges passed data with existing values
  withExtraVolumeSecretsMixin(extraVolumeSecrets): { extraVolumeSecrets+: extraVolumeSecrets },
  // extraVolumes -- Additional volumes.
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // extraVolumes -- Additional volumes.
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // fullnameOverride -- String to fully override `cluster-autoscaler.fullname` template.
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  // hostNetwork -- Whether to expose network interfaces of the host machine to pods.
  //
  // Default: `false`
  withHostNetwork(hostNetwork): { hostNetwork: hostNetwork },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // initContainers -- Any additional init containers.
  withInitContainers(initContainers): { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // initContainers -- Any additional init containers.
  //
  // **Note:** This function appends passed data to existing values
  withInitContainersMixin(initContainers): { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // kubeTargetVersionOverride -- Allow overriding the `.Capabilities.KubeVersion.GitVersion` check. Useful for `helm template` commands.
  //
  // Default: `""`
  withKubeTargetVersionOverride(kubeTargetVersionOverride): { kubeTargetVersionOverride: kubeTargetVersionOverride },
  // kwokConfigMapName -- configmap for configuring kwok provider
  //
  // Default: `"kwok-provider-config"`
  withKwokConfigMapName(kwokConfigMapName): { kwokConfigMapName: kwokConfigMapName },
  // magnumCABundlePath -- Path to the host's CA bundle, from `ca-file` in the cloud-config file.
  //
  // Default: `"/etc/kubernetes/ca-bundle.crt"`
  withMagnumCABundlePath(magnumCABundlePath): { magnumCABundlePath: magnumCABundlePath },
  // magnumClusterName -- Cluster name or ID in Magnum. Required if `cloudProvider=magnum` and not setting `autoDiscovery.clusterName`.
  //
  // Default: `""`
  withMagnumClusterName(magnumClusterName): { magnumClusterName: magnumClusterName },
  // nameOverride -- String to partially override `cluster-autoscaler.fullname` template (will maintain the release name)
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // nodeSelector -- Node labels for pod assignment. Ref: https://kubernetes.io/docs/user-guide/node-selection/.
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // nodeSelector -- Node labels for pod assignment. Ref: https://kubernetes.io/docs/user-guide/node-selection/.
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  // podAnnotations -- Annotations to add to each pod.
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // podAnnotations -- Annotations to add to each pod.
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // podDisruptionBudget -- Pod disruption budget.
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // podDisruptionBudget -- Pod disruption budget.
  //
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  // podLabels -- Labels to add to each pod.
  withPodLabels(podLabels): { podLabels: podLabels },
  // podLabels -- Labels to add to each pod.
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  // priorityClassName -- priorityClassName
  //
  // Default: `"system-cluster-critical"`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  // priorityConfigMapAnnotations -- Annotations to add to `cluster-autoscaler-priority-expander` ConfigMap.
  withPriorityConfigMapAnnotations(priorityConfigMapAnnotations): { priorityConfigMapAnnotations: priorityConfigMapAnnotations },
  // priorityConfigMapAnnotations -- Annotations to add to `cluster-autoscaler-priority-expander` ConfigMap.
  //
  // **Note:** This function merges passed data with existing values
  withPriorityConfigMapAnnotationsMixin(priorityConfigMapAnnotations): { priorityConfigMapAnnotations+: priorityConfigMapAnnotations },
  // Custom PrometheusRule to be defined The value is evaluated as a template, so, for example, the value can depend on .Release or .Chart
  withPrometheusRule(prometheusRule): { prometheusRule: prometheusRule },
  // Custom PrometheusRule to be defined The value is evaluated as a template, so, for example, the value can depend on .Release or .Chart
  //
  // **Note:** This function merges passed data with existing values
  withPrometheusRuleMixin(prometheusRule): { prometheusRule+: prometheusRule },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  // replicaCount -- Desired number of pods
  //
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  // resources -- Pod resource requests and limits.
  withResources(resources): { resources: resources },
  // resources -- Pod resource requests and limits.
  //
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // revisionHistoryLimit -- The number of revisions to keep.
  //
  // Default: `10`
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  // secretKeyRefNameOverride -- Overrides the name of the Secret to use when loading the secretKeyRef for AWS, Azure and Civo env variables
  //
  // Default: `""`
  withSecretKeyRefNameOverride(secretKeyRefNameOverride): { secretKeyRefNameOverride: secretKeyRefNameOverride },
  // securityContext -- [Security context for pod](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/)
  withSecurityContext(securityContext): { securityContext: securityContext },
  // securityContext -- [Security context for pod](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/)
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  // Are you using Prometheus Operator?
  withServiceMonitor(serviceMonitor): { serviceMonitor: serviceMonitor },
  // Are you using Prometheus Operator?
  //
  // **Note:** This function merges passed data with existing values
  withServiceMonitorMixin(serviceMonitor): { serviceMonitor+: serviceMonitor },
  // tolerations -- List of node taints to tolerate (requires Kubernetes >= 1.6).
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // tolerations -- List of node taints to tolerate (requires Kubernetes >= 1.6).
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // topologySpreadConstraints -- You can use topology spread constraints to control how Pods are spread across your cluster among failure-domains such as regions, zones, nodes, and other user-defined topology domains. (requires Kubernetes >= 1.19).
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // topologySpreadConstraints -- You can use topology spread constraints to control how Pods are spread across your cluster among failure-domains such as regions, zones, nodes, and other user-defined topology domains. (requires Kubernetes >= 1.19).
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // updateStrategy -- [Deployment update strategy](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy)
  withUpdateStrategy(updateStrategy): { updateStrategy: updateStrategy },
  // updateStrategy -- [Deployment update strategy](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy)
  //
  // **Note:** This function merges passed data with existing values
  withUpdateStrategyMixin(updateStrategy): { updateStrategy+: updateStrategy },
  // vpa -- Configure a VerticalPodAutoscaler for the cluster-autoscaler Deployment.
  withVpa(vpa): { vpa: vpa },
  // vpa -- Configure a VerticalPodAutoscaler for the cluster-autoscaler Deployment.
  //
  // **Note:** This function merges passed data with existing values
  withVpaMixin(vpa): { vpa+: vpa },
}
