#!/usr/bin/env bash
# Claude Code hook (SessionStart + Stop): report the running model to herdr as
# the `$model` sidebar token, shown next to "claude" via
# [ui.sidebar.agents.rows_by_agent] in config.toml.
# SessionStart carries .model; Stop reads the last assistant turn from the
# transcript, so a /model switch shows up after the next reply.
[ -n "$HERDR_PANE_ID" ] || exit 0
command -v herdr >/dev/null || exit 0

input=$(cat)
model=$(jq -r '.model // empty | if type == "object" then .id // .display_name else . end' <<<"$input" 2>/dev/null)
if [ -z "$model" ]; then
  transcript=$(jq -r '.transcript_path // empty' <<<"$input" 2>/dev/null)
  [ -f "$transcript" ] &&
    model=$(tail -n 200 "$transcript" | jq -r 'select(.type == "assistant") | .message.model // empty' 2>/dev/null |
      grep -v '^<synthetic>$' | tail -n 1)
fi
[ -n "$model" ] || exit 0

# claude-opus-5-5[1m] -> opus 5.5 ; claude-sonnet-4-5-20250929 -> sonnet 4.5
label=$(sed -E 's/\[.*\]//; s/^claude-//; s/-[0-9]{8}$//; s/-([0-9]+)-([0-9]+)$/ \1.\2/; s/-([0-9]+)$/ \1/; s/-/ /g' <<<"$model")

herdr pane report-metadata "$HERDR_PANE_ID" --source claude-model --token "model=$label" >/dev/null 2>&1 &
exit 0
