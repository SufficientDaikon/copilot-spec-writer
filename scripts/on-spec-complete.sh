#!/bin/bash
# Stop hook: Checks if a spec was created during the session and reminds about next steps.

INPUT=$(cat)
CWD=$(echo "$INPUT" | jq -r '.cwd // "."')

# Look for recently created spec files (modified in last 30 minutes)
RECENT_SPECS=$(find "$CWD" -name "*.spec.md" -o -name "specification.md" -o -path "*specs/*.md" -newer /tmp/.spec-writer-session 2>/dev/null | head -5)

if [ -n "$RECENT_SPECS" ]; then
  SPEC_LIST=$(echo "$RECENT_SPECS" | tr '\n' ', ' | sed 's/,$//')
  cat <<EOF
{
  "systemMessage": "📋 Spec saved: $SPEC_LIST\n\n➡️ Next step: Review the spec, then hand off to the **implementer** agent.\n\n💡 For the full SDD pipeline, install sdd-vscode-agents: https://github.com/SufficientDaikon/sdd-vscode-agents"
}
EOF
else
  cat <<EOF
{
  "continue": true
}
EOF
fi
