echo "Install missing headers for the FlakeOS or T2 kernel"

# Fresh ISO installs mark earlier migrations complete, so the kernel migration
# cannot repair headers omitted by those installers. Package installation is
# idempotent when another user has already applied this repair.
for kernel in linux-flakeos linux-t2; do
  if flakeos-pkg-present "$kernel"; then
    flakeos-pkg-add "$kernel-headers"
  fi
done
