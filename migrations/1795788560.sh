echo "Enable browser Memory Saver on 8 GiB machines"

source "$FLAKEOS_PATH/install/helpers/browser-policy.sh"

browser_policy_low_memory || exit 0

low_memory_policy="$FLAKEOS_PATH/default/chromium/policies/flakeos-low-memory.json"

for dir in "${BROWSER_POLICY_MANAGED_DIRS[@]}"; do
  browser_policy_dir_hardened "$dir" && browser_policy_parents_hardened "$dir" || continue
  cmp -s "$low_memory_policy" "$dir/flakeos-low-memory.json" 2>/dev/null && continue

  as_root install -m 644 -o root -g root -T "$low_memory_policy" "$dir/flakeos-low-memory.json"
done
