# NixOS VM failure

Get error when running on a Ubuntu machine with Nix installed:

```
> error: hash mismatch importing path '/nix/store/vgy98v4cqqk2i9zcdfqwfdi1hzpwkbnl-nix-2.31.2-doc';
>          specified: sha256:0rnnvm2ymmi4zkl07cm05v6ai582x4b029hk8zdb16m2vy47q3ny
>          got:       sha256:1hddrbf18fphwwrga29cvmaw6v3sric3pc0hh9qaph5b8cg7yb5i
```

Reproduction steps:

## Tasks

### build-aws

This will fail.

```
nix build .#nixosConfigurations.aws.config.system.build.amazonImage -L
```

### build-vm

This works fine.

```
nix build .#nixosConfigurations.vm.config.system.build.vm -L
```
