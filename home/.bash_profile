# Only source .bashrc in interactive login shells (matching ZSH, where
# non-interactive login shells do not source .zshrc)
case $- in
  *i*)
    BASHRC_FILE=$HOME/.bashrc;
    if [ -e $BASHRC_FILE ]; then
      source $BASHRC_FILE;
    fi
    ;;
esac
