# The Netgear SXK80 can keep the stock firmware in its second slot. With a boot
# command that starts OpenWrt once if try_openwrt is 1 (and clears it first),
# always if openwrt_ok is 1, and the stock firmware otherwise, give an upgrade
# one start. /etc/init.d/sxk80-confirm turns "pending" into 1 once the new
# system works. Anything but 1 means "no" to the boot command.

sxk80_arm_upgrade() {
	case "$(fw_printenv -n bootcmd 2>/dev/null)" in
	*'"${try_openwrt}" = "1"'*'"${openwrt_ok}" = "1"'*) ;;
	*) return 0 ;;
	esac

	printf 'try_openwrt 1\nopenwrt_ok pending\n' | fw_setenv -s - || return 1
	[ "$(fw_printenv -n try_openwrt)" = 1 ] &&
		[ "$(fw_printenv -n openwrt_ok)" = pending ] || return 1
	echo "The new system starts once, and becomes the default if it works"
}
