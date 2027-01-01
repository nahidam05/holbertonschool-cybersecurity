#!/bin/bash
sudo chattr -i "$1" && sudo rm -f "$1"
