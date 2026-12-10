# If it exists, and we're running under "puTTY" use ".inputrc-putty"
inputrc_putty_file="$HOME/.inputrc-putty";
if [ -n "$PUTTY" ] && [ -f "$inputrc_putty_file" ]; then
  export INPUTRC="$inputrc_putty_file";
fi
