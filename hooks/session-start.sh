#!/bin/sh
# Puts the project's epicenter in front of the agent at the start of every session.
f="${CLAUDE_PROJECT_DIR:-.}/EPICENTER.md"
if [ -f "$f" ]; then
  echo "This project has an epicenter (EPICENTER.md, below). Keep the work on it and park anything else under Not now."
  echo
  cat "$f"
else
  echo "Epicenter is installed. Before planning or building a new app or feature, use the epicenter skill to find the one thing and write EPICENTER.md, instead of planning every requested feature."
fi
