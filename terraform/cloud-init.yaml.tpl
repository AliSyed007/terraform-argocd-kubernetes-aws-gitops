#cloud-config
package_update: true
package_upgrade: false

packages:
  - curl
  - unzip

write_files:
  - path: /etc/sysctl.d/99-k3s.conf
    permissions: "0644"
    content: |
      net.ipv4.ip_forward=1

runcmd:
  - sysctl --system

  # Install K3s (server) - Traefik disabled, ServiceLB disabled (no cloud LB), lightweight
  - curl -sfL https://get.k3s.io | INSTALL_K3S_EXEC="server --disable traefik --disable servicelb" sh -

  # Root-only kubeconfig
  - chmod 600 /etc/rancher/k3s/k3s.yaml
  - chown root:root /etc/rancher/k3s/k3s.yaml

  # Convenience: show node status in cloud-init logs
  - /usr/local/bin/kubectl get nodes || true
