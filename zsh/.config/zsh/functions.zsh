# functions.zsh — all your shell functions
#
# Belongs here: anything that takes arguments or has logic.
#   Group them under a `# topic` heading.
# Not here: simple renames (→ aliases.zsh), tool setup (→ tools.zsh).

# navigation

# Move up in dir: `up` or `up 3`
function up {
  if [[ "$#" < 1 ]] ; then
    cd ..
  else
    CDSTR=""
    for i in {1..$1} ; do
      CDSTR="../$CDSTR"
    done
    cd $CDSTR
  fi
}

# macOS

# Retrieve stored password to a saved wifi connection
function wifi {
  if [[ "$#" = 0 ]] ; then
    echo "Please enter your SSID:"
    read inputVariable
    security find-generic-password -ga "$inputVariable" | grep "password":
  else
    userSSID="$@"
    echo "Requesting saved password for $@..."
    security find-generic-password -ga "$userSSID" | grep "password:"
  fi
}

# Open current dir in VS Code
function code {
  if [[ $# = 0 ]] ; then
    open -a "Visual Studio Code"
  else
    local argPath="$1"
    [[ $1 = /* ]] && argPath="$1" || argPath="$PWD/${1#./}"
    open -a "Visual Studio Code" "$argPath"
  fi
}

# Take a screenshot every n seconds
# Fun for making timelapse gifs later
# run `creep 20` for every 20 seconds
function creep() {
  while :; do; echo "📸" $(date +%H:%M:%S); screencapture -x ~/Pictures/Screenshots/$(date +%s).png; sleep $1; done
}
