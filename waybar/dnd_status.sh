#!/bin/sh
[ "$(dunstctl is-paused)" = "true" ] && printf '\uf1f6' || printf '\uf0f3'
