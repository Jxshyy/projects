#!/bin/bash
set -e

pools=$(pveum pool list)
user="$(whoami)"

if [[ $pools ]]; then
  echo "Error: Pool already exists"
  exit 1
elif [[ $user != "root" ]]; then
  echo "Error: Please run this sript as the root user"
  exit 1
fi

read -rp "There is no existing pool. Are you sure you wish to create one? [y/n]: " confirm
if [[ $confirm == "y" ]]; then
  read -rp "Confirm Alpine Desktop's VMID: " vmid
  vms=$(qm list | grep "$vmid" | grep "Alpine.*Desktop")
  if [[ -n $vms ]]; then
    pveum pool add "AlpineVM" --comment "Pool to modify available permissions for nocsupport user"
    pveum pool modify AlpineVM --vms "$vmid"
  else
    echo "Error: VMID is not an Alpine Desktop instance"
    exit 1
  fi
else
  echo "Cancelling..."
  exit 0
fi
