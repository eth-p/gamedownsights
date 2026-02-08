#!/usr/bin/env false
# Homepage: https://github.com/eth-p/gamedownsights

#shellcheck shell=bash
#shellcheck disable=SC2034

case "${SteamAppId:-}" in

# Baldurs Gate 3
# Tested: 2025-07-29
1086940)
	ENABLE_GAMEMODE=false  # causes crash
	;;

# Ori and the Will of the Wisps
# Tested: 2025-07-30
1057090)
	ENABLE_GAMEMODE=false  # causes crash before Xbox Studios screen
	;;

# Nioh 3 / Nioh 3 Demo
# Tested: 2026-02-08
3681010|4198760)
	EXTRA_ENV_VARS+=(
		# Fixes stuttering, freezing, and slow shader compiling when using
		# Nvidia GPUs. This also disables DLSS support.
		PROTON_HIDE_NVIDIA_GPU=1
	)
	;;

esac
