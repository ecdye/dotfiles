#!/bin/bash
current=$(pmset -g | awk '/SleepDisabled/{print $2}')

if pmset -g batt | grep -q "AC Power"; then
  [ "$current" != "1" ] && pmset -a disablesleep 1
else
  [ "$current" != "0" ] && pmset -a disablesleep 0
  # On battery with the lid shut: sleep now instead of cooking in the bag
  if ioreg -r -k AppleClamshellState -d 4 | grep -q '"AppleClamshellState" = Yes'; then
    pmset sleepnow
  fi
fi
exit 0
