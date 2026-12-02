# Ubuntu 24.04.5 Vault server for VMware Fusion

This Packer template builds a Vagrant box from the Ubuntu Server 24.04.5 ISO, configures the Vagrant user, and installs Vault prerequisites and Vault using the copied post-install scripts.

Run the build from this folder on a Mac with VMware Fusion installed:

```bash
packer init .
packer build .
```

Optional runtime variables:

```bash
packer build -var 'headless_build=true' -var 'memory_amount=8192' .
```

The output Vagrant box is written to the path set by `build_artifact_location` in `variables.pkr.hcl`.
