{{- /*
  digest pins the localized image; the chart then ignores tag. Charts without
  image.digest ignore the key and fall back to tag. An empty digest renders
  <repository>:<tag>.
*/}}
{{- $controller := index .OCIResources "dependency-controller-image" }}
controller:
  image:
    repository: "{{ $controller.Host }}/{{ $controller.Repository }}"
    tag: "{{ $controller.Tag }}"
    digest: "{{ $controller.Digest }}"

{{- $webhook := index .OCIResources "dependency-webhook-image" }}
webhook:
  image:
    repository: "{{ $webhook.Host }}/{{ $webhook.Repository }}"
    tag: "{{ $webhook.Tag }}"
    digest: "{{ $webhook.Digest }}"
