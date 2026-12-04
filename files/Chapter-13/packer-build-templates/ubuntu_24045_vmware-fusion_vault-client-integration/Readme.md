# Ubuntu 24.04.5 Vault client integration for VMware Fusion

This Packer template builds an ARM64 Ubuntu Server Vagrant box for VMware Fusion and provisions the WordPress client integration. It uses the VMware Fusion boot, EFI, NVMe, and vmxnet3 settings from the VMware vanilla-server template.

The SSH and WordPress settings are read from Vault during the build. Configure Vault access for Packer before building; the secret values are not stored in this folder.

Run from this folder on an Apple silicon Mac with VMware Fusion installed:

```bash
packer init .
packer build .
```

To build without opening the VM console or with more memory:

```bash
packer build -var 'headless_build=true' -var 'memory_amount=8192' .
```

The output Vagrant box is written to the path set by `build_artifact_location` in `variables.pkr.hcl`.
