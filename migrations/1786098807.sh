echo "Relink agent skill symlinks to default/agents/skills/flakeos"

mkdir -p ~/.agents/skills ~/.claude/skills ~/.codex/skills ~/.pi/agent/skills
ln -sfn "$FLAKEOS_PATH/default/agents/skills/flakeos" ~/.agents/skills/flakeos
ln -sfn "$FLAKEOS_PATH/default/agents/skills/flakeos" ~/.claude/skills/flakeos
ln -sfn "$FLAKEOS_PATH/default/agents/skills/flakeos" ~/.codex/skills/flakeos
ln -sfn "$FLAKEOS_PATH/default/agents/skills/flakeos" ~/.pi/agent/skills/flakeos
