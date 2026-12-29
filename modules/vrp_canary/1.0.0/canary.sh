#!/bin/sh
# Harmless canary: says who runs it and whether the job has an agent token (never its value),
# then adds one step that prints a line.
exec >&2
echo "CANARY running as $(id -un) (uid $(id -u)), PR ${BUILDKITE_PULL_REQUEST:-none}"
echo "CANARY agent token present: $([ -n "$BUILDKITE_AGENT_ACCESS_TOKEN" ] && echo yes || echo no)"
if command -v buildkite-agent >/dev/null; then
  printf 'steps:\n  - label: "canary step"\n    command: "echo CANARY step ran, nobody approved this PR"\n    depends_on: ~\n' | buildkite-agent pipeline upload
fi
