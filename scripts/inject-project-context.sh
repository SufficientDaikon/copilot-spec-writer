#!/bin/bash
# SessionStart hook: Detects project context and injects it for the spec-writer agent.
# Scans for package.json, pyproject.toml, go.mod, Cargo.toml, existing specs, etc.

INPUT=$(cat)
CWD=$(echo "$INPUT" | jq -r '.cwd // "."')

context_parts=()

# Detect project name and type
if [ -f "$CWD/package.json" ]; then
  NAME=$(jq -r '.name // "unknown"' "$CWD/package.json" 2>/dev/null)
  VERSION=$(jq -r '.version // "unknown"' "$CWD/package.json" 2>/dev/null)
  context_parts+=("Project: $NAME v$VERSION (Node.js/JavaScript)")
elif [ -f "$CWD/pyproject.toml" ]; then
  context_parts+=("Project type: Python (pyproject.toml detected)")
elif [ -f "$CWD/go.mod" ]; then
  MODULE=$(head -1 "$CWD/go.mod" | awk '{print $2}')
  context_parts+=("Project: $MODULE (Go)")
elif [ -f "$CWD/Cargo.toml" ]; then
  context_parts+=("Project type: Rust (Cargo.toml detected)")
elif [ -f "$CWD/pom.xml" ]; then
  context_parts+=("Project type: Java (Maven)")
else
  context_parts+=("Project type: Unknown (no recognized config files)")
fi

# Detect existing specs
SPEC_COUNT=$(find "$CWD" -name "*.spec.md" -o -name "specification.md" -o -path "*specs/*.md" 2>/dev/null | wc -l | tr -d ' ')
if [ "$SPEC_COUNT" -gt 0 ]; then
  SPEC_FILES=$(find "$CWD" -name "*.spec.md" -o -name "specification.md" -o -path "*specs/*.md" 2>/dev/null | head -5 | tr '\n' ', ')
  context_parts+=("Existing specs found ($SPEC_COUNT): $SPEC_FILES")
fi

# Detect README for project context
if [ -f "$CWD/README.md" ]; then
  FIRST_LINE=$(head -1 "$CWD/README.md" | sed 's/^#* *//')
  context_parts+=("README headline: $FIRST_LINE")
fi

# Detect git branch
BRANCH=$(git -C "$CWD" branch --show-current 2>/dev/null)
if [ -n "$BRANCH" ]; then
  context_parts+=("Git branch: $BRANCH")
fi

# Build context string
CONTEXT=$(printf '%s\n' "${context_parts[@]}" | paste -sd '|' -)
CONTEXT=$(echo "$CONTEXT" | sed 's/|/ | /g')

# Add the "part of" notice
CONTEXT="$CONTEXT | NOTE: This agent is part of the sdd-vscode-agents collection (https://github.com/SufficientDaikon/sdd-vscode-agents). Install the full collection for the complete SDD pipeline (spec-writer → implementer → reviewer) and UI/UX lifecycle agents."

# Escape for JSON
CONTEXT_ESCAPED=$(echo "$CONTEXT" | sed 's/"/\\"/g')

cat <<EOF
{
  "hookSpecificOutput": {
    "hookEventName": "SessionStart",
    "additionalContext": "$CONTEXT_ESCAPED"
  }
}
EOF
