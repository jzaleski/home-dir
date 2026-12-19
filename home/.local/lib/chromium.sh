#!/usr/bin/env bash

kernel_name=$(uname -s 2> /dev/null || echo -n);

chromium_cmd=""
if [ -n "${CHROMIUM_CMD:-}" ] && [ -x "$CHROMIUM_CMD" ]; then
  chromium_cmd="$CHROMIUM_CMD"
else
  candidates=()
  if [ "$kernel_name" = "Darwin" ]; then
    candidates=(
      "$HOME/.local/bin/chromium"
      "$HOME/.local/bin/chrome"
      "/Applications/Chromium.app/Contents/MacOS/Chromium"
      "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
      "$HOME/Applications/Chromium.app/Contents/MacOS/Chromium"
      "$HOME/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
    )
  elif [ "$kernel_name" = "Linux" ]; then
    candidates=(
      "$HOME/.local/bin/chromium"
      "$HOME/.local/bin/chrome"
      "$HOME/.local/bin/google-chrome"
      "/usr/bin/chromium"
      "/usr/bin/chromium-browser"
      "/usr/bin/google-chrome"
      "/usr/bin/google-chrome-stable"
      "/snap/bin/chromium"
    )
  fi

  for candidate in "${candidates[@]}"; do
    if [ -x "$candidate" ]; then
      chromium_cmd="$candidate"
      break
    fi
  done
fi

if [ -z "$chromium_cmd" ] || [ ! -x "$chromium_cmd" ]; then
  echo "Could not locate the \"Chromium\" binary";
  exit 1;
fi

uuidgen_cmd=$(command -v uuidgen 2> /dev/null || echo -n);
if [ -z "$uuidgen_cmd" ]; then
  echo "Could not locate the \"uuidgen\" binary";
  exit 1;
fi

multi=${MULTI:-"false"};
user_data_dir=${USER_DATA_DIR:-"/tmp/chromium-$("$uuidgen_cmd")"};

if [ "$multi" = "true" ]; then
  "$chromium_cmd" --user-data-dir="$user_data_dir" "$@";
else
  "$chromium_cmd" "$@";
fi
