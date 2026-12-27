#!/bin/sh
#═════════════════════════════════════════════════════════════════#
#                                                                 #
#                                                                 #
#  ██╗    ██╗██╗██████╗ ███████╗██╗     ███████╗███████╗███████╗  #
#  ██║    ██║██║██╔══██╗██╔════╝██║     ██╔════╝██╔════╝██╔════╝  #
#  ██║ █╗ ██║██║██████╔╝█████╗  ██║     █████╗  ███████╗███████╗  #
#  ██║███╗██║██║██╔══██╗██╔══╝  ██║     ██╔══╝  ╚════██║╚════██║  #
#  ╚███╔███╔╝██║██║  ██║███████╗███████╗███████╗███████║███████║  #
#   ╚══╝╚══╝ ╚═╝╚═╝  ╚═╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝  #
#                                                                 #
#       ██████╗ ███████╗██████╗  ██████╗ ██████╗ ████████╗        #
#       ██╔══██╗██╔════╝██╔══██╗██╔═══██╗██╔══██╗╚══██╔══╝        #
#       ██████╔╝█████╗  ██████╔╝██║   ██║██████╔╝   ██║           #
#	    ██╔══██╗██╔══╝  ██╔═══╝ ██║   ██║██╔══██╗   ██║           #
#	    ██║  ██║███████╗██║     ╚██████╔╝██║  ██║   ██║           #
#       ╚═╝  ╚═╝╚══════╝╚═╝      ╚═════╝ ╚═╝  ╚═╝   ╚═╝           #
#                                                                 #
#                                                                 #
#═════════════════════════════════════════════════════════════════#
#                                                                 #
#        Copyright (c) 2026 JB_1366 - All Rights Reserved         #
#           https://github.com/JB1366/Wireless_Report             #
#                                                                 #
#                    Browser/API Version                          #
#                API coded by ExtremeFiretop                      #
#═════════════════════════════════════════════════════════════════#

SCRIPT_VERSION="3.9.3"
INSTALL_DIR="/jffs/addons/wireless_report"
REPORT_SCRIPT="$INSTALL_DIR/wirelessreport.sh"
CONFIG="$INSTALL_DIR/webui.conf"
SYSTEM_MENU="/www/require/modules/menuTree.js"
TEMP_MENU="/tmp/menuTree.js"
WEB_PAGE="/tmp/wireless.asp"
SS_FILE="/jffs/scripts/services-start"
SE_FILE="/jffs/scripts/service-event"
PROFILE_ADD="/jffs/configs/profile.add"
GITHUB_CACHE="/tmp/wr_api_github.cache"
if [ -f "$CONFIG" ]; then . "$CONFIG"; fi
export PATH="/usr/sbin:/usr/bin:/sbin:/bin:$PATH"
unset LD_LIBRARY_PATH

show_header() {
	clear; menu_vars
	#═══════════════════════════════════════════════════════════════════════#
	echo -e "                                                               "
	echo -e " ██╗    ██╗██╗██████╗ ███████╗██╗     ███████╗███████╗███████╗ "
	echo -e " ██║    ██║██║██╔══██╗██╔════╝██║     ██╔════╝██╔════╝██╔════╝ "
	echo -e " ██║ █╗ ██║██║██████╔╝█████╗  ██║     █████╗  ███████╗███████╗ "
	echo -e " ██║███╗██║██║██╔══██╗██╔══╝  ██║     ██╔══╝  ╚════██║╚════██║ "
	echo -e " ╚███╔███╔╝██║██║  ██║███████╗███████╗███████╗███████║███████║ "
	echo -e "  ╚══╝╚══╝ ╚═╝╚═╝  ╚═╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝ "
	echo -e "                                                               "
	echo -e "       ██████╗ ███████╗██████╗  ██████╗ ██████╗ ████████╗      "
	echo -e "       ██╔══██╗██╔════╝██╔══██╗██╔═══██╗██╔══██╗╚══██╔══╝      "
	echo -e "       ██████╔╝█████╗  ██████╔╝██║   ██║██████╔╝   ██║         "
	echo -e "       ██╔══██╗██╔══╝  ██╔═══╝ ██║   ██║██╔══██╗   ██║         "
	echo -e "       ██║  ██║███████╗██║     ╚██████╔╝██║  ██║   ██║         "
	echo -e "       ╚═╝  ╚═╝╚══════╝╚═╝      ╚═════╝ ╚═╝  ╚═╝   ╚═╝         "
	echo -e "                                                               "
    echo -e "    $JB_1366                                                   "
    echo -e "           $JB1366                                             "
    echo -e "                                                               "
    printh  "       $PRODID"                                     "$FWID     "
    #═══════════════════════════════════════════════════════════════════════#
}

install_menu() {
	while true; do
		show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        check_version
        printb "╠═════════════════════════════════════════════════════════════╣"
        printr "  $TIME"                                             "$VERIFY  "
        printr ""                                                   "$VERIFY2  "
        printm "  $N1  Install/Update"
        printm "  $N2  Uninstall"
		printm "  $N3  Set Date/Time ($DU)"
		printm "  $N4  Set Nicknames"
        printm "  $N5  Set Device $COLORS"
        printm "  $N6  Set Node Display Order"
        printm "  $N7  Set Report Theme ($TM_STAT)"
        printm "  $N8  Set Report Options"
        printm "  $N9  Set Header/Menu Border Color"
		printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
		while true; do
			selection no-e no-z
			case "$choice" in
				1) do_install; break ;;
				2|3|4|5|6|7|8|9)
                    froze || continue
					case "$choice" in
						2) do_uninstall ;;
						3) set_date_time ;;
						4) set_device_nicknames ;;
						5) set_device_colors ;;
						6) set_node_order ;;
                        7) set_theme ;;
                        8) set_options ;;
                        9) set_border_color ;;
					esac
					break ;;
				*) freeze 2; continue ;;
			esac
		done
	done
}

check_version() {
    local mode="$1" version_cmp="" prev_state="$STATE"
    froze() { return 0; }
    if [ ! -f "$REPORT_SCRIPT" ]; then
        STATE="NOT_INSTALLED"; N1="$BL(1)"
        froze() { freeze 2; return 1; }
    elif [ -z "$REMOTE_VERSION" ]; then
        STATE="OFFLINE"
    else
        version_cmp=$(version_compare "$SCRIPT_VERSION" "$REMOTE_VERSION")
        case "$version_cmp" in -1|0|1) ;; *) version_cmp=0 ;; esac
        if [ "${version_cmp:-0}" -gt 0 ]; then
            STATE="UP_TO_DATE"
        elif [ "${version_cmp:-0}" -lt 0 ]; then
            STATE="OUTDATED"
        elif [ -n "$REMOTE_HASH" ] && [ "$LOCAL_HASH" != "$REMOTE_HASH" ]; then
            STATE="HASH_DIFF"
        else
            STATE="UP_TO_DATE"
        fi
    fi
    if [ "$STATE" != "$prev_state" ] || [ ! -f "$CONFIG" ]; then
        mkdir -p "$(dirname "$CONFIG")"
        if [ -f "$CONFIG" ]; then
            grep -v '^STATE=' "$CONFIG" > "${CONFIG}.tmp" 2>/dev/null || : > "${CONFIG}.tmp"
        else
            : > "${CONFIG}.tmp"
        fi
        echo "STATE=\"$STATE\"" >> "${CONFIG}.tmp"
        mv -f "${CONFIG}.tmp" "$CONFIG"
    fi
    case "$mode" in
        update_box)
            BLU="<span style='color: #0096ff;'>"; GRE="<span style='color: #30d158;'>"; SP="</span>"
            case "$STATE" in
                OFFLINE)
                    HOVER_TEXT="Current:$GRE v$SCRIPT_VERSION$DEV$SP<br>${BLU}Github Offline or Unreachable$SP<br>Last Update: $LAST_UPDATE<br>Last Check: $LAST_CHECK"
                    VERSION_HASH="$DEV [Offline]"
                    UPDATE_TITLE="update-title"
                    ;;
                OUTDATED)
                    HOVER_TEXT="Current:$GRE v$SCRIPT_VERSION$DEV$SP<br>${BLU}New Version$SP v$REMOTE_VERSION$BLU available$SP<br>Last Update: $LAST_UPDATE<br>Last Check: $LAST_CHECK"
                    VERSION_HASH="$DEV [$REMOTE_VERSION]"
                    UPDATE_TITLE="update-title2"
                    ;;
                HASH_DIFF)
                    HOVER_TEXT="Current:$GRE v$SCRIPT_VERSION$DEV$SP<br>${BLU}Hash Update available$SP<br>Last Update: $LAST_UPDATE<br>Last Check: $LAST_CHECK"
                    VERSION_HASH="$DEV [Hash]"
                    UPDATE_TITLE="update-title2"
                    ;;
                UP_TO_DATE|*)
                    HOVER_TEXT="Current:$GRE v$SCRIPT_VERSION$DEV$SP<br>Last Update: $LAST_UPDATE<br>Last Check: $LAST_CHECK"
                    VERSION_HASH="$DEV"
                    UPDATE_TITLE="update-title"
                    ;;
            esac
            ;;
        do_install)
            case "$STATE" in
                OFFLINE)
                    echo -e "\n$RD[!] Github Offline.$NC\n"
                    UP="try again later?" ;;
                OUTDATED)
                    echo -e "\n$GR[i] A new version (${WH}v$REMOTE_VERSION$GR) is available!$NC\n"
                    UP="update version?" ;;
                HASH_DIFF)
                    echo -e "\n$GR[i] There is a Hash Update for (${WH}v$SCRIPT_VERSION$DEV$GR).$NC\n"
                    UP="update Hash?" ;;
                UP_TO_DATE|*)
                    echo -e "\n$GR[i] You are already on the latest version (${WH}v$SCRIPT_VERSION$DEV$GR).$NC\n"
                    UP="reinstall/overwrite anyway?" ;;
            esac
            ;;
        *)
            case "$STATE" in
                OFFLINE)
                    printr " $STATUS $RD[Offline]" "[GitHub Unreachable]  " ;;
                NOT_INSTALLED)
                    printr " $STATUS $GR[Not Installed]$NC" "Latest Available:$GR v$REMOTE_VERSION$NC  " ;;
                OUTDATED)
                    printr " $STATUS $GR[New Version ${WH}v$REMOTE_VERSION$GR Available]" "$CURRENT  " ;;
                HASH_DIFF)
                    printr " $STATUS $GR[Hash Update Available]" "$CURRENT  " ;;
                UP_TO_DATE|*)
                    printr " $STATUS $GR[Up to date]" "$CURRENT  " ;;
            esac
            ;;
    esac
}

version_compare() {
    awk -v left="$1" -v right="$2" '
        function num(part) { return (part ~ /^[0-9]+$/) ? part + 0 : 0 }
        BEGIN {
            lc = split(left, L, "."); rc = split(right, R, ".")
            max = (lc > rc) ? lc : rc
            for (i = 1; i <= max; i++) {
                lv = (i <= lc) ? num(L[i]) : 0
                rv = (i <= rc) ? num(R[i]) : 0
                if (lv < rv) { print -1; exit }
                if (lv > rv) { print 1; exit }
            }
            print 0
        }'
}

menu_vars() {
    if [ -f "$CONFIG" ]; then . "$CONFIG"; fi
    if [ "$RR" = "1" ]; then RR=""; run_report; fi
    menu_buffer=""; MB="61"; echo -e "$B_COLOR"

    TIME="$B_COLOR$CM$NC"
    ON="${GR}ON$NC"; OFF="${RD}OFF$NC"

    STATUS="$NC STATUS:"
    CURRENT="$NC CURRENT:$GR v$SCRIPT_VERSION$DEV$NC"

    SELECTION="\n$NC Selection [${B_COLOR}E=Exit$NC]: "
    INSERT_BEFORE="${INSERT_BEFORE:-<#AiProtection_title#>}"

    THEME=${THEME:-ORIGINAL}
    TM_STAT="$BL$THEME$NC"

    RTIME=${RTIME:-1}
    case "$RTIME" in 0) RT_STAT="$OFF" ;; *) RT_STAT="$ON" ;; esac

    RTIME_LOG=${RTIME_LOG:-0}
    case "$RTIME_LOG" in 0) WS_STAT="$OFF" ;; *) WS_STAT="$ON" ;; esac

    BACKHAUL=${BACKHAUL:-0}
    case "$BACKHAUL" in 0) WB_STAT="$OFF" ;; *) WB_STAT="$ON" ;; esac

    PULSE_MINS=${PULSE_MINS:-15}
    case "$PULSE_MINS" in 0) UP_STAT="$OFF" ;; *) UP_STAT="$GR${PULSE_MINS} Mins$NC" ;; esac

    IPPAD=${IPPAD:-1}; PD1="${GR}Last 2 Octets$NC"
    PD2="${BL}Last Octet$NC"; PD3="${RD}Disabled$NC"
    case "$IPPAD" in
        2) PD_STAT="$PD1" ;;
        1) PD_STAT="$PD2" ;;
        *) PD_STAT="$PD3" ;;
    esac

    HOST_COLOR=${HOST_COLOR:-0}
    case "$HOST_COLOR" in 1) HN_STAT="${BL}Colored$NC" ;; *) HN_STAT="${GR}Numbered$NC" ;; esac

    RS_HIST=${RS_HIST:-0}
    case "$RS_HIST" in 0|1) ;; *) RS_HIST=0 ;; esac

    RS_HIST_ENTRIES=${RS_HIST_ENTRIES:-5}
    case "$RS_HIST_ENTRIES" in ""|*[!0-9]*) RS_HIST_ENTRIES=5 ;; esac
    if [ "$RS_HIST_ENTRIES" -lt 5 ] || [ "$RS_HIST_ENTRIES" -gt 20 ]; then RS_HIST_ENTRIES=5; fi

    RS_HIST_DATE=${RS_HIST_DATE:-0}
    case "$RS_HIST_DATE" in 0|1) ;; *) RS_HIST_DATE=0 ;; esac

    CUR_RS_HIST=${CUR_RS_HIST:-$RS_HIST}
    case "$CUR_RS_HIST" in 1) CH="$ON" ;; *) CH="$OFF" ;; esac

    CUR_ENTRIES=${CUR_ENTRIES:-$RS_HIST_ENTRIES}
    CE="$GR$CUR_ENTRIES$NC"

    CUR_DATE=${CUR_DATE:-$RS_HIST_DATE}
    case "$CUR_DATE" in 1) TS="$ON" ;; *) TS="$OFF" ;; esac

    case "$BRANCH" in 2) BRANCH_NAME="EFT-Development" ;; esac
    BN="$GR$BRANCH_NAME$NC"
}

printm() {
    local box_color="$B_COLOR"
    local text="$1"
    local align="${2:-left}"
    local esc=$(printf '\033')
    local plain=$(printf "%b" "$text" | sed "s/${esc}\[[0-9;]*m//g")
    local len=${#plain}
    local pad=$((MB - len))
    [ "$pad" -lt 0 ] && pad=0
    local lpad=0
    local rpad=0
    if [ "$align" = "center" ]; then
        lpad=$((pad / 2))
        rpad=$((pad - lpad))
    elif [ "$align" = "right" ]; then
        lpad="$pad"
        rpad=0
    else
        rpad="$pad"
    fi
    local line="${box_color}║$NC"
    local i=0
    while [ "$i" -lt "$lpad" ]; do
        line="${line} "
        i=$((i + 1))
    done
    line="${line}${text}"
    i=0
    while [ "$i" -lt "$rpad" ]; do
        line="${line} "
        i=$((i + 1))
    done
    local line="${line}${box_color}║$NC\n"
    menu_buffer="${menu_buffer}${line}"
}

printr() {
    local box_color="$B_COLOR"
    local left_text="$1"
    local right_text="$2"
    local esc=$(printf '\033')
    local plain_l=$(printf "%b" "$left_text" | sed "s/${esc}\[[0-9;]*m//g")
    local plain_r=$(printf "%b" "$right_text" | sed "s/${esc}\[[0-9;]*m//g")
    local used=$((${#plain_l} + ${#plain_r}))
    local gap=$((MB - used))
    [ "$gap" -lt 0 ] && gap=0
    local spaces=""
    local i=0
    while [ "$i" -lt "$gap" ]; do
        spaces="${spaces} "
        i=$((i + 1))
    done
    menu_buffer="${menu_buffer}${box_color}║$NC${left_text}${spaces}${right_text}${box_color}║$NC\n"
}

printh() {
    local left_text="$1"
    local right_text="$2"
    local esc=$(printf '\033')
    local plain_l=$(printf "%b" "$left_text" | sed "s/${esc}\[[0-9;]*m//g")
    local plain_r=$(printf "%b" "$right_text" | sed "s/${esc}\[[0-9;]*m//g")
    local used=$((${#plain_l} + ${#plain_r}))
    local gap=$((MB - used))
    [ "$gap" -lt 0 ] && gap=0
    local spaces=""
    local i=0
    while [ "$i" -lt "$gap" ]; do
        spaces="${spaces} "
        i=$((i + 1))
    done
    menu_buffer="${menu_buffer}${left_text}${spaces}${right_text}\n"
}

printb() {
    menu_buffer="${menu_buffer}$B_COLOR$1$NC\n"
}

get_modelid_fw() {
    prodid=$(nvram get productid)
    firmver="$(nvram get firmver | tr -d '.')"
    buildno="$(nvram get buildno)"
    extendno="$(nvram get extendno)"
    extendno="${extendno%%-*}"
    fwVersion="${firmver}.${buildno}_${extendno}"
}

menu_time_color() {
    UL='\033[4m'; WH='\033[1;37m'; YL='\033[0;33m'; RD='\033[0;31m'
    BL='\033[38;5;39m'; GR='\033[0;32m'; NC='\033[0m'
    trap 'printf "\033[0m"' 0; trap 'exit 130' INT TERM HUP

    DATE_ISO="$(date +"%Y-%m-%d %H:%M:%S")"
    DATE_INTL="$(date +"%-d-%b %-H:%M:%S")"
    DATE_USA="$(date +"%b-%-d %-H:%M:%S")"
    DATE_ISO1="$(date +"%Y-%m-%d %I:%M:%S %p")"
    DATE_INTL1="$(date +"%d-%b %I:%M:%S %p")"
    DATE_USA1="$(date +"%b-%d %I:%M:%S %p")"

    REPORT_UNIT=${REPORT_UNIT:-USA}
    case "$REPORT_UNIT" in
        ISO)  DU="${GR}ISO$NC";  CT="$GR$DATE_ISO$NC"; CM="$DATE_ISO" ;;
        INTL) DU="${GR}INTL$NC"; CT="$GR$DATE_INTL$NC"; CM="$DATE_INTL" ;;
        USA)  DU="${GR}USA$NC";  CT="$GR$DATE_USA$NC"; CM="$DATE_USA" ;;
        ISO1) DU="${BL}ISO$NC";  CT="$BL$DATE_ISO1$NC"; CM="$DATE_ISO1" ;;
        INTL1)DU="${BL}INTL$NC"; CT="$BL$DATE_INTL1$NC"; CM="$DATE_INTL1" ;;
        USA1) DU="${BL}USA$NC";  CT="$BL$DATE_USA1$NC"; CM="$DATE_USA1" ;;
    esac
    CUR_TIME="$CM"

    get_hex_to_ansi
    B_COLOR=${B_COLOR:-$BL}

    for i in 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16; do eval "N${i}=\"\$B_COLOR(${i})\$NC\""; done
	for i in E Q R S Z; do eval "L${i}=\"\$B_COLOR(${i})\$NC\""; done

    PRODID="${B_COLOR}Router: ${NC}${prodid}"
    FWID="${B_COLOR}FW:${NC} ${fwVersion}"
    COLORS="${MP}C${NB}o${LG}l${YW}o${SB}r${OR}s"

    JB_1366="$NC Copyright (c) 2026-2027 JB_1366 - All Rights Reserved"
    JB1366="$B_COLOR${UL}https://github.com/JB1366/Wireless_Report$NC"
}

wr_curl() {
    local url="$1" out="$2" max_t="${3:-25}" rc=0
    curl -sfL --connect-timeout 10 --max-time "$max_t" --retry 3 --retry-delay 1 "$url" -o "$out" 2>/dev/null
    rc=$?
    if [ "$rc" -ne 0 ] || [ ! -s "$out" ]; then
        curl -4 -sfL --connect-timeout 10 --max-time "$max_t" --retry 2 --retry-delay 1 "$url" -o "$out" 2>/dev/null
        rc=$?
    fi
    if [ "$rc" -eq 0 ] && [ ! -s "$out" ]; then
        return 1
    fi
    return "$rc"
}

do_hash_check() {
    local file="$1" hash=""
    [ -f "$file" ] || return 1
    hash=$(sha256sum "$file" 2>/dev/null | awk '{print $1}')
    [ "${#hash}" -eq 64 ] || hash=$(busybox sha256sum "$file" 2>/dev/null | awk '{print $1}')
    [ "${#hash}" -eq 64 ] || hash=$(openssl dgst -sha256 "$file" 2>/dev/null | awk '{print $NF}')
    [ "${#hash}" -eq 64 ] || return 1
    printf '%s\n' "$hash"
}

get_github_source() {
    case "${BRANCH:-0}" in
        1)
            GIT="JB1366"; BRANCH_NAME="Development"; DEV="D"
            GITHUB="https://raw.githubusercontent.com/$GIT/Wireless_Report/$BRANCH_NAME/wirelessreport.sh"
            ;;
        2)
            GIT="ExtremeFiretop"; BRANCH_NAME="Development"; DEV="E"
            GITHUB="https://raw.githubusercontent.com/$GIT/Wireless_Report/$BRANCH_NAME/wirelessreport.sh"
            ;;
        *)
            BRANCH_NAME="main"; DEV=""
            GITHUB="https://github.com/JB1366/Wireless_Report/releases/latest/download/wirelessreport.sh"
            ;;
    esac
    BN="$GR$BRANCH_NAME$NC"
}

check_github() {
    local force="${1:-}" remote_tmp rc=1 curl_rc=0 now_ts ttl

    get_github_source
    remote_tmp="/tmp/wr_remote.$$.tmp"
    REMOTE_VERSION=""; LOCAL_HASH=""; REMOTE_HASH=""

    if [ "${WR_JUST_UPDATED:-0}" = "1" ]; then
        unset WR_JUST_UPDATED
        REMOTE_VERSION="$SCRIPT_VERSION"
        LOCAL_HASH="same"; REMOTE_HASH="same"
        return 0
    fi

    now_ts=$(date +%s)
    if [ "$force" != "force" ] && [ -f "$GITHUB_CACHE" ]; then
        GH_CACHE_TS=0; GH_CACHE_BRANCH=""
        . "$GITHUB_CACHE" 2>/dev/null
        ttl=300; [ -n "$REMOTE_VERSION" ] && ttl=3600
        if [ "$GH_CACHE_BRANCH" = "$BRANCH_NAME" ] && [ $((now_ts - GH_CACHE_TS)) -lt "$ttl" ]; then
            [ -n "$REMOTE_VERSION" ] && return 0 || return 1
        fi
        REMOTE_VERSION=""; LOCAL_HASH=""; REMOTE_HASH=""
    fi

    if wr_curl "$GITHUB" "$remote_tmp" 10; then
        REMOTE_VERSION=$(awk -F'"' '/^SCRIPT_VERSION="/ { gsub(/[^0-9.]/, "", $2); print $2; exit }' "$remote_tmp")
        if [ -n "$REMOTE_VERSION" ]; then
            rc=0
            if [ -f "$REPORT_SCRIPT" ]; then
                if [ -x /usr/bin/cmp ] || [ -x /opt/bin/cmp ]; then
                    if cmp -s "$REPORT_SCRIPT" "$remote_tmp" >/dev/null 2>&1; then
                        LOCAL_HASH="same"; REMOTE_HASH="same"
                    else
                        LOCAL_HASH="local"; REMOTE_HASH="remote"
                    fi
                else
                    LOCAL_HASH=$(do_hash_check "$REPORT_SCRIPT" 2>/dev/null)
                    REMOTE_HASH=$(do_hash_check "$remote_tmp" 2>/dev/null)
                    if [ -z "$LOCAL_HASH" ] || [ -z "$REMOTE_HASH" ]; then
                        LOCAL_HASH=""; REMOTE_HASH=""
                    fi
                fi
            fi
        fi
    else
        curl_rc=$?
        sys_log "GitHub check failed (curl exit $curl_rc): $GITHUB"
    fi

    cat <<GHCACHE > "$GITHUB_CACHE"
GH_CACHE_TS=$now_ts
GH_CACHE_BRANCH="$BRANCH_NAME"
REMOTE_VERSION="$REMOTE_VERSION"
LOCAL_HASH="$LOCAL_HASH"
REMOTE_HASH="$REMOTE_HASH"
GHCACHE

    rm -f "$remote_tmp"
    return "$rc"
}

get_ed25519_pubkey() {
    cat << 'EOF'
-----BEGIN PUBLIC KEY-----
MCowBQYDK2VwAyEA+hxiLZ4OP2Lc7Pg2b7NJmcBrAFjqzo8HZ4x6d7paYNc=
-----END PUBLIC KEY-----
EOF
}

get_pq_pubkey() {
    cat << 'EOF'
-----BEGIN PUBLIC KEY-----
MDAwCwYJYIZIAWUDBAMUAyEABvpGr/LaoubJd1ctNtWDRiI6vfTS4f1uiSBfisZT
L78=
-----END PUBLIC KEY-----
EOF
}

get_openssl() {
    local bin tmp
    tmp="/tmp/wr_pq.$$.pem"
    rm -f "$tmp"
    get_pq_pubkey > "$tmp"
    for bin in /usr/sbin/openssl /usr/bin/openssl /opt/bin/openssl; do
        [ -x "$bin" ] || continue
        if "$bin" pkey -pubin -in "$tmp" -noout >/dev/null 2>&1; then
            rm -f "$tmp"
            printf '%s\n' "$bin"
            return 0
        fi
    done
    rm -f "$tmp"
    return 1
}

verify_in_dir() {
    local OPENSSL="$1" FILE="$2" SIG1="$3" SIG2="$4" WORK_DIR="$5" HASH

    get_ed25519_pubkey > "$WORK_DIR/ed.pem" && [ -s "$WORK_DIR/ed.pem" ] || return 1
    get_pq_pubkey      > "$WORK_DIR/pq.pem" && [ -s "$WORK_DIR/pq.pem" ] || return 1

    # --- Ed25519 RAW---
	[ $(wc -c < "$SIG1") -eq 64 ] || return 1
    "$OPENSSL" pkeyutl -verify -pubin -inkey "$WORK_DIR/ed.pem" -rawin \
        -in "$FILE" -sigfile "$SIG1" >/dev/null 2>&1 || return 1

    # --- Post Quantum SLH-DSA ---
    HASH=$(do_hash_check "$FILE" | cut -c1-64)
    [ ${#HASH} -eq 64 ] || return 1
    case "$HASH" in *[!0-9a-f]*) return 1 ;; esac
    printf '%s\n' "$HASH" > "$WORK_DIR/hash"

    "$OPENSSL" base64 -d -A -in "$SIG2" -out "$WORK_DIR/SIG2" 2>/dev/null || return 1
    [ $(wc -c < "$WORK_DIR/SIG2") -eq 7856 ] || return 1
    "$OPENSSL" pkeyutl -verify -pubin -inkey "$WORK_DIR/pq.pem" -rawin \
        -in "$WORK_DIR/hash" -sigfile "$WORK_DIR/SIG2" >/dev/null 2>&1 || return 1

    PQ_OK=1
}

verify_file_sigs() {
    releasesigverify "$2" sh "" wirelessreport.sh; set -- $?; PQ_OK="${relsigpq:-0}"; return "$1"  # SIGMON: the signature inside the file decides now, not the separate signature files
    local WORK_DIR RC RAND_HEX
    PQ_OK=0
    [ -f "$2" ] && [ -s "$3" ] && [ -s "$4" ] || return 1

    RAND_HEX=$("$1" rand -hex 8 2>/dev/null)
    [ -n "$RAND_HEX" ] || RAND_HEX=$(od -An -N8 -tx1 /dev/urandom 2>/dev/null | tr -d ' \n')
    [ -n "$RAND_HEX" ] || return 1
    WORK_DIR="/tmp/wr.$RAND_HEX"
    (umask 077 && mkdir "$WORK_DIR") 2>/dev/null || return 1

    verify_in_dir "$1" "$2" "$3" "$4" "$WORK_DIR"
    RC=$?
    rm -rf "$WORK_DIR"
    return $RC
}

do_verify_signature() {
    local TARGET_SCRIPT="${1:-$REPORT_SCRIPT}"
    local TARGET_SIG="${2:-${TARGET_SCRIPT}.sig}"
    local TARGET_SIG2="${3:-${TARGET_SCRIPT}.sig2}"
    local RC=1

    local OPENSSL
    OPENSSL=$(get_openssl)

    if [ -z "$OPENSSL" ]; then
        HEADER_TEXT="⚠ Verification Unavailable<br><span style=\"color:#ffaa00;font-weight:normal;\">Requires Entware openssl-util</span>"
        VERIFY="$YL⚠ Verification Unavailable (opkg install openssl-util)$NC"
        return 1
    fi

    if verify_file_sigs "$OPENSSL" "$TARGET_SCRIPT" "$TARGET_SIG" "$TARGET_SIG2"; then
        RC=0
    fi

    ICON_ED="<svg style=\"vertical-align:-2px;margin-right:4px;\" width=\"14\" height=\"14\" viewBox=\"0 0 24 24\"><path fill=\"#34d399\" d=\"M12 1l3.09 2.26L19 2.7l.72 3.87L23 8.83l-1.58 3.6L23 16.03l-3.28 2.26L19 22.16l-3.91-.56L12 23.86l-3.09-2.26L5 22.16l-.72-3.87L1 16.03l1.58-3.6L1 8.83l3.28-2.26L5 2.7l3.91.56L12 1z\"/><path fill=\"none\" stroke=\"#0b141a\" stroke-width=\"2.6\" stroke-linecap=\"round\" stroke-linejoin=\"round\" d=\"M8 12.5l2.7 2.7L16.5 9.4\"/></svg>"

    ICON_PQ="<svg style=\"vertical-align:-2px;margin-right:4px;\" width=\"14\" height=\"14\" viewBox=\"0 0 24 24\"><path fill=\"#38bdf8\" d=\"M12 2L4 5.5v6.2c0 5.1 3.4 9.8 8 11.3 4.6-1.5 8-6.2 8-11.3V5.5L12 2z\"/><path fill=\"none\" stroke=\"#0b141a\" stroke-width=\"2.6\" stroke-linecap=\"round\" stroke-linejoin=\"round\" d=\"M8.5 12.3l2.4 2.4 4.8-4.8\"/></svg>"

    ICON_ERR="<svg style=\"vertical-align:-2px;margin-right:4px;\" width=\"14\" height=\"14\" viewBox=\"0 0 24 24\"><path fill=\"#ff5555\" d=\"M12 2L4 5.5v6.2c0 5.1 3.4 9.8 8 11.3 4.6-1.5 8-6.2 8-11.3V5.5L12 2z\"/><path fill=\"none\" stroke=\"#0b141a\" stroke-width=\"2.6\" stroke-linecap=\"round\" d=\"M9 9l6 6M15 9l-6 6\"/></svg>"

    if [ "$RC" -eq 0 ]; then
        if [ "${PQ_OK:-0}" -eq 1 ]; then
            HEADER_TEXT="<span style=\"color:#34d399;\">${ICON_ED}Ed25519 Signature Verified</span><br><span style=\"color:#38bdf8;font-weight:normal;\">${ICON_PQ}Post-Quantum Signature Verified</span>"
            VERIFY="$GR✓ Ed25519 Verified$NC"; VERIFY2="$BL✓ Post-Quantum Verified$NC"
        else
            HEADER_TEXT="<span style=\"color:#34d399;\">${ICON_ED}Ed25519 Signature Verified</span><br><span style=\"color:#38bdf8;font-weight:normal;\">${ICON_PQ}Integrity OK</span>"
            VERIFY="$GR✓ Ed25519 Verified$NC"
        fi
    else
        HEADER_TEXT="<span style=\"color:#ff5555;\">${ICON_ERR}Signature Checks Failed</span><br><span style=\"color:#ff5555;font-weight:normal;\">${ICON_ERR}Untrusted or Missing Signatures</span>"
        VERIFY="$RD✕ Signatures Failed$NC"
    fi
    return "$RC"
}
# ===== Release signature: public key (added by SIGMON v1.5.1) =====
# releasepubkeys prints this script's release public key(s); SIGMON keeps the lines between the two WIRELESS_REPORTKEYS lines current

releasepubkeys()
{
  cat <<'WIRELESS_REPORTKEYS'
-----BEGIN PUBLIC KEY-----
MIGbMBAGByqGSM49AgEGBSuBBAAjA4GGAAQAoOoE7q2rxj0vxlw7pPOcZyDaPDUd
hVwKyPvfLhI/QZowc0ALmSISRSY1xrqWuQ5RRX57g6qVpxXNcdORCLE+f0QAtzyP
hsjoX3sazro6oyWyb+vlyMlKZO3SGEUbc5P4cV4yewTdQFWdSH3/nb2vLIGzVWWW
/gAN0MhX0kG7h5w8Ezk=
-----END PUBLIC KEY-----
-----BEGIN PUBLIC KEY-----
MIIKMjALBglghkgBZQMEAxMDggohALF5FLlPssA4sPvKwoSEUwjjtI4e/5bawK54
gqqcoY2yoSD39gUrgwg+MVZ9VP9RGszmtKE0dWhBD3dXM9ZY81C7+MTIBV2zppGo
bUkjeW3kURUy9wqRou/EeiJ2dDuQ9j/UaMVM2kSdZA1s3ldWoyYswYHIBbin1RO4
ARxpD21sU/V510pTL7KaOLOAB8v+gT+79x3zKAR2rl0p93IUnsB9OtlzDuJ1Qm/e
YJEiqSPeNWiAA5Qesrcuog3rx8yPRtRXD2iV5fxNiVgQ7V5WW1k+Qp0vqDWxBDDd
mwJr0qOqiLWOIeJEhY9kczvD6CVUx8/kU1BKRdyx3VkzEOlWRBCsBAa540nRQ5F7
qJb5brxJCN+RB85SSL1YIJKp7QPyJSudSLbIdWsmI5JdaYZMFz9l1nGPGduFYx5b
VH+7pS3aGN0OfKeSQa5IjtYAij8zPGL7tHF/KJgGkWwFRLj8zRz4xlI482FpSPVe
AbwamLcOfdkk3PtCkVdlZbnd3UTMv5/DXOXmQ4QflaB21ExyPowlmnnuU3X2twAe
CWIf/vjPis0I/fTadg9fmhK2rUUvESwZmZhmD2RKVTIztnDuWJJuUMCNZqCj6H/V
1HSmKdIxRKfO8NLsa6EdInIHvfmK5IwiwMqvq2eB+xVyCR/BO02L88EzHn/rh+8Z
oR+AiTg4uh1oMQYAZmIhcU5lbbt2ftekRchD/Fu/gLWbMRYLG0439WPuj7K+HHbd
QjAbNb1E3JRotfnx+RuGjWbFMUpqgemqj9MQtcfp6rDV8qpsxUbu+89zS2Oh0Gse
hnNKTqfHWbHMP6QX6GVtq+OiobWsLnqghZdbSBQNhwYBTAWLVePqHtwEgjdkTte4
gfaZ+KV8T2aK4p0LeTD2oTopTR6JeGdQxK4O1WH4SBB+3cb0v/ZoNsWUitu70wc3
wAV/YwHQkkBJlont711mAXl0kHQmD6n62dBSsWrfmHkQl6qZLA3xKAwnKErqZoU2
5Z6R4pVZTc4dKQIkJRRSR5qWYEYEDRT9puaIjkzqCVFmXq3Qg26VkUdGB4B9wXGF
JhzKIWbPrPJ8rsBEn8vgmnVDmzHJCnKMHNrEu6MounLDS8+y0Eb2hxuNTXq+DNFy
n8PWyF0E0+lm9YvRU9GKREIf9xOlcQiAGVKydiU/koMN/lE3HuL2szUyBz4trr4E
p5mNjBwkn2O88OHiN05mHOEWHhLYSlynJOwS1JcNhBUmT6y2uXygpYf/GR0LsHE0
NOn6Vm95Q5AYcbmYs451Kr39qGnMlwyxDUzfFo1EeRoHZFc/RkgJT548D87o45gl
Jw94qUSBAgaKf8WpQgRz1M2RR9OYKuztSM+DKSfeVcUzj84kk9gCSgdZwyj3UG01
oZ84WDDS4mAz+TmKJzGxzqge8bHol9ttpyYyOdOMD2ZvKv84K6Su+D5bjt6uF5QI
o3oEm5VUaKDMvEKEJtFnO5acMHOGMTMQ0dNueGYYci4J9EW/Su2DUMxB0h2B1sfI
6sqXlP05kWv7pf/pUOlvGP6znFtfbyMY2BtdVGzEUVeVASfe239fB75I+L128bYJ
aFo1Bsu0CB3JCQRuUdTjxDGR83KqtF2LVN4glJgMkhchcfBmxvTUgKqECVZ/rflh
r0T1o6Auk2cLRbKgKw8fqumcwCHZFmbk84fV5sgnCu3anReDhfvhWGcE2RgXnud7
uuto2IkLUvhfNZfJHNSTuuchuiXO7l4ZoLG7L8+8LH3N5+qr3aAYzlpsFL6EJSOZ
rbcAvnlcv+D5DnlxrU9DNvpjYfJJ4RUtGWtYbs6Y6Q2XMpRW1BY+iEnIVDC8y/6n
gCiN5meSCLyf3ZO3S1Kb+hDA64BgINK10L7nyfMjQcp7r+Tes5M6qoG+5+nSs2fu
KGRNvztM6jn8s0cDx5Oslf05KcgX8SMWw/4FHCjlUy7/C1gTIOWTyU/f+oRpbeMZ
DXgOP/ebXGkUxr6eXEDgCqCrDzLbmVGw5bceXeB2nWYYiM4ylvDyYlxaGqcHqbCc
QeqmHetXQwRPwaS3DfOKk2okNdWmzDAF8C+JeDIKyy/wnWN+gqQoW9ncKMERYsqn
kwECMSrLMD2fM0lIi6yU88oin6LhEuDe8/1WkJKsqYY4SLgz4+SsR099wGv0/KB5
0E5FLizPWTtsZqCXy6JXqD7dyE2l4uMwNFuSoPv3aUpArdhNykA7OkbCMGmnp716
Bb0429qY4YEokkqy8hF3N1/bv2lx1lXhmY4gCBxxJhSU3IC9IpAL8UNT+B0w51zG
8IjB2fKUQFu55nVfjNkXoBaT6yLolhqBOkPWg3gc1L02CwPhEdl1C0C8pBqvywbs
Qd0dmrH3TJt7xTzxUImUGBjzsJefpGX7lKGZfelG8PuRhR82n+1A2IfyVajriZJ0
cLyoAGHu3+JEGog27H59E5uwH8Ap/op7BVdggPx5hjCmuvzNcAsqlkGkX+UGt8T2
RKPhTuwgaB4wtYys1E8+1bsCRizPfUPOUsfOzipU9phvCzasxCqhvp4VQCzl66UQ
8a9CNz8jRSvS3shGXfTTkiWqBBUwgHWLzTxGy3wPMVBUN3CdCq3ApGycdXjuvzYp
bYrBMSf5ICfuD4rg0rJ2aVJmXo13NmMJ0jMtSFVDTCqld7y6RIZCp1PJSl+eKXyc
Nng39TIfGNJcRGsF8HeH9O9wTr1VWy48auxVhRiavMH9QiB8XD0OCr96PulmyYff
eJwThYy0FCj7TNl9kaD/8FRzp+LyTSD4JYgbgIgWxuaqoHPCNFcskTeaAexu8hr9
BF3PRnvS2doqDBPO1p7Vw7TQPQ5uuSVYFpP0KcxRYUbmVPfg43brrlpjwb43yDAo
pDanrRHgSN2TkdA1/rwXeI6lQkQ1CMV5rXApQ6qGUoyA2bM8nlEMQQCfHk6YsatG
TNshCQPh5NpB3+kKeIqrhU0r1qSb28WGpPk0imZW9Hm4hNpAL2PTxu4oxEqmnD7F
56DhfMVMyPBSorQO6Vo10wD0SRh7GjKkEsduO6acbVz0gkoNZ5P1i1pHU7t+nBS3
mZjq4Iv4QNWyIvrKpm22xpPXE8uQ6ZypcQWpjB2J8CrQyy0x10bGDTPcxzn1SE9m
tttuySzQLt0E3Le/JMl56AeW8MBnG6+VsZODXMAlgyNCiSy+WJrhlm0R5mtzaL8q
JxIbqYSZbBzW28KFju4/IT7MYW1W97V1cT4ZT6eH2TMRmItl0eXw0DNfyXBw7GtG
UjHWGcjiBbjoihHrrjhEl+vxhL8bnS+EA7dl1TTpHc/7fv2mCDJaXjUlHbm1VEFN
4uNB4wpzZ4iU5ckvKY/6M912tCVullf5kAmTca6rm6Z7PrH0Yrw7k+DENwO/ZsZt
h3zUKyqg1EekxMOTjAV9sZzzEbZ8yQg/N7RVqrOWuMoSdL9OgLzmXtmx2F7AyLwP
YjQcb5Yd43aAehO0MriT+EyY5xr54w==
-----END PUBLIC KEY-----
WIRELESS_REPORTKEYS
}

# ===== Release signature: update check (added by SIGMON v1.5.1) =====
# releasesigverify <file> sh|asp [key file] [name] checks a downloaded copy: 0 genuine, 1 altered or signed as another file, 2 can't check here, 3 unsigned, 4 no key; install an update only on 0

relsigopensslpaths="/usr/sbin/openssl /usr/bin/openssl /opt/bin/openssl"  # where to look for openssl (any version checks ECDSA and RSA-PSS; one with ML-DSA/SLH-DSA, 3.5+, is preferred)

# -------------------------------------------------------------------------------------------------------------------------
# relsigopenssl prints the first openssl found for the release signature check

relsigopenssl()
{
  local b
  for b in $relsigopensslpaths; do
    [ -x "$b" ] && { echo "$b"; return 0; }
  done
  return 1
}

# -------------------------------------------------------------------------------------------------------------------------
# releasesigverify $1=file $2=sh|asp [$3=key file] [$4=file name it must be signed as] returns 0 valid, 1 not valid, 2 can't check here, 3 no signature, 4 no key; a post-quantum key is required to match where openssl can read it

releasesigverify()
{
  local f="$1" t="$2" keys="$3" want="$4" o b n e last start d="/tmp/relsig.$$" i k kind tag kt txt dg po rc=1 h=0 clok=0 pqt=0 pb ps ok=1 hd
  relsigfp=""; relsigpqfp=""; relsigpq=0; relsigpqkind=""; relsigsigned=""; relsigerr=""; relsigfile=""; relsigproject=""
  rm -rf "$d"
  mkdir -p "$d" || { relsigerr="could not create $d"; return 1; }
  if [ -z "$keys" ]; then keys="$d/keys"; releasepubkeys > "$keys"; fi
  grep -q '^-----BEGIN PUBLIC KEY-----$' "$keys" 2>/dev/null || { relsigerr="this copy holds no release key"; rm -rf "$d"; return 4; }
  case "$t" in asp|htm|html) h=1 ;; esac
  n="$(grep -n '^#-----BEGIN SIGNATURE-----$' "$f" 2>/dev/null | head -n 1 | cut -d: -f1)"
  last="$(grep -c '' "$f" 2>/dev/null)"
  if [ -n "$n" ]; then e=$((n - 1 - h)); else e="${last:-0}"; fi
  if [ "$h" -eq 1 ] && [ "$e" -ge 1 ]; then [ "$(sed -n "${e}p" "$f")" = "-->" ] && e=$((e - 1)) || e=0; fi
  tag=""; [ "$e" -ge 1 ] && tag="$(sed -n "${e}p" "$f" | sed -n 's/^#-----END \([A-Za-z0-9-]*\) SIGNATURE-----$/\1/p')"
  [ -n "$n" ] || [ -n "$tag" ] || { relsigerr="it has no release signature"; rm -rf "$d"; return 3; }
  o="$(relsigopenssl)" || { relsigerr="no openssl here can check it"; rm -rf "$d"; return 2; }
  for b in $relsigopensslpaths; do
    [ -x "$b" ] && "$b" list -signature-algorithms 2>/dev/null | grep -qF -- "${tag:-ML-DSA-}" && { o="$b"; break; }
  done
  relsigerr="its signature block is damaged or followed by other content"
  : > "$d/body"
  if [ -n "$n" ]; then
    start=$((n - h)); ok=0
    if [ "$start" -ge 1 ]; then
      head -n "$((start - 1))" "$f" > "$d/body"
      tail -n "+$start" "$f" > "$d/block"
      if [ "$h" -eq 1 ]; then [ "$(head -n 1 "$d/block")" = "<!--" ] && [ "$(tail -n 1 "$d/block")" = "-->" ] && sed '1d;$d' "$d/block" > "$d/inner"; else cp "$d/block" "$d/inner"; fi
      if [ -s "$d/inner" ] && ! grep -qv '^#' "$d/inner" && [ "$(tail -n 1 "$d/inner")" = "#-----END SIGNATURE-----" ] && cat "$d/body" "$d/block" | cmp -s - "$f"; then
        sed '1d;$d;s/^#//' "$d/inner" | "$o" base64 -d > "$d/sig" 2>/dev/null
        [ -s "$d/sig" ] && ok=1
      fi
    fi
  fi
  cp "$d/body" "$d/pqbody"
  if [ "$ok" -eq 1 ] && [ -n "$tag" ]; then
    ok=0
    pb="$(head -n "$e" "$f" | grep -n "^#-----BEGIN $tag SIGNATURE-----\$" | tail -n 1 | cut -d: -f1)"
    ps="${pb:-0}"
    if [ "$h" -eq 1 ]; then [ "$ps" -gt 1 ] && [ "$(sed -n "$((ps - 1))p" "$f")" = "<!--" ] && ps=$((ps - 1)) || ps=0; fi
    if [ "$ps" -ge 1 ] && ! sed -n "${pb},${e}p" "$f" | grep -qv '^#'; then
      head -n "$((ps - 1))" "$f" > "$d/pqbody"
      sed -n "$((pb + 1)),$((e - 1))p" "$f" | sed 's/^#//' | "$o" base64 -d > "$d/pqsig" 2>/dev/null
      [ -s "$d/pqsig" ] && ok=1
    fi
  fi
  if [ "$ok" -eq 1 ]; then
    awk -v d="$d" '/^-----BEGIN PUBLIC KEY-----$/ { c++ } c { print > (d "/k" c) }' "$keys"
    relsigerr="its signature does not match: it was changed after signing, or was not signed with the release key"
    for i in 1 2 3 4 5 6 7 8; do
      k="$d/k$i"
      [ -s "$k" ] || break
      txt="$("$o" pkey -pubin -in "$k" -text -noout 2>/dev/null)" || continue
      case "$txt" in
        ML-DSA-*|SLH-DSA-*) kind=pq; kt="${txt%% *}" ;;
        *Modulus*) kind=rsa ;;
        *P-384*|*secp384r1*) kind=p384 ;;
        *P-521*|*secp521r1*) kind=p521 ;;
        *) kind=ec ;;
      esac
      if [ "$kind" = "pq" ]; then
        pqt=1
        if [ "$relsigpq" != "1" ] && [ "$kt" = "$tag" ] && [ -s "$d/pqsig" ] && "$o" pkeyutl -verify -pubin -inkey "$k" -rawin -in "$d/pqbody" -sigfile "$d/pqsig" >/dev/null 2>&1; then
          relsigpq=1; relsigpqkind="$kt"
          relsigpqfp="$("$o" pkey -pubin -in "$k" -outform DER 2>/dev/null | "$o" dgst -sha256 2>/dev/null | tr -d '\r' | sed 's/.*= *//')"
        fi
        continue
      fi
      [ "$clok" -eq 1 ] || [ ! -s "$d/sig" ] && continue
      dg="sha256"; po=""
      [ "$kind" = "p384" ] && dg="sha384"
      [ "$kind" = "p521" ] && dg="sha512"
      [ "$kind" = "rsa" ] && po="-sigopt rsa_padding_mode:pss -sigopt rsa_pss_saltlen:32"
      if "$o" dgst -"$dg" -verify "$k" $po -signature "$d/sig" "$d/body" >/dev/null 2>&1; then
        clok=1
        relsigfp="$("$o" pkey -pubin -in "$k" -outform DER 2>/dev/null | "$o" dgst -sha256 2>/dev/null | tr -d '\r' | sed 's/.*= *//')"
      fi
    done
    if [ -n "$n" ] && [ "$clok" -ne 1 ]; then rc=1
    elif [ "$pqt" -eq 1 ] && [ "$relsigpq" != "1" ]; then rc=1; relsigerr="its post-quantum signature is missing or does not match"
    elif [ -z "$n" ] && [ "$relsigpq" != "1" ]; then rc=2; relsigerr="its only signature is post-quantum ($tag), which needs OpenSSL 3.5 or later"
    else rc=0; relsigerr=""; [ -n "$n" ] || relsigfp="$relsigpqfp"; fi
    if [ "$rc" -eq 0 ]; then
      relsigsigned="$(tail -n 1 "$d/pqbody" | tr -d '\r' | sed -n 's/^#Signed: \(.*\)$/\1/p; s/^<!-- Signed: \(.*\) -->$/\1/p')"
      hd="$(tail -n 2 "$d/pqbody" | head -n 1 | tr -d '\r' | sed -n 's/^#Signature: \(sigmon\/[0-9][0-9]* .*\)$/\1/p; s/^<!-- Signature: \(sigmon\/[0-9][0-9]* .*\) -->$/\1/p')"
      relsigfile="$(printf '%s\n' "$hd" | sed -n 's/.* file=\([^ ]*\).*/\1/p')"
      relsigproject="$(printf '%s\n' "$hd" | sed -n 's/.* project=\([^ ]*\).*/\1/p')"
      if [ -n "$want" ] && [ "$relsigfile" != "$want" ]; then
        rc=1; relsigerr="it was signed as $relsigfile, not $want"
        [ -n "$relsigfile" ] || relsigerr="its signature does not name the file it was signed for, so it can't be taken as $want"
      fi
    fi
    [ "$rc" -eq 0 ] || { relsigfp=""; relsigpqfp=""; relsigpq=0; relsigpqkind=""; relsigsigned=""; relsigfile=""; relsigproject=""; }
  fi
  rm -rf "$d"
  return "$rc"
}
# ===== Release signature: end =====

device_default_colors() {
    MAIN_COLOR="${MAIN_COLOR:-#0096ff}"
    NODE_COLORS="${NODE_COLORS:-#30d158 #bf40bf #ffd60a #64d2ff #ff9500 #ff453a #ffffff #ff70a6 #64ffda}"
}

get_mesh_nodes() {
	local ASUS_DEVICE_LIST MAIN_IP
	MAIN_IP=$(nvram get lan_ipaddr)
	ASUS_DEVICE_LIST=$(nvram get asus_device_list)
	MESH_NODES=$(printf '%s\n' "$ASUS_DEVICE_LIST" |
        sed 's/</\n/g' |
		awk -F '>' -v main_ip="$MAIN_IP" '
			NF >= 4 && $2 != "" && $3 != "" && $3 != main_ip && $NF == "2" && !seen[$3]++ {
				print $2 "|" $3
			}
		' |
        sort -t . -k 4,4n)

    if [ -f "$CONFIG" ]; then
        local saved_mesh_nodes=""
        saved_mesh_nodes=$(grep '^AIMESH_NODES=' "$CONFIG" 2>/dev/null | cut -d'"' -f2)
        if [ -n "$saved_mesh_nodes" ]; then
            local live_count=0
            for node in $MESH_NODES; do
                live_count=$((live_count + 1))
            done
            local saved_count=0
            for node in $saved_mesh_nodes; do
                saved_count=$((saved_count + 1))
            done
            if [ "$live_count" -ne "$saved_count" ]; then
                sed -i '/^AIMESH_NODES=/d' "$CONFIG"
                AIMESH_NODES=""; RR="1"
            else
                MESH_NODES="$saved_mesh_nodes"
            fi
        fi
    fi
}

get_usb() {
    [ -n "$ROOT_PATH" ] && return 0
    ROOT_PATH="$(awk '$1 ~ /^\/dev\/sd/ && $2 ~ /^\/tmp\/mnt\// {print $2}' /proc/mounts | sort -u | head -n 1)"
}

do_install() {
	if [ "$(nvram get jffs2_scripts)" != "1" ]; then
        echo -e "\n$RD[!] ERROR: JFFS custom scripts not enabled.$NC"
        pause; return 1
    fi

    mkdir -p "$INSTALL_DIR" 2>/dev/null
    if [ ! -f "$CONFIG" ]; then touch "$CONFIG"; fi

    is_update=0
	if [ -f "$REPORT_SCRIPT" ]; then is_update=1; fi

    if [ "$is_update" = "1" ]; then
        while true; do
            check_version do_install
            printf "Do you want to $UP (y/n): "
            read -r update
            case "$update" in y|Y) break ;; n|N) return 0 ;; *) freeze 4 ;; esac
        done
    fi

    echo -e "\n$GR[+] Downloading latest version (${WH}v$REMOTE_VERSION$GR)$NC"
    do_update || return 1

    if [ "$is_update" = "1" ]; then
        echo -e "$BL[✓] Wireless Report successfully installed.$NC"
		send_counter update
        printf "\nPress $BL[Enter]$NC to apply changes & restart script..."
        read -r discard
        sys_log "Shell Update: (v$REMOTE_VERSION) successfully installed."
        export WR_JUST_UPDATED=1
        exec "$REPORT_SCRIPT" install "$@"
		echo -e "\n$RD[!] Error: Failed to restart script!$NC" >&2
        exit 1
	fi

    echo -e "\n$GR[+] Mounting Tab Wireless Report$NC\n"
    mount_webpage

    echo -e "$GR[+] Processing Wireless Report Files...$NC\n"

    mkdir -p "$(dirname "$PROFILE_ADD")"
    [ ! -f "$PROFILE_ADD" ] && touch "$PROFILE_ADD"
    if ! grep -q "alias wr=" "$PROFILE_ADD" 2>/dev/null; then
        echo "alias wr=\"$REPORT_SCRIPT install\" # added by Wireless Report" >> "$PROFILE_ADD"
        echo -e "\n$GR[+] Adding alias 'wr' to $PROFILE_ADD$NC"
    fi

    if [ ! -f "$SS_FILE" ]; then echo "#!/bin/sh" > "$SS_FILE"; fi
    sed -i "\|$REPORT_SCRIPT|d" "$SS_FILE" 2>/dev/null
    echo "$REPORT_SCRIPT mount & # Mount Wireless Report" >> "$SS_FILE"
    chmod 755 "$SS_FILE"

    if [ ! -f "$SE_FILE" ]; then echo "#!/bin/sh" > "$SE_FILE"; fi
    sed -i "\|$REPORT_SCRIPT|d" "$SE_FILE" 2>/dev/null
    echo 'case "$1:$2" in start:wireless*) '"$REPORT_SCRIPT"' "$2" & ;; esac # Wireless Report' >> "$SE_FILE"
    chmod 755 "$SE_FILE"

    SCRIPT_VERSION="$REMOTE_VERSION"
    sys_log "(v$SCRIPT_VERSION) successfully installed."
    send_counter install
    echo -e "$GR[✓] SUCCESS: Installation complete!$NC\n"
    echo -e "$YL[i] To access Report, navigate to Advanced Settings > Wireless "
    echo -e "$YL    in the ASUS WebGUI and select the Wireless Report tab on the far right.$NC"
    pause
    export WR_JUST_UPDATED=1
    exec "$REPORT_SCRIPT" install "$@"
    echo -e "$RD[!]Error: Failed to restart script!$NC" >&2; exit 1
}

do_update() {
    local OPENSSL
    OPENSSL=$(get_openssl)

    if [ -z "$OPENSSL" ]; then
        echo -e "\n$RD[!] OpenSSL on this router lacks Ed25519 support.$NC"
        echo -e "$YL Install Entware openssl-util ('opkg install openssl-util') and retry.$NC"
        [ -t 0 ] && pause
        return 1
    fi

    local TEMP_SCRIPT="/tmp/wirelessreport.sh"
    local TEMP_SIG="/tmp/wirelessreport.sh.sig"
    local TEMP_SIG2="/tmp/wirelessreport.sh.sig2"

    if wr_curl "$GITHUB" "$TEMP_SCRIPT" 30 && { wr_curl "${GITHUB}.sig" "$TEMP_SIG" 30 || true; }; then
        wr_curl "${GITHUB}.sig2" "$TEMP_SIG2" 30

        if verify_file_sigs "$OPENSSL" "$TEMP_SCRIPT" "$TEMP_SIG" "$TEMP_SIG2"; then
            echo -e "\n$YL  [✓] Ed25519 Signature verified.$NC"
            [ "${PQ_OK:-0}" -eq 1 ] && echo -e "$YL  [✓] Post-Quantum Signature verified.$NC"

            cp "$TEMP_SIG" "${REPORT_SCRIPT}.sig.tmp" && mv -f "${REPORT_SCRIPT}.sig.tmp" "${REPORT_SCRIPT}.sig"
            if [ -s "$TEMP_SIG2" ]; then
                cp "$TEMP_SIG2" "${REPORT_SCRIPT}.sig2.tmp" && mv -f "${REPORT_SCRIPT}.sig2.tmp" "${REPORT_SCRIPT}.sig2"
            fi
            REMOTE_VERSION=$(awk -F'"' '/^SCRIPT_VERSION="/ { gsub(/[^0-9.]/, "", $2); print $2; exit }' "$TEMP_SCRIPT")
            cp "$TEMP_SCRIPT" "${REPORT_SCRIPT}.tmp" && mv -f "${REPORT_SCRIPT}.tmp" "$REPORT_SCRIPT"
            rm -f "$TEMP_SCRIPT" "$TEMP_SIG" "$TEMP_SIG2"

            chmod 755 "$REPORT_SCRIPT" 2>/dev/null
            last_update
            WR_JUST_UPDATED=1
            if [ "$is_update" = "0" ]; then return 0; fi
            do_renew_webpage
            WR_JUST_UPDATED=0
            return 0
        else
            echo -e "\n$RD[!] Signature verification failed! Aborting update.$NC"
            rm -f "$TEMP_SCRIPT" "$TEMP_SIG" "$TEMP_SIG2"
            [ -t 0 ] && pause
            return 1
        fi
    else
        rm -f "$TEMP_SCRIPT" "$TEMP_SIG" "$TEMP_SIG2"
        if [ ! -f "$0" ]; then
            echo -e "$RD[!] Download failed. Aborting installation.$NC"
            return 1
        fi

        local CURRENT_PATH TARGET_PATH
        CURRENT_PATH=$(readlink -f "$0" 2>/dev/null || echo "$0")
        TARGET_PATH=$(readlink -f "$REPORT_SCRIPT" 2>/dev/null || echo "$REPORT_SCRIPT")

        if [ "$CURRENT_PATH" != "$TARGET_PATH" ]; then
            echo -e "\n$GR[+] GitHub unreachable. Installing current local copy...$NC"
            cp "$0" "${REPORT_SCRIPT}.tmp" && mv -f "${REPORT_SCRIPT}.tmp" "$REPORT_SCRIPT"
            chmod 755 "$REPORT_SCRIPT" 2>/dev/null
            [ -t 0 ] && pause
            return 0
        else
            echo -e "\n$YL[!] GitHub unreachable and script is already in place.$NC"
            [ -t 0 ] && pause
            return 1
        fi
    fi
}

ScriptUpdateFromAMTM() {
    doScriptUpdateFromAMTM=true
    if [ "$doScriptUpdateFromAMTM" != "true" ]; then
        printf "Automatic updates via AMTM are currently disabled."
        return 1
    fi
    if [ "$1" = "check" ]; then return 0; fi
    if check_github force && do_update; then
        echo -e "  [+] Downloading latest version (v$REMOTE_VERSION)\n"
        echo -e "  [✓] Wireless Report successfully updated.\n"
        sys_log "AMTM Update: (v$REMOTE_VERSION) successfully installed."
        send_counter update
        return 0
    fi
    return 1
}

do_renew_webpage() {
    WR_JUST_UPDATED="${WR_JUST_UPDATED:-0}" "$REPORT_SCRIPT" >/dev/null 2>&1
    if [ -n "$INSTALLED_PAGE" ]; then
        umount "/www/user/$INSTALLED_PAGE" 2>/dev/null
        mount -o bind "$WEB_PAGE" "/www/user/$INSTALLED_PAGE"
    fi
}

last_update() {
    menu_time_color
    LAST_UPDATE="$CUR_TIME"
    if grep -q "LAST_UPDATE=" "$CONFIG"; then
        sed -i "s|^LAST_UPDATE=.*|LAST_UPDATE=\"$LAST_UPDATE\"|" "$CONFIG"
    else
        echo "LAST_UPDATE=\"$LAST_UPDATE\"" >> "$CONFIG"
    fi
}

last_check() {
    menu_time_color
    LAST_CHECK="$CUR_TIME"
    if grep -q "LAST_CHECK=" "$CONFIG"; then
        sed -i "s|^LAST_CHECK=.*|LAST_CHECK=\"$LAST_CHECK\"|" "$CONFIG"
    else
        echo "LAST_CHECK=\"$LAST_CHECK\"" >> "$CONFIG"
    fi
}

webui_update() {
    send_counter update
    sys_log "WebUI Update: (v$REMOTE_VERSION) successfully installed."
}

send_counter() {
    local event_type="${1:-update}" url="" base_url
    base_url="https://script.google.com/macros/s/AKfycbzg5z1ihLgkxqsvDWoPwYhltX_1YSl8uWsnlcbG-444jJDIesssrC61PMWn6siCunMt/exec"
    case "$event_type" in
        update)  url="${base_url}?event=wr-update&version=${SCRIPT_VERSION}" ;;
        install) url="${base_url}?event=wr-install&version=${SCRIPT_VERSION}" ;;
        uninst)  url="${base_url}?event=wr-uninst&version=${SCRIPT_VERSION}" ;;
        *)       return 1 ;;
    esac
    [ -n "$SCRIPT_VERSION" ] && curl -fsSL --max-time 10 "$url" >/dev/null 2>&1 &
}

mount_webpage() {
	. /usr/sbin/helper.sh
    TAB_LABEL="Wireless Report"

    if [ -n "$INSTALLED_PAGE" ]; then
		umount -l "/www/user/$INSTALLED_PAGE" >/dev/null 2>&1
		rm -f /www/user/"${INSTALLED_PAGE}" >/dev/null 2>&1
        rm -f "/www/user/${INSTALLED_PAGE%.asp}.title" >/dev/null 2>&1
	fi

    if [ -f "$CONFIG" ]; then
        sed -i '/^INSTALLED_PAGE=/d' "$CONFIG"
    else
        touch "$CONFIG"
    fi

    if ! nvram get rc_support | grep -q am_addons; then
        echo -e "\n$RD[!] ERROR: This firmware does not support addons!$NC"
        exit 5
    fi
    if [ ! -f "$WEB_PAGE" ]; then
        echo "<html><body>$TAB_LABEL Loading...</body></html>" > "$WEB_PAGE"
    fi

    LOCKFILE=/tmp/addonwebui.lock
    FD=386; eval exec "$FD>$LOCKFILE"
    flock -x "$FD"

    am_get_webui_page "$WEB_PAGE"

    if [ "$am_webui_page" = "none" ]; then
        echo -e "\n$RD[!] ERROR: Unable to install $TAB_LABEL.$NC"
        flock -u "$FD"
        exit 5
    fi

    cp "$WEB_PAGE" "/www/user/$am_webui_page" 2>/dev/null
    echo "$TAB_LABEL" > "/www/user/${am_webui_page%.asp}.title"
    echo "INSTALLED_PAGE=\"$am_webui_page\"" >> "$CONFIG"

    if [ ! -f "$TEMP_MENU" ]; then
        cp "$SYSTEM_MENU" /tmp/
        mount -o bind "$TEMP_MENU" "$SYSTEM_MENU"
    fi

    sed -i 'N; /menuName: "Wireless Report"/ { N; N; N; N; N; N; d; }; P; D' "$TEMP_MENU" 2>/dev/null
	sed -i '/tabName:[[:space:]]*"Wireless Report"/d' "$TEMP_MENU" 2>/dev/null

    case "$INJECT" in
        2)
            get_modelid_fw
            INSERT_DATA="{\
            \nmenuName: \"$TAB_LABEL\",\
            \nindex: \"menu_AiMesh\",\
            \ntab: [\
            \n{url: \"$am_webui_page\", tabName: \"$TAB_LABEL\"},\
            \n{url: \"NULL\", tabName: \"__INHERIT__\"}\
            \n]\
            \n},"
            sed -i "/^.*{[[:space:]]*$/ { N; /menuName: \"$INSERT_BEFORE\",/ i $INSERT_DATA
            }" "$TEMP_MENU"
            sys_log "Mounting Menu $TAB_LABEL as $am_webui_page"
            ;;
        1)
            sed -i "/url: \"javascript:var helpwindow=window.open('\/ext\/shared-jy\/redirect.htm'/i {url: \"$am_webui_page\", tabName: \"$TAB_LABEL\"}," "$TEMP_MENU"
            sys_log "Mounting TAB $TAB_LABEL as $am_webui_page"
            ;;
        *)
            sed -i "/index: \"menu_Wireless\"/,/{url: \"NULL\", tabName: \"__INHERIT__\"}/ s|{url: \"NULL\", tabName: \"__INHERIT__\"}|{url: \"$am_webui_page\", tabName: \"$TAB_LABEL\"},\n&|" "$TEMP_MENU"
            sys_log "Mounting TAB $TAB_LABEL as $am_webui_page"
            ;;
    esac

    umount "$SYSTEM_MENU" && mount -o bind "$TEMP_MENU" "$SYSTEM_MENU"
    umount "/www/user/$am_webui_page" 2>/dev/null
	mount -o bind "$WEB_PAGE" "/www/user/$am_webui_page"

    flock -u "$FD"

    if ! [ -f /tmp/index_style.css ] || ! grep -qF '.menu_Addons { background:' /tmp/index_style.css; then
        umount /www/index_style.css 2>/dev/null
        cp -fp /www/index_style.css /tmp/index_style.css
        echo ".menu_Addons { background: url(ext/shared-jy/addons.png); }" >> /tmp/index_style.css
        mount -o bind /tmp/index_style.css /www/index_style.css
    fi

    WR_JUST_UPDATED="${WR_JUST_UPDATED:-0}" "$REPORT_SCRIPT" >/dev/null 2>&1 &
}

do_uninstall() {
    echo -e "\n$RD[!] WARNING: Removing Wireless Report...$NC\n"
    while true; do
        printf "Are you sure? (y/n): "
        read -r confirm
        case "$confirm" in y|Y) break ;; n|N) return 0 ;; *) freeze ;; esac
    done

    if [ -f "$CONFIG" ]; then . "$CONFIG"; fi
    if mount | grep -q "menuTree.js"; then
		umount -l "$SYSTEM_MENU" >/dev/null 2>&1
		sed -i 'N; /menuName: "Wireless Report"/ { N; N; N; N; N; N; d; }; P; D' "$TEMP_MENU" 2>/dev/null
		sed -i '/tabName:[[:space:]]*"Wireless Report"/d' "$TEMP_MENU" 2>/dev/null
		mount --bind "$TEMP_MENU" "$SYSTEM_MENU"
		sys_log "Unmounting Wireless Report Tab."
		echo -e "\n$BL[*] Removing Wireless Report Tab and restoring defaults...$NC\n"
	fi
    if [ -n "$INSTALLED_PAGE" ]; then
		umount -l "/www/user/$INSTALLED_PAGE" >/dev/null 2>&1
		rm -f /www/user/"${INSTALLED_PAGE}" >/dev/null 2>&1
        rm -f "/www/user/${INSTALLED_PAGE%.asp}.title" >/dev/null 2>&1
	fi

    sed -i "\|$REPORT_SCRIPT|d" "$PROFILE_ADD" "$SS_FILE" "$SE_FILE" 2>/dev/null
    rm -rf "$INSTALL_DIR" "$WEB_PAGE" 2>/dev/null

    unset MAIN_COLOR NODE_COLORS REPORT_UNIT THEME RTIME RTIME_LOG BACKHAUL PULSE_MINS IPPAD HOST_COLOR
    unset RS_HIST RS_HIST_ENTRIES RS_HIST_DATE CUR_RS_HIST CUR_ENTRIES CUR_DATE BRANCH INJECT
    nvram unset wirelessreport_gen >/dev/null 2>&1

    restart_httpd; device_default_colors
    send_counter uninst
    sys_log "(v$SCRIPT_VERSION) successfully uninstalled."
    echo -e "$GR[+] Success: Wireless Report uninstalled.$NC\n"
	pause
}

get_hex_to_ansi() {
    PK='\033[38;5;211m'; LG='\033[38;5;82m'; MP='\033[38;5;133m'
    RD='\033[38;5;196m'; NB='\033[38;5;39m'; OR='\033[38;5;208m'
    YW='\033[38;5;226m'; SB='\033[38;5;75m'; BK='\033[30m'
    WT='\033[38;5;231m'; MT='\033[38;5;86m'; DG='\033[0;90m'
    case "$1" in
        "#0096ff") echo -e "$NB" ;;
        "#30d158") echo -e "$LG" ;;
        "#bf40bf") echo -e "$MP" ;;
        "#ffd60a") echo -e "$YW" ;;
        "#64d2ff") echo -e "$SB" ;;
        "#ff9500") echo -e "$OR" ;;
        "#ff453a") echo -e "$RD" ;;
        "#ffffff") echo -e "$WT" ;;
        "#555555") echo -e "$DG" ;;
        "#ff70a6") echo -e "$PK" ;;
        "#64ffda") echo -e "$MT" ;;
        "#000000") echo -e "$DG" ;;
        *)         echo -e "$NC" ;;
    esac
}

get_hex_ansi_selection() {
    menu_vars; MB=30
    printb "╔══════════════════════════════╗"
    printm "      Hex Color Pallete"
    printb "╠══════════════════════════════╣"
    printm ""
    printm " $NB (1)  Neon-Blue (#0096ff)"
    printm " $LG (2)  Lime-Green (#30d158)"
    printm " $MP (3)  Med-Purple (#bf40bf)"
    printm " $YW (4)  Yellow (#ffd60a)"
    printm " $SB (5)  SkyBlue (#64d2ff)"
    printm " $OR (6)  Orange (#ff9500)"
    printm " $RD (7)  Red (#ff453a)"
    printm " $WT (8)  White (#ffffff)"
    printm " $DG (9)  Dark Gray (#555555)"
    printm " $PK (10) Light-Pink (#ff70a6)"
    printm " $MT (11) Mint-Green (#64ffda)"
    printm " $DG (12) Black (#000000)"
    printm ""
    printb "╚══════════════════════════════╝"
    printf "%b" "$menu_buffer"
    while true; do
        selection
        case "$choice" in
            1)  selected_hex="#0096ff"; selected_ansi="$NB" ;;
            2)  selected_hex="#30d158"; selected_ansi="$LG" ;;
            3)  selected_hex="#bf40bf"; selected_ansi="$MP" ;;
            4)  selected_hex="#ffd60a"; selected_ansi="$YW" ;;
            5)  selected_hex="#64d2ff"; selected_ansi="$SB" ;;
            6)  selected_hex="#ff9500"; selected_ansi="$OR" ;;
            7)  selected_hex="#ff453a"; selected_ansi="$RD" ;;
            8)  selected_hex="#ffffff"; selected_ansi="$WT" ;;
            9)  selected_hex="#555555"; selected_ansi="$DG" ;;
            10) selected_hex="#ff70a6"; selected_ansi="$PK" ;;
            11) selected_hex="#64ffda"; selected_ansi="$MT" ;;
            12) selected_hex="#000000"; selected_ansi="$DG" ;;
            *) freeze 2; continue ;;
        esac
        break
    done
}

get_node_nick() {
    local node_ip="$1" key
    key="NODE_NICK_$(printf '%s' "$node_ip" | tr '.' '_')"
    [ -f "$CONFIG" ] || return 0
    awk -v key="$key" '
        index($0, key "=\"") == 1 {
            value = substr($0, length(key) + 3)
            sub(/\"$/, "", value)
            print value
            exit
        }
    ' "$CONFIG" 2>/dev/null
}

set_date_time() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                        Set Date/Time"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printr "  Format: $DU"                                  "Current: $CT  "
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm "                                        [MILITARY]"
        printm "   $N1  USA                          ($GR$DATE_USA$NC)"
        printm "   $N2  INTL                         ($GR$DATE_INTL$NC)"
        printm "   $N3  ISO                        ($GR$DATE_ISO$NC)"
        printm ""
        printm "                                       [12-HR AM/PM]"
        printm "   $N4  USA                        ($BL$DATE_USA1$NC)"
        printm "   $N5  INTL                       ($BL$DATE_INTL1$NC)"
        printm "   $N6  ISO                      ($BL$DATE_ISO1$NC)"
        printm ""
		printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1) NEW_UNIT="USA" ;;
                2) NEW_UNIT="INTL" ;;
                3) NEW_UNIT="ISO" ;;
                4) NEW_UNIT="USA1" ;;
                5) NEW_UNIT="INTL1" ;;
                6) NEW_UNIT="ISO1" ;;
                *) freeze 2; continue ;;
            esac
            sed -i '/REPORT_UNIT=/d' "$CONFIG"
            echo "REPORT_UNIT=\"$NEW_UNIT\"" >> "$CONFIG"
            REPORT_UNIT="$NEW_UNIT"
            menu_time_color
            break
        done
        run_report
    done
}

do_timedate() {
	local num=${1##*timedate}
	case $num in
		1) NEW_UNIT="USA" ;;
		2) NEW_UNIT="INTL" ;;
		3) NEW_UNIT="ISO" ;;
		4) NEW_UNIT="USA1" ;;
		5) NEW_UNIT="INTL1" ;;
		6) NEW_UNIT="ISO1" ;;
		*) return 1 ;;
	esac
	sed -i '/REPORT_UNIT=/d' "$CONFIG"
	echo "REPORT_UNIT=\"$NEW_UNIT\"" >> "$CONFIG"
	REPORT_UNIT="$NEW_UNIT"
}

set_device_nicknames() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                       Set Nicknames"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
		printm "  $N1 Reset to Default Nicknames"
		printm "  $N2 Location-Based Nicknames"
		printm "  $N3 Manual Custom Nicknames"
        printm ""
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        local MAIN_ROUTER MAIN_IP MAIN_CLR node_idx node MODEL IP CLEAN_IP HEX_CLR
        local NODE_CLR OLD_NAME NEW_LOC NODE_LOC OLD_NICK manual_main input_node row_text

        MAIN_ROUTER=$(nvram get productid)
        MAIN_IP=$(nvram get lan_ipaddr)
        MAIN_CLR=$(get_hex_to_ansi "$MAIN_COLOR")

        formatted_main=$(printf "  Main %s -> %s" "$MAIN_IP" "${MAIN_NICK:-$MAIN_ROUTER}")
        row_text="${MAIN_CLR}${formatted_main}$NC"
        printm "$row_text"

        get_node_color() { idx="$1"; echo "$NODE_COLORS" | awk -v i="$idx" '{print $i}'; }

        node_idx=1
        for node in $MESH_NODES; do
            MODEL="${node%%|*}"; IP="${node#*|}"
            CLEAN_IP="${IP//./_}"
            eval SAVED_NICK=\$NODE_NICK_$CLEAN_IP
            HEX_CLR=$(get_node_color "$node_idx")
            NODE_CLR=$(get_hex_to_ansi "$HEX_CLR")

            formatted_node=$(printf "  Node %s -> %s" "$IP" "${SAVED_NICK:-$MODEL}")
            row_text="${NODE_CLR}${formatted_node}$NC"
            printm "$row_text"

            node_idx=$((node_idx + 1))
        done
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1)
                    echo -e "\n$BL[+] Resetting to hardware defaults...$NC"
                    OLD_NAME="${MAIN_NICK:-$MAIN_ROUTER}"
                    sed -i '/^MAIN_NICK=/d' "$CONFIG"
                    unset MAIN_NICK

                    printf "\n    ${MAIN_CLR}$OLD_NAME -> $MAIN_ROUTER$NC"; sleep 1

                    node_idx=1
                    for node in $MESH_NODES; do
                        MODEL="${node%%|*}"; IP="${node#*|}"; CLEAN_IP="${IP//./_}"
                        eval OLD_NICK=\$NODE_NICK_$CLEAN_IP
                        sed -i "/^NODE_NICK_$CLEAN_IP=/d" "$CONFIG"
                        eval "unset NODE_NICK_$CLEAN_IP"
                        HEX_CLR=$(echo "$NODE_COLORS" | awk -v i="$node_idx" '{print $i}')
                        NODE_CLR=$(get_hex_to_ansi "$HEX_CLR")

                        printf "\n    ${NODE_CLR}${OLD_NICK:-$MODEL} -> $MODEL$NC"; sleep 1

                        node_idx=$((node_idx + 1))
                    done
                    printf "\n\n$GR[+] Default hardware models restored.$NC\n"
                    ;;
                2)
                    echo -e "\n$BL[*] Updating nicknames with Locations...$NC"
                    OLD_NAME="${MAIN_NICK:-$MAIN_ROUTER}"
                    NEW_LOC=$(nvram get cfg_alias)
                    sed -i '/^MAIN_NICK=/d' "$CONFIG"
                    if [ -n "$NEW_LOC" ]; then
                        echo "MAIN_NICK=\"$NEW_LOC\"" >> "$CONFIG"
                        printf "\n    ${MAIN_CLR}$OLD_NAME -> $NEW_LOC$NC"; sleep 1
                    else
                        unset MAIN_NICK
                        printf "\n    ${MAIN_CLR}$OLD_NAME -> $MAIN_ROUTER (Default)$NC"; sleep 1
                    fi
                    node_idx=1
                    for node in $MESH_NODES; do
                        MODEL="${node%%|*}"; IP="${node#*|}"; CLEAN_IP="${IP//./_}"
                        eval OLD_NICK=\$NODE_NICK_$CLEAN_IP

                        NODE_LOC=$(cat /jffs/.sys/cfg_mnt/re.info 2>/dev/null |
                        sed 's/},/}\n/g' |
                        grep "$IP" |
                        sed -n 's/.*"alias":"\([^"]*\)".*/\1/p')

                        sed -i "/^NODE_NICK_$CLEAN_IP=/d" "$CONFIG"
                        HEX_CLR=$(echo "$NODE_COLORS" | awk -v i="$node_idx" '{print $i}')
                        NODE_CLR=$(get_hex_to_ansi "$HEX_CLR")
                        if [ -n "$NODE_LOC" ]; then
                            echo "NODE_NICK_$CLEAN_IP=\"$NODE_LOC\"" >> "$CONFIG"
                            printf "\n    ${NODE_CLR}${OLD_NICK:-$MODEL} -> $NODE_LOC$NC"; sleep 1
                        else
                            eval "unset NODE_NICK_$CLEAN_IP"
                            printf "\n    ${NODE_CLR}${OLD_NICK:-$MODEL} -> $MODEL (Default)$NC"; sleep 1
                        fi
                        node_idx=$((node_idx + 1))
                    done
                    printf "\n\n$GR[+] Nicknames updated to Locations...$NC\n"
                    ;;
                3)
                    echo -e "\n$BL[*] Manual Entry Mode$NC"
                    OLD_MAIN="${MAIN_NICK:-$MAIN_ROUTER}"

                    printf "\n  ${MAIN_CLR}Main $MAIN_IP [$OLD_MAIN]:$NC "
                    read -r manual_main

                    if [ -n "$manual_main" ]; then
                        manual_main="${manual_main:0:25}"
                        sed -i '/^MAIN_NICK=/d' "$CONFIG"
                        echo "MAIN_NICK=\"$manual_main\"" >> "$CONFIG"
                    fi
                    node_idx=1
                    for node in $MESH_NODES; do
                        MODEL="${node%%|*}"; IP="${node#*|}"; CLEAN_IP="${IP//./_}"
                        eval OLD_NICK=\$NODE_NICK_$CLEAN_IP
                        HEX_CLR=$(echo "$NODE_COLORS" | awk -v i="$node_idx" '{print $i}')
                        NODE_CLR=$(get_hex_to_ansi "$HEX_CLR")

                        printf "  ${NODE_CLR}Node $IP [${OLD_NICK:-$MODEL}]:$NC "
                        read -r input_node

                        if [ -n "$input_node" ]; then
                            input_node="${input_node:0:25}"
                            sed -i "/^NODE_NICK_$CLEAN_IP=/d" "$CONFIG"
                            echo "NODE_NICK_$CLEAN_IP=\"$input_node\"" >> "$CONFIG"
                        fi
                        node_idx=$((node_idx + 1))
                    done
                    printf "\n$GR[+] Manual nicknames saved (max 25 chars).$NC\n"
                    ;;
                *)
                    freeze 2
                    continue ;;
            esac
            pause
            break
        done
        run_report
    done
}

set_device_colors() {
    local main_name=$(nvram get productid)
    local main_ip=$(nvram get lan_ipaddr)
    local m_color_hex="" current_colors=""

    if [ -f "$CONFIG" ]; then
        m_color_hex=$(grep "^MAIN_COLOR=" "$CONFIG" | cut -d'"' -f2)
        current_colors=$(grep "^NODE_COLORS=" "$CONFIG" | cut -d'"' -f2)
    fi

    [ -z "$m_color_hex" ] && m_color_hex="$MAIN_COLOR"
    [ -z "$current_colors" ] && current_colors="$NODE_COLORS"

    local total_nodes=0
    for node in $MESH_NODES; do total_nodes=$((total_nodes + 1)); done
    local working_colors="" i=1
    while [ $i -le $total_nodes ]; do
        local c_color=$(echo "$current_colors" | awk -v col="$i" '{print $col}')
        working_colors="${working_colors:+$working_colors }$c_color"
        i=$((i + 1))
    done
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                     Set Device $COLORS"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  Current Device Configuration:"
        printm ""
        local main_display_name="${MAIN_NICK:-$main_name}"
        local main_display_color=$(get_hex_to_ansi "$m_color_hex")
        local formatted_main_ip=$(printf "(%s)" "$main_ip")

        formatted_main2=$(printf "  (0) %-14s %-16s (Main)" "$main_display_name" "($main_ip)")
        local row_text="${main_display_color}${formatted_main2}$NC"
        printm "$row_text"

        node_display_names=""
        local idx=1
        for node in $MESH_NODES; do
            local node_ip="${node#*|}"
            local default_nick="${node%%|*}"
            local active_color=$(echo "$working_colors" | awk -v col="$idx" '{print $col}')
            local node_display_name=$(get_node_nick "$node_ip")
            node_display_name="${node_display_name:-$default_nick}"
            node_display_names="${node_display_names}${node_display_names:+ }$node_display_name"
            local display_color=$(get_hex_to_ansi "$active_color")
            local formatted_ip=$(printf "(%s)" "$node_ip")

            formatted_node2=$(printf "  (%s) %-14s %-16s (Node)" "$idx" "$node_display_name" "$formatted_ip")
            local row_text="${display_color}${formatted_node2}$NC"
            printm "$row_text"

            idx=$((idx + 1))
        done
        printm ""
        printm "  $LR Restore Default Colors"
        printm "  $LS Save Changes & Exit"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            SELECTION="\n$NC Select number to change color [${B_COLOR}E=Exit$NC] (${B_COLOR}0-$total_nodes$NC): "
            selection no-c
            node_choice="$choice"
            case "$node_choice" in
                r|R)
                    unset MAIN_COLOR NODE_COLORS
                    device_default_colors
                    m_color_hex="$MAIN_COLOR"
                    working_colors=""
                    local idx=1
                    while [ $idx -le $total_nodes ]; do
                        local next_color=$(echo "$NODE_COLORS" | awk -v col="$idx" '{print $col}')
                        next_color="${next_color:-#30d158}"
                        working_colors="${working_colors:+$working_colors }$next_color"
                        idx=$((idx + 1))
                    done
                    echo -e "$BL\n[+] Colors restored to defaults.$NC"
                    pause
                    continue 2 ;;
                s|S)
                    break 2 ;;
            esac
            case "$node_choice" in ""|*[!0-9]*) freeze 2; continue ;; esac
            if [ "$node_choice" -gt "$total_nodes" ]; then freeze 2; continue; fi

            local target_name="" target_hex=""
            if [ "$node_choice" -eq 0 ]; then
                target_name="${MAIN_NICK:-$main_name}"
                target_hex="$m_color_hex"
            else
                target_name=$(echo "$node_display_names" | awk -v n="$node_choice" '{print $n}')
                target_hex=$(echo "$working_colors" | awk -v col="$node_choice" '{print $col}')
            fi

            local selected_hex=""
            local target_prompt_color=$(get_hex_to_ansi "$target_hex")
            echo -e "\n$NC Select a new color for ${target_prompt_color}[${target_name}]:$NC"

            get_hex_to_ansi
            get_hex_ansi_selection

            if [ "$node_choice" -eq 0 ]; then
                m_color_hex="$selected_hex"
            else
                local new_string="" step=1
                for hex in $working_colors; do
                    [ "$step" -eq "$node_choice" ] && hex="$selected_hex"
                    new_string="${new_string:+$new_string }$hex"
                    step=$((step + 1))
                done
                working_colors="$new_string"
            fi
            echo -e "\n$selected_ansi[+] [${target_name}] Color changed.$NC"
            pause
            break
        done
    done
    if grep -q "^MAIN_COLOR=" "$CONFIG" 2>/dev/null; then
        sed -i "s|^MAIN_COLOR=.*|MAIN_COLOR=\"$m_color_hex\"|" "$CONFIG"
    else
        echo "MAIN_COLOR=\"$m_color_hex\"" >> "$CONFIG"
    fi
    if grep -q "^NODE_COLORS=" "$CONFIG" 2>/dev/null; then
        sed -i "s|^NODE_COLORS=.*|NODE_COLORS=\"$working_colors\"|" "$CONFIG"
    else
        echo "NODE_COLORS=\"$working_colors\"" >> "$CONFIG"
    fi
    echo -e "$BL\n[+] Device colors successfully saved to CONFIG.$NC"
    run_report
    pause
}

set_node_order() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                     Node Display Order"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  Current order:"
        printm ""
        get_node_color() { idx="$1"; echo "$NODE_COLORS" | awk -v i="$idx" '{print $i}'; }
        node_idx=1
        for node in $MESH_NODES; do
            MODEL="${node%%|*}"
            IP="${node#*|}"
            CLEAN_IP="${IP//./_}"
            eval SAVED_NICK=\$NODE_NICK_$CLEAN_IP
            HEX_CLR=$(get_node_color "$node_idx")
            NODE_CLR=$(get_hex_to_ansi "$HEX_CLR")

            printm "  $B_COLOR($node_idx) ${NODE_CLR}Node $IP -> ${SAVED_NICK:-$MODEL}$NC"

            node_idx=$((node_idx + 1))
        done
        orig_count=$((node_idx - 1))
        printm ""
        printm "  $LR Reset to default, sort by IP."
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            SELECTION="\n Enter new order by index [${B_COLOR}E=Exit$NC] (e.g., ${B_COLOR}2 1 3$NC): "
            selection no-c
            new_order="$choice"
            [ -z "$new_order" ] && { freeze 2; continue; }
            case "$new_order" in
                r|R)
                    sed -i '/^AIMESH_NODES=/d' "$CONFIG"
                    printf "\n$B_COLOR[+] Reset node order to default.$NC\n"
                    AIMESH_NODES=""; MESH_NODES=""
                    get_mesh_nodes
                    pause
                    run_report
                    continue 2
                    ;;
            esac
            valid="true"
            entered_count=0
            for idx in $new_order; do
                entered_count=$((entered_count + 1))
                case "$idx" in
                    *[!0-9]*|'')
                        valid="false"
                        ;;
                    *)
                        if [ "$idx" -lt 1 ] || [ "$idx" -gt "$orig_count" ]; then
                            valid="false"
                        fi
                        ;;
                esac
            done

            if [ "$entered_count" -ne "$orig_count" ]; then
                valid="false"
            fi
            if [ "$valid" = "true" ]; then
                unique_check=$(for idx in $new_order; do echo "$idx"; done | sort -n | uniq | wc -l | tr -d ' ')
                if [ "$unique_check" -ne "$orig_count" ]; then
                    freeze 2
                    continue
                fi
                new_mesh_nodes=""
                for idx in $new_order; do
                    current_idx=1
                    for node in $MESH_NODES; do
                        if [ "$current_idx" -eq "$idx" ]; then
                            new_mesh_nodes="$new_mesh_nodes $node"
                            break
                        fi
                        current_idx=$((current_idx + 1))
                    done
                done
                break
            else
                freeze 2
                continue
            fi
        done
        sed -i '/^AIMESH_NODES=/d' "$CONFIG"
        echo "AIMESH_NODES=\"$new_mesh_nodes\"" >> "$CONFIG"
        MESH_NODES="$new_mesh_nodes"
        printf "\n$B_COLOR[+] Node order successfully updated!$NC\n"
        pause
        run_report
    done
}

set_theme() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printr "  Set Theme"                               "Current: $TM_STAT  "
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  $N1 Original Theme"
        printm "  $N2 Darkmode Theme"
        printm "  $N3 Asus WebUI Theme"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1) TM="ORIGINAL" ;;
                2) TM="DARKMODE" ;;
                3) TM="ASUS_WEBUI" ;;
                *) freeze 2; continue ;;
            esac
            if grep -q "^THEME=" "$CONFIG"; then
                sed -i "s/^THEME=.*/THEME=\"$TM\"/" "$CONFIG"
            else
                echo "THEME=\"$TM\"" >> "$CONFIG"
            fi
            break
        done
        run_report
    done
}

do_change_theme() {
    local num=${1##*theme}
    case $num in
        1) TM="ORIGINAL" ;;
        2) TM="DARKMODE" ;;
        3) TM="ASUS_WEBUI" ;;
        *) return 1 ;;
    esac
    if grep -q "^THEME=" "$CONFIG"; then
        sed -i "s/^THEME=.*/THEME=\"$TM\"/" "$CONFIG"
    else
        echo "THEME=\"$TM\"" >> "$CONFIG"
    fi
}

set_options() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                        Set Options"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  $N1  Toggle Runtime Tracking: ($RT_STAT)"
        printm "  $N2  Toggle Wireless Backhaul: ($WB_STAT)"
        printm "  $N3  Configure Uptime Alert Pulse: ($UP_STAT)"
        printm "  $N4  Toggle IP Column Padding: ($PD_STAT)"
        printm "  $N5  Toggle Node Hostname Display: ($HN_STAT)"
        printm "  $N6  Config RSSI Tooltip History: ($CH)"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1) set_runtime_tracking ;;
                2) do_backhaul ;;
                3) set_uptime_pulse ;;
                4) set_ip_padding ;;
                5) do_host_color ;;
                6) set_rssi_tooltip ;;
                *) freeze 2; continue ;;
            esac
            break
        done
        run_report
    done
}

set_runtime_tracking() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                     Runtime Tracking"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  $N1 Toggle Runtime Tracking: ($RT_STAT)"
        printm "  $N2 Log Stats to Syslog: ($WS_STAT)"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1) do_runtime_tracking ;;
                2) do_runtime_logging;;
                *) freeze 2; continue ;;
            esac
            break
        done
        run_report
    done
}

do_runtime_tracking() {
    case "$RTIME" in
        1) NEW_RTIME="0" ;;
        *) NEW_RTIME="1" ;;
    esac
    if grep -q "RTIME=" "$CONFIG"; then
        sed -i "s/RTIME=.*/RTIME=\"$NEW_RTIME\"/" "$CONFIG"
    else
        echo "RTIME=\"$NEW_RTIME\"" >> "$CONFIG"
    fi
    if [ "$NEW_RTIME" = "0" ]; then
        if grep -q "RTIME_LOG=" "$CONFIG"; then
            sed -i "s/RTIME_LOG=.*/RTIME_LOG=\"0\"/" "$CONFIG"
        else
            echo "RTIME_LOG=\"0\"" >> "$CONFIG"
        fi
    fi
}

do_runtime_logcheck() {
    if [ "$NEW_RTIME" = "1" ] && [ "$RTIME_LOG" != "1" ]; then
            do_runtime_logging
        fi
}

do_runtime_logging() {
    case "$RTIME_LOG" in
        1) NEW_LOG="0" ;;
        *) NEW_LOG="1" ;;
    esac
    if grep -q "RTIME_LOG=" "$CONFIG"; then
        sed -i "s/RTIME_LOG=.*/RTIME_LOG=\"$NEW_LOG\"/" "$CONFIG"
    else
        echo "RTIME_LOG=\"$NEW_LOG\"" >> "$CONFIG"
    fi
    if [ "$RTIME" != "1" ]; then
        NEW_RTIME="1"
        if grep -q "RTIME=" "$CONFIG"; then
            sed -i "s/RTIME=.*/RTIME=\"1\"/" "$CONFIG"
        else
            echo "RTIME=\"1\"" >> "$CONFIG"
        fi
    fi
}

do_backhaul() {
    if grep -q "BACKHAUL=" "$CONFIG"; then
        if [ "$BACKHAUL" = "0" ]; then
            sed -i 's/BACKHAUL=.*/BACKHAUL="1"/' "$CONFIG"
        else
            sed -i 's/BACKHAUL=.*/BACKHAUL="0"/' "$CONFIG"
        fi
    else
        echo 'BACKHAUL="1"' >> "$CONFIG"
    fi
}

set_uptime_pulse() {
    while true; do
        echo -e "\n (${GR}0$NC) disable      (${GR}15$NC)def      (${GR}1440$NC) max "
        printf " Enter alert interval in mins [${B_COLOR}E=exit$NC]: "
        read -r user_mins
        case "$user_mins" in e|E) break 2 ;; ""|*[!0-9]*) freeze 3; continue ;; esac
        if [ "$user_mins" -le 1440 ]; then NEW_MINS="$user_mins"
            if grep -q "PULSE_MINS=" "$CONFIG"; then
                sed -i "s/PULSE_MINS=.*/PULSE_MINS=\"$NEW_MINS\"/" "$CONFIG"
            else
                echo "PULSE_MINS=\"$NEW_MINS\"" >> "$CONFIG"
            fi
            break 2
        else
            freeze 3
            continue
        fi
    done
    pause
}

do_uptime_pulse() {
    local mins=${1##*utpulse}
    case "$mins" in
        ""|*[!0-9]*) return 1 ;;
    esac
    [ "$mins" -le 1440 ] || return 1
    if [ -f "$CONFIG" ] && grep -q "^PULSE_MINS=" "$CONFIG"; then
        sed -i "s/^PULSE_MINS=.*/PULSE_MINS=\"$mins\"/" "$CONFIG"
    else
        echo "PULSE_MINS=\"$mins\"" >> "$CONFIG"
    fi
}

set_ip_padding() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printr "  IP Column Padding"                     "Current: ($PD_STAT)  "
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  $N1 192.168.50.3                          ($PD3)"
        printm "  $N2 192.168.50.003                       ($PD2)"
        printm "  $N3 192.168.050.003                    ($PD1)"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1) NEW_PAD="0" ;;
                2) NEW_PAD="1" ;;
                3) NEW_PAD="2" ;;
                *) freeze 2; continue ;;
            esac
            break
        done
        if grep -q "IPPAD=" "$CONFIG"; then
            sed -i "s/IPPAD=.*/IPPAD=\"$NEW_PAD\"/" "$CONFIG"
        else
            echo "IPPAD=\"$NEW_PAD\"" >> "$CONFIG"
        fi
        run_report
    done
}

do_ippadding() {
    local num=${1##*ippadding}
    case $num in
        1) NEW_PAD="0" ;;
        2) NEW_PAD="1" ;;
        3) NEW_PAD="2" ;;
        *) return 1 ;;
    esac
    if grep -q "IPPAD=" "$CONFIG"; then
        sed -i "s/IPPAD=.*/IPPAD=\"$NEW_PAD\"/" "$CONFIG"
    else
        echo "IPPAD=\"$NEW_PAD\"" >> "$CONFIG"
    fi
}

do_host_color() {
    if grep -q "HOST_COLOR=" "$CONFIG"; then
        case "$HOST_COLOR" in 1) NEW_HC="0" ;; *) NEW_HC="1" ;; esac
        sed -i "s/HOST_COLOR=.*/HOST_COLOR=\"$NEW_HC\"/" "$CONFIG"
    else
        echo 'HOST_COLOR="1"' >> "$CONFIG"
    fi
}

set_rssi_tooltip() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                Config RSSI Tooltip History"
		printb "╠═════════════════════════════════════════════════════════════╣"
		printm ""
		printm "  $N1 Toggle RSSI History: [$CH]"
		printm "  $N2 Set History Depth:   [$CE] entries"
		printm "  $N3 Toggle Timestamps:   [$TS]"
		printm ""
		printm "  $LS Save Changes & Exit"
		printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1)
                    case "$CUR_RS_HIST" in 1) CUR_RS_HIST="0" ;; *) CUR_RS_HIST="1" ;; esac
                    ;;
                2)
                    while true; do
                        printf "\n$NC Enter new depth (${B_COLOR}5-20$NC) [Current: $CE]: "
                        read -r new_depth
                        case "$new_depth" in *[!0-9]*|"") freeze 2; continue ;; esac
                        if [ "$new_depth" -ge 5 ] && [ "$new_depth" -le 20 ]; then
                            CUR_ENTRIES="$new_depth"; break 2
                        else
                            freeze 2; continue
                        fi
                    done
                    ;;
                3)
                    case "$CUR_DATE" in 1) CUR_DATE="0" ;; *) CUR_DATE="1" ;; esac
                    ;;
                s|S)
                    RS_HIST="$CUR_RS_HIST"
                    RS_HIST_ENTRIES="$CUR_ENTRIES"
                    RS_HIST_DATE="$CUR_DATE"
                    for var in RS_HIST RS_HIST_ENTRIES RS_HIST_DATE; do
                        eval "val=\$${var}"
                        if grep -q "^$var=" "$CONFIG"; then
                            sed -i "s|^$var=.*|$var=\"$val\"|" "$CONFIG"
                        else
                            echo "$var=\"$val\"" >> "$CONFIG"
                        fi
                    done
                    echo -e "\n$GR[+] RSSI history configuration saved.$NC"
                    run_report
                    pause
                    break 2
                    ;;
                *)
                    freeze 2
                    continue ;;
            esac
            break
        done
    done
    unset CUR_RS_HIST CUR_ENTRIES CUR_DATE
}

do_rssi_history() {
    if [ "$RS_HIST" = "1" ]; then
        RS_HIST="0"
    else
        RS_HIST="1"
    fi
    if grep -q "^RS_HIST=" "$CONFIG"; then
        sed -i "s|^RS_HIST=.*|RS_HIST=\"$RS_HIST\"|" "$CONFIG"
    else
        echo "RS_HIST=\"$RS_HIST\"" >> "$CONFIG"
    fi
}

set_border_color() {
    echo -e "\n$B_COLOR Select Logo/Menu Border Color:"
    get_hex_to_ansi
    get_hex_ansi_selection
    B_COLOR="$selected_ansi"
    if [ -f "$CONFIG" ]; then sed -i '/^B_COLOR=/d' "$CONFIG"; fi
    echo "B_COLOR=\"$B_COLOR\"" >> "$CONFIG"
    printf "\n$B_COLOR[+] Logo/Menu Border Color changed.$NC"
    menu_time_color
    pause
}

set_github_branch() {
    while true; do
        get_github_source
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                      Set Github Branch"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printr "  Branch: [$BN]"                                    "$CURRENT  "
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  $N1 main (JB1366)"
        printm "  $N2 Development (JB1366)"
        printm "  $N3 Development (ExtremeFiretop)"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1) BRANCH="0" ;;
                2) BRANCH="1" ;;
                3) BRANCH="2" ;;
                *) freeze 2; continue ;;
            esac
            break
        done
        if grep -q "^BRANCH=" "$CONFIG"; then
            sed -i "s/^BRANCH=.*/BRANCH=\"$BRANCH\"/" "$CONFIG"
        else
            echo "BRANCH=\"$BRANCH\"" >> "$CONFIG"
        fi
        get_github_source
        check_github force
        case "$BRANCH" in 2) BRANCH_NAME="EFT-Development" ;; esac
        BN="$GR$BRANCH_NAME$NC"
        printf "$NC\nPress $B_COLOR[Enter]$NC to switch to [$BN] branch & restart script..."
        read -r restart
        if do_update; then
            exec "$REPORT_SCRIPT" install "$@"
        else
            echo -e "\n$RD[!]Error: Branch update failed!$NC" >&2
            pause
        fi
    done
}

go_developer() {
     while true; do
        show_header; get_usb
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                      Developers Menu"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  $N1  Mount WR TAB  --> menu_wireless"
        printm "  $N2  Mount WR TAB  --> menu_addons"
        printm "  $N3  Mount WR Menu --> before $B_COLOR$INSERT_BEFORE$NC"
        printm "  $N4  Mount WR Menu before $B_COLOR<#ETAG#>$NC --> menuTree"
        printm "  $N5  Unmount/Remove WR TAB/Menu  --> $B_COLOR$INSTALLED_PAGE$NC"
        printm "  $N6  View menuTree - /tmp/menuTree.js"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm "  $N7  View CONFIG - webui.conf"
        printm "  $N8  View profile.add - /jffs/configs/profile.add"
        printm "  $N9  View services-start - /jffs/scripts/services-start"
        printm "  $N10 View service-event - /jffs/scripts/service-event"
        printm "  $N11 View firewall-start - /jffs/scripts/firewall-start"
        printm "  $N12 View iptables - iptables -L -v -n --line-numbers"
        printm "  $N13 View syslog - /jffs/syslog.log"
        printm "  $N14 View iocmon - $ROOT_PATH/iocmon.d/iocmon.log"
        printm "  $N15 View Cron Jobs - cru l(ist)"
        printm "  $N16 View WAN IP Change Log (Wicens)"
        printm ""
        printm "  $LQ  Power Exit from any Selection Prompt"
        printm "  $LZ  Return to 'Main Menu' from anywhere"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1|2|3)
                    case "$choice" in
                        3)
                            INJECT="2"
                            MESSAGE="Menu injection before $B_COLOR$INSERT_BEFORE$NC applied."
                            ;;
                        2)
                            INJECT="1"
                            MESSAGE="TAB injection into $B_COLOR'menu_addons'$NC applied."
                            ;;
                        1)
                            INJECT=""
                            MESSAGE="TAB injection into $B_COLOR'menu_Wireless'$NC applied."
                            ;;
                    esac
                    if grep -q "INJECT=" "$CONFIG"; then
                        sed -i "s/INJECT=.*/INJECT=\"$INJECT\"/" "$CONFIG"
                    else
                        echo "INJECT=\"$INJECT\"" >> "$CONFIG"
                    fi
                    echo -e "\n$B_COLOR[!]$NC $MESSAGE"
                    mount_webpage
                    restart_httpd
                    pause
                    break
                    ;;
                4)
                    echo -e "\nCurrent Insert Before menuName: $B_COLOR$INSERT_BEFORE$NC"
                    printf "\nEnter menuName $B_COLOR<#ETAG#>$NC to insert WR Menu before [${B_COLOR}E=Exit$NC]: "
                    read -r choice
                    case "$choice" in e|E) break ;; q|Q) goodbye ;; z|Z) install_menu ;; esac
                    if [ -n "$choice" ]; then
                        INSERT_BEFORE="$choice"
                        echo -e "\nUpdated to: $B_COLOR$INSERT_BEFORE$NC"
                    else
                        echo -e "\nKept current value: $B_COLOR$INSERT_BEFORE$NC"
                    fi
                    if [ -f "$CONFIG" ]; then
                        if grep -q "^INSERT_BEFORE=" "$CONFIG"; then
                            sed -i "s|^INSERT_BEFORE=.*|INSERT_BEFORE=\"$INSERT_BEFORE\"|" "$CONFIG"
                        else
                            echo "INSERT_BEFORE=\"$INSERT_BEFORE\"" >> "$CONFIG"
                        fi
                    fi
                    ;;
                5)
                    if [ ! -f "$CONFIG" ] || ! grep -q "^INSTALLED_PAGE=" "$CONFIG"; then
                        echo -e "\n$YL[!] No page exists to unmount.$NC"
                        pause
                        break
                    fi
                    printf "\n$B_COLOR[!]$NC Unmounting $B_COLOR$INSTALLED_PAGE$NC..."
                    if mount | grep -q "menuTree.js"; then
                        umount -l "$SYSTEM_MENU" >/dev/null 2>&1
                        sed -i 'N; /menuName: "Wireless Report"/ { N; N; N; N; N; N; d; }; P; D' "$TEMP_MENU" 2>/dev/null
                        sed -i '/tabName:[[:space:]]*"Wireless Report"/d' "$TEMP_MENU" 2>/dev/null
                        mount --bind "$TEMP_MENU" "$SYSTEM_MENU"
                        sys_log "Unmounting Wireless Report page."
                    fi
                    if [ -n "$INSTALLED_PAGE" ]; then
                        umount -l "/www/user/$INSTALLED_PAGE" >/dev/null 2>&1
                        rm -f /www/user/"${INSTALLED_PAGE}" >/dev/null 2>&1
                        rm -f "/www/user/${INSTALLED_PAGE%.asp}.title" >/dev/null 2>&1
                        rm -f "$WEB_PAGE" >/dev/null 2>&1
                        sed -i '/^INSTALLED_PAGE=/d' "$CONFIG" >/dev/null 2>&1
                    fi
                    INSTALLED_PAGE=""
                    restart_httpd
                    echo -e "\n\n$B_COLOR[!] Wireless Report successfully removed."
                    sys_log "Wireless Report successfully removed."
                    pause
                    break
                    ;;
                6)
                    file_viewer "menuTree.js" "$TEMP_MENU"
                    ;;
                7)
                    sort -u -o "$CONFIG" "$CONFIG"
                    file_viewer "CONFIG" "$CONFIG"
                    ;;
                8)
                    file_viewer "profile.add" "$PROFILE_ADD"
                    ;;
                9)
                    file_viewer "services-start" "$SS_FILE"
                    ;;
                10)
                    file_viewer "service-event" "$SE_FILE"
                    ;;
                11)
                    file_viewer "firewall-start" "/jffs/scripts/firewall-start"
                    ;;
                12)
                    LOG="/tmp/iptables_view.log"
                    iptables -L -v -n --line-numbers > "$LOG" 2>&1
                    file_viewer "iptables" "$LOG"
                    rm -f "$LOG" 2>/dev/null
                    ;;
                13)
                    file_viewer "syslog.log" "/jffs/syslog.log" log_tail
                    ;;
                14)
                    file_viewer "iocmon.log" "$ROOT_PATH/iocmon.d/state/iocmon.log" log_tail
                    ;;
                15)
                    {
                        if [ -z "$(cru l)" ]; then
                            printf " (there are no cron jobs set at the moment)\n"
                        else
                            printf " .---------------- minute       (0 - 59)\n |  .------------- hour         (0 - 23)\n |  |  .---------- day of month (1 - 31)\n"
                            printf " |  |  |  .------- month        (1 - 12) OR Jan,Feb,mar ...\n |  |  |  |  .---- day of week  (0 - 6) Sunday = 0 or 7, OR Sun,mon,Tue ...\n"
                            printf " |  |  |  |  |\n *  *  *  *  *  command to be executed  #job_name#  ( * = every ... )\n\n"
                            cru l | sed 's/^/ /'
                        fi
                    } > /tmp/wireless_cron.txt
                    file_viewer "Cron Jobs" "/tmp/wireless_cron.txt"
                    rm -f /tmp/wireless_cron.txt 2>/dev/null
                    pause
                    break
                    ;;
                16)
                    TMP_LOG="/jffs/addons/wicens/wicens.log"
                    WAN_LOG="/tmp/wan_ip_changes.log"
                    if [ -f "$TMP_LOG" ]; then
                        grep -F "WAN IP has changed to" "$TMP_LOG" \
                            | sed -E 's/wicens\[[0-9]+\]:[[:space:]]*//; s/[[:alnum:]_-]+[[:space:]]*:[[:space:]]*(WAN IP has changed to )/\1/g' \
                            > "$WAN_LOG"
                        file_viewer "WAN IP Log" "$WAN_LOG"
                        rm -f "$WAN_LOG" 2>/dev/null
                    else
                        file_viewer "WAN IP Log" "$WAN_LOG"
                    fi
                    ;;
                *)
                    freeze 2
                    continue ;;
            esac
            pause
            break
        done
    done
}

file_viewer() {
    local title="$1"
    local log_file="$2"
    local viewer="${3:-log2}"
    local total_width=63
    local decorated=" $title "
    local title_len=${#decorated}
    local pad_total=$(( total_width - title_len ))
    [ $pad_total -lt 0 ] && pad_total=0
    local left_pad=$(( pad_total / 2 ))
    local right_pad=$(( pad_total - left_pad ))
    local top_line=""
    local i=0
    while [ $i -lt $left_pad ]; do
        top_line="${top_line}═"
        i=$((i + 1))
    done
    top_line="${top_line}${decorated}"
    i=0
    while [ $i -lt $right_pad ]; do
        top_line="${top_line}═"
        i=$((i + 1))
    done
    local btm_line=""
    i=0
    while [ $i -lt $total_width ]; do
        btm_line="${btm_line}═"
        i=$((i + 1))
    done
    echo -e "\n$B_COLOR$top_line$NC\n"
    if [ -f "$log_file" ]; then LOG="$log_file"; $viewer; else not_found; fi
    echo -e "\n$B_COLOR$btm_line$NC"
}

do_logruntime() {
    local rest scantime avg min max count
    rest=${1#wireless_logruntime_}
    scantime=${rest%%_*}
    rest=${rest#*_}
    avg=${rest%%_*}
    rest=${rest#*_}
    min=${rest%%_*}
    rest=${rest#*_}
    max=${rest%%_*}
    count=${rest#*_}
    sys_log "Report completed in ${scantime}s. AVG: ${avg}s (L: ${min}s/H: ${max}s) over ${count} scans."
}

do_button_labels() {
    GRE="<span style='color: #30d158;'>"; RED="<span style='color: #ff453a;'>"
    SP="</span>"; ON="${GRE}On$SP"; OFF="${RED}Off$SP"
    case "$BACKHAUL" in 1) BH_LABEL="Backhaul $ON" ;; *) BH_LABEL="Backhaul $OFF" ;; esac
    case "$HOST_COLOR" in 1) HN_STATUS="Colored" ;; *) HN_STATUS="Numbered" ;; esac
    case "$IPPAD" in 2) IP_STATUS="Last 2 Octets" ;; 1) IP_STATUS="Last Octet" ;; *) IP_STATUS="Disabled" ;; esac
    case "$RTIME" in 1) RN_LABEL="Runtime $ON" ;; *) RN_LABEL="Runtime $OFF" ;; esac
    case "$RS_HIST" in 1) RS_LABEL="RSSI Tooltips $ON" ;; *) RS_LABEL="RSSI Tooltips $OFF" ;; esac
    case "$THEME" in ORIGINAL) TH_STATUS="Original" ;; DARKMODE) TH_STATUS="Darkmode" ;; ASUS_WEBUI) TH_STATUS="AsusUI" ;; esac
    UT_LABEL="Uptime Pulse ${GRE}${PULSE_MINS:-15}m$SP"
    LAST_CHECK="${LAST_CHECK:-INITIALIZING}"; LAST_UPDATE="${LAST_UPDATE:-INITIALIZING}"
}

get_theme() {
    THEME="${THEME:-ORIGINAL}"
    case "$THEME" in
        "ASUS_WEBUI")
            RT_TOOLTIP="#3A4042"
            THEME_CSS=".top-header { background-color: #4D595D; }
            .update-box, .header-box { background: #3A4042; }
            .section-header { background: #4D595D; }
            .report-column { background: #3A4042; }
            table.report_table td { background: #1c232b; } /* Table Background */
            table.report_table tfoot td { background: #3A4042; }
            table.report_table thead th { background: #3A4042; } /* Column Headers */
            table.report_table th:hover { background: #77A5C6; }
            .separator-line { border: 0; border-top: 1px solid black; }
            #refresh-option:focus { background: #3A4042; }
            #themeSelect option, #webPadding option, #timeSelect option { background-color: #3A4042; }
            .rssi-tooltip { background: #1c232b; }
            .button-auto-refresh { background: #3A4042; }
            .button-tables { background: #3A4042; }
            .button-tables.active, .button-tables.active:hover { color: white !important; } /* EXTRA */"
            ;;
        "DARKMODE")
            RT_TOOLTIP="#000000"
            THEME_CSS=".top-header { background: transparent !important; }
            .update-box, .header-box { background: #000000; }
            .section-header { background: transparent !important; }
            .report-column { background: transparent !important; }
            table.report_table td { background: transparent !important; }
            table.report_table tfoot td { background: #171b1f; }
            table.report_table thead th { background: linear-gradient(to bottom, #0096ff, #0056b3); }
            table.report_table th:hover { background: #00e5ff; }
            .separator-line { border: 0; border-top: 1px solid #475a68; }
            #refresh-option:focus { background: #000; }
            .rssi-tooltip { background: #000; }
            .button-auto-refresh { background: transparent !important; }
            .button-tables { background: transparent !important; }"
            ;;
        "ORIGINAL"|*)
            RT_TOOLTIP="#000000"
            THEME_CSS=".top-header { background: transparent !important; }
            .update-box, .header-box { background: #000000; }
            .section-header { background: linear-gradient(to bottom, #171b1f, #354961); }
            .report-column { background: #1c232b; }
            table.report_table td { background: #1c232b; }
            table.report_table tfoot td { background: #171b1f; }
            table.report_table thead th { background: linear-gradient(to bottom, #0096ff, #0056b3); }
            table.report_table th:hover { background: #00e5ff; }
            .separator-line { border: 0; border-top: 1px solid #475a68; }
            #refresh-option:focus { background: #000; }
            .rssi-tooltip { background: #000; }
            .button-auto-refresh { background: transparent !important; }
            .button-tables { background: transparent !important; }"
            ;;
    esac
}

hasta_la_vista() {
echo -e "\n\n\n$B_COLOR" #═══════════════════════════════════════════════════════════════════════════════════════════════════════#
echo -e "                                                                                                                        "
echo -e "                                                                                                                        "
echo -e "             ██╗  ██╗ █████╗ ███████╗████████╗ █████╗      ██╗      █████╗      ██╗   ██╗██╗███████╗████████╗ █████╗    "
echo -e "    ██╗      ██║  ██║██╔══██╗██╔════╝╚══██╔══╝██╔══██╗     ██║     ██╔══██╗     ██║   ██║██║██╔════╝╚══██╔══╝██╔══██╗   "
echo -e "             ███████║███████║███████╗   ██║   ███████║     ██║     ███████║     ██║   ██║██║███████╗   ██║   ███████║   "
echo -e "    ██║      ██╔══██║██╔══██║╚════██║   ██║   ██╔══██║     ██║     ██╔══██║     ╚██╗ ██╔╝██║╚════██║   ██║   ██╔══██║   "
echo -e "    ██║      ██║  ██║██║  ██║███████║   ██║   ██║  ██║     ███████╗██║  ██║      ╚████╔╝ ██║███████║   ██║   ██║  ██║   "
echo -e "    ██║      ╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝   ╚═╝   ╚═╝  ╚═╝     ╚══════╝╚═╝  ╚═╝       ╚═══╝  ╚═╝╚══════╝   ╚═╝   ╚═╝  ╚═╝   "
echo -e "    ╚═╝                                                                                                                 "
echo -e "                                                                                                                        "
echo -e "$NC\n\n\n" #════════════════════════════════════════════════════════════════════════════════════════════════════════════#
}

freeze() { printf "\033[%dA\033[J" "${1:-1}"; }

goodbye() { clear; hasta_la_vista; exit 0; }

log2() { awk -v bc="$B_COLOR" -v nc="$NC" '{printf "%s[%02d]%s  %s\n", bc, NR, nc, $0}' "$LOG" | more; }

log_tail() { tail -n 200 "$LOG" | awk -v bc="$B_COLOR" -v nc="$NC" '{printf "%s[%02d]%s  %s\n", bc, NR, nc, $0}' | more; }

not_found() { echo -e "$YL[!] File not found.$NC"; }

pause() { printf "\nPress $B_COLOR[Enter]$NC to return..."; read -r discard; }

restart_httpd() { service restart_httpd >/dev/null 2>&1; killall -HUP httpd >/dev/null 2>&1; }

sys_log() { logger -p user.info -t "Wireless_Report" "$1"; }

selection() {
    local use_z=true use_e=true use_c=true
    if [ "$1" = "no-c" ]; then use_c=false; fi
    if [ "$1" = "no-e" ]; then use_e=false; fi
    if [ "$2" = "no-z" ]; then use_z=false; fi
    printf "$SELECTION"
    read -r choice
    case "$choice" in
        secret) go_developer; break ;;
        dev) set_github_branch; break ;;
        e|E) if [ "$use_e" = false ]; then goodbye; elif [ "$use_c" = false ]; then break 3; else break 2; fi ;;
        q|Q) goodbye ;;
        rr|RR) do_renew_webpage ;;
        z|Z) if [ "$use_z" = true ]; then install_menu; fi ;;
    esac
}

main_init() {
    get_modelid_fw
    menu_time_color
    do_verify_signature
    check_github force
    install_menu
}

get_mesh_nodes
device_default_colors

run_report() {
#══════════════════════════════════════════════════════════════════════════#
#                  Browser/API Report Page Preparation                     #
#══════════════════════════════════════════════════════════════════════════#
#                                                                          #
# The generated page uses the browser's                                    #
# already-authenticated primary-router WebUI session:                      #
#   /appGet.cgi                                                            #
#   /get_diag_latest_content_data.cgi   (3006/newer)                       #
#   /get_diag_content_data.cgi          (388 legacy diagnostic fallback)   #
# All client/node refreshes happen in-page with same-origin fetch() calls. #
#                                                                          #
#══════════════════════════════════════════════════════════════════════════#

if [ -f "$CONFIG" ]; then . "$CONFIG"; fi
WR_GENERATION=$(nvram get wirelessreport_gen 2>/dev/null)
case "$WR_GENERATION" in ""|*[!0-9]*) WR_GENERATION=0 ;; esac
WR_GENERATION=$((WR_GENERATION + 1))

NODE_NICK_JS=""
if [ -f "$CONFIG" ]; then
	while IFS='=' read -r nick_key nick_value; do
		case "$nick_key" in NODE_NICK_*) ;; *) continue ;; esac
		nick_ip=${nick_key#NODE_NICK_}
		nick_ip=$(printf '%s' "$nick_ip" | tr '_' '.')
		nick_value=${nick_value#\"}; nick_value=${nick_value%\"}
		nick_value=$(printf '%s' "$nick_value" | sed "s/\\\\/\\\\\\\\/g; s/'/\\\\'/g; s#</#<\\\\/#g")
		NODE_NICK_JS="${NODE_NICK_JS}WR_CUSTOM_NODE_NAMES['${nick_ip}']='${nick_value}';"
	done < "$CONFIG"
fi

NODE_COLOR_JS=""
node_color_idx=1
for node in $MESH_NODES; do
    node_ip=${node#*|}
    node_hex=$(printf '%s\n' "$NODE_COLORS" | awk -v i="$node_color_idx" '{print $i}')
    [ -z "$node_hex" ] && node_hex="#30d158"
    case "$node_ip" in
        *[!0-9.]*|'') ;;
        *) NODE_COLOR_JS="${NODE_COLOR_JS}WR_NODE_COLOR_BY_IP['${node_ip}']='${node_hex}';" ;;
    esac
    node_color_idx=$((node_color_idx + 1))
done

do_button_labels
get_theme
check_github
check_version update_box
do_verify_signature

/usr/bin/printf '\xEF\xBB\xBF' > "$WEB_PAGE"
cat <<HTML >> "$WEB_PAGE"
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8" />
<title>Wireless Report $SCRIPT_VERSION$VERSION_HASH</title>
<link rel="shortcut icon" href="images/favicon.png">
<link rel="icon" href="images/favicon.png">
<link rel="stylesheet" href="index_style.css" />
<link rel="stylesheet" href="form_style.css" />
<link rel="stylesheet" href="usp_style.css" />
<link rel="stylesheet" href="other.css" />
<script src="/js/jquery.js"></script>
<script src="/state.js"></script>
<script src="/general.js"></script>
<script src="/popup.js"></script>
<script src="/help.js"></script>
<script src="/validator.js"></script>
<style>
    #wifiReportContainer {
        color: #f2f2f7;
        font-size: 12px;
        font-family: Arial, sans-serif;
        width: 97% !important;
        margin: 0 !important;
        padding: 0 !important;
        position: relative;
        cursor: pointer !important;
        -webkit-tap-highlight-color: transparent !important;
    }

    #wifiReportContainer:fullscreen {
        width: 100%;
        height: 100%;
        overflow: auto;
        padding: 12px;
        box-sizing: border-box;
    }

    #wifiReportContainer:-webkit-full-screen {
        width: 100%;
        height: 100%;
        overflow: auto;
        padding: 12px;
        box-sizing: border-box;
    }

    .grid-container {
        display: flex;
        flex-direction: column;
        gap: 15px;
        align-items: center;
        width: 100%;
    }

    .top-header {
        width: 100%;
        padding: 1px;
        border-radius: 8px;
        margin-bottom: 2px;
        text-align: center;
    }

    .header-title.wr-cyber-header {
        display: inline-flex;
        flex-direction: column;
        align-items: center;
        text-align: center;
        color: #0096ff;
        margin: 0;
        font-size: 24px;
        font-weight: bold;
        position: static;
    }

    .wr-cyber-text {
        font-family: 'Arial Black', 'Bahnschrift', 'DIN Alternate', 'Segoe UI', sans-serif;
        font-size: 24px;
        font-weight: 900;
        font-style: italic;
        letter-spacing: 1.5px;
        text-transform: uppercase;
        background: linear-gradient(180deg, #60b8ff 0%, #0096ff 55%, #0066cc 100%);
        -webkit-background-clip: text;
        background-clip: text;
        color: transparent;
        -webkit-text-fill-color: transparent;
        filter: drop-shadow(0 0 8px rgba(0, 150, 255, 0.4));
        line-height: 1.08;
    }

    .wr-cyber-text::after {
        content: "";
        display: block;
        width: 100%;
        height: 3px;
        margin-top: 5px;
        border-radius: 999px;
        background: linear-gradient(
            90deg,
            #004c99 0%,
            #0096ff 25%,
            #bae6fd 50%,
            #0096ff 75%,
            #004c99 100%
        );
        background-size: 220% 100%;
        box-shadow: 0 0 10px rgba(0, 150, 255, 0.75);
        animation: wr-neon-sweep 3s ease-in-out infinite alternate;
    }

    @keyframes wr-neon-sweep {
        0% {
            background-position: 0% 50%;
        }
        100% {
            background-position: 100% 50%;
        }
    }

    .header-wrap {
        text-align: center;
        width: 100%;
        margin: 10px 0;
    }

    .header-box {
        visibility: hidden;
        width: max-content;
        min-width: 120px;
        background: rgba(0, 0, 0, 0.9);
        color: white;
        text-align: center;
        border: 1px solid #0096ff;
        border-radius: 6px;
        padding: 8px;
        position: absolute;
        z-index: 999;
        bottom: 135%;
        left: 50%;
        transform: translateX(-50%);
        opacity: 0;
        transition: opacity 0.6s cubic-bezier(0.4, 0, 0.2, 1), bottom 0.6s cubic-bezier(0.4, 0, 0.2, 1);
        font-size: 0.85rem;
        font-weight: bold;
        box-shadow: 0 4px 12px #000;
        pointer-events: none;
        line-height: 1.4;
    }

    .header-tooltip {
        position: relative;
        display: inline-block;
    }

    .header-tooltip:hover .header-box {
        visibility: visible;
        opacity: 1;
        bottom: 145%;
    }

    .update-title {
        font-weight: bold;
    }

    .update-title2 {
        font-weight: bold;
        animation: pulse-twice 1.2s ease-in-out 2;
    }

    @keyframes pulse-twice {
        0%, 100% {
            color: #0096ff;
            text-shadow: 0 0 0px transparent;
        }
        50% {
            color: #66c2ff;
            text-shadow: 0 0 8px #0096ff;
        }
    }

    .live-time {
        text-align: center;
        color: #f2f2f7;
        margin-top: 6px;
	    margin-bottom: 8px;
        font-size: 13px;
        font-weight: bold;
    }

    .total-count {
        text-align: center;
        color: #f2f2f7;
        margin-top: 10px;
        margin-bottom: 12px;
        font-size: 16px;
        font-weight: bold;
    }

    .count-highlight {
        background: #0096ff;
        color: #000;
        padding: 1px 6px;
        border-radius: 3px;
        margin-left: 4px;
        font-weight: 900;
    }

    .update-box {
        visibility: hidden;
        width: max-content;
        min-width: 120px;
        background: rgba(0, 0, 0, 0.9);
        color: white;
        text-align: center;
        border: 1px solid #0096ff;
        border-radius: 6px;
        padding: 8px;
        position: absolute;
        z-index: 999;
        bottom: 135%;
        left: 50%;
        transform: translateX(-50%);
        opacity: 0;
        transition: opacity 0.6s cubic-bezier(0.4, 0, 0.2, 1), bottom 0.6s cubic-bezier(0.4, 0, 0.2, 1);
        font-size: 0.85rem;
        font-weight: bold;
        box-shadow: 0 4px 12px #000;
        pointer-events: none;
        line-height: 1.4;
    }

    .update-tooltip {
        position: relative;
        display: inline-block;
    }

    .update-tooltip:hover .update-box {
        visibility: visible;
        opacity: 1;
        bottom: 145%;
    }

    .section-header {
        color: #ffffff;
        font-size: 13px;
        letter-spacing: 0.5px;
        font-weight: bold;
        padding: 12px;
        text-align: center;
        border-bottom: 1px solid #475a68;
    }

    .report-column {
        width: 100%;
        border-radius: 8px;
        border: 1px solid #475a68;
        overflow: hidden;
        display: flex;
        flex-direction: column;
    }

    .rssi-quality-bar {
        display: flex;
        justify-content: center;
        gap: 12px;
        align-items: center;
        width: 100%;
        margin: -5px auto -5px auto;
        padding: 0;
        background: transparent;
        border: none;
        height: auto;
    }

    .rssi-quality-box {
        display: inline-block;
        height: 28px;
        line-height: 26px;
        text-align: center;
        padding: 0 12px;
        border-radius: 4px;
        background: rgba(0, 0, 0, 0.4);
        border: 1px solid #475a68;
        font-weight: bold;
        box-sizing: border-box;
        transition: all 0.2s ease;
    }

    .rssi_bars {
        font-family: monospace;
        font-weight: 900;
        width: 40px;
        display: inline-block;
        text-align: right;
        margin-right: 5px;
    }

    .rssi-font {
        color: #000;
        padding: 1px 5px;
        border-radius: 3px;
        margin-left: 4px;
    }

    .rssi-excl {
        color: #30d158;
        --hover-color: #30d158;
        --glow-color: rgba(48, 209, 88, 0.4);
    }

    .rssi-good {
        color: #64d2ff;
        --hover-color: #64d2ff;
        --glow-color: rgba(100, 210, 255, 0.4);
    }

    .rssi-fair {
        color: #ffd60a;
        --hover-color: #ffd60a;
        --glow-color: rgba(255, 214, 10, 0.4);
    }

    .rssi-poor {
        color: #ff453a;
        --hover-color: #ff453a;
        --glow-color: rgba(255, 69, 58, 0.4);
    }

    .rssi-container {
        position: relative;
        vertical-align: middle;
    }

    .rssi-tooltip {
        visibility: hidden;
        position: fixed;
        z-index: 99999;
        color: #fff;
        padding: 10px;
        border-radius: 8px;
        border: 1px solid #0096ff;
        opacity: 0;
        transition: opacity .3s;
        font: 1.1em monospace;
        white-space: pre;
        width: max-content;
        pointer-events: none;
        text-align: left !important;
    }

    .rssi-container:hover .rssi-tooltip {
        visibility: visible;
        opacity: 1;
    }

    .button-refresh {
        display: inline-flex;
        align-items: center;
        height: 26px;
        line-height: 24px;
        text-align: center;
        padding: 0 5px;
        border-radius: 4px;
        border: 1px solid #475a68;
        font-weight: bold;
        transition: all 0.2s ease;
    }

    .button-refresh:hover {
        border-color: #0096ff;
        box-shadow: 0 0 10px rgba(0, 150, 255, 0.4);
    }

    .right-arrow {
        color: #ffffff;
        font-size: 0.9em;
        margin: 0 4px;
        animation: right-arrow-glow 3s infinite ease-in-out;
    }

    @keyframes right-arrow-glow {
        0%, 100% {
            color: rgba(255, 255, 255, 0.2);
        }
        50% {
            color: #ffffff;
            text-shadow: 0 0 8px rgba(255, 255, 255, 0.8);
        }
    }

    .refresh-pulse {
        animation: refresh-pulse-blue 1.5s infinite ease-in-out !important;
        pointer-events: none;
    }

    @keyframes refresh-pulse-blue {
        0%, 100% {
            color: #0044cc;
            text-shadow: 0 0 2px #0044cc;
        }
        50% {
            color: #0096ff;
            text-shadow: 0 0 10px #0096ff;
        }
    }

    .pulse-blue {
        color: #00e5ff !important;
        font-weight: bold;
        animation: pulse-blue-glow 2s infinite;
    }

    @keyframes pulse-blue-glow {
        0% { opacity: 1; }
        50% { opacity: 0.5; }
        100% { opacity: 1; }
    }

    .new-device-row {
        background-color: rgba(0, 229, 255, 0.1) !important;
        animation: pulse-blue-glow 2s infinite;
    }

    .button-auto-refresh {
        display: inline-flex;
        align-items: center;
        padding: 0 5px;
        height: 28px;
        border: 0;
        margin-left: -4px;
        border-top-left-radius: 0 !important;
        border-bottom-left-radius: 0 !important;
        border-top-right-radius: 4px;
        border-bottom-right-radius: 4px;
        color: #0096ff;
        font-size: 12px;
        font-weight: bold;
        cursor: pointer !important;
    }

    .button-auto-refresh > span {
        color: #0096ff;
        font-weight: bold;
        pointer-events: none;
        user-select: none;
    }

    .button-auto-refresh:hover,
    .button-auto-refresh.active {
        border-color: #0096ff;
        box-shadow: 0 0 25px rgba(0, 150, 255, 0.6);
        color: #0096ff;
        position: relative;
        z-index: 5;
    }

    .button-auto-refresh.active {
        background: rgba(0, 150, 255, 0.15);
    }

    .button-tables.button-trigger {
        color: #0096ff;
        border: none;
        border-top-right-radius: 0;
        border-bottom-right-radius: 0;
        height: 100%;
        line-height: inherit;
        padding: 0 5px;
    }

    .button-trigger.runtime-off:not(.refresh-pulse) {
        color: white !important;
    }

    .button-tables.button-trigger span {
        color: white !important;
    }

    .button-tables {
        border: 1px solid #475a68;
        color: white;
        padding: 0 12px;
        font-size: 12px;
        border-radius: 4px;
        font-weight: bold;
        height: 28px;
        cursor: pointer !important;
        line-height: 26px;
        transition: all 0.2s ease;
        box-sizing: border-box;
    }

    .button-tables:hover,
    .button-tables.active {
        color: #0096ff;
        border-color: #0096ff;
        box-shadow: 0 0 25px rgba(0, 150, 255, 0.6);
        position: relative;
        z-index: 5;
    }

    .button-tables.active {
        background: rgba(0, 150, 255, 0.15);
    }

    #refresh-option {
        color: #ffffff;
        background: transparent;
        border: none;
        outline: none;
        font-weight: bold;
        cursor: pointer;
        padding: 0;
        margin: 0;
        font-family: inherit;
        font-size: inherit;
    }

    #refresh-option option {
        font-weight: bold;
    }

    #refresh-option:focus {
        outline: none;
        border: none;
    }

    #refresh-countdown {
        color: #0096ff;
        font-weight: bold;
    }

    #themeSelect option,
    #webPadding option,
    #timeSelect option {
        background-color: #000000;
        color: white;
        font-weight: bold;
    }

    #themeSelect:focus,
    #webPadding:focus,
    #timeSelect:focus {
        outline: none;
        box-shadow: none;
    }

    #timeSelect option:disabled {
        color: #0096ff !important;
        font-weight: bold;
    }

    .top-buttons {
        display: flex;
        flex-direction: row;
        flex-wrap: wrap;
        justify-content: center;
        align-items: center;
        gap: 8px;
        width: 100%;
        margin-bottom: 12px;
    }

    .top-buttons > :not(#secondaryButtonRow) {
        display: inline-flex;
    }

    #secondaryButtonRow {
        flex-basis: 100%;
        width: 100%;
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 10px;
    }

    .top-buttons-secondary {
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 10px;
        margin-top: 2px;
        margin-bottom: 8px;
        border-top: none;
        padding-top: 0;
    }

    .top-buttons-secondary .button-row {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        align-items: center;
        gap: 8px;
    }

    /* Active toggle state for both Options buttons */
    #btnOptionsToggle.active {
        background-color: #0055ff;
        border-color: #3377ff;
    }

    ${THEME_CSS}

    .report_table tbody tr:hover td {
        background-color: rgba(0, 123, 255, 0.15) !important;
    }

    table.report_table {
        width: 100%;
        border-collapse: collapse;
    }

    table.report_table .mac-val {}
    table.report_table .ip-val {}

    table.report_table.show-ip .mac-val {
        display: none !important;
    }

    table.report_table.show-ip .ip-val {
        display: inline !important;
    }

    table.report_table.show-mac .mac-val {
        display: inline !important;
    }

    table.report_table.show-mac .ip-val {
        display: none !important;
    }

    table.report_table.show-iface .ssid-val {
        display: none !important;
    }

    table.report_table.show-iface .iface-val {
        display: inline !important;
        color: #64d2ff;
    }

    table.report_table td {
        padding: 6px;
        border-bottom: 1px solid #3d454b;
        vertical-align: middle;
        text-align: center;
    }

    table.report_table tfoot td {
        border-top: 1px solid #475a68;
        padding: 12px 10px !important;
        font-weight: bold;
        color: #fff;
    }

    table.report_table thead th {
        position: sticky;
        top: 0;
        z-index: 10;
        color: #fff;
        padding: 8px;
        text-align: center;
        border-right: 1px solid rgba(255, 255, 255, 0.1);
    }

    table.report_table th:hover {
        color: #000;
        text-shadow: 0 0 10px rgba(0, 229, 255, 0.8);
    }

    table.report_table td:nth-child(7) {
        font-weight: normal;
    }

    .mac-val,
    .ssid-val {
        display: inline;
    }

    .ip-val,
    .iface-val {
        display: none;
    }

    tfoot td {
        text-align: center;
    }

    tfoot td > span:not(:last-child) {
        margin-right: 6px;
    }

    #splitView {
        display: flex;
        flex-direction: column;
        gap: 15px;
        width: 100%;
    }

    #allCol {
        display: none;
        width: 100%;
        align-self: flex-start;
    }

    .router-style {
        color: $MAIN_COLOR;
        font-size: 20px;
        font-weight: bold;
        display: inline-block;
        margin-bottom: 4px;
    }

    @keyframes routerPulse {
        0% { opacity: 1; }
        50% { opacity: 0.4; }
        100% { opacity: 1; }
    }

    .router-style.pulse-active {
        animation: routerPulse 1.5s infinite ease-in-out;
    }

    .cpu-mem-row {
        display: block;
        font-size: 14px;
        color: #f2f2f7;
        margin-top: 11px;
        font-weight: bold;
        white-space: nowrap;
        width: 100%;
        overflow: visible !important;
        text-align: center;
        justify-content: center;
    }

    .cpu-mem-row > span:not(:last-child) {
        margin-right: 1px;
    }

    .uptime-footer-row {
        text-align: center;
        justify-content: center;
        font-size: 14px;
    }

    .stat-cool {
        color: #0096ff !important;
        font-weight: bold;
    }

    .stat-warm {
        color: #ffa500 !important;
        font-weight: bold;
    }

    .stat-hot {
        color: #ff453a !important;
        font-weight: bold;
    }

    .main-color {
        color: $MAIN_COLOR !important;
        font-weight: bold;
    }

    .band-24g {
        color: #0096ff !important;
        font-weight: bold;
    }

    .band-5g {
        color: #30d158 !important;
        font-weight: bold;
    }

    .band-6g {
        color: #bf40bf !important;
        font-weight: bold;
    }

    .hidden-node-number {
        position: absolute;
        width: 0;
        height: 0;
        overflow: hidden;
        opacity: 0;
        pointer-events: none;
    }

    .separator-line {
        margin: 8px -12px;
        width: calc(100% + 24px);
        display: block;
    }

    sup {
        font-size: 0.6em;
        margin-left: 2px;
    }

    .sup-header {
        font-size: 14px;
        font-weight: bold;
        margin-left: 2px;
    }

    .button-refresh:hover select,
    .button-refresh:hover .button-trigger {
        color: #0096ff !important;
    }

    .button-refresh,
    .button-refresh select,
    .button-refresh .button-trigger {
        position: relative;
        display: inline-block;
    }

    .button-refresh:before,
    .button-refresh .button-trigger:before,
    .button-refresh select:before {
        position: absolute;
        height: 28px;
        line-height: 28px;
        padding: 0 15px;
        background: $RT_TOOLTIP;
        color: white;
        font-size: 12px;
        font-weight: bold;
        border: 1.5px solid #0096ff;
        border-radius: 20px;
        box-shadow: 0 0 10px rgba(0, 150, 255, 0.3);
        white-space: nowrap;
        opacity: 0;
        visibility: hidden;
        transition: all 0.3s ease;
        z-index: 100;
        pointer-events: none;
    }

    .button-refresh:after,
    .button-refresh .button-trigger:after,
    .button-refresh select:after {
        content: "";
        position: absolute;
        width: 4px;
        height: 4px;
        background: #0096ff;
        border-radius: 50%;
        opacity: 0;
        visibility: hidden;
        transition: all 0.3s ease;
        z-index: 101;
        pointer-events: none;
    }

    .button-refresh:before {
        content: var(--avg-text, "Avg: calculating...");
        left: -70px;
        bottom: 185%;
        background: $RT_TOOLTIP;
    }

    .button-refresh .button-trigger:before,
    .button-refresh select:before {
        content: var(--highlow-text, "High: 0s   Low: 0s");
        left: -70px;
        top: 185%;
        background: $RT_TOOLTIP;
    }

    .button-refresh:after {
        left: 15px;
        bottom: 130%;
        box-shadow: -12px -12px 0 1.5px #0096ff;
    }

    .button-refresh .button-trigger:after,
    .button-refresh select:after {
        left: 11px;
        top: 130%;
        box-shadow: -12px 12px 0 1.5px #0096ff;
    }

    .button-refresh:has(.button-trigger:hover):before {
        opacity: 1;
        visibility: visible;
        bottom: 190%;
    }

    .button-refresh:has(.button-trigger:hover):after {
        opacity: 1;
        visibility: visible;
    }

    .button-refresh:has(.button-trigger:hover) .button-trigger:before {
        opacity: 1;
        visibility: visible;
        top: 190%;
    }

    .button-refresh:has(.button-trigger:hover) .button-trigger:after {
        opacity: 1;
        visibility: visible;
    }

    .button-refresh .button-trigger:not([style*="--highlow-text"]):before,
    .button-refresh .button-trigger:not([style*="--highlow-text"]):after {
        display: none !important;
    }

    .button-refresh:not([style*="--avg-text"]):before,
    .button-refresh:not([style*="--avg-text"]):after {
        display: block !important;
        visibility: hidden !important;
        opacity: 0 !important;
        content: "" !important;
    }

    .footer-link {
        color: #b0b0b0;
        text-decoration: none;
        transition: color 0.2s ease, text-shadow 0.2s ease;
    }

    .footer-link:hover,
    .footer-link:focus,
    .footer-link:active {
        color: #3377ff;
        text-shadow: 0 0 5px rgba(51, 119, 255, 0.4);
    }

    body.wr-wide-mode {
        overflow: hidden !important;
    }

    body.wr-wide-mode #wifiReportContainer {
        position: fixed !important;
        inset: 0 !important;
        z-index: 9000 !important;
        width: 100vw !important;
        height: 100vh !important;
        max-width: none !important;
        margin: 0 !important;
        padding: 4px 18px 24px 18px !important;
        box-sizing: border-box !important;
        overflow: auto !important;
        background: rgba(0, 0, 0, 0.98);
    }

    body.wr-wide-mode #wifiReportContainer .grid-container,
    body.wr-wide-mode #wifiReportContainer #splitView,
    body.wr-wide-mode #wifiReportContainer #allCol {
        width: 100% !important;
        max-width: none !important;
    }

    body.wr-wide-mode #wifiReportContainer table.report_table {
        min-width: 900px;
    }

    body.wr-wide-mode #wifiReportContainer table.report_table tbody td {
        font-size: 13px;
    }

    body.wr-wide-mode #wifiReportContainer table.report_table thead th {
        font-size: 13px;
    }

    body.wr-wide-mode #wifiReportContainer .router-style {
        font-size: 22px;
    }

    body.wr-wide-mode #btnWide {
        color: #0096ff;
        border-color: #0096ff;
        box-shadow: 0 0 25px rgba(0, 150, 255, 0.6);
        background: rgba(0, 150, 255, 0.15);
    }

    body.wr-wide-mode table.report_table th:nth-child(1) { min-width: 100px; }
    body.wr-wide-mode table.report_table th:nth-child(2) { min-width: 100px; }
    body.wr-wide-mode table.report_table th:nth-child(3) { min-width: 75px; }
    body.wr-wide-mode table.report_table th:nth-child(4) { min-width: 75px; }
    body.wr-wide-mode table.report_table th:nth-child(5) { min-width: 75px; }
    body.wr-wide-mode table.report_table th:nth-child(6) { min-width: 75px; }
    body.wr-wide-mode table.report_table th:nth-child(7) { min-width: 75px; }

    .popout-overlay {
        display: none;
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0, 0, 0, 0.4);
        z-index: 9999;
        align-items: center;
        justify-content: center;
        backdrop-filter: blur(8px);
    }

    .popout-content {
        background: rgba(0, 0, 0, 0.2);
        width: fit-content;
        max-width: 98vw;
        max-height: 95vh;
        margin: auto;
        padding: 12px;
        box-sizing: border-box;
        border-radius: 15px;
        border: 1px solid rgba(0, 150, 255, 0.4);
        position: relative;
        overflow-y: auto;
        box-shadow: 0 0 40px rgba(0, 0, 0, 0.6);
        backdrop-filter: blur(20px);
        overflow-x: hidden !important;
    }

    .popout-close-x {
        position: absolute;
        top: 8px;
        right: 20px;
        color: #fff;
        font-size: 30px;
        font-weight: bold;
    }

    .popout-grid {
        display: flex;
        width: 100%;
        gap: 10px;
        margin-top: 2px;
        align-items: flex-start;
        justify-content: center;
    }

    .popout-grid > .report-column,
    .popout-grid > .popout-main-wrapper {
        flex: 1 1 0;
        min-width: 0;
        max-width: none;
        overflow-x: auto !important;
        -webkit-overflow-scrolling: touch;
    }

    .popout-main-wrapper {
        display: flex;
        flex-direction: column;
    }

    .popout-main-wrapper > .report-column {
        flex: none !important;
        width: 100% !important;
        max-width: 100% !important;
        box-sizing: border-box;
    }

    #popoutModal .separator-line {
        margin: 8px -12px;
        display: block;
        width: calc(100% + 24px);
    }

    #popoutModal table.report_table tbody td {
        white-space: nowrap;
        height: 25px !important;
        line-height: 25px !important;
        padding: 0 4px !important;
    }

    #popoutModal table.report_table tbody td:not([style*="font-weight: bold"]) {
        font-size: 12px !important;
        font-weight: normal !important;
    }

    #popoutModal table.report_table tbody td[style*="font-weight: bold"] {
        font-size: 12px !important;
    }

    #popoutModal table.report_table tbody td:nth-child(7) {
        font-weight: normal !important;
    }

    #popoutModal table.report_table thead th {
        font-size: 12px !important;
        font-weight: bold !important;
        white-space: nowrap;
        vertical-align: middle !important;
        height: 32px !important;
        padding: 0 4px !important;
    }

    #popoutModal .report-column .section-header .cpu-mem-row {
        margin-top: -2px !important;
        margin-bottom: -2px !important;
        display: block !important;
    }

    #popoutModal .report-column .section-header .cpu-mem-row span {
        font-size: 14px !important;
        font-weight: bold !important;
    }

    #popoutModal .report-column div:last-child,
    #popoutModal .table-footer,
    #popoutModal tfoot td {
        font-size: 14px !important;
        font-weight: bold !important;
        line-height: normal !important;
        padding-top: 12px !important;
        padding-bottom: 12px !important;
        background: transparent !important;
        white-space: nowrap !important;
    }

    #popoutModal .rssi-container {
        position: relative !important;
    }

    #popoutModal .rssi-tooltip {
        position: absolute !important;
        bottom: 100% !important;
        left: 50% !important;
        top: auto !important;
        right: auto !important;
        transform: translateX(-50%) !important;
        margin-bottom: 6px !important;
        z-index: 999999 !important;
    }

    #popoutModal,
    #popoutModal * {
        cursor: pointer !important;
        -webkit-tap-highlight-color: transparent !important;
    }

    #popoutModal #popMainTable,
    #popoutModal #popNodeTable {
        min-width: 0 !important;
        width: 100% !important;
        table-layout: fixed !important;
    }
    #popoutModal :is(#popMainTable, #popNodeTable) :is(th, td):nth-child(1) { width: 25% !important; } /* HOSTNAME */
    #popoutModal :is(#popMainTable, #popNodeTable) :is(th, td):nth-child(2) { width: 18% !important; } /* IP ADDRESS */
    #popoutModal :is(#popMainTable, #popNodeTable) :is(th, td):nth-child(3) { width: 12% !important; } /* RSSI */
    #popoutModal :is(#popMainTable, #popNodeTable) :is(th, td):nth-child(4) { width: 12% !important; } /* RX/TX */
    #popoutModal :is(#popMainTable, #popNodeTable) :is(th, td):nth-child(5) { width: 13% !important; } /* SSID */
    #popoutModal :is(#popMainTable, #popNodeTable) :is(th, td):nth-child(6) { width: 10% !important; } /* BAND */
    #popoutModal :is(#popMainTable, #popNodeTable) :is(th, td):nth-child(7) { width: 10% !important; } /* Uptime */

    @media (min-width: 992px) {
        #popoutModal .separator-line {
            min-width: 815px;
        }
        #popoutModal table.report_table {
            min-width: 815px !important;
        }
        @media (orientation: landscape) {
            .popout-grid > .report-column::-webkit-scrollbar,
            .popout-grid > .popout-main-wrapper::-webkit-scrollbar {
                display: none !important;
                width: 0 !important;
                height: 0 !important;
            }
            .popout-grid > .report-column,
            .popout-grid > .popout-main-wrapper {
                -ms-overflow-style: none;
                scrollbar-width: none;
            }
        }
        @media (orientation: portrait) {
            #popoutModal table.report_table {
                width: max-content !important;
            }
            .popout-grid .report-column {
                scrollbar-width: auto !important;
                -ms-overflow-style: auto !important;
            }
        }
    }

    @media (max-width: 991px) {
        .popout-grid > .report-column,
        .popout-grid > .popout-main-wrapper {
            display: block !important;
        }
        #popoutModal table.report_table {
            min-width: 100% !important;
            width: max-content !important;
            display: block !important;
        }
        #popoutModal .separator-line {
            min-width: max-content !important;
            width: calc(100% + 24px) !important;
            display: inline-block !important;
        }
    }
</style>
</head>
<body onload="initial();">
    <div id="TopBanner"></div>
    <div id="Loading" class="popup_bg"></div>
    <table class="content" align="center" cellpadding="0" cellspacing="0">
        <tr>
            <td width="17">&nbsp;</td>
            <td valign="top" width="202"><div id="mainMenu"></div><div id="subMenu"></div></td>
            <td valign="top">
                <div id="tabMenu" class="submenuBlock"></div>
                <div id="wifiReportContainer">
                    <div class="top-header">
                        <div class="header-wrap">
                            <div class="header-tooltip">
                                <h1 class="header-title wr-cyber-header">
                                    <span class="wr-cyber-text">WIRELESS REPORT</span>
                                </h1>
                                <span class="header-box">$HEADER_TEXT</span>
                            </div>
                        </div>
                        <span id="liveClock" class="live-time"></span>
                        <div class="total-count">Total Wireless Devices: <span id="wr-grand-total" class="count-highlight">0</span></div>
                        <div class="top-buttons">
                            <div class="button-refresh">
                                <button class="button-trigger button-tables" onclick="triggerRefresh()">Refresh</button>
                                <div class="button-auto-refresh">
                                    <span>Auto:</span>
                                    <select id="refresh-option">
                                        <option value="0">Off</option>
                                        <option value="30">30s</option>
                                        <option value="60">1m</option>
                                        <option value="120">2m</option>
                                        <option value="300">5m</option>
                                        <option value="600">10m</option>
                                        <option value="1200">20m</option>
                                        <option value="1800">30m</option>
                                    </select>
                                    <span id="refresh-countdown"></span>
                                </div>
                            </div>
                            <button id="btnSplit" class="button-tables active" onclick="switchTab('split')">Split View</button>
                            <button id="btnAll" class="button-tables" onclick="switchTab('all')">All View</button>
                            <button id="btnWide" class="button-tables" onclick="toggleWideView()">Wide ⤢</button>
                            <button id="btnFull" class="button-tables" onclick="toggleFullView()">Full ⛶</button>
                            <div class="update-tooltip">
                                <button id="wrApiUpdateBtn" class="button-tables $UPDATE_TITLE" onclick="triggerUpdate(this)">Check for Update</button>
                                <span class="update-box">$HOVER_TEXT</span>
                            </div>
                            <button id="btnOptionsToggle" class="button-tables" onclick="toggleOptionsRow()">⚙</button>
                            </div>
                            <div id="secondaryButtonRow" class="top-buttons-secondary" style="display: none;">
                                <div class="button-row">
                                    <button class="button-tables" onclick="runtimeTrackingweb(this)">$RN_LABEL</button>
                                    <button class="button-tables" onclick="wirelessBackhaul(this)">$BH_LABEL</button>
                                    <button class="button-tables" onclick="rssiHistory(this)">$RS_LABEL</button>
                                    <button class="button-tables" onclick="uptimePulse(this)">$UT_LABEL</button>
                                    <button class="button-tables" onclick="openPopout()">Popout View ◫</button> <br>
                                </div>
                                <div class="button-row">
                                    <button class="button-tables" data-status="$HN_STATUS" onclick="hostColor(this)">Hostname</button>
                                    <select id="webPadding" onchange="ipPadding()" class="button-tables" data-status="$IP_STATUS">
                                        <option selected disabled hidden>IP Padding</option>
                                        <option value="1">Disabled</option>
                                        <option value="2">Last Octet</option>
                                        <option value="3">Last 2 Octets</option>
                                    </select>
                                    <select id="timeSelect" onchange="timeDate()" class="button-tables">
                                        <option selected disabled hidden>Set Date & Time</option>
                                        <option disabled>──── Military ────</option>
                                        <option value="1" id="optUSA"></option>
                                        <option value="2" id="optINTL"></option>
                                        <option value="3" id="optISO"></option>
                                        <option disabled>── 12HR AM/PM ──</option>
                                        <option value="4" id="optUSA1"></option>
                                        <option value="5" id="optINTL1"></option>
                                        <option value="6" id="optISO1"></option>
                                    </select>
                                    <select id="themeSelect" onchange="webThemes()" class="button-tables" data-status="$TH_STATUS">
                                        <option selected disabled hidden>Themes</option>
                                        <option value="1">Original</option>
                                        <option value="2">Darkmode</option>
                                        <option value="3">AsusUI</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    <div class="grid-container">
                        <div id="splitView">
                            <div id="mainCol" class="report-column">
                                <div class="section-header">
                                    <span id='wr-main-name' class='router-style pulse-active'>Loading Main Router Devices...</span><br>
                                    Updated: <span class="wr-updated-time">--</span>
                                    <hr class="separator-line">
                                    <div class="cpu-mem-row">
                                        CPU: <span id='wr-main-cpu' class='stat-cool'>--</span>
                                        Memory: <span id='wr-main-memory' class='stat-cool'>--</span>
                                        Devices: <span id='wr-main-count' class='main-color'>--</span>
                                    </div>
                                </div>
                                <table id="mainTable" class="report_table">
                                    <thead><tr>
                                        <th onclick="sortTable(0, 'mainTable')">HOSTNAME</th>
                                        <th onclick="toggleCols('mainTable', 'show-ip', this, 'MAC ADDRESS', 'IP ADDRESS')">IP ADDRESS</th>
                                        <th onclick="sortTable(2, 'mainTable')">RSSI</th>
                                        <th onclick="sortTable(3, 'mainTable')">RX/TX</th>
                                        <th onclick="toggleCols('mainTable', 'show-iface', this, 'SSID', 'IFACE')">SSID</th>
                                        <th onclick="sortTable(5, 'mainTable')">BAND</th>
                                        <th onclick="sortTable(6, 'mainTable')">UPTIME</th>
                                    </tr></thead>
                                    <tbody></tbody>
                                    <tfoot>
                                        <tr>
                                            <td colspan="7" class="uptime-footer-row">
                                                Uptime: <span id='wr-main-uptime' class='main-color'>--</span>
                                                Reboot: <span id='wr-main-reboot' class='main-color'>--</span>
                                                <span id='wr-main-footer' style='display: block; margin-top: 4px; \
                                                color: white;'>Controller telemetry pending...</span>
                                            </td>
                                        </tr>
                                    </tfoot>
                                </table>
                            </div>
                            <div class="rssi-quality-bar">
                                <div class='rssi-quality-box rssi-excl'>Excellent: <span style='background:#30d158;' class='rssi-font wr-rssi-excellent'>0</span></div>
                                <div class='rssi-quality-box rssi-good'>Good: <span style='background:#64d2ff;' class='rssi-font wr-rssi-good'>0</span></div>
                                <div class='rssi-quality-box rssi-fair'>Fair: <span style='background:#ffd60a;' class='rssi-font wr-rssi-fair'>0</span></div>
                                <div class='rssi-quality-box rssi-poor'>Poor: <span style='background:#ff453a;' class='rssi-font wr-rssi-poor'>0</span></div>
                            </div>
                            <div id="nodeCol" class="report-column">
                                <div class="section-header">
                                    <span id='wr-node-names' class='router-style pulse-active'>Loading AiMesh Node Devices...</span><br>
                                    Updated: <span class="wr-updated-time">--</span>
                                    <hr class="separator-line">
                                    <div class="cpu-mem-row">
                                        CPU: <span id='wr-node-cpu' class='stat-cool'>--</span>
                                        Memory: <span id='wr-node-memory' class='stat-cool'>--</span>
                                        Devices: <span id='wr-node-count' class='stat-cool'>--</span>
                                    </div>
                                </div>
                                <table id="nodeTable" class="report_table">
                                    <thead><tr>
                                        <th onclick="sortTable(0, 'nodeTable')">HOSTNAME</th>
                                        <th onclick="toggleCols('nodeTable', 'show-ip', this, 'MAC ADDRESS', 'IP ADDRESS')">IP ADDRESS</th>
                                        <th onclick="sortTable(2, 'nodeTable')">RSSI</th>
                                        <th onclick="sortTable(3, 'nodeTable')">RX/TX</th>
                                        <th onclick="toggleCols('nodeTable', 'show-iface', this, 'SSID', 'IFACE')">SSID</th>
                                        <th onclick="sortTable(5, 'nodeTable')">BAND</th>
                                        <th onclick="sortTable(6, 'nodeTable')">UPTIME</th>
                                    </tr></thead>
                                    <tbody></tbody>
                                    <tfoot>
                                        <tr>
                                            <td colspan="7" class="uptime-footer-row">
                                                <span id='wr-node-footer'>Controller telemetry pending...</span>
                                            </td>
                                        </tr>
                                    </tfoot>
                                </table>
                            </div>
                             <div style="display: flex; justify-content: center; gap: clamp(24px, 12vw, 200px); flex-wrap: wrap; font-size: 12px; align-items: center; margin-top: -8px;">
                                <a href="https://github.com/JB1366/Wireless_Report" target="_blank" rel="noopener noreferrer" class="footer-link">Github Repository</a>
                                <a href="https://www.paypal.com/paypalme/JB1366" target="_blank" rel="noopener noreferrer" class="footer-link">Support Wireless Report</a>
                                <a href="https://www.snbforums.com/threads/97849/latest" target="_blank" rel="noopener noreferrer" class="footer-link">Wireless Report Forum</a>
                            </div>
                        </div>
                        <div id="allCol" class="report-column">
                            <div class="section-header">
                                <span id='wr-all-names' class='router-style pulse-active'>Loading All Devices...</span><br>
                                Updated: <span class="wr-updated-time">--</span>
                                <hr class="separator-line">
                                <div class="cpu-mem-row">
                                    CPU: <span id='wr-all-cpu' class='stat-cool'>--</span>
                                    Memory: <span id='wr-all-memory' class='stat-cool'>--</span>
                                    Devices: <span id='wr-all-count' class='stat-cool'>--</span>
                                </div>
                            </div>
                            <table id="allTable" class="report_table">
                                <thead><tr>
                                    <th onclick="sortTable(0, 'allTable')">HOSTNAME</th>
                                    <th onclick="toggleCols('allTable', 'show-ip', this, 'MAC ADDRESS', 'IP ADDRESS')">IP ADDRESS</th>
                                    <th onclick="sortTable(2, 'allTable')">RSSI</th>
                                    <th onclick="sortTable(3, 'allTable')">RX/TX</th>
                                    <th onclick="toggleCols('allTable', 'show-iface', this, 'SSID', 'IFACE')">SSID</th>
                                    <th onclick="sortTable(5, 'allTable')">BAND</th>
                                    <th onclick="sortTable(6, 'allTable')">UPTIME</th>
                                </tr></thead>
                                <tbody></tbody>
                                <tfoot>
                                    <tr>
                                        <td colspan="7" class="uptime-footer-row">
                                            <span id='wr-all-footer'>Controller telemetry pending...</span>
                                        </td>
                                    </tr>
                                </tfoot>
                            </table>
                        </div>
                        <div id="allDevicesQualityBar" class="rssi-quality-bar">
                            <div class='rssi-quality-box rssi-excl'>Excellent: <span style='background:#30d158;' class='rssi-font wr-rssi-excellent'>0</span></div>
                            <div class='rssi-quality-box rssi-good'>Good: <span style='background:#64d2ff;' class='rssi-font wr-rssi-good'>0</span></div>
                            <div class='rssi-quality-box rssi-fair'>Fair: <span style='background:#ffd60a;' class='rssi-font wr-rssi-fair'>0</span></div>
                            <div class='rssi-quality-box rssi-poor'>Poor: <span style='background:#ff453a;' class='rssi-font wr-rssi-poor'>0</span></div>
                        </div>
                    </div>
                </div>
            </td>
        </tr>
    </table>
    <div id="footer"></div>
    <div id="popoutModal" class="popout-overlay" onclick="closePopout()">
        <div class="popout-content" onclick="event.stopPropagation()">
            <div style="height: 40px; position: relative;">
                <span class="popout-close-x" onclick="closePopout()">&times;</span>
            </div>
            <div id="popoutBody" class="popout-grid"></div>
        </div>
    </div>
<script>
var WR_CUSTOM_NODE_NAMES = {};
$NODE_NICK_JS
var WR_NODE_COLOR_BY_IP = {};
$NODE_COLOR_JS

var WR_CONFIG = {
    backHaul: Number("${BACKHAUL:-0}") || 0,
    hostColor: Number("${HOST_COLOR:-0}") || 0,
    ipPad: Number("${IPPAD:-1}") || 0,
    liveClockshowDay: Number("${SHOW_DAY:-1}") || 0,
    mainColor: "$MAIN_COLOR",
    mainNick: "${MAIN_NICK:-}",
    meshNodes: "${AIMESH_NODES:-}",
    nodeColors: String("$NODE_COLORS").trim().split(/\s+/).filter(Boolean),
    pulseMins: Number("${PULSE_MINS:-15}") || 15,
    reportUnit: String("${REPORT_UNIT:-USA}"),
    rssiHistory: Number("${RS_HIST:-0}") || 0,
    rssiHistoryDate: Number("${RS_HIST_DATE:-0}") || 0,
    rssiHistoryEntries: Number("${RS_HIST_ENTRIES:-5}") || 5,
    runtimeLog: Number("${RTIME_LOG:-0}") || 0,
    runtimeTracking: Number("${RTIME:-1}") || 0,
    updateState: String("${STATE:-UP_TO_DATE}")
};

var WR_PAGE_GENERATION = "$WR_GENERATION";
var WR_LIVE_WATCH_TIMER = null;
var WR_LIVE_WATCH_START_TIMER = null;
var WR_LIVE_CHECKING = false;
var WR_LIVE_RELOADING = false;

function wrNavigateToFreshGeneration(generation) {
    if (WR_LIVE_RELOADING) return;
    WR_LIVE_RELOADING = true;
    try {
        var url = new URL(window.location.href);
        url.searchParams.set('wr_live', String(generation));
        console.info('Wireless Report: applying WebUI generation ' + generation);
        window.location.replace(url.toString());
    } catch (e) {
        window.location.href = window.location.pathname + '?wr_live=' + encodeURIComponent(String(generation));
    }
}

async function wrCheckLiveGeneration() {
    if (WR_LIVE_CHECKING || WR_LIVE_RELOADING) return;
    WR_LIVE_CHECKING = true;
    try {
        var state = await wrAppGet('nvram_get(wirelessreport_gen);');
        var generation = String((state && state.wirelessreport_gen) || '');
        if (generation && generation !== String(WR_PAGE_GENERATION)) {
            wrNavigateToFreshGeneration(generation);
        }
    } catch (_) {
        // Ignore transient/session errors; normal report refresh handles them.
    } finally {
        WR_LIVE_CHECKING = false;
    }
}

function wrStopLiveReloadWatcher() {
    if (WR_LIVE_WATCH_START_TIMER) {
        clearTimeout(WR_LIVE_WATCH_START_TIMER);
        WR_LIVE_WATCH_START_TIMER = null;
    }
    if (WR_LIVE_WATCH_TIMER) {
        clearInterval(WR_LIVE_WATCH_TIMER);
        WR_LIVE_WATCH_TIMER = null;
    }
}

function wrStartLiveReloadWatcher() {
    if (document.hidden || WR_LIVE_WATCH_TIMER || WR_LIVE_WATCH_START_TIMER) return;
    WR_LIVE_WATCH_START_TIMER = setTimeout(function() {
        WR_LIVE_WATCH_START_TIMER = null;
        if (!document.hidden) wrCheckLiveGeneration();
    }, 750);
    WR_LIVE_WATCH_TIMER = setInterval(function() {
        if (!document.hidden) wrCheckLiveGeneration();
    }, 2000);
}

function wrHandleVisibilityChange() {
    if (document.hidden) {
        wrStopLiveReloadWatcher();
        return;
    }

    // Catch an update immediately after returning to the tab, then resume the
    // normal foreground watcher. The in-flight guard prevents duplicate CGI
    // requests if a previous check is still completing.
    wrCheckLiveGeneration();
    wrStartLiveReloadWatcher();
    // Correct drift and pick up a timezone/DST change after a suspended tab.
    wrRefreshRouterClock();
}

document.addEventListener('visibilitychange', wrHandleVisibilityChange);

function wrRemoveLiveCacheBuster() {
    try {
        var url = new URL(window.location.href);
        if (!url.searchParams.has('wr_live')) return;
        url.searchParams.delete('wr_live');
        window.history.replaceState(null, document.title, url.pathname + url.search + url.hash);
    } catch (_) {}
}

// All displayed clock times are sourced from the ASUS controller, never from
// the visitor's browser clock or timezone. uptime() includes the current router
// wall time, UTC offset and seconds since boot. performance.now() is only used
// to advance that trusted sample between refreshes.
var WR_ROUTER_CLOCK = null;
var WR_ROUTER_CLOCK_FETCHING = false;
var WR_LAST_REFRESH_MARK = null;

function wrMonotonicTime() {
    return (window.performance && performance.now) ? performance.now() : Date.now();
}

function wrParseRouterClock(value) {
    // ASUS example: "Sun, 15 Nov 2026 21:24:05 -0500(12345 secs since boot)".
    // Parse the numeric offset rather than Date.parse() or client time settings;
    // this is compatible with browsers in different timezones and iOS Safari.
    var match = String(value || '').match(/(?:^|\s)(\d{1,2})\s+(Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)\s+(\d{4})\s+(\d{2}):(\d{2}):(\d{2})\s+([+-])(\d{2})(\d{2})(?=\s|\(|$)/i);
    if (!match) return null;
    var month = ['jan','feb','mar','apr','may','jun','jul','aug','sep','oct','nov','dec'].indexOf(match[2].toLowerCase());
    var day = Number(match[1]), year = Number(match[3]);
    var hour = Number(match[4]), minute = Number(match[5]), second = Number(match[6]);
    var zoneHour = Number(match[8]), zoneMinute = Number(match[9]);
    if (month < 0 || year < 1970 || hour > 23 || minute > 59 || second > 59 ||
        zoneHour > 14 || zoneMinute > 59 || (zoneHour === 14 && zoneMinute !== 0)) return null;
    var calendar = new Date(Date.UTC(year, month, day, hour, minute, second));
    if (calendar.getUTCFullYear() !== year || calendar.getUTCMonth() !== month ||
        calendar.getUTCDate() !== day) return null;
    var offsetMinutes = (zoneHour * 60 + zoneMinute) * (match[7] === '-' ? -1 : 1);
    return { epochMs: calendar.getTime() - offsetMinutes * 60000, offsetMinutes: offsetMinutes };
}

function wrSetRouterClock(value, receivedMark) {
    var parsed = wrParseRouterClock(value);
    if (!parsed) return false;
    var uptimeSeconds = wrParseUptime(value);
    // Anchoring to monotonic elapsed time avoids browser clock changes.
    WR_ROUTER_CLOCK = {
        epochMs: parsed.epochMs,
        offsetMinutes: parsed.offsetMinutes,
        receivedMark: receivedMark === undefined ? wrMonotonicTime() : receivedMark,
        bootEpochMs: Number.isFinite(uptimeSeconds) && uptimeSeconds >= 0
            ? parsed.epochMs - uptimeSeconds * 1000 : null
    };
    wrUpdateDisplayedTimes();
    return true;
}

function wrRouterTimeAt(mark) {
    if (!WR_ROUTER_CLOCK || !Number.isFinite(mark)) return null;
    return new Date(WR_ROUTER_CLOCK.epochMs + mark - WR_ROUTER_CLOCK.receivedMark);
}

function wrCurrentRouterTime() { return wrRouterTimeAt(wrMonotonicTime()); }

function wrDateParts(date, offsetOverride) {
    if (!date || !Number.isFinite(date.getTime()) || !WR_ROUTER_CLOCK) return null;
    var offsetMinutes = Number.isFinite(offsetOverride) ? offsetOverride : WR_ROUTER_CLOCK.offsetMinutes;
    // UTC accessors prevent the viewing browser's timezone from changing any
    // of the displayed calendar fields (including weekdays and 12h formats).
    var d = new Date(date.getTime() + offsetMinutes * 60000);
    return {
        year: d.getUTCFullYear(), month: d.getUTCMonth(), day: d.getUTCDate(),
        weekDay: d.getUTCDay(), hours: d.getUTCHours(),
        minutes: d.getUTCMinutes(), seconds: d.getUTCSeconds()
    };
}

function formatDateTimeStamp(d, includeSeconds, forceUnit, offsetOverride) {
    const p = wrDateParts(d, offsetOverride);
    if (!p) return '--';
    const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    const month = months[p.month];
    const unit = forceUnit || (WR_CONFIG && WR_CONFIG.reportUnit) || 'USA';
    const is12Hour = unit.endsWith('1');
    let hours = p.hours;
    let ampm = '';
    if (is12Hour) {
        ampm = hours >= 12 ? ' PM' : ' AM';
        hours = hours % 12 || 12;
    }
    const h = String(hours).padStart(is12Hour ? 1 : 2, '0');
    const m = String(p.minutes).padStart(2, '0');
    const sec = String(p.seconds).padStart(2, '0');
    const t = h + ':' + m + (includeSeconds ? ':' + sec : '') + ampm;

    if (unit.startsWith('ISO')) {
        return p.year + '-' + String(p.month + 1).padStart(2,'0') + '-' + String(p.day).padStart(2,'0') + ' ' + t;
    }
    if (unit.startsWith('INTL')) return p.day + '-' + month + ' ' + t;
    return month + '-' + p.day + ' ' + t;
}

function updateTimeSelectOptions() {
    const now = wrCurrentRouterTime();
    const map = {
        optUSA: 'USA', optINTL: 'INTL', optISO: 'ISO',
        optUSA1: 'USA1', optINTL1: 'INTL1', optISO1: 'ISO1'
    };
    for (const id in map) {
        const el = document.getElementById(id);
        if (el) el.text = formatDateTimeStamp(now, true, map[id]);
    }
}

function updateLiveClock() {
    const el = document.getElementById('liveClock');
    if (!el) return;
    const now = wrCurrentRouterTime();
    if (!now) {
        el.textContent = 'Router time unavailable';
        return;
    }
    let timeStr = formatDateTimeStamp(now, true);
    if (WR_CONFIG.liveClockshowDay === 1) {
        const days = ['Sunday','Monday','Tuesday','Wednesday','Thursday','Friday','Saturday'];
        timeStr = days[wrDateParts(now).weekDay] + ', ' + timeStr;
    }
    el.textContent = timeStr;
}

function wrRenderRefreshTimes() {
    if (WR_LAST_REFRESH_MARK === null) return;
    const formattedTime = formatDateTimeStamp(wrRouterTimeAt(WR_LAST_REFRESH_MARK), true);
    document.querySelectorAll('.wr-updated-time').forEach(function(el) {
        el.textContent = formattedTime;
    });
    window._lastFormattedTime = formattedTime;

    // Use the actual seconds-since-boot field of the same controller uptime()
    // response, rather than subtracting a rounded uptime display from a browser
    // timestamp. The epoch is supplied by the router clock sample.
    const bootEl = document.getElementById('wr-main-reboot');
    if (bootEl) {
        const bootMs = WR_ROUTER_CLOCK && WR_ROUTER_CLOCK.bootEpochMs;
        bootEl.textContent = Number.isFinite(bootMs)
            ? formatDateTimeStamp(new Date(bootMs), false) : '--';
    }
}

function wrUpdateDisplayedTimes() {
    updateTimeSelectOptions();
    updateLiveClock();
    wrRenderRefreshTimes();
}

async function wrRefreshRouterClock() {
    if (WR_ROUTER_CLOCK_FETCHING || isRefreshing || document.hidden) return;
    WR_ROUTER_CLOCK_FETCHING = true;
    try {
        var response = await wrAppGet('uptime();');
        if (!wrSetRouterClock(response && response.uptime, wrMonotonicTime())) {
            console.warn('Wireless Report: uptime() did not contain a supported router time and UTC offset.');
        }
    } catch (err) {
        console.warn('Wireless Report: router clock synchronization failed', err);
    } finally {
        WR_ROUTER_CLOCK_FETCHING = false;
    }
}

// Even when Auto Refresh is Off, periodically resynchronize for router NTP
// corrections and daylight-saving changes. Revalidate after tab visibility.
setInterval(updateTimeSelectOptions, 1000);
setInterval(updateLiveClock, 1000);
setInterval(wrRefreshRouterClock, 60000);
wrUpdateDisplayedTimes();

function update_time() {
    WR_LAST_REFRESH_MARK = wrMonotonicTime();
    wrRenderRefreshTimes();
}

var WR_STA_COLUMNS = [
    'data_time', 'node_type', 'node_ip', 'node_mac', 'sta_mac',
    'sta_band', 'sta_rssi', 'sta_active', 'sta_tx', 'sta_rx',
    'sta_tbyte', 'sta_rbyte', 'conn_time', 'tx_mcs', 'rx_mcs',
    'tx_nss', 'rx_nss', 'bw', 'conn_if', 'conn_if_idx', 'conn_if_vidx'
];

function wrNormMac(mac) {
    return String(mac || '').split(String.fromCharCode(92)).join('').trim().toUpperCase();
}

function wrIsMac(mac) {
    return /^[0-9A-F]{2}(?::[0-9A-F]{2}){5}$/.test(wrNormMac(mac));
}

function wrEscape(value) {
    return String(value == null ? '' : value)
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;')
        .replace(/'/g, '&#39;');
}

function wrNumber(value) {
    if (value === undefined || value === null || String(value).trim() === '') return null;
    var n = Number(value);
    return Number.isFinite(n) ? n : null;
}

function wrFirst(obj, keys) {
    for (var i = 0; i < keys.length; i++) {
        if (obj && obj[keys[i]] !== undefined && obj[keys[i]] !== null && obj[keys[i]] !== '') {
            return obj[keys[i]];
        }
    }
    return '';
}

function wrNodeColor(index, node) {
    // Shell color choices are tied to the IP-sorted node inventory. ASUS'
    // get_cfg_clientlist() does not guarantee that same order, so resolve the
    // configured color by node IP first. Positional lookup remains a fallback
    // for older/generated pages without the keyed map.
    var ip = String(wrFirst(node, ['ip', 'ip_addr', 'ipAddr']) || '').trim();
    if (ip && WR_NODE_COLOR_BY_IP[ip]) return WR_NODE_COLOR_BY_IP[ip];
    if (!WR_CONFIG.nodeColors.length) return '#30d158';
    return WR_CONFIG.nodeColors[index % WR_CONFIG.nodeColors.length] || '#30d158';
}

function wrIpSort(ip) {
    var parts = String(ip || '').split('.');
    if (parts.length !== 4) return '999999999999';
    return parts.map(function(p) {
        var n = parseInt(p, 10);
        return Number.isFinite(n) ? String(n).padStart(3, '0') : '999';
    }).join('');
}

function wrDisplayIp(ip) {
    var parts = String(ip || '').split('.');
    if (parts.length !== 4 || WR_CONFIG.ipPad === 0) return String(ip || '');
    if (WR_CONFIG.ipPad === 1) {
        parts[3] = String(parseInt(parts[3], 10)).padStart(3, '0');
    } else if (WR_CONFIG.ipPad === 2) {
        parts[2] = String(parseInt(parts[2], 10)).padStart(3, '0');
        parts[3] = String(parseInt(parts[3], 10)).padStart(3, '0');
    }
    return parts.join('.');
}

function wrFormatSeconds(value) {
    var sec = wrNumber(value);
    if (!Number.isFinite(sec) || sec < 0) return "<span data-sort='0'>---</span>";
    var d = Math.floor(sec / 86400);
    var h = Math.floor((sec % 86400) / 3600);
    var m = Math.floor((sec % 3600) / 60);
    var text = d > 0
        ? String(d).padStart(2, '0') + 'd ' + String(h).padStart(2, '0') + 'h'
        : h > 0
            ? String(h).padStart(2, '0') + 'h ' + String(m).padStart(2, '0') + 'm'
            : '00h ' + String(m).padStart(2, '0') + 'm';
    var pulse = WR_CONFIG.pulseMins > 0 && sec < WR_CONFIG.pulseMins * 60 ? 'pulse-blue' : '';
    return "<span class='" + pulse + "' data-sort='" + Math.floor(sec) + "'>" + text + "</span>";
}

function wrFormatConnection(value) {
    if (value !== undefined && value !== null && String(value).trim() !== '') {
        var strVal = String(value).trim();
        // Check if it's a colon-separated time format like HH:MM:SS or MM:SS
        if (strVal.includes(':')) {
            var parts = strVal.split(':').map(Number);
            var sec = 0;
            if (parts.length === 3) {
                sec = parts[0] * 3600 + parts[1] * 60 + parts[2];
            } else if (parts.length === 2) {
                sec = parts[0] * 60 + parts[1];
            }
            if (!isNaN(sec) && sec >= 0) return wrFormatSeconds(sec);
        }
    }

    var sec = wrNumber(value);
    if (Number.isFinite(sec) && sec >= 0) return wrFormatSeconds(sec);
    if (value !== undefined && value !== null && String(value).trim() !== '') {
        return "<span data-sort='0'>" + wrEscape(String(value)) + "</span>";
    }
    return "<span data-sort='0'>---</span>";
}

function wrFormatRouterUptime(value) {
    var sec = wrNumber(value);
    if (!Number.isFinite(sec) || sec < 0) return '--';
    var d = Math.floor(sec / 86400);
    var h = Math.floor((sec % 86400) / 3600);
    var m = Math.floor((sec % 3600) / 60);
    if (d > 0) return d + 'd ' + h + 'h ' + m + 'm';
    if (h > 0) return h + 'h ' + m + 'm';
    return m + 'm';
}

function wrParseUptime(raw) {
    if (raw === undefined || raw === null) return null;
    if (typeof raw === 'number') return raw;
    var text = String(raw);
    var m = text.match(/\(([0-9]+)\s+secs since boot\)/);
    if (m) return Number(m[1]);
    m = text.match(/^([0-9]+(?:\.[0-9]+)?)$/);
    return m ? Number(m[1]) : null;
}
function wrPad2(value) {
    return String(value).padStart(2, '0');
}

function wrMetricClass(value) {
    var n = Number(value);
    if (!Number.isFinite(n)) return 'stat-cool';
    if (n >= 85) return 'stat-hot';
    if (n >= 60) return 'stat-warm';
    return 'stat-cool';
}

function wrBandName(band) {
    var map = {
        '2G': '2.4G',
        '5G': '5G',
        '5G1': '5G-2',
        '5G2': '5G-3',
        '6G': '6G',
        '6G1': '6G-2',
        '6G2': '6G-3'
    };
    return map[String(band || '')] || String(band || '');
}

function wrNormalizeBand(band) {
    var value = String(band || '').trim().toUpperCase();
    if (value === '2G' || value === '2.4G') return '2G';
    if (value === '5G') return '5G';
    if (value === '5G1' || value === '5G-2') return '5G1';
    if (value === '5G2' || value === '5G-3') return '5G2';
    if (value === '6G') return '6G';
    if (value === '6G1' || value === '6G-2') return '6G1';
    if (value === '6G2' || value === '6G-3') return '6G2';
    return value;
}

function wrClientBandHint(client) {
    if (!client) return '';

    // On the affected 388 client list, isWL remains tied to the actual
    // association while conn_diag/stainfo can intermittently surface a stale
    // active sample from another radio. Only use the two values proven on this
    // firmware family; leave unknown/tri-band values to stainfo unchanged.
    var raw = client.isWL;
    if (raw !== undefined && raw !== null && raw !== '') {
        var value = String(raw).trim();
        if (value === '1') return '2G';
        if (value === '2') return '5G';
    }

    var named = wrNormalizeBand(wrFirst(client, ['band', 'wlBand']));
    return named || '';
}

function wrWidth(code) {
    var map = { 0: '', 1: '20', 2: '40', 3: '80', 4: '160', 5: '320' };
    var n = Number(code);
    return Object.prototype.hasOwnProperty.call(map, n) ? map[n] : '';
}

function wrMeshUplinkBand(node) {
    // AiMesh node-self rows in get_clientlist() are backhaul pseudo-clients,
    // not ordinary station associations. ASUS' AiMesh WebUI determines the
    // selected uplink from get_cfg_clientlist().re_path instead of isWL/stainfo.
    var path = Number(node && node.re_path);
    if (!Number.isFinite(path) || path <= 0) return '';

    // ASUS uses these re_path values for wired/alternate wired paths.
    if (path === 1 || path === 16 || path === 32 || path === 64) return '';
    if (path === 2) return '2G';
    if (path === 128) return '6G';
    if (path === 512) return 'MLO';

    // Remaining positive wireless re_path values are the 5 GHz uplink path.
    return '5G';
}

function wrMeshUplinkRssi(node) {
    var path = Number(node && node.re_path);
    if (!Number.isFinite(path) || path <= 0) return null;
    if (path === 1 || path === 16 || path === 32 || path === 64 || path === 512) return null;
    if (path === 2) return wrNumber(node.rssi2g);
    if (path === 128) return wrNumber(node.rssi6g);
    return wrNumber(node.rssi5g);
}

function wrItemRssi(item) {
    if (!item) return null;

    // A node-self pseudo-client can expose RSSI/isWL for a different radio than
    // its active backhaul. Keep all row/history/count consumers on the same
    // re_path-selected AiMesh RSSI source instead of falling back to client.rssi.
    if (item.meshLinkNode) return wrMeshUplinkRssi(item.meshLinkNode);

    if (item.sta && item.sta.sta_rssi !== undefined) return wrNumber(item.sta.sta_rssi);
    return wrNumber(item.client && item.client.rssi);
}

function wrResolvedBandContext(sta, client, meshLinkNode, node, fallbackBand) {
    // Keep every BAND consumer on the same priority chain so the rendered table
    // and RSSI history cannot disagree when stainfo is missing. Controller API
    // generation and node telemetry generation are deliberately separate: a
    // 3006 controller can manage a 388 node whose live isWL semantics remain
    // useful for rejecting stale stainfo radio samples.
    if (meshLinkNode) {
        return { band: wrNormalizeBand(wrMeshUplinkBand(meshLinkNode)), mismatch: false };
    }

    var staBand = wrNormalizeBand(sta && sta.sta_band);
    var useLegacyHint = node ? wrNodeLegacySemantics(node) : WR_DIAG_API === 'legacy';
    var clientBand = useLegacyHint ? wrClientBandHint(client) : '';
    if (!clientBand && !staBand && node) clientBand = wrNodeClientBandFallback(node, client);

    var mismatch = Boolean(staBand && clientBand && staBand !== clientBand);
    var selectedBand = mismatch ? clientBand : (staBand || clientBand);
    if (!selectedBand) selectedBand = wrNormalizeBand(fallbackBand);
    if (!selectedBand) selectedBand = wrNormalizeBand(wrFirst(client, ['band', 'wlBand']));

    return { band: selectedBand || '', mismatch: mismatch };
}

function wrBandHtml(sta, client, meshLinkNode, node, fallbackBand) {
    var resolved = wrResolvedBandContext(sta, client, meshLinkNode, node, fallbackBand);
    var normalizedBand = resolved.band;
    var band = normalizedBand ? wrBandName(normalizedBand) : '';
    var width = '';

    // A mismatched legacy stainfo sample can carry the other radio's channel
    // width too. Do not display that width if the live client band disagrees.
    if (!meshLinkNode) width = sta && !resolved.mismatch ? wrWidth(sta.bw) : '';

    // Unknown telemetry is unknown; never manufacture a 2.4 GHz/20 MHz result.
    var label = (band + (width ? ' (' + width + ')' : '')).trim() || '--';

    var cls = '';
    var sort = '0';
    if (/2\.4|2G/i.test(band)) { cls = 'band-24g'; sort = '2.4'; }
    else if (/5/.test(band)) { cls = 'band-5g'; sort = '5'; }
    else if (/6/.test(band)) { cls = 'band-6g'; sort = '6'; }
    return "<td data-sort='" + sort + "' style='text-align:center;'><span class='" + cls + "'>" + wrEscape(label) + "</span></td>";
}

function wrQuality(rssi) {
    var n = Number(rssi);
    if (!Number.isFinite(n) || n >= 0 || n < -120) return { key: '', bars: '', cls: '', style: '' };
    if (n >= -50) return { key: 'excellent', bars: '||||', cls: 'rssi-excl', style: 'color:#30d158;font-weight:bold;' };
    if (n >= -60) return { key: 'good', bars: '|||', cls: 'rssi-good', style: 'color:#64d2ff;font-weight:bold;' };
    if (n >= -70) return { key: 'fair', bars: '||', cls: 'rssi-fair', style: 'color:#ffd60a;font-weight:bold;' };
    return { key: 'poor', bars: '|', cls: 'rssi-poor', style: 'color:#ff453a;font-weight:bold;' };
}

function wrLoadJson(key, fallback) {
    try {
        var raw = localStorage.getItem(key);
        return raw ? JSON.parse(raw) : fallback;
    } catch (_) {
        return fallback;
    }
}

function wrRssiHistoryEntries(raw) {
    if (Array.isArray(raw)) {
        return raw.filter(function(entry) {
            return entry && Number.isFinite(wrNumber(entry.rssi));
        }).map(function(entry) {
            return {
                rssi: wrNumber(entry.rssi),
                name: String(entry.name || ''),
                band: String(entry.band || ''),
                time: Number.isFinite(wrNumber(entry.time)) ? wrNumber(entry.time) : null,
                // Preserve each sample's offset so history spanning a DST shift
                // can still display the router-local time when it was recorded.
                offsetMinutes: Number.isFinite(wrNumber(entry.offsetMinutes)) ? wrNumber(entry.offsetMinutes) : null
            };
        });
    }

    // stored just one numeric RSSI value per MAC. Preserve that
    // value as the first browser-history sample when upgrading to the richer model.
    var legacy = wrNumber(raw);
    if (Number.isFinite(legacy)) {
        return [{ rssi: legacy, name: '', band: '', time: null }];
    }
    return [];
}

function wrRssiHistorySignature() {
    return [
        WR_CONFIG.rssiHistory ? 1 : 0,
        WR_CONFIG.rssiHistoryEntries,
        WR_CONFIG.rssiHistoryDate ? 1 : 0
    ].join('|');
}

function wrPrepareRssiHistoryStorage() {
    var sigKey = 'wirelessReportRssiHistoryConfig';
    var current = wrRssiHistorySignature();
    var previous = localStorage.getItem(sigKey);

    // mirror v2.1.0 behavior: changing history settings starts clean.
    if (previous !== null && previous !== current) {
        localStorage.removeItem('wirelessReportRssiHistory');
    }
    localStorage.setItem(sigKey, current);
}

function wrRssiHistoryBand(item) {
    if (!item) return '';
    var resolved = wrResolvedBandContext(item.sta, item.client, item.meshLinkNode, item.node, item.wrFallbackBand);
    return resolved.band ? wrBandName(resolved.band) : '';
}

function wrRssiHistoryLocation(item) {
    if (item && item.meshLinkNode) return wrNodeDisplayName(item.meshLinkNode);
    if (item && item.node) return wrNodeDisplayName(item.node);
    if (typeof WR_CONFIG !== 'undefined' && WR_CONFIG.mainNick && WR_CONFIG.mainNick.trim() !== '') {
        return WR_CONFIG.mainNick;
    }
    if (typeof base !== 'undefined' && base && base.productid) {
        return base.productid;
    }
    if (typeof productid !== 'undefined' && productid) {
        return productid;
    }
    return '';
}

function wrRssiHistoryEntry(item, rssi, nowMs) {
    return {
        rssi: wrNumber(rssi),
        name: wrRssiHistoryLocation(item),
        band: wrRssiHistoryBand(item),
        time: Number.isFinite(wrNumber(nowMs)) && wrNumber(nowMs) > 0 ? Number(nowMs) : null,
        offsetMinutes: Number.isFinite(wrNumber(item.historyOffset)) ? Number(item.historyOffset) : null
    };
}

function wrRssiHistoryStyle(rssi) {
    var quality = wrQuality(rssi);
    return quality.style || 'color:#fff;font-weight:bold;';
}

function wrGetTrend(item, rssi, history) {
    var mac = item.mac;
    var now = wrNumber(rssi);
    var entries = wrRssiHistoryEntries(history[mac]);
    var old = entries.length ? wrNumber(entries[entries.length - 1].rssi) : null;
    var icon = "<span class='trend-box'>•</span>";
    if (Number.isFinite(now) && Number.isFinite(old)) {
        if (now > old) icon = "<span class='trend-box trend-up rssi-excl'>↑</span>";
        else if (now < old) icon = "<span class='trend-box trend-down rssi-poor'>↓</span>";
    }
    if (!WR_CONFIG.rssiHistory || !Number.isFinite(now)) return icon;
    var current = wrRssiHistoryEntry(item, now, item.historyTime);
    var display = entries.concat([current]);
    var depth = Math.max(5, Math.min(20, Number(WR_CONFIG.rssiHistoryEntries) || 5));
    if (display.length > depth) display = display.slice(display.length - depth);
    var tooltip = display.map(function(entry) {
    var text = String(entry.rssi) +
        ' [' + wrEscape(entry.name || '--') + ']' +
        ' [' + wrEscape(entry.band || '--') + ']';

    // use new function formatDateTimeStamp
    if (WR_CONFIG.rssiHistoryDate && Number.isFinite(wrNumber(entry.time))) {
        var d = new Date(Number(entry.time));
        text += ' ' + wrEscape(formatDateTimeStamp(d, true, null, entry.offsetMinutes));
    }
    return "<span style='" + wrRssiHistoryStyle(entry.rssi) + "'>" + text + "</span>";
}).join('<br>');
return icon + "<span class='rssi-tooltip'>" + tooltip + "</span>";
}

function wrStoreRssiHistory(item, rssi, history) {
    var now = wrNumber(rssi);
    if (!Number.isFinite(now)) return;
    var entry = wrRssiHistoryEntry(item, now, item.historyTime);
    if (!WR_CONFIG.rssiHistory) {
        history[item.mac] = [entry];
        return;
    }
    var entries = wrRssiHistoryEntries(history[item.mac]);
    entries.push(entry);
    var depth = Math.max(5, Math.min(20, Number(WR_CONFIG.rssiHistoryEntries) || 5));
    if (entries.length > depth) entries = entries.slice(entries.length - depth);
    history[item.mac] = entries;
}

function wrClientName(mac, liveClient, savedClient) {
    return wrFirst(liveClient, ['nickName', 'name']) ||
           wrFirst(savedClient, ['nickName', 'name']) ||
           mac;
}

function wrSavedClient(saved, macRaw, mac) {
    return saved[macRaw] || saved[mac] || saved[String(mac).toLowerCase()] || {};
}

function wrNodeFirmwareFamily(node) {
    // The diagnostic endpoint is selected by the controller, but client-radio
    // semantics belong to the individual AiMesh node. Prefer the node's own
    // firmware family and use capability[26] only as a positive latest-family
    // fallback when ASUS omits an identifiable firmware string.
    var fw = String(wrFirst(node, ['fwver', 'firmware', 'newfwver']) || '').trim();
    if (/^3\.0\.0\.4\./.test(fw)) return 'legacy';
    if (/^3\.0\.0\.6\./.test(fw)) return 'latest';

    var cap26 = node && node.capability && node.capability['26'];
    if (cap26 && cap26.wifi_band && typeof cap26.wifi_band === 'object') return 'latest';
    return '';
}

function wrNodeLegacySemantics(node) {
    var family = wrNodeFirmwareFamily(node);
    if (family) return family === 'legacy';
    // Preserve legacy-controller compatibility for older node inventories that do
    // not expose a recognizable firmware string. Never use a latest controller
    // alone as evidence that a node itself has latest telemetry semantics.
    return WR_DIAG_API === 'legacy';
}

function wrStaExpectedBandHint(node, client) {
    // Keep stainfo disambiguation narrower than the broader interface-semantics
    // decision. A recognized 388/3004 node should use the live client band hint;
    // a recognized 3006 node should not need one. For an unclassified node behind
    // a latest controller, use only explicit named bands or the conservative
    // isWL=1/2 hints when the node's own band_info confirms the matching wl unit.
    // This improves mixed-firmware resilience without globally declaring an
    // unknown node to have legacy interface/index semantics.
    if (!node) {
        return WR_DIAG_API === 'legacy' ? wrClientBandHint(client) : '';
    }

    var family = wrNodeFirmwareFamily(node);
    if (family === 'legacy') return wrClientBandHint(client);
    if (family === 'latest') return '';
    if (WR_DIAG_API === 'legacy') return wrClientBandHint(client);

    // Unknown-family node on a latest controller: trust an explicit named band
    // if Network Map supplies one. Otherwise only translate the cross-generation
    // isWL=1/2 hints when the node's own band_info confirms wl0/wl1 exists.
    var named = wrNormalizeBand(wrFirst(client, ['band', 'wlBand']));
    if (/^(?:2G|5G|5G1|5G2|6G|6G1|6G2)$/.test(named)) return named;

    var units = wrNodeBandInfoUnits(node);
    var raw = client && client.isWL;
    var value = raw === undefined || raw === null ? '' : String(raw).trim();
    if (value === '1' && units.indexOf(0) !== -1) return '2G';
    if (value === '2' && units.indexOf(1) !== -1) return '5G';
    return '';
}

function wrPositiveGuestIndex(client) {
    if (!client) return null;
    var raw = client.isGN === true ? 1 : client.isGN;
    if (raw === undefined || raw === null || String(raw).trim() === '') return null;
    var value = Number(raw);
    if (!Number.isFinite(value) || Math.floor(value) !== value || value <= 0 || value > 9) return null;
    return value;
}

function wrIfaceUnit(iface) {
    var match = String(iface || '').trim().match(/^wl([0-9]+)(?:\.[0-9]+)?$/i);
    return match ? Number(match[1]) : null;
}

function wrSsidEquivalent(a, b) {
    // get_clientlist() has been observed truncating otherwise-correct SSIDs by
    // one character. Accept only symmetric prefix matches long enough to be
    // meaningful; callers still require a unique match before using the result.
    a = String(a || '').trim();
    b = String(b || '').trim();
    if (!a || !b) return false;
    if (a === b) return true;
    if (Math.min(a.length, b.length) < 8) return false;
    return a.indexOf(b) === 0 || b.indexOf(a) === 0;
}

function wrNodeFrontHaulSsid(node, band) {
    band = wrNormalizeBand(band);
    if (band === '2G') return wrFirst(node, ['ap2g_ssid_fh', 'ap2g_ssid']);
    if (band === '5G') return wrFirst(node, ['ap5g_ssid_fh', 'ap5g_ssid']);
    if (band === '5G1') return wrFirst(node, ['ap5g1_ssid_fh', 'ap5g1_ssid']);
    if (band === '5G2') return wrFirst(node, ['ap5g2_ssid_fh', 'ap5g2_ssid', 'ap5g1_ssid_fh', 'ap5g1_ssid']);
    if (band === '6G') return wrFirst(node, ['ap6g_ssid_fh', 'ap6g_ssid']);
    if (band === '6G1') return wrFirst(node, ['ap6g1_ssid_fh', 'ap6g1_ssid']);
    if (band === '6G2') return wrFirst(node, ['ap6g2_ssid_fh', 'ap6g2_ssid', 'ap6g1_ssid_fh', 'ap6g1_ssid']);
    return '';
}

function wrNodeFrontHauls(node) {
    if (!node) return [];
    var defs = [
        ['2G', 'ap2g_fh'],
        ['5G', 'ap5g_fh'],
        ['5G1', 'ap5g1_fh'],
        ['5G2', 'ap5g2_fh'],
        ['6G', 'ap6g_fh'],
        ['6G1', 'ap6g1_fh'],
        ['6G2', 'ap6g2_fh']
    ];
    return defs.map(function(def) {
        var bssid = wrNormMac(node[def[1]] || '');
        return {
            band: def[0],
            bssid: bssid,
            ssid: String(wrNodeFrontHaulSsid(node, def[0]) || '').trim()
        };
    }).filter(function(entry) { return wrIsMac(entry.bssid); });
}

function wrClientRadioUnitFromIsWL(client) {
    // Compatibility conversion for the legacy/dual-band fallback only. Modern
    // AiMesh nodes can expose logical isWL values that do not equal physical wl
    // unit + 1, so capability-aware node mapping is attempted before this path.
    if (!client) return null;

    var wlRaw = client.isWL;
    var wl = Number(wlRaw);
    var wlValid = wlRaw !== undefined && wlRaw !== null && String(wlRaw).trim() !== '' &&
        Number.isFinite(wl) && Math.floor(wl) === wl && wl >= 1 && wl <= 4;
    return wlValid ? wl - 1 : null;
}

function wrLegacyClientRadioUnit(client) {
    // Primary-router legacy fallbacks remain legacy-only because they can resolve
    // reconstructed wlX[.Y] against the primary router's own NVRAM inventory.
    if (WR_DIAG_API !== 'legacy') return null;
    return wrClientRadioUnitFromIsWL(client);
}

function wrLegacyClientIfaceFallback(client) {
    // For legacy primary clients, a positive isGN is an observed VIF suffix and
    // can still reconstruct wlX.Y from the validated legacy isWL ordinal. Blank
    // isGN does not identify a main-BSS suffix and is intentionally left to the
    // authoritative FH-BSSID -> wifi_detect fallback instead of returning bare wlX.
    var unit = wrLegacyClientRadioUnit(client);
    if (unit === null) return '';

    var guest = wrPositiveGuestIndex(client);
    if (guest === null) return '';
    return 'wl' + unit + '.' + guest;
}

function wrCapabilityBand(mask) {
    var map = {
        1: '2G',
        2: '5G',
        4: '5G1',
        8: '5G2',
        16: '6G',
        32: '6G1',
        64: '6G2'
    };
    var value = Number(mask);
    return Object.prototype.hasOwnProperty.call(map, value) ? map[value] : '';
}

function wrNodeCapabilityRadios(node) {
    // 3006 nodes advertise an explicit logical-band -> VIF inventory in
    // capability["26"].wifi_band. The VIF prefix carries the actual physical
    // wl unit, which is safer than assuming isWL-1 on models with reordered radios.
    var cap26 = node && node.capability && node.capability['26'];
    var wifiBand = cap26 && cap26.wifi_band;
    if (!wifiBand || typeof wifiBand !== 'object') return null;

    var radios = [];
    Object.keys(wifiBand).forEach(function(key) {
        var entry = wifiBand[key];
        if (!entry || typeof entry !== 'object') return;

        var band = wrCapabilityBand(entry.band);
        if (!band) return;

        var units = new Set();
        var vifs = entry.vif;
        if (vifs && typeof vifs === 'object') {
            Object.keys(vifs).forEach(function(vifKey) {
                var vif = vifs[vifKey] || {};
                var prefix = String(vif.prefix || vifKey || '').trim();
                var match = prefix.match(/^wl([0-9]+)(?:\.[0-9]+)?$/i);
                if (match) units.add(Number(match[1]));
            });
        }

        if (units.size !== 1) return;
        radios.push({ band: band, unit: Array.from(units)[0] });
    });

    return radios;
}

function wrNodeClientBandHint(client) {
    if (!client) return '';

    // Prefer an explicit named band. Without that, only isWL=1/2 are treated as
    // cross-generation band hints. Modern BE clients have been observed using
    // higher logical isWL values (including 4 and 5) for the same 6 GHz radio,
    // so those values must not be translated into a physical radio or band here.
    var named = wrNormalizeBand(wrFirst(client, ['band', 'wlBand']));
    if (/^(?:2G|5G|5G1|5G2|6G|6G1|6G2)$/.test(named)) return named;

    var raw = client.isWL;
    if (raw === undefined || raw === null) return '';
    var value = String(raw).trim();
    if (value === '1') return '2G';
    if (value === '2') return '5G';
    return '';
}

function wrNodeBandInfoUnits(node) {
    var bandInfo = node && node.band_info;
    if (!bandInfo || typeof bandInfo !== 'object') return [];

    var units = new Set();
    Object.keys(bandInfo).forEach(function(key) {
        var unit = Number(bandInfo[key] && bandInfo[key].unit);
        if (Number.isFinite(unit) && Math.floor(unit) === unit && unit >= 0) units.add(unit);
    });
    return Array.from(units).sort(function(a, b) { return a - b; });
}

function wrNodeClientRadioContext(node, client, preferredBand) {
    if (!node || !client) return null;

    var bandHint = wrNormalizeBand(preferredBand) || wrNodeClientBandHint(client);
    var capabilityRadios = wrNodeCapabilityRadios(node);

    if (capabilityRadios !== null) {
        // Capability data is authoritative when present. Require one exact logical
        // band match; if the inventory is malformed/ambiguous, return unknown
        // rather than falling through to an unsafe physical-unit guess.
        if (!bandHint) return null;
        var matches = capabilityRadios.filter(function(radio) {
            return radio.band === bandHint;
        });
        return matches.length === 1
            ? { unit: matches[0].unit, band: matches[0].band, source: 'capability' }
            : null;
    }

    var expectedUnit = wrClientRadioUnitFromIsWL(client);
    if (expectedUnit === null) return null;

    var units = wrNodeBandInfoUnits(node);
    if (units.indexOf(expectedUnit) === -1) return null;

    // A node's firmware determines whether the ordinal isWL -> wlX conversion is
    // valid, not the controller's diagnostic endpoint. Preserve all validated 388
    // units even behind a 3006 primary. Unknown/latest no-capability nodes remain
    // conservative and only use the established dual-radio 2G/5G mapping.
    if (!wrNodeLegacySemantics(node) && !(units.length === 2 && expectedUnit <= 1)) return null;

    return { unit: expectedUnit, band: bandHint, source: wrNodeLegacySemantics(node) ? 'legacy' : 'compat' };
}

function wrNodeClientRadioUnit(node, client) {
    var context = wrNodeClientRadioContext(node, client);
    return context ? context.unit : null;
}

function wrNodeClientIfaceFallback(node, client, preferredBand) {
    // A positive isGN value is an observed VIF slot and can safely be appended
    // after the node's physical radio has been resolved. Blank/zero isGN carries
    // no suffix semantics: captures prove normal front-haul clients can be .1 on
    // 388 nodes and .2 on 3006 nodes, so blank isGN must use discovered FH data.
    var guest = wrPositiveGuestIndex(client);
    if (guest === null) return '';

    var context = wrNodeClientRadioContext(node, client, preferredBand);
    if (!context) return '';
    return 'wl' + context.unit + '.' + guest;
}

function wrNodeClientBandFallback(node, client) {
    var context = wrNodeClientRadioContext(node, client);
    return context && context.band ? context.band : '';
}

function wrStaIface(sta, client, node, fallbackIface) {
    // Prefer ASUS' explicit interface string whenever stainfo supplies it.
    var direct = String(sta && sta.conn_if || '').trim();
    if (direct) return direct;

    // conn_if_idx/vidx belong to the station's reporting node. A 388 node behind
    // a 3006 controller still uses legacy index semantics, so key this decision
    // to the node family rather than WR_DIAG_API. Primary-router reconstruction
    // remains controller-family based because the primary owns the endpoint.
    var legacyIndexes = node ? wrNodeLegacySemantics(node) : WR_DIAG_API === 'legacy';
    if (legacyIndexes && sta) {
        var idxRaw = sta.conn_if_idx;
        var vidxRaw = sta.conn_if_vidx;
        var idx = Number(idxRaw);
        var vidx = Number(vidxRaw);
        var idxValid = idxRaw !== undefined && idxRaw !== null && String(idxRaw).trim() !== '' &&
            Number.isFinite(idx) && Math.floor(idx) === idx && idx >= 0;
        var vidxValid = vidxRaw !== undefined && vidxRaw !== null && String(vidxRaw).trim() !== '' &&
            Number.isFinite(vidx) && Math.floor(vidx) === vidx && vidx >= 0;
        if (idxValid) return 'wl' + idx + (vidxValid && vidx > 0 ? '.' + vidx : '');
    }

    var liveIface = String(wrFirst(client, ['ifname', 'interface']) || '').trim();
    if (liveIface && !legacyIndexes) return liveIface;

    // Explicit positive isGN can reconstruct a guest VIF once the physical radio
    // is known. Blank isGN deliberately cannot synthesize bare wlX or wlX.1/.2.
    var nodeFallback = wrNodeClientIfaceFallback(node, client, sta && sta.sta_band);
    if (nodeFallback) return nodeFallback;

    // Asynchronous authoritative discovery (FH BSSID/driver BSSID -> wifi_detect)
    // is prepared on the item before render and supplied here as the final safe
    // recovery before legacy primary-only inference.
    fallbackIface = String(fallbackIface || '').trim();
    if (/^wl[0-9]+(?:\.[0-9]+)?$/i.test(fallbackIface)) return fallbackIface;

    if (liveIface) return liveIface;

    if (!node) {
        var primaryFallback = wrLegacyClientIfaceFallback(client);
        if (primaryFallback) return primaryFallback;
    }

    return '';
}

function wrStaSsidNvramKey(sta, client, fallbackIface) {
    var iface = wrStaIface(sta, client, null, fallbackIface);
    if (!/^wl[0-9]+(?:\.[0-9]+)?$/i.test(iface)) return '';
    return iface.toLowerCase() + '_ssid';
}

function wrLegacyGuestSsidNvramKey(client) {
    // This key addresses the PRIMARY router's NVRAM namespace, not the node's
    // local wlX numbering. Preserve the established legacy-controller fallback,
    // where the synchronized primary/node radio ordering has already been used
    // successfully. A 388 node behind a 3006 primary must not substitute its
    // node-local isWL ordinal into the primary's potentially reordered BE/AX wlX
    // namespace; that mixed-generation case stays unknown unless an authoritative
    // primary-band -> VIF translation is available.
    if (WR_DIAG_API !== 'legacy') return '';

    var guest = wrPositiveGuestIndex(client);
    if (guest === null) return '';
    var unit = wrLegacyClientRadioUnit(client);
    if (unit === null) return '';
    return 'wl' + unit + '.' + guest + '_ssid';
}

function wrNodeBandSsid(node, sta, client) {
    if (!node) return '';
    // Do not replace a guest/SDN SSID with the radio's normal front-haul SSID.
    if (wrPositiveGuestIndex(client) !== null) return '';

    var band = wrNodeLegacySemantics(node) ? wrClientBandHint(client) : '';
    if (!band) band = wrNormalizeBand(sta && sta.sta_band);
    if (!band) band = wrNodeClientBandFallback(node, client);
    return wrNodeFrontHaulSsid(node, band);
}

function wrExtractAssignedArray(source, name) {
    // ajax_wificlients.asp returns JavaScript assignments such as
    // dataarray1=[...] and wificlients1=[[...],...]. Extract the final
    // assignment without executing the response as script.
    source = String(source || '');
    name = String(name || '');
    var searchFrom = 0;
    var result = null;

    while (name) {
        var hit = source.indexOf(name, searchFrom);
        if (hit === -1) break;

        var before = hit > 0 ? source[hit - 1] : '';
        var after = source[hit + name.length] || '';
        if (/[A-Za-z0-9_$]/.test(before) || /[A-Za-z0-9_$]/.test(after)) {
            searchFrom = hit + name.length;
            continue;
        }

        var pos = hit + name.length;
        while (pos < source.length && /\s/.test(source[pos])) pos++;
        if (source[pos] !== '=') {
            searchFrom = hit + name.length;
            continue;
        }
        pos++;
        while (pos < source.length && /\s/.test(source[pos])) pos++;
        if (source[pos] !== '[') {
            searchFrom = hit + name.length;
            continue;
        }

        var start = pos;
        var depth = 0;
        var quote = '';
        var escaped = false;
        var end = -1;

        for (var i = start; i < source.length; i++) {
            var ch = source[i];
            if (quote) {
                if (escaped) {
                    escaped = false;
                    continue;
                }
                if (ch.charCodeAt(0) === 92) {
                    escaped = true;
                    continue;
                }
                if (ch === quote) quote = '';
                continue;
            }
            if (ch === '"' || ch === "'") {
                quote = ch;
                continue;
            }
            if (ch === '[') {
                depth++;
                continue;
            }
            if (ch === ']') {
                depth--;
                if (depth === 0) {
                    end = i;
                    break;
                }
            }
        }

        if (end === -1) break;
        try {
            result = JSON.parse(source.slice(start, end + 1));
        } catch (e) {
            console.warn('Wireless Report could not parse ' + name + ' from Wireless Log data', e);
        }
        searchFrom = end + 1;
    }

    return result;
}

async function wrGetPrimaryDriverInventory() {
    // ASUS' native Wireless Log is backed by the wireless driver's per-VIF
    // authenticated station lists. Preserve the existing driver-backed SSID
    // behavior and also retain each radio's AP BSSID so missing-stainfo IFACE/BAND
    // can be discovered through an exact wifi_detect query without assuming radio
    // order on tri-/quad-band AX/BE hardware.
    var r = await fetch('/ajax_wificlients.asp?_wr=' + Date.now(), {
        method: 'GET',
        credentials: 'same-origin',
        cache: 'no-store'
    });
    if (!r.ok) throw new Error('ajax_wificlients.asp HTTP ' + r.status);

    var source = await r.text();
    var units = new Set();
    var unitMatcher = /\bwificlients([0-9]+)\s*=/g;
    var unitMatch;
    while ((unitMatch = unitMatcher.exec(source)) !== null) units.add(Number(unitMatch[1]));

    var radios = new Map();
    var candidates = new Map();
    units.forEach(function(unit) {
        var radio = wrExtractAssignedArray(source, 'dataarray' + unit);
        var clients = wrExtractAssignedArray(source, 'wificlients' + unit);
        if (!Array.isArray(clients)) return;

        var mainSsid = Array.isArray(radio) ? String(radio[0] || '').trim() : '';
        var apBssid = Array.isArray(radio) ? wrNormMac(radio[5] || '') : '';
        radios.set(unit, {
            unit: unit,
            ssid: mainSsid,
            bssid: wrIsMac(apBssid) ? apBssid : ''
        });

        clients.forEach(function(row) {
            if (!Array.isArray(row)) return;
            var mac = wrNormMac(row[0]);
            if (!wrIsMac(mac)) return;

            // ASUS leaves row[12]/row[13] empty for the main BSS. On a guest
            // VIF they contain that VIF's SSID and VLAN respectively.
            var guestSsid = String(row[12] || '').trim();
            var ssid = guestSsid || mainSsid;
            if (!ssid) return;

            var list = candidates.get(mac) || [];
            list.push({
                ssid: ssid,
                unit: unit,
                guest: Boolean(guestSsid),
                vlan: String(row[13] || '').trim(),
                apBssid: wrIsMac(apBssid) ? apBssid : '',
                mainSsid: mainSsid
            });
            candidates.set(mac, list);
        });
    });

    var clients = new Map();
    candidates.forEach(function(list, mac) {
        if (list.length === 1) clients.set(mac, list[0]);
    });
    return { clients: clients, radios: radios };
}

async function wrGetPrimaryDriverSsidMap() {
    return (await wrGetPrimaryDriverInventory()).clients;
}

function wrPrimaryDriverAssociation(item, driverMap) {
    if (!item || item.node || item.meshLinkNode || !(driverMap instanceof Map)) return null;

    // MLO candidates can occasionally point at equivalent driver rows. Collapse
    // identical associations by their radio/VIF identity and reject genuinely
    // ambiguous multi-radio results rather than selecting one arbitrarily.
    var unique = new Map();
    wrGetMloCandidates(item.mac, item.client, item.saved).forEach(function(mac) {
        var found = driverMap.get(mac);
        if (!found) return;
        var sig = [found.unit, found.ssid, found.guest ? 1 : 0, found.vlan, found.apBssid].join('|');
        unique.set(sig, found);
    });
    return unique.size === 1 ? Array.from(unique.values())[0] : null;
}

function wrPrimaryDriverSsid(item, driverMap) {
    var found = wrPrimaryDriverAssociation(item, driverMap);
    return found ? String(found.ssid || '').trim() : '';
}

function wrIsPrimaryMediaBridge(item) {
    // ASUS Media Bridge mode (opMode=4) can expose the bridge's management/base
    // MAC in get_clientlist() while the wireless driver authenticates a different
    // radio/STA MAC. Gate this narrowly so ordinary clients, AiMesh nodes and
    // offline Network Map records never enter the alias resolver.
    if (!item || item.node || item.meshLinkNode) return false;
    var client = item.client || {};
    if (String(client.opMode || '').trim() !== '4') return false;
    return client.isOnline === true || String(client.isOnline || '').trim() === '1';
}

async function wrResolvePrimaryMediaBridge(item, mainMac, driverMap) {
    if (!wrIsPrimaryMediaBridge(item) || !(driverMap instanceof Map)) return null;
    if (!wrIsMac(wrNormMac(mainMac))) return null;

    // Normal exact/MLO association always wins. This helper exists only for the
    // measured Media Bridge case where the displayed management MAC is absent from
    // both the driver station map and stainfo.
    if (wrPrimaryDriverAssociation(item, driverMap)) return null;

    var ssid = String(
        wrFirst(item.client, ['ssid']) || wrFirst(item.saved, ['ssid']) || ''
    ).trim();
    if (!ssid) return null;

    // Do not infer the radio MAC from an ASUS MAC offset/prefix. Instead require
    // exactly one currently authenticated driver station whose effective SSID is
    // equivalent to the Media Bridge SSID. wrSsidEquivalent also tolerates the
    // one-character Network Map truncation observed on 3006.
    var matches = [];
    driverMap.forEach(function(association, mac) {
        if (!association) return;
        var driverSsid = String(association.ssid || '').trim();
        var driverMac = wrNormMac(mac);
        if (!driverSsid || !wrIsMac(driverMac) || !wrSsidEquivalent(ssid, driverSsid)) return;
        matches.push({ mac: driverMac, association: association });
    });
    if (matches.length !== 1) return null;

    var match = matches[0];
    var sta = await wrGetSta(mainMac, match.mac);
    if (!sta) return null;

    // The alias is accepted only when exact active stainfo proves a usable band
    // and interface for that driver MAC. Ambiguous/malformed cases stay unknown.
    var band = wrNormalizeBand(sta.sta_band);
    var iface = String(sta.conn_if || '').trim();
    if (!band || !/^wl[0-9]+(?:\.[0-9]+)?$/i.test(iface)) return null;

    return {
        mac: match.mac,
        association: match.association,
        sta: sta,
        source: 'media-bridge-ssid'
    };
}

function wrDecodeAsusRuleList(raw) {
    // appGet/nvram data has been observed both as literal <...> rule strings and
    // as numeric entities without semicolons (&#60 / &#62). Decode only the rule
    // delimiters we need; do not execute or broadly HTML-decode router content.
    return String(raw || '')
        .split('&#60;').join('<').split('&#62;').join('>')
        .split('&#60').join('<').split('&#62').join('>');
}

function wrParseApWifiRuleList(raw) {
    var decoded = wrDecodeAsusRuleList(raw);
    if (!decoded) return [];
    return decoded.split('<').filter(Boolean).map(function(entry) {
        var fields = entry.split('>');
        var ifaces = String(fields[1] || '').split(',').map(function(value) {
            return String(value || '').trim();
        }).filter(function(iface) {
            return /^wl[0-9]+(?:\.[0-9]+)?$/i.test(iface);
        });
        return {
            profile: String(fields[0] || '').trim(),
            ifaces: ifaces,
            sdnIdx: String(fields[2] || '').trim()
        };
    }).filter(function(rule) { return rule.ifaces.length > 0; });
}

function wrPrimaryGuestIface(association, client, radio, apWifiRules) {
    if (!association || !association.guest || !radio || !radio.iface) return '';
    var unit = wrIfaceUnit(radio.iface);
    if (unit === null) return '';

    // ap_wifi_rl's third field is the SDN index in the measured 3006 layout.
    // Only trust a live SDN index when the driver's VLAN agrees with the live
    // client VLAN (when both are available), then require one matching interface
    // on the physical radio discovered from the driver's AP BSSID.
    var driverVlan = String(association.vlan || '').trim();
    var liveVlan = String(wrFirst(client, ['vlan_id', 'vlanId']) || '').trim();
    var vlanAgrees = !driverVlan || !liveVlan || driverVlan === liveVlan;
    var sdnIdx = vlanAgrees ? String(wrFirst(client, ['sdn_idx', 'sdnIdx']) || '').trim() : '';

    if (sdnIdx && Array.isArray(apWifiRules)) {
        var matches = new Set();
        apWifiRules.forEach(function(rule) {
            if (!rule || String(rule.sdnIdx) !== sdnIdx) return;
            (rule.ifaces || []).forEach(function(iface) {
                if (wrIfaceUnit(iface) === unit) matches.add(iface);
            });
        });
        if (matches.size === 1) return Array.from(matches)[0];
    }

    // Positive isGN values were measured as the actual VIF suffix on both node
    // and primary 3006 clients. Use this only after the physical unit came from
    // the authoritative driver AP-BSSID -> wifi_detect mapping.
    var guest = wrPositiveGuestIndex(client);
    return guest === null ? '' : 'wl' + unit + '.' + guest;
}

async function wrResolveNodeFrontHaul(item) {
    if (!item || !item.node || !item.nodeMac || item.meshLinkNode) return null;
    if (wrPositiveGuestIndex(item.client) !== null) return null;

    var frontHauls = wrNodeFrontHauls(item.node);
    if (!frontHauls.length) return null;

    var selected = null;
    var staBand = wrNormalizeBand(item.sta && item.sta.sta_band);
    var legacyBand = wrNodeLegacySemantics(item.node) ? wrClientBandHint(item.client) : '';
    var trustedBand = staBand && legacyBand && staBand !== legacyBand
        ? legacyBand
        : (staBand || legacyBand || wrNodeClientBandHint(item.client));

    // Radio telemetry outranks Network Map SSID because the latter is the source
    // known to retain stale/truncated SDN metadata. This mirrors stale-stainfo
    // rejection on legacy nodes: when legacy live band and stainfo disagree, use
    // the validated live legacy band to select the node's advertised FH BSSID.
    if (trustedBand) {
        var bandMatches = frontHauls.filter(function(fh) { return fh.band === trustedBand; });
        if (bandMatches.length === 1) selected = bandMatches[0];
    }

    if (!selected) {
        var liveSsid = String(wrFirst(item.client, ['ssid']) || '').trim();
        var savedSsid = String(wrFirst(item.saved, ['ssid']) || '').trim();
        var ssid = liveSsid || savedSsid;
        if (ssid) {
            var ssidMatches = frontHauls.filter(function(fh) {
                return fh.ssid && wrSsidEquivalent(ssid, fh.ssid);
            });
            if (ssidMatches.length === 1) selected = ssidMatches[0];
        }
    }

    if (selected) {
        try {
            var detected = await wrWifiDetectBssid(item.nodeMac, selected.bssid);
            if (!detected) return null;
            return {
                band: detected.band || selected.band,
                iface: detected.iface,
                bssid: selected.bssid,
                ssid: selected.ssid,
                source: 'fh-bssid'
            };
        } catch (e) {
            console.warn('Wireless Report FH wifi_detect lookup failed for ' + selected.bssid, e);
            return null;
        }
    }

    // A legacy node can expose a blank client SSID while isWL still identifies
    // the physical radio. If no band label selected an FH entry, discover the
    // advertised FH mappings and require exactly one whose actual wl unit equals
    // the validated legacy ordinal. This preserves tri-radio 388 recovery without
    // pretending the ordinal itself tells us whether that radio is 5G-2 or 6G.
    if (wrNodeLegacySemantics(item.node)) {
        var expectedUnit = wrClientRadioUnitFromIsWL(item.client);
        if (expectedUnit !== null && wrNodeBandInfoUnits(item.node).indexOf(expectedUnit) !== -1) {
            var unitMatches = [];
            for (var i = 0; i < frontHauls.length; i++) {
                try {
                    var found = await wrWifiDetectBssid(item.nodeMac, frontHauls[i].bssid);
                    if (found && wrIfaceUnit(found.iface) === expectedUnit) {
                        unitMatches.push({ fh: frontHauls[i], detected: found });
                    }
                } catch (e) {
                    console.warn('Wireless Report legacy FH wifi_detect lookup failed for ' + frontHauls[i].bssid, e);
                }
            }
            if (unitMatches.length === 1) {
                var match = unitMatches[0];
                return {
                    band: match.detected.band || match.fh.band,
                    iface: match.detected.iface,
                    bssid: match.fh.bssid,
                    ssid: match.fh.ssid,
                    source: 'fh-unit'
                };
            }
        }
    }
    return null;
}

async function wrResolveFallbackTelemetry(items, mainMac, mainNode, primaryInventory, apWifiRuleRaw) {
    primaryInventory = primaryInventory || { clients: new Map(), radios: new Map() };
    var driverMap = primaryInventory.clients instanceof Map ? primaryInventory.clients : new Map();
    var apWifiRules = wrParseApWifiRuleList(apWifiRuleRaw);

    // Keep exact topology discovery sequential. wifi_detect can be a constrained
    // diagnostic CGI just like stainfo; the cache makes later clients/refreshes
    // reuse the first successful BSSID mapping without additional requests.
    for (var i = 0; i < items.length; i++) {
        var item = items[i];
        if (!item || item.meshLinkNode) continue;

        if (item.node) {
            var nodeFh = await wrResolveNodeFrontHaul(item);
            if (nodeFh) {
                item.wrFrontHaul = nodeFh;
                item.wrFallbackBand = nodeFh.band || '';
                item.wrFallbackIface = nodeFh.iface || '';
                // For an exact station interface, SSID correction must first prove
                // that conn_if is this discovered FH BSS (wrNodeMainSsidFromSta).
                // Only missing-interface cases may consume the FH SSID directly.
                if (!String(item.sta && item.sta.conn_if || '').trim()) {
                    item.wrFallbackSsid = nodeFh.ssid || '';
                }
            }
            continue;
        }

        if (WR_DIAG_API === 'legacy') {
            // A legacy primary can have the same blank-isGN ambiguity as a legacy
            // node. Treat its get_cfg_clientlist entry as the BSS owner and use
            // the identical advertised-FH BSSID discovery instead of bare wlX.
            if (mainNode && wrPositiveGuestIndex(item.client) === null) {
                var primaryFhItem = Object.assign({}, item, { node: mainNode, nodeMac: mainMac });
                var primaryFh = await wrResolveNodeFrontHaul(primaryFhItem);
                if (primaryFh) {
                    item.wrFallbackBand = primaryFh.band || '';
                    item.wrFallbackIface = primaryFh.iface || '';
                    if (!String(item.sta && item.sta.conn_if || '').trim()) {
                        item.wrFallbackSsid = primaryFh.ssid || '';
                    }
                }
            }
            continue;
        }

        if (WR_DIAG_API !== 'latest') continue;
        var association = wrPrimaryDriverAssociation(item, driverMap);

        // Media Bridge mode can use a management/base MAC in Network Map while the
        // primary wireless driver/stainfo use another radio STA MAC. If normal
        // exact/MLO association failed, resolve that identity only when the bridge
        // is online, opMode=4, one driver station uniquely matches its SSID, and an
        // exact active stainfo row validates that station. Keep the displayed MAC
        // unchanged and use the alias only as authoritative wireless telemetry.
        if (!association && wrIsPrimaryMediaBridge(item)) {
            try {
                var bridge = await wrResolvePrimaryMediaBridge(item, mainMac, driverMap);
                if (bridge) {
                    item.wrTelemetryMac = bridge.mac;
                    item.sta = bridge.sta;
                    association = bridge.association;
                    item.wrFallbackSsid = String(bridge.association.ssid || '').trim();
                }
            } catch (e) {
                console.warn('Wireless Report Media Bridge telemetry lookup failed for ' + item.mac, e);
            }
        }

        if (!association) continue;
        item.wrPrimaryDriver = association;

        // Existing exact stainfo remains authoritative. Only spend a wifi_detect
        // lookup when IFACE/BAND recovery is actually needed.
        var staIface = String(item.sta && item.sta.conn_if || '').trim();
        var staBand = wrNormalizeBand(item.sta && item.sta.sta_band);
        if (staIface && staBand) continue;
        if (!association.apBssid) continue;

        try {
            var radio = await wrWifiDetectBssid(mainMac, association.apBssid);
            if (!radio) continue;
            item.wrFallbackBand = radio.band || '';

            if (!association.guest) {
                item.wrFallbackIface = radio.iface || '';
            } else {
                item.wrFallbackIface = wrPrimaryGuestIface(
                    association, item.client, radio, apWifiRules
                );
            }
        } catch (e) {
            console.warn('Wireless Report primary driver BSSID lookup failed for ' + association.apBssid, e);
        }
    }
}

function wrNodeMainSsidFromSta(item) {
    if (!item || !item.node || !item.sta) return '';

    var iface = String(item.sta.conn_if || '').trim();
    var band = wrNormalizeBand(item.sta.sta_band);

    // When asynchronous FH discovery has already identified the station's exact
    // front-haul BSS, compare interfaces directly. This is generation-independent
    // and correctly handles .1 on the tested 388 AX92U and .2 on the 3006 BE92U.
    if (item.wrFrontHaul && item.wrFrontHaul.iface && iface === item.wrFrontHaul.iface) {
        return String(item.wrFrontHaul.ssid || wrNodeFrontHaulSsid(item.node, band) || '').trim();
    }

    // Preserve the established v3.1.9 exact wlX.1 stale-SSID repair when an
    // authoritative FH mapping could not be prepared. Blank isGN itself never
    // implies .1; this compatibility path starts from an exact stainfo conn_if.
    // When FH discovery did succeed and points elsewhere (for example .2 on the
    // tested BE92U), the mismatch above intentionally prevents this fallback.
    if (!item.wrFrontHaul && /^wl[0-9]+\.1$/i.test(iface)) {
        return wrNodeFrontHaulSsid(item.node, band);
    }
    return '';
}

async function wrResolveClientSsids(items, allNodes, mainMac, primaryDriverSsids) {
    // On 3006/latest firmware prefer ASUS' driver-backed Wireless Log inventory
    // for primary-router clients. AiMesh-node main/FH SSIDs can be recognized by
    // the authoritative BSSID -> wifi_detect interface prepared before this pass;
    // legacy exact wlX.1 remains only as a compatibility fallback.
    if (!(primaryDriverSsids instanceof Map)) {
        primaryDriverSsids = new Map();
        if (WR_DIAG_API === 'latest') {
            try {
                primaryDriverSsids = await wrGetPrimaryDriverSsidMap();
            } catch (e) {
                console.warn('Wireless Report driver-backed primary SSID lookup failed', e);
            }
        }
    }

    var mainNode = (allNodes || []).find(function(node) {
        return wrNormMac(node && (node.mac || node.mac_addr)) === wrNormMac(mainMac);
    }) || null;

    var primaryMissing = [];
    var nodeGuestMissing = [];
    var primaryKeys = new Set();

    items.forEach(function(item) {
        // The node-self entry represents the AiMesh uplink itself, not a client
        // associated to an advertised SSID. Keep that row intentionally blank.
        if (item.meshLinkNode) {
            item.resolvedSsid = '';
            return;
        }

        var driverSsid = WR_DIAG_API === 'latest'
            ? wrPrimaryDriverSsid(item, primaryDriverSsids)
            : '';
        if (driverSsid) {
            item.resolvedSsid = driverSsid;
            return;
        }

        var nodeMainSsid = wrNodeMainSsidFromSta(item);
        if (nodeMainSsid) {
            item.resolvedSsid = nodeMainSsid;
            return;
        }

        if (item.wrFallbackSsid) {
            item.resolvedSsid = item.wrFallbackSsid;
            return;
        }

        var direct = wrFirst(item.client, ['ssid']) || wrFirst(item.saved, ['ssid']);
        item.resolvedSsid = direct || '';
        if (item.resolvedSsid) return;

        if (item.node) {
            var guestKey = wrLegacyGuestSsidNvramKey(item.client);
            if (guestKey) {
                // AiMesh propagates the configured guest SSID from the primary.
                // Use live isWL/isGN to select that exact guest slot without
                // depending on intermittent node stainfo/conn_if data.
                item.guestSsidKey = guestKey;
                nodeGuestMissing.push(item);
                primaryKeys.add(guestKey);
                return;
            }
            item.resolvedSsid = wrNodeBandSsid(item.node, item.sta, item.client) || '';
            return;
        }

        // Primary-router interface names belong to the primary, so an exact
        // <conn_if>_ssid lookup is valid here and retains guest/virtual SSIDs.
        primaryMissing.push(item);
        var key = wrStaSsidNvramKey(item.sta, item.client, item.wrFallbackIface);
        if (key) primaryKeys.add(key);
    });

    var nvramSsids = {};
    if (primaryKeys.size) {
        var hook = Array.from(primaryKeys).map(function(key) {
            return 'nvram_get(' + key + ');';
        }).join('');
        try {
            nvramSsids = await wrAppGet(hook);
        } catch (e) {
            console.warn('Wireless Report primary SSID interface lookup failed', e);
        }
    }

    nodeGuestMissing.forEach(function(item) {
        var key = item.guestSsidKey || '';
        var fromGuest = key ? String(nvramSsids[key] || '').trim() : '';
        if (fromGuest) item.resolvedSsid = fromGuest;
        delete item.guestSsidKey;
    });

    primaryMissing.forEach(function(item) {
        var sta = item.sta;
        // Preserve the live client hint here too: when stainfo is absent, the
        // primary IFACE fallback needs isWL/isGN to recover wlX[.Y].
        var key = wrStaSsidNvramKey(sta, item.client, item.wrFallbackIface);
        var fromIface = key ? String(nvramSsids[key] || '').trim() : '';
        if (fromIface) {
            item.resolvedSsid = fromIface;
            return;
        }

        // Never replace a virtual-interface SSID with the main radio's SSID if
        // the exact primary NVRAM lookup failed. For a non-virtual interface,
        // the primary's advertised band SSID is a safe final fallback.
        var iface = wrStaIface(sta, item.client, null, item.wrFallbackIface);
        var vidx = wrNumber(sta && sta.conn_if_vidx);
        var isVirtual = iface.indexOf('.') !== -1 || (Number.isFinite(vidx) && vidx > 0);
        if (!isVirtual) item.resolvedSsid = wrNodeBandSsid(mainNode, sta, item.client) || '';
    });
}

function wrGetMloCandidates(mac, liveClient, savedClient) {
    var candidates = new Set();
    function add(value) {
        if (!value) return;
        if (typeof value === 'string') {
            var matches = value.match(/[0-9A-Fa-f]{2}(?::[0-9A-Fa-f]{2}){5}/g);
            if (matches) matches.forEach(function(x) { candidates.add(wrNormMac(x)); });
        }
    }
    add(mac);
    [
        savedClient && savedClient.mlo_2G_mac,
        savedClient && savedClient.mlo_5G_mac,
        savedClient && savedClient.mlo_5G1_mac,
        savedClient && savedClient.mlo_6G_mac,
        savedClient && savedClient.mlo_6G1_mac,
        savedClient && savedClient.mlo_all_mac
    ].forEach(add);
    if (liveClient && liveClient.mlo_links) {
        try { add(JSON.stringify(liveClient.mlo_links)); } catch (_) {}
    }
    return Array.from(candidates);
}

async function wrAppGet(hook) {
    var r = await fetch('/appGet.cgi', {
        method: 'POST',
        credentials: 'same-origin',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: new URLSearchParams({ hook: hook })
    });
    if (!r.ok) throw new Error('appGet.cgi HTTP ' + r.status);
    return r.json();
}

// YazFi clients are added to ASUS' browser-side Network Map after get_clientlist()
// is returned, so Wireless Report never sees them through its normal inventory.
// Treat YazFi's JSON as an optional discovery source only: native ASUS records win
// on duplicate MACs, and the existing WR validation chain remains authoritative.
// YazFi only supports the 3.0.0.4 firmware family, so never probe its WebUI feed on
// 3.0.0.6 controllers. Cache a missing feed for the page session to avoid repeating
// a harmless 404 on eligible routers where YazFi is not installed/enabled.
var WR_YAZFI_ELIGIBLE = null;
var WR_YAZFI_AVAILABLE = null;

function wrControllerSupportsYazFi(base) {
    var firmver = String(base && base.firmver || '').trim();
    return /^3\.0\.0\.4(?:\.|$)/.test(firmver);
}

async function wrGetYazFiCandidates() {
    if (WR_YAZFI_AVAILABLE === false) return [];

    try {
        var r = await fetch('/ext/YazFi/networkmap_clients.json?_=' + Date.now(), {
            method: 'GET',
            credentials: 'same-origin',
            cache: 'no-store'
        });
        if (!r.ok) {
            if (r.status === 404) WR_YAZFI_AVAILABLE = false;
            return [];
        }
        var data = await r.json();
        if (!Array.isArray(data)) return [];
        WR_YAZFI_AVAILABLE = true;
        return data;
    } catch (_) {
        return [];
    }
}

function wrMergeYazFiCandidates(live, yazfiClients) {
    if (!live || typeof live !== 'object' || Array.isArray(live)) return 0;
    if (!Array.isArray(yazfiClients) || !yazfiClients.length) return 0;

    var existing = new Set();
    Object.entries(live).forEach(function(entry) {
        var client = entry[1] || {};
        var mac = wrNormMac(client.mac || entry[0]);
        if (wrIsMac(mac)) existing.add(mac);
    });

    var imported = 0;
    yazfiClients.forEach(function(guest) {
        if (!guest) return;

        var mac = wrNormMac(guest.mac);
        var ip = String(guest.ip || '').trim();
        if (!wrIsMac(mac) || !ip || existing.has(mac)) return;

        var iface = String(guest.iface || '').trim();
        var ifaceMatch = iface.match(/^wl([0-9]+)(?:\.[0-9]+)?$/i);
        if (!ifaceMatch) iface = '';

        var isWL = guest.isWL === undefined || guest.isWL === null
            ? '' : String(guest.isWL).trim();
        if (!isWL && ifaceMatch) isWL = String(Number(ifaceMatch[1]) + 1);
        var isWLNum = Number(isWL);
        if (!Number.isFinite(isWLNum) || Math.floor(isWLNum) !== isWLNum || isWLNum <= 0) return;

        var candidate = {
            mac: mac,
            ip: ip,
            name: guest.name ? String(guest.name) : '',
            isWL: String(isWLNum),
            _wrSource: 'yazfi'
        };

        var isGN = guest.isGN === undefined || guest.isGN === null
            ? '' : String(guest.isGN).trim();
        var isGNNum = Number(isGN);
        if (isGN && Number.isFinite(isGNNum) && Math.floor(isGNNum) === isGNNum && isGNNum > 0)
            candidate.isGN = String(isGNNum);
        if (guest.rssi !== undefined && guest.rssi !== null && String(guest.rssi).trim() !== '')
            candidate.rssi = String(guest.rssi);
        if (iface) candidate.ifname = iface;
        if (guest.curTx !== undefined && guest.curTx !== null)
            candidate.curTx = String(guest.curTx);
        if (guest.curRx !== undefined && guest.curRx !== null)
            candidate.curRx = String(guest.curRx);
        if (guest.wlConnectTime)
            candidate.wlConnectTime = String(guest.wlConnectTime);

        live[mac] = candidate;
        existing.add(mac);
        imported++;
    });

    return imported;
}

async function wrDiagLatest(db, content, filter) {
    var r = await fetch('/get_diag_latest_content_data.cgi', {
        method: 'POST',
        credentials: 'same-origin',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: new URLSearchParams({ db: db, content: content, filter: filter || '' })
    });
    if (!r.ok) throw new Error('latest diagnostic API HTTP ' + r.status);
    return r.json();
}

function wrDiagLegacyDuration(db) {
    // stainfo is sampled frequently and can become large over a long window.
    // Ten minutes is ample for current client telemetry while keeping 388
    // responses bounded. sys_detect is much smaller, so retain a one-hour
    // window for node CPU/memory/temperature reporting tolerance.
    return db === 'stainfo' ? 600 : 3600;
}

async function wrDiag388(db, content, filter) {
    // Legacy diagnostic queries use router-relative Unix time when available,
    // even if the remote browser's clock is inaccurate. The fallback is for
    // API compatibility only; displayed times never use browser time.
    var routerNow = wrCurrentRouterTime();
    var params = new URLSearchParams({
        db: db,
        content: content,
        ts: Math.floor((routerNow ? routerNow.getTime() : Date.now()) / 1000),
        duration: wrDiagLegacyDuration(db),
        filter: filter || ''
    });
    var r = await fetch('/get_diag_content_data.cgi?' + params.toString(), {
        method: 'GET',
        credentials: 'same-origin',
        cache: 'no-store'
    });
    if (!r.ok) throw new Error('legacy diagnostic API HTTP ' + r.status);

    var data = await r.json();
    // The 388 endpoint returns historical rows. Keep them newest-first so
    // callers that need one row see current data, while batch callers can
    // still collapse the full result by station MAC.
    if (data && Array.isArray(data.contents)) {
        data.contents = data.contents.slice().sort(function(a, b) {
            return Number((b && b[0]) || 0) - Number((a && a[0]) || 0);
        });
    }
    return data;
}

// Diagnostic telemetry is exposed through different WebUI CGI endpoints by
// firmware generation. Detect the working endpoint once per page session.
// Promise sharing is important on 388 because several AiMesh node/station
// requests are launched together during report refresh.
var WR_DIAG_API = 'unknown'; // unknown | latest | legacy
var WR_DIAG_PROBE_PROMISE = null;

// wifi_detect BSSID mappings describe router/node BSS topology, not an
// individual station. Cache successful exact lookups for the lifetime of the
// generated page. A changed BSSID naturally creates a new cache key, while
// promise sharing prevents simultaneous clients from duplicating the same CGI
// request during the first refresh.
var WR_WIFI_BSSID_CACHE = new Map();
var WR_WIFI_BSSID_PENDING = new Map();
var WR_WIFI_BSSID_FAILURES = new Map();

function wrDiagRequestKey(db, content, filter) {
    return String(db) + '\n' + String(content) + '\n' + String(filter || '');
}

async function wrProbeDiagApi(db, content, filter) {
    if (WR_DIAG_API !== 'unknown') {
        return { api: WR_DIAG_API, key: '', result: null };
    }

    if (!WR_DIAG_PROBE_PROMISE) {
        var probeKey = wrDiagRequestKey(db, content, filter);
        WR_DIAG_PROBE_PROMISE = (async function() {
            try {
                var latestResult = await wrDiagLatest(db, content, filter);
                WR_DIAG_API = 'latest';
                return { api: 'latest', key: probeKey, result: latestResult };
            } catch (latestError) {
                try {
                    var legacyResult = await wrDiag388(db, content, filter);
                    WR_DIAG_API = 'legacy';
                    console.info('Wireless Report: using 388 legacy diagnostic API.');
                    return { api: 'legacy', key: probeKey, result: legacyResult };
                } catch (legacyError) {
                    var error = new Error('No supported diagnostic API responded');
                    error.latestError = latestError;
                    error.legacyError = legacyError;
                    throw error;
                }
            }
        })();
    }

    try {
        return await WR_DIAG_PROBE_PROMISE;
    } catch (e) {
        // Permit a future refresh to retry after a transient httpd/network error.
        WR_DIAG_API = 'unknown';
        WR_DIAG_PROBE_PROMISE = null;
        throw e;
    }
}

async function wrDiag(db, content, filter) {
    if (WR_DIAG_API === 'latest') return wrDiagLatest(db, content, filter);
    if (WR_DIAG_API === 'legacy') return wrDiag388(db, content, filter);

    var key = wrDiagRequestKey(db, content, filter);
    var probe = await wrProbeDiagApi(db, content, filter);
    if (probe.key === key) return probe.result;

    return probe.api === 'legacy'
        ? wrDiag388(db, content, filter)
        : wrDiagLatest(db, content, filter);
}

async function wrWifiDetectBssid(nodeMac, bssid) {
    var targetNode = wrNormMac(nodeMac);
    var targetBssid = wrNormMac(bssid);
    if (!wrIsMac(targetNode) || !wrIsMac(targetBssid)) return null;

    var key = targetNode + '|' + targetBssid;
    if (WR_WIFI_BSSID_CACHE.has(key)) return WR_WIFI_BSSID_CACHE.get(key);
    if (WR_WIFI_BSSID_PENDING.has(key)) return WR_WIFI_BSSID_PENDING.get(key);

    // Do not turn one transient/empty topology lookup into N identical CGI calls
    // for N clients on the same BSS. Suppress failures briefly, then allow a later
    // refresh to retry without requiring a page reload.
    var failedAt = Number(WR_WIFI_BSSID_FAILURES.get(key) || 0);
    if (failedAt && Date.now() - failedAt < 5000) return null;

    var promise = (async function() {
        try {
            var columns = ['data_time', 'node_type', 'node_ip', 'node_mac', 'band', 'ifname', 'mac'];
            var filter =
                'node_mac>txt>' + targetNode + '>0;' +
                'mac>txt>' + targetBssid + '>0;';
            var data = await wrDiag('wifi_detect', columns.join(';'), filter);
            var rows = data && Array.isArray(data.contents) ? data.contents : [];
            var best = null;

            rows.forEach(function(row) {
                if (!Array.isArray(row)) return;
                var rowNode = wrNormMac(row[3]);
                var rowMac = wrNormMac(row[6]);
                var iface = String(row[5] || '').trim();
                if (rowNode !== targetNode || rowMac !== targetBssid ||
                    !/^wl[0-9]+(?:\.[0-9]+)?$/i.test(iface)) return;

                var candidate = {
                    time: Number(row[0]) || 0,
                    nodeMac: rowNode,
                    bssid: rowMac,
                    band: wrNormalizeBand(row[4]),
                    iface: iface
                };
                if (!best || candidate.time > best.time) best = candidate;
            });

            if (best) {
                WR_WIFI_BSSID_CACHE.set(key, best);
                WR_WIFI_BSSID_FAILURES.delete(key);
            } else {
                WR_WIFI_BSSID_FAILURES.set(key, Date.now());
            }
            return best;
        } catch (e) {
            WR_WIFI_BSSID_FAILURES.set(key, Date.now());
            throw e;
        }
    })();

    WR_WIFI_BSSID_PENDING.set(key, promise);
    try {
        return await promise;
    } finally {
        WR_WIFI_BSSID_PENDING.delete(key);
    }
}

function wrNodeDiagFromRow(row) {
    if (!row) return null;
    return {
        timestamp: Number(row[0]),
        nodeType: row[1],
        ip: row[2],
        mac: wrNormMac(row[3]),
        cpuUsage: wrNumber(row[4]),
        memoryUsage: wrNumber(row[5]),
        cpuTemp: wrNumber(row[6])
    };
}

async function wrGetNodeDiag(mac) {
    var cols = ['data_time', 'node_type', 'node_ip', 'node_mac', 'cpu_usage', 'mem_usage', 'cpu_temp'];
    var targetMac = wrNormMac(mac);
    var data = await wrDiag(
        'sys_detect',
        cols.join(';'),
        'node_mac>txt>' + targetMac + '>0;'
    );
    var rows = data && Array.isArray(data.contents) ? data.contents : [];
    var latest = null;
    rows.forEach(function(row) {
        if (!row || wrNormMac(row[3]) !== targetMac) return;
        if (!latest || Number(row[0]) > Number(latest[0])) latest = row;
    });
    return wrNodeDiagFromRow(latest);
}

function wrCpuUsageBetween(first, second) {
    var totalDelta = 0;
    var usageDelta = 0;
    first = first || {};
    second = second || {};

    // GT-BE98 Pro cpu_usage() schema:
    // cpu_usage.cpu0.total / cpu_usage.cpu0.usage, etc.
    Object.keys(second).forEach(function(key) {
        if (!/^cpu[0-9]+$/.test(key)) return;
        var before = first[key] || {};
        var after = second[key] || {};
        var beforeTotal = wrNumber(before.total);
        var afterTotal = wrNumber(after.total);
        var beforeUsage = wrNumber(before.usage);
        var afterUsage = wrNumber(after.usage);
        if (!Number.isFinite(beforeTotal) || !Number.isFinite(afterTotal) ||
            !Number.isFinite(beforeUsage) || !Number.isFinite(afterUsage)) return;
        var td = afterTotal - beforeTotal;
        var ud = afterUsage - beforeUsage;
        if (td > 0 && ud >= 0) {
            totalDelta += td;
            usageDelta += ud;
        }
    });
    return totalDelta > 0 ? Math.round((usageDelta / totalDelta) * 100) : null;
}

function wrMemoryUsage(memory) {
    memory = memory || {};
    var total = wrNumber(memory.total);
    // ASUS exposes raw used (includes reclaimable cache) and simple_used.
    // simple_used is the useful human-facing utilization value.
    var used = wrNumber(memory.simple_used);
    if (!Number.isFinite(used)) used = wrNumber(memory.used);
    if (!Number.isFinite(total) || total <= 0 || !Number.isFinite(used)) return null;
    return Math.round((used / total) * 100);
}

async function wrGetMainMemoryUsage() {
    // Keep the primary-router memory source aligned with ASUS' human-facing
    // memory_usage().simple_used value. sys_detect is used for CPU consistency,
    // but this direct memory hook has already proven to match the native WebUI.
    var response = await wrAppGet('memory_usage();');
    var memory = (response && response.memory_usage) || {};
    var usage = wrMemoryUsage(memory);
    if (usage === null) {
        throw new Error('primary memory response did not contain usable counters');
    }
    return usage;
}

async function wrGetMainCpuFallback() {
    // sys_detect is the preferred CPU source for both the controller and nodes.
    // If a firmware does not publish a controller row, take two nearby counter
    // samples instead. Never span the full report refresh, which measures the
    // CPU work caused by Wireless Report itself and inflates the displayed load.
    async function sample() {
        var response = await wrAppGet('cpu_usage();');
        return (response && response.cpu_usage) || {};
    }

    var first = await sample();
    await new Promise(function(resolve) { setTimeout(resolve, 500); });
    var second = await sample();
    var cpu = wrCpuUsageBetween(first, second);
    if (cpu === null) {
        throw new Error('primary CPU fallback did not contain usable counters');
    }
    return cpu;
}

function wrNodeIsExplicitlyOffline(node) {
    if (!node) return false;

    // Match the original v2.1.0 presentation behavior: an unavailable node is
    // omitted from the report rather than shown with a status label. ASUS's
    // AiMesh inventory exposes the online field; use only explicit boolean-style
    // state signals here. Do not interpret the generic status field as an enum.
    if (node.online !== undefined && node.online !== null && node.online !== '') {
        return String(node.online) !== '1';
    }
    if (node.isOnline !== undefined && node.isOnline !== null && node.isOnline !== '') {
        var raw = String(node.isOnline).toLowerCase();
        if (node.isOnline === false || raw === 'false' || raw === '0') return true;
        if (node.isOnline === true || raw === 'true' || raw === '1') return false;
    }

    // If ASUS omits the explicit state flag, keep the node rather than risk
    // hiding a healthy node because a firmware exposes a different schema.
    return false;
}

function wrStaFromRow(row) {
    if (!row) return null;
    var obj = {};
    WR_STA_COLUMNS.forEach(function(name, i) { obj[name] = row[i]; });
    return obj;
}

async function wrGetStaRows(nodeMac) {
    try {
        var targetNode = wrNormMac(nodeMac);
        var filter = 'node_mac>txt>' + targetNode + '>0;sta_active>txt>1>0;';
        var data = await wrDiag('stainfo', WR_STA_COLUMNS.join(';'), filter);
        var rows = data && Array.isArray(data.contents) ? data.contents : [];
        var latestBySta = new Map();

        // 3006/latest may return only one latest broad-match row; 388/history
        // may return many samples per station. In either case expose at most the
        // newest active sample for each station to the rest of the report.
        rows.forEach(function(row) {
            var obj = wrStaFromRow(row);
            if (!obj || wrNormMac(obj.node_mac) !== targetNode || String(obj.sta_active) !== '1') return;
            var staMac = wrNormMac(obj.sta_mac);
            if (!staMac) return;
            var old = latestBySta.get(staMac);
            if (!old || Number(obj.data_time) > Number(old.data_time)) latestBySta.set(staMac, obj);
        });
        return Array.from(latestBySta.values());
    } catch (e) {
        console.warn('STAINFO batch query failed for ' + nodeMac, e);
        return [];
    }
}

async function wrGetSta(nodeMac, staMac, expectedBand) {
    try {
        var targetNode = wrNormMac(nodeMac);
        var targetSta = wrNormMac(staMac);
        var targetBand = wrNormalizeBand(expectedBand);
        var filter =
            'node_mac>txt>' + targetNode + '>0;' +
            'sta_mac>txt>' + targetSta + '>0;' +
            'sta_active>txt>1>0;';
        var data = await wrDiag('stainfo', WR_STA_COLUMNS.join(';'), filter);
        var rows = data && Array.isArray(data.contents) ? data.contents : [];
        var latest = null;
        var latestBandMatch = null;

        rows.forEach(function(row) {
            var obj = wrStaFromRow(row);
            if (!obj || wrNormMac(obj.node_mac) !== targetNode ||
                wrNormMac(obj.sta_mac) !== targetSta || String(obj.sta_active) !== '1') return;
            if (!latest || Number(obj.data_time) > Number(latest.data_time)) latest = obj;
            if (targetBand && wrNormalizeBand(obj.sta_band) === targetBand &&
                (!latestBandMatch || Number(obj.data_time) > Number(latestBandMatch.data_time))) {
                latestBandMatch = obj;
            }
        });
        return latestBandMatch || latest;
    } catch (_) {
        return null;
    }
}

function wrGetStaCached(cache, nodeMac, staMac, expectedBand) {
    // Exact station lookups are safe to share only within one report refresh.
    // Never retain this cache between refreshes: parent/radio telemetry can
    // legitimately change during a roam. Store the Promise so overlapping
    // consumers also share one diagnostic request.
    if (!(cache instanceof Map)) return wrGetSta(nodeMac, staMac, expectedBand);

    var targetNode = wrNormMac(nodeMac);
    var targetSta = wrNormMac(staMac);
    var targetBand = wrNormalizeBand(expectedBand);
    var key = targetNode + '|' + targetSta + '|' + targetBand;
    if (!cache.has(key)) {
        var pending = wrGetSta(targetNode, targetSta, targetBand).then(function(result) {
            // Keep successful telemetry for this refresh, but do not freeze a
            // transient miss. ASUS can publish stainfo shortly after association,
            // so a later resolver in the same refresh must be allowed to retry.
            if (!result && cache.get(key) === pending) cache.delete(key);
            return result;
        }, function(error) {
            if (cache.get(key) === pending) cache.delete(key);
            throw error;
        });
        cache.set(key, pending);
    }
    return cache.get(key);
}

function wrIndexSta(rows) {
    var map = new Map();
    rows.forEach(function(sta) {
        var mac = wrNormMac(sta.sta_mac);
        if (!mac) return;
        var old = map.get(mac);
        if (!old || Number(sta.data_time) > Number(old.data_time)) map.set(mac, sta);
    });
    return map;
}

function wrLooksWireless(c) {
    if (!c) return false;
    // Network Map can retain an old SSID/RSSI/rates/isWL tuple after a station
    // disconnects. An explicit offline state therefore wins over those cached
    // fields; driver/stainfo absence must not be backfilled from stale telemetry.
    if (c.isOnline !== undefined && (c.isOnline === false || String(c.isOnline) === '0')) return false;
    if (c.isWL !== undefined && c.isWL !== null && c.isWL !== '') {
        var w = Number(c.isWL);
        if (Number.isFinite(w)) return w > 0;
    }
    return Boolean(c.ssid || c.wlAuth || c.amesh_papMac || c.amesh_pap_mac);
}

function wrNodeDisplayName(node) {
    var ip = String(wrFirst(node, ['ip', 'ip_addr', 'ipAddr']) || '');
    var custom = WR_CUSTOM_NODE_NAMES[ip];
    return custom || wrFirst(node, ['name', 'nickName', 'model_name', 'product_id', 'alias']) || ip || wrNormMac(wrFirst(node, ['mac', 'mac_addr']));
}

function wrRenderRow(item, history, known, firstHistoryLoad) {
    var c = item.client;
    var saved = item.saved;
    var sta = item.sta;
    var mac = item.mac;
    var rawIp = wrFirst(c, ['ip']) || '';
    var rawName = wrClientName(mac, c, saved);
    var rawSsid = item.resolvedSsid || wrFirst(c, ['ssid']) || wrFirst(saved, ['ssid']) || '';
    var ip = rawIp.length > 15 ? rawIp.slice(0, 15) : rawIp;
    var name = rawName.length > 20 ? rawName.slice(0, 20) : rawName;
    // var ssid = rawSsid.length > 15 ? rawSsid.slice(0, 15) : rawSsid;
    var ssid = rawSsid;
    var iface = wrStaIface(sta, c, item.node, item.wrFallbackIface);
    var rssi = wrItemRssi(item);
    var rx = sta && sta.sta_rx !== undefined ? Math.round(wrNumber(sta.sta_rx)) : Math.round(wrNumber(c.curRx));
    var tx = sta && sta.sta_tx !== undefined ? Math.round(wrNumber(sta.sta_tx)) : Math.round(wrNumber(c.curTx));
    var connected = sta && sta.conn_time !== undefined ? sta.conn_time : c.wlConnectTime;
    var quality = wrQuality(rssi);
    var trend = wrGetTrend(item, rssi, history);
    var isNew = !firstHistoryLoad && !known[mac] ? 'new-device-row' : '';
    var ipColorStyle = (WR_CONFIG.hostColor === 1) ? "" : "color: #64d2ff;";
    var macColorStyle = (WR_CONFIG.hostColor === 1) ? "color: #64d2ff;" : "";
    var nodeMarker = '';

    if (item.node) {
        var markerColor = wrNodeColor(item.nodeIndex, item.node);
        var hiddenNodeNum = "<span class='hidden-node-number' style='display:none;'>" + (item.nodeIndex + 1) + "</span>";
        var nodeMarker = "<sup style='color:" + markerColor + ";'>" + (item.nodeIndex + 1) + "</sup>";
        if (WR_CONFIG.hostColor) {
            name = "<span style='color:" + markerColor + ";'>" + wrEscape(name) + "</span>" + hiddenNodeNum;
        } else {
            name = "<span style='color:#ffffff;'>" + wrEscape(name) + "</span>" + nodeMarker + hiddenNodeNum;
        }
    } else if (WR_CONFIG.hostColor) {
        name = "<span style='color:" + WR_CONFIG.mainColor + ";'>" + wrEscape(name) + "</span>";
    } else {
        name = wrEscape(name);
    }

    var rxText = Number.isFinite(rx) && rx >= 0 ? rx : 1;
    if (rxText === 0) rxText = 1;
    var txText = Number.isFinite(tx) && tx >= 0 ? tx : 1;
    if (txText === 0) txText = 1;
    if (rxText === 1 && txText === 1) {
        rxText = 1;
        txText = 72;
    }

    if (rxText > txText) {
        var T = rxText;
        rxText = txText;
        txText = T;
    }

    var rateText = rxText + ' / ' + txText;
    var rateSort = txText;
    var rssiText = Number.isFinite(rssi) && rssi < 0 && rssi >= -120 ? rssi : '--';
    var bars = quality.bars ? "<span class='rssi_bars " + quality.cls + "'>" + quality.bars + "</span>" : '';

    return "<tr class='" + isNew + "'>" +
        "<td style='text-align:left;'>" + name + "</td>" +
        "<td><span class='mac-val' style='" + macColorStyle + "' data-sort='" + wrEscape(mac) + "'>" + wrEscape(mac) + "</span>" +
        "<span class='ip-val' style='" + ipColorStyle + "' data-sort='" + wrIpSort(ip) + "'>" + wrEscape(wrDisplayIp(ip) || '--') + "</span></td>" +
        "<td data-sort='" + (Number.isFinite(rssi) ? rssi : -999) + "' class='rssi-container'>" +
            bars + " <span style='" + quality.style + "'>" + rssiText + "</span> " + trend + "</td>" +
        "<td data-sort='" + rateSort + "' style='" + quality.style + "text-align:center;'>" + wrEscape(rateText) + "</td>" +
        "<td><span class='ssid-val' data-sort='" + wrEscape(ssid) + "'>" + wrEscape(ssid || '--') + "</span>" +
        "<span class='iface-val' data-sort='" + wrEscape(iface) + "'>" + wrEscape(iface || '--') + "</span></td>" +
        wrBandHtml(sta, c, item.meshLinkNode, item.node, item.wrFallbackBand) +
        "<td>" + wrFormatConnection(connected) + "</td>" +
        "</tr>";
}

function wrApplyRssiCounts(items) {
    var counts = { excellent: 0, good: 0, fair: 0, poor: 0 };
    items.forEach(function(item) {
        var rssi = wrItemRssi(item);
        var q = wrQuality(rssi);
        if (q.key) counts[q.key]++;
    });

    Object.keys(counts).forEach(function(key) {
        document.querySelectorAll('.wr-rssi-' + key).forEach(function(el) {
            el.textContent = counts[key];
        });
    });
}

function wrSetHtml(id, html) {
    var el = document.getElementById(id);
    if (el) el.innerHTML = html;
}

function wrSetText(id, text) {
    var el = document.getElementById(id);
    if (el) el.textContent = text;
}

function wrSetMetric(id, value, suffix) {
    var el = document.getElementById(id);
    if (!el) return;
    el.className = wrMetricClass(value);
    el.textContent = value === null || value === undefined ? '--' : value + (suffix || '');
}

function wrRestoreTableState() {
    var ids = ['allTable', 'mainTable', 'nodeTable', 'popMainTable', 'popNodeTable'];
    ids.forEach(function(id) {
        var tableObj = document.getElementById(id);
        if (!tableObj || !tableObj.rows || tableObj.rows.length <= 1) return;
        var ipState = localStorage.getItem('toggle_' + id + '_show-ip');
        var ipHeader = tableObj.querySelector('thead th:nth-child(2)');
        if (ipState === 'true' || ipState === null) {
            tableObj.classList.add('show-ip');
            if (ipHeader) ipHeader.innerHTML = 'IP ADDRESS ⇅';
        } else {
            tableObj.classList.remove('show-ip');
            if (ipHeader) ipHeader.innerHTML = 'MAC ADDRESS ⇅';
        }
        var ifaceState = localStorage.getItem('toggle_' + id + '_show-iface');
        var ifaceHeader = tableObj.querySelector('thead th:nth-child(5)');
        if (ifaceState === 'true') {
            tableObj.classList.add('show-iface');
            if (ifaceHeader) ifaceHeader.innerHTML = 'IFACE ⇅';
        } else {
            tableObj.classList.remove('show-iface');
            if (ifaceHeader) ifaceHeader.innerHTML = 'SSID ⇅';
        }
        var savedCol = localStorage.getItem('savedSortCol_' + id);
        var savedDir = localStorage.getItem('savedSortDir_' + id);
        try {
            if (savedCol !== null) sortTable(parseInt(savedCol, 10), id, true, savedDir === 'desc');
            else sortTable(2, id, false, true);
        } catch (e) {
            console.warn('Sort restore failed for ' + id, e);
        }
    });
}

async function wrResolveSta(item, staMaps, exactStaCache) {
    var nodeMac = item.nodeMac;
    if (!nodeMac) return null;
    var map = staMaps.get(nodeMac);
    var candidates = wrGetMloCandidates(item.mac, item.client, item.saved);
    var expectedBand = wrStaExpectedBandHint(item.node, item.client);
    var best = null;
    if (map) {
        candidates.forEach(function(candidate) {
            var found = map.get(candidate);
            if (found && (!best || Number(found.data_time) > Number(best.data_time))) best = found;
        });
    }

    // On some 388 AiMesh nodes conn_diag can leave more than one radio sample
    // marked active for the same station. The broad node query then occasionally
    // hands us the other radio (for example 2G while get_clientlist().isWL still
    // identifies the client as 5G). Accept the batch fast-path only when its band
    // agrees with that live-client hint; otherwise do the exact per-client query
    // and prefer the newest row from the expected band.
    if (best && (!expectedBand || wrNormalizeBand(best.sta_band) === expectedBand)) return best;

    var fallback = best;

    // ASUS get_diag_latest_content_data.cgi returns only one/latest matching
    // stainfo row for a broad node_mac query on the tested GT-BE98 Pro.
    // Therefore the batch map is only a fast-path hint, not a complete station
    // inventory. Fall back to the proven per-client node_mac + sta_mac query
    // for BOTH primary-router and AiMesh-node clients when the batch map misses
    // or a legacy batch row disagrees with the live-client band.
    best = null;
    for (var i = 0; i < candidates.length; i++) {
        var found = await wrGetStaCached(exactStaCache, nodeMac, candidates[i], expectedBand);
        if (found && (!best || Number(found.data_time) > Number(best.data_time))) best = found;
    }
    return best || fallback;
}

async function wrResolveStaOnOtherAps(item, staTargets, nodeByMac, mainMac, staMaps, exactStaCache) {
    if (!item || !item.nodeMac || !Array.isArray(staTargets)) return null;

    var claimedNodeMac = wrNormMac(item.nodeMac);
    var candidates = wrGetMloCandidates(item.mac, item.client, item.saved);
    var matches = [];

    // Network Map's amesh_papMac can lag a client roam in either direction:
    // node -> primary or primary -> node. Only enter this path after the claimed
    // AP's normal exact resolution returned nothing, then probe the other known
    // APs using the same exact active-station query. This deliberately does not
    // use MAC prefixes or SSID guesses.
    for (var targetIndex = 0; targetIndex < staTargets.length; targetIndex++) {
        var targetNodeMac = wrNormMac(staTargets[targetIndex]);
        if (!targetNodeMac || targetNodeMac === claimedNodeMac) continue;

        // The diagnostic endpoint generation belongs to the controller, but the
        // client-radio semantics belong to the AP being queried. A 3006 primary
        // can manage a 3004/388 node (and vice versa), so derive the legacy band
        // hint per target AP instead of from WR_DIAG_API alone. The primary uses
        // the controller's own API family; AiMesh nodes use their advertised
        // firmware/capability semantics through wrStaExpectedBandHint().
        var targetNodeInfo =
            nodeByMac instanceof Map ? nodeByMac.get(targetNodeMac) : null;
        var targetNode = targetNodeInfo ? targetNodeInfo.node : null;
        var expectedBand = wrStaExpectedBandHint(targetNode, item.client);

        var best = null;

        // The report already fetched one broad stainfo snapshot for every online
        // AP. Reuse an exact candidate from that map when its band is acceptable
        // instead of immediately issuing another CGI request. On latest/3006 the
        // broad query can be incomplete, so a map miss (or legacy band mismatch)
        // still falls through to the exact per-client query.
        var targetMap = staMaps instanceof Map ? staMaps.get(targetNodeMac) : null;
        if (targetMap) {
            candidates.forEach(function(candidate) {
                var found = targetMap.get(candidate);
                if (found && (!best || Number(found.data_time) > Number(best.data_time))) best = found;
            });
        }
        if (best && (!expectedBand || wrNormalizeBand(best.sta_band) === expectedBand)) {
            matches.push({ nodeMac: targetNodeMac, sta: best });
            continue;
        }

        best = null;
        for (var candidateIndex = 0; candidateIndex < candidates.length; candidateIndex++) {
            var found = await wrGetStaCached(
                exactStaCache,
                targetNodeMac,
                candidates[candidateIndex],
                expectedBand
            );
            if (found && (!best || Number(found.data_time) > Number(best.data_time))) best = found;
        }
        if (best) matches.push({ nodeMac: targetNodeMac, sta: best });
    }

    // Cross-AP relocation is intentionally stricter than normal station
    // selection. data_time is a telemetry sample timestamp, not proof of which
    // AP owns the current association. If more than one other AP still reports
    // this exact station active, treat the roam as ambiguous and leave it
    // unresolved for this refresh rather than guessing.
    if (matches.length !== 1) return null;

    var winner = matches[0];
    var winnerNodeMac = wrNormMac(winner.nodeMac);
    if (winnerNodeMac === wrNormMac(mainMac)) {
        return {
            sta: winner.sta,
            nodeMac: winnerNodeMac,
            node: null,
            nodeIndex: -1
        };
    }

    var nodeInfo = nodeByMac instanceof Map ? nodeByMac.get(winnerNodeMac) : null;
    if (!nodeInfo) return null;

    return {
        sta: winner.sta,
        nodeMac: winnerNodeMac,
        node: nodeInfo.node,
        nodeIndex: nodeInfo.index
    };
}

async function loadWirelessReport() {
    // Primary memory starts alongside the ASUS client inventory. Once the controller
    // is known to be YazFi-eligible, its optional discovery feed can do the same on
    // later refreshes without ever probing unsupported 3.0.0.6 firmware.
    var mainMemoryPromise = wrGetMainMemoryUsage().catch(function(e) {
        console.warn('Primary memory query failed', e);
        return null;
    });

    var yazfiCandidatesPromise = WR_YAZFI_ELIGIBLE === true
        ? wrGetYazFiCandidates() : null;

    var base = await wrAppGet(
        'get_cfg_clientlist();' +
        'get_clientlist();' +
        'get_clientlist_from_json_database();' +
        'nvram_get(productid);' +
        'nvram_get(lan_hwaddr);' +
        'nvram_get(ap_wifi_rl);' +
        'nvram_get(firmver);' +
        'nvram_get(buildno);' +
        'nvram_get(extendno);' +
        'uptime();'
    );
    // The controller's response is authoritative for calendar time. Keep the
    // existing single request; no extra CGI endpoint or NVRAM setting needed.
    if (!wrSetRouterClock(base && base.uptime, wrMonotonicTime())) {
        console.warn('Wireless Report: controller uptime() clock/offset unavailable.');
    }

    if (WR_YAZFI_ELIGIBLE === null)
        WR_YAZFI_ELIGIBLE = wrControllerSupportsYazFi(base);
    if (WR_YAZFI_ELIGIBLE && !yazfiCandidatesPromise)
        yazfiCandidatesPromise = wrGetYazFiCandidates();

    var live = base.get_clientlist || {};
    var yazfiCandidates = yazfiCandidatesPromise ? await yazfiCandidatesPromise : [];
    var yazfiImported = wrMergeYazFiCandidates(live, yazfiCandidates);
    if (yazfiImported > 0) {
        console.info('Wireless Report imported ' + yazfiImported + ' YazFi candidate' +
            (yazfiImported === 1 ? '' : 's') + '.');
    }
    var saved = base.get_clientlist_from_json_database || {};
    var allNodes = Array.isArray(base.get_cfg_clientlist) ? base.get_cfg_clientlist : [];
    var mainMac = wrNormMac(base.lan_hwaddr || '');
    var discoveredNodes = allNodes.filter(function(n) {
        var mac = wrNormMac(n.mac || n.mac_addr);
        return wrIsMac(mac) && (!mainMac || mac !== mainMac);
    });

    // v2.1.0 omitted unreachable nodes because failed node collection produced
    // no node output. Recreate that presentation with the controller's explicit
    // online flag. Track omitted-node MACs so stale clients from those nodes are
    // omitted too instead of falling through into the primary-router table.
    var offlineNodeMacs = new Set();
    var nodes = discoveredNodes.filter(function(node) {
        if (!wrNodeIsExplicitlyOffline(node)) return true;
        var mac = wrNormMac(node.mac || node.mac_addr);
        if (mac) offlineNodeMacs.add(mac);
        return false;
    });

    // Check if custom node order exists in CONFIG via WR_CONFIG.meshNodes,
    // otherwise fallback to deterministic IP sorting.
    var customOrder = [];
    if (typeof WR_CONFIG !== 'undefined' && WR_CONFIG.meshNodes) {
        var rawNodes = String(WR_CONFIG.meshNodes).trim().split(/\s+/);
        rawNodes.forEach(function(token) {
            var parts = token.split('|');
            var ip = parts.length > 1 ? parts[1] : parts[0];
            if (ip) customOrder.push(ip);
        });
    }

    // Re-apply/overwrite WR_NODE_COLOR_BY_IP positionally based on the new customOrder sequence
    if (typeof WR_CONFIG !== 'undefined' && WR_CONFIG.nodeColors && customOrder.length > 0) {
        if (typeof WR_NODE_COLOR_BY_IP === 'undefined') {
            WR_NODE_COLOR_BY_IP = {};
        }
        customOrder.forEach(function(ip, index) {
            var sequentialColor = WR_CONFIG.nodeColors[index];
            if (sequentialColor && ip) {
                WR_NODE_COLOR_BY_IP[ip] = sequentialColor;
            }
        });
    }

    nodes.sort(function(a, b) {
        var aip = String(wrFirst(a, ['ip', 'ip_addr', 'ipAddr']) || '');
        var bip = String(wrFirst(b, ['ip', 'ip_addr', 'ipAddr']) || '');

        if (customOrder.length > 0) {
            var aIdx = customOrder.indexOf(aip);
            var bIdx = customOrder.indexOf(bip);
            if (aIdx !== -1 && bIdx !== -1) return aIdx - bIdx;
            if (aIdx !== -1) return -1;
            if (bIdx !== -1) return 1;
        }

        var cmp = wrIpSort(aip).localeCompare(wrIpSort(bip));
        if (cmp) return cmp;
        return wrNormMac(a.mac || a.mac_addr).localeCompare(wrNormMac(b.mac || b.mac_addr));
    });

    var nodeByMac = new Map();
    nodes.forEach(function(node, index) {
        var mac = wrNormMac(node.mac || node.mac_addr);
        nodeByMac.set(mac, { node: node, index: index });
    });

    var staTargets = [];
    if (mainMac) staTargets.push(mainMac);
    nodes.forEach(function(node) {
        var mac = wrNormMac(node.mac || node.mac_addr);
        if (mac && staTargets.indexOf(mac) === -1) staTargets.push(mac);
    });

    var staResults = await Promise.all(staTargets.map(function(mac) { return wrGetStaRows(mac); }));
    var staMaps = new Map();
    staTargets.forEach(function(mac, i) { staMaps.set(mac, wrIndexSta(staResults[i] || [])); });

    // Refresh-scoped only. Exact fallbacks can overlap across normal resolution,
    // MLO candidates and stale-parent recovery, but a later refresh must always
    // be free to observe a new AP/radio association.
    var exactStaCache = new Map();
    var items = [];
    Object.entries(live).forEach(function(entry) {
        var macRaw = entry[0];
        var c = entry[1] || {};
        var mac = wrNormMac(macRaw);
        if (!wrIsMac(mac) || !wrLooksWireless(c)) return;

        // If backhaul display is disabled, skip adding node-to-node links entirely
        if (nodeByMac.has(mac) && WR_CONFIG.backHaul !== 1) {
            return;
        }

        var parent = wrNormMac(c.amesh_papMac || c.amesh_pap_mac);
        if (parent && offlineNodeMacs.has(parent)) return;
        var nodeInfo = nodeByMac.get(parent);

        // If the live-client MAC is itself an AiMesh node MAC, this row is the
        // node/backhaul pseudo-client. Keep it distinct from item.node, which
        // continues to mean an ordinary client associated through that node.
        var meshLinkInfo = nodeByMac.get(mac);
        var savedClient = wrSavedClient(saved, macRaw, mac);
        items.push({
            mac: mac,
            client: c,
            saved: savedClient,
            node: nodeInfo ? nodeInfo.node : null,
            nodeIndex: nodeInfo ? nodeInfo.index : -1,
            nodeMac: nodeInfo ? parent : mainMac,
            meshLinkNode: meshLinkInfo ? meshLinkInfo.node : null
        });
    });

    // Keep per-client stainfo fallback sequential. The diagnostic endpoint may
    // return only one/latest row for a broad node query, so every client missing
    // from the batch fast-path is resolved individually without flooding the CGI.
    for (var itemIndex = 0; itemIndex < items.length; itemIndex++) {
        // Node-self pseudo-clients are not ordinary stainfo stations. Even if a
        // firmware build happens to return a row, its radio need not be the
        // active backhaul selected by re_path, so keep this source isolated.
        if (items[itemIndex].meshLinkNode) {
            items[itemIndex].sta = null;
            continue;
        }
        items[itemIndex].sta = await wrResolveSta(items[itemIndex], staMaps, exactStaCache);

        // AiMesh Network Map can retain the previous amesh_papMac briefly after
        // a roam in either direction. If the claimed AP (primary or node) has no
        // exact active stainfo row, look for the same full/MLO station identity
        // on the other known APs. Relocate only when that evidence is unambiguous
        // so later fallback does not use telemetry from a stale attachment.
        if (!items[itemIndex].sta && items[itemIndex].nodeMac) {
            var relocated = await wrResolveStaOnOtherAps(
                items[itemIndex],
                staTargets,
                nodeByMac,
                mainMac,
                staMaps,
                exactStaCache
            );
            if (relocated) {
                var oldNodeMac = items[itemIndex].nodeMac;
                items[itemIndex].nodeMac = relocated.nodeMac;
                items[itemIndex].node = relocated.node;
                items[itemIndex].nodeIndex = relocated.nodeIndex;
                items[itemIndex].sta = relocated.sta;
                console.warn(
                    'Wireless Report corrected stale AiMesh parent for ' +
                    items[itemIndex].mac + ': ' + oldNodeMac + ' -> ' + relocated.nodeMac
                );
            }
        }
    }

    // Reuse one driver-backed Wireless Log snapshot for both primary SSID and
    // missing-stainfo telemetry recovery. Node BSS topology is discovered from
    // advertised FH BSSIDs. Primary radio topology is discovered from dataarrayN
    // AP BSSIDs. Both routes use exact wifi_detect and cached results instead of
    // assuming wl order or a universal .1/.2 main-BSS suffix.
    var mainInventoryNode = allNodes.find(function(node) {
        return wrNormMac(node && (node.mac || node.mac_addr)) === mainMac;
    }) || null;
    var primaryDriverInventory = { clients: new Map(), radios: new Map() };
    if (WR_DIAG_API === 'latest') {
        try {
            primaryDriverInventory = await wrGetPrimaryDriverInventory();
        } catch (e) {
            console.warn('Wireless Report driver-backed primary inventory lookup failed', e);
        }
    }
    await wrResolveFallbackTelemetry(items, mainMac, mainInventoryNode, primaryDriverInventory, base.ap_wifi_rl);

    // SSID compatibility reuses the same current driver snapshot. For nodes, the
    // discovered FH interface also generalizes the v3.1.9 stale-main-SSID repair
    // beyond wlX.1 while retaining that exact legacy fallback for older nodes.
    await wrResolveClientSsids(items, allNodes, mainMac, primaryDriverInventory.clients);

    // Match v2.1.0's report-wide sample time so the Main, Node and All views show
    // the same timestamp for a given refresh and the persisted sample matches it.
    var historySampleDate = wrCurrentRouterTime();
    var historySampleTime = historySampleDate ? historySampleDate.getTime() : null;
    var historySampleOffset = WR_ROUTER_CLOCK ? WR_ROUTER_CLOCK.offsetMinutes : null;
    items.forEach(function(item) {
        item.historyTime = historySampleTime;
        item.historyOffset = historySampleOffset;
    });
    var mainItems = items.filter(function(item) { return !item.node; });
    var nodeItems = items.filter(function(item) { return !!item.node; });

    // Use the same ASUS sys_detect CPU telemetry for the primary router and
    // AiMesh nodes. This keeps the values comparable and avoids measuring the
    // controller's CPU across Wireless Report's own refresh workload.
    var diagMacs = [];
    if (mainMac) diagMacs.push(mainMac);
    nodes.forEach(function(node) {
        var mac = wrNormMac(node.mac || node.mac_addr);
        if (mac && diagMacs.indexOf(mac) === -1) diagMacs.push(mac);
    });

    var diagPairs = await Promise.all(diagMacs.map(async function(mac) {
        try { return [mac, await wrGetNodeDiag(mac)]; }
        catch (e) {
            console.warn((mac === mainMac ? 'Primary' : 'Node') + ' diagnostic query failed for ' + mac, e);
            return [mac, null];
        }
    }));

    var diagByMac = new Map(diagPairs);
    var history = wrLoadJson('wirelessReportRssiHistory', {});
    var known = wrLoadJson('wirelessReportKnownMacs', {});
    var firstHistoryLoad = Object.keys(known).length === 0;

    // A client's row HTML is identical in its split-table and All-table views.
    // Render it once per refresh and reuse the string instead of recalculating
    // RSSI quality/trend, interface/band presentation and escaping twice.
    var renderedRows = new Map();
    items.forEach(function(item) {
        renderedRows.set(item, wrRenderRow(item, history, known, firstHistoryLoad));
    });

    var mainRows = mainItems.map(function(item) { return renderedRows.get(item); }).join('');
    var nodeRows = nodeItems.map(function(item) { return renderedRows.get(item); }).join('');
    var allRows = items.map(function(item) { return renderedRows.get(item); }).join('');
    document.querySelector('#mainTable tbody').innerHTML = mainRows || "<tr><td colspan='7'>No wireless clients reported on the primary router.</td></tr>";
    document.querySelector('#nodeTable tbody').innerHTML = nodeRows || "<tr><td colspan='7'>No AiMesh-node wireless clients reported.</td></tr>";
    document.querySelector('#allTable tbody').innerHTML = allRows || "<tr><td colspan='7'>No active wireless clients reported.</td></tr>";
    items.forEach(function(item) {
        var rssi = wrItemRssi(item);
        wrStoreRssiHistory(item, rssi, history);
        known[item.mac] = 1;
    });

    localStorage.setItem('wirelessReportRssiHistory', JSON.stringify(history));
    localStorage.setItem('wirelessReportKnownMacs', JSON.stringify(known));
    wrApplyRssiCounts(items);
    wrSetText('wr-grand-total', items.length);
    wrSetText('wr-main-count', mainItems.length);
    wrSetText('wr-node-count', nodeItems.length);
    wrSetText('wr-all-count', items.length);
    var mainDiag = diagByMac.get(mainMac) || null;
    var mainCpu = mainDiag && Number.isFinite(mainDiag.cpuUsage)
        ? Math.round(mainDiag.cpuUsage)
        : null;
    if (mainCpu === null) {
        try {
            mainCpu = await wrGetMainCpuFallback();
        } catch (e) {
            console.warn('Primary CPU fallback query failed', e);
        }
    }
    var mainMemory = await mainMemoryPromise;

    // Preserve a useful value if memory_usage() is unavailable on an unusual
    // firmware build; sys_detect already carries the same percentage for nodes.
    if (mainMemory === null && mainDiag && Number.isFinite(mainDiag.memoryUsage)) {
        mainMemory = Math.round(mainDiag.memoryUsage);
    }
    var mainHealth = { cpuUsage: mainCpu, memoryUsage: mainMemory };

    // Added MAIN_NICK to WR_CONFIG if present, use it as the main router display name instead of productid.
    var mainNameEl = document.getElementById('wr-main-name');
    if (mainNameEl && (!mainNameEl.textContent.trim() || mainNameEl.textContent.includes('Loading'))) {
        var displayName = (typeof WR_CONFIG !== 'undefined' && WR_CONFIG.mainNick) ? WR_CONFIG.mainNick : (base.productid || 'Main Router');
        mainNameEl.textContent = displayName;
        mainNameEl.classList.remove('pulse-active');
    }

    // Set Main Router specific metrics only here
    wrSetMetric('wr-main-cpu', mainHealth.cpuUsage, '%');
    wrSetMetric('wr-main-memory', mainHealth.memoryUsage, '%');
    var uptimeSecs = wrParseUptime(base.uptime);
    wrSetText('wr-main-uptime', wrFormatRouterUptime(uptimeSecs));
    var nodeNamesHtml = [];
    var cpuHtml = [];
    var memHtml = [];
    var nodeCountParts = [];
    var nodeDiagParts = [];

    // BUILD MAIN ROUTER DIAGNOSTIC DETAILS
    var mainNameText = mainNameEl ? mainNameEl.textContent.trim() : (base.productid || 'Main Router');
    var mainIp = String(wrFirst(base, ['lan_ipaddr', 'lan_ip', 'ip']) || window.location.hostname || '');

    if (!window._cachedMainFw) {
        var firmver = String(base.firmver || '').trim();
        var buildno = String(base.buildno || '').trim();
        var extendno = String(base.extendno || '').trim();

        if (firmver && buildno) {
            var detectedFw = firmver.replace(/\./g, '') + '.' + buildno;
            if (extendno && extendno !== '0') detectedFw += '_' + extendno;
            window._cachedMainFw = detectedFw.split('-')[0];
        }
    }
    var mainFw = window._cachedMainFw || '';

    var mainDiag = "<span class='main-color'>" + wrEscape(mainNameText);
    if (mainIp) { mainDiag += " <span style='color:white;'>•</span> " + wrEscape(mainIp); }
    if (mainFw) { mainDiag += " <span style='color:white;'>•</span> FW: " + wrEscape(mainFw); }
    mainDiag += "</span>";

    wrSetHtml('wr-main-footer', mainDiag ? mainDiag : 'No node diagnostic telemetry available.');

    nodes.forEach(function(node, index) {
        var mac = wrNormMac(node.mac || node.mac_addr);
        var ip = String(wrFirst(node, ['ip', 'ip_addr', 'ipAddr']) || '');
        var name = wrNodeDisplayName(node);
        var color = wrNodeColor(index, node);
        var marker = (WR_CONFIG.hostColor === 0 && nodes.length > 1) ? '<sup>' + (index + 1) + '</sup>' : '';
        var diag = diagByMac.get(mac);
        var nodeClientCount = nodeItems.filter(function(item) { return item.nodeIndex === index; }).length;
        nodeNamesHtml.push("<span style='color:" + color + ";'>" + wrEscape(name) + marker + "</span>");
        nodeCountParts.push("<span style='color:" + color + ";'>" + nodeClientCount + "</span>");
        if (diag && diag.cpuUsage !== null) {
            cpuHtml.push("<span class='" + wrMetricClass(diag.cpuUsage) + "'>" + diag.cpuUsage + "%" + "</span>");
        } else {
            cpuHtml.push("<span style='color:" + color + ";'>--" + "</span>");
        }
        if (diag && diag.memoryUsage !== null) {
            memHtml.push("<span class='" + wrMetricClass(diag.memoryUsage) + "'>" + diag.memoryUsage + "%" + "</span>");
        } else {
            memHtml.push("<span style='color:" + color + ";'>--" + "</span>");
        }

        var firmware = wrFirst(node, ['firmware', 'fwver', 'fw_version', 'version']);
        if (firmware) {
            firmware = String(firmware);
            var dashIndex = firmware.indexOf('-');
            if (dashIndex !== -1) {
                firmware = firmware.substring(0, dashIndex);
            }
            var parts = firmware.split('.');
            if (parts.length >= 5) {
                firmware = parts[0] + parts[1] + parts[2] + parts[3] + '.' + parts.slice(4).join('.');
            }
        }
        var details = "<span style='color:" + color + ";'>" +  wrEscape(name);
        if (ip) { details += " <span style='color:white;'>•</span> " + wrEscape(ip); }
        if (firmware) { details += " <span style='color:white;'>•</span> FW: " + wrEscape(firmware); }
        details += "</span>";
        nodeDiagParts.push(details);
    });

    var bullet = " <span style='color:white;'>•</span> ";

    wrSetHtml('wr-node-names', nodeNamesHtml.length ? nodeNamesHtml.join(bullet) : 'No AiMesh nodes detected');
    wrSetHtml('wr-node-cpu', cpuHtml.length ? cpuHtml.join(bullet) : '--');
    wrSetHtml('wr-node-memory', memHtml.length ? memHtml.join(bullet) : '--');
    wrSetHtml('wr-node-count', nodes.length > 1 && nodeCountParts.length ? nodeItems.length + " <span class='right-arrow'>—›</span> " + nodeCountParts.join(bullet) : nodeItems.length);
    wrSetHtml('wr-node-footer', nodeDiagParts.length ? nodeDiagParts.join('<br>') : 'No node diagnostic telemetry available.');

    var nodeNamesEl = document.getElementById('wr-node-names');
    if (nodeNamesEl) {
        nodeNamesEl.classList.remove('pulse-active');
    }

    // ASSEMBLED ALL-DEVICES COMBINED METRICS
    var allCpuCombined = [
        "<span class='" + wrMetricClass(mainHealth.cpuUsage) + "'>" + (mainHealth.cpuUsage !== null ? mainHealth.cpuUsage + "%" : "--") + "</span>"
    ].concat(cpuHtml);
    wrSetHtml('wr-all-cpu', allCpuCombined.join(bullet));

    var allMemCombined = [
        "<span class='" + wrMetricClass(mainHealth.memoryUsage) + "'>" + (mainHealth.memoryUsage !== null ? mainHealth.memoryUsage + "%" : "--") + "</span>"
    ].concat(memHtml);
    wrSetHtml('wr-all-memory', allMemCombined.join(bullet));

    var mainColoredCount = "<span class='main-color'>" + mainItems.length + "</span>";
    var allDeviceParts = [mainColoredCount].concat(nodeCountParts);
    wrSetHtml('wr-all-count', nodes.length > 1 && nodeCountParts.length ? items.length + " <span class='right-arrow'>—›</span> " + allDeviceParts.join(bullet) : items.length);

    var allNames = ["<span style='color:" + WR_CONFIG.mainColor + ";'>" + wrEscape(document.getElementById('wr-main-name').textContent) + "</span>"];
    allNames = allNames.concat(nodeNamesHtml);
    wrSetHtml('wr-all-names', allNames.join(bullet));
    var allNamesEl = document.getElementById('wr-all-names');
    if (allNamesEl) {
        allNamesEl.classList.remove('pulse-active');
    }

    var allDiagParts = [mainDiag].concat(nodeDiagParts.slice());
    wrSetHtml('wr-all-footer', allDiagParts.length ? allDiagParts.join('<br>') : 'No diagnostic telemetry available.');

    var nodeCol = document.getElementById('nodeCol');
    if (nodeCol) nodeCol.style.display = nodes.length ? 'flex' : 'none';

    // Apply dynamic font sizing based on node count (TEMP_STYLE)
    var nodeCount = nodes.length;
    var tempStyle = "";
    if (nodeCount > 4) {
        tempStyle = "text-align: center; justify-content: flex-start; font-size: 10px;";
    } else if (nodeCount === 4) {
        tempStyle = "text-align: center; justify-content: flex-start; font-size: 13px;";
    } else {
        tempStyle = "text-align: center; justify-content: center;";
    }

    ['wr-all-cpu', 'wr-all-memory', 'wr-node-cpu', 'wr-node-memory'].forEach(function(id) {
        var el = document.getElementById(id);
        if (el) {
            el.style.cssText += tempStyle;
        }
    });

    wrRestoreTableState();
    if (localStorage.getItem('wifiReportPopoutOpen') === 'true') {
        openPopout();
        wrRestoreTableState();
    }
}

async function initial() {
    show_menu();
    wrRemoveLiveCacheBuster();
    wrStartLiveReloadWatcher();
    wrPrepareRssiHistoryStorage();
    var savedView = localStorage.getItem('wifiReportView') || 'split';
    switchTab(savedView);
    var selectEl = document.getElementById('refresh-option');
    var savedRate = localStorage.getItem('wifiReportAutoRefresh') || '0';
    if (selectEl) selectEl.value = savedRate;
    initAutoRefresh(parseInt(savedRate, 10));
    await triggerRefresh();
}

var timeLeft = 0;
var refreshTimer = null;
var isRefreshing = false;

if (typeof WR_CONFIG !== 'undefined') {
    if (!WR_CONFIG.runtimeTracking) {
        localStorage.removeItem('wirelessReportRuntimeStats');
        var wrapper = document.querySelector('.button-refresh');
        var btn = document.querySelector('.button-trigger');
        if (wrapper) wrapper.style.removeProperty('--avg-text');
        if (btn) btn.style.removeProperty('--highlow-text');
    }
}

function applyService(service) {
    const currentPage = window.location.pathname.replace(/^\//, '');

    const body = 'action_mode=apply&rc_service=' + service +
                 '&current_page=' + encodeURIComponent(currentPage) +
                 '&next_page=' + encodeURIComponent(currentPage);

    return fetch('/apply.cgi', {
        method: 'POST',
        body: body
    });
    // applyService('start_wireless_service')
}

let optionsTimeout = null;
function toggleOptionsRow() {
    var secondaryRow = document.getElementById('secondaryButtonRow');
    var optionsBtn = document.getElementById('btnOptionsToggle');
    if (optionsTimeout) {
        clearTimeout(optionsTimeout);
        optionsTimeout = null;
    }
    if (secondaryRow.style.display === "none" || secondaryRow.style.display === "") {
        secondaryRow.style.display = "flex";
        optionsBtn.classList.add('active');
        optionsTimeout = setTimeout(function() {
            secondaryRow.style.display = "none";
            optionsBtn.classList.remove('active');
            optionsTimeout = null;
        }, 30000);
    } else {
        secondaryRow.style.display = "none";
        optionsBtn.classList.remove('active');
    }
}

// Only needed for button hover
document.addEventListener('mouseover', function(e) {
    // Handle <select>
    const sel = e.target.closest('select[data-status]');
    if (sel && !sel.dataset.hovering) {
        const placeholder = sel.options[0];
        if (placeholder) {
            sel.dataset.originalText = placeholder.text;
            placeholder.text = sel.dataset.status;
            sel.dataset.hovering = "1";
        }
        return;
    }

    // Handle <button>
    const btn = e.target.closest('button[data-status]');
    if (btn && !btn.dataset.hovering) {
        btn.dataset.originalText = btn.innerText;
        btn.innerText = btn.dataset.status;
        btn.dataset.hovering = "1";
    }
});

document.addEventListener('mouseout', function(e) {
    // Handle <select>
    const sel = e.target.closest('select[data-status]');
    if (sel && sel.dataset.hovering && !sel.contains(e.relatedTarget)) {
        const placeholder = sel.options[0];
        if (placeholder && sel.dataset.originalText) {
            placeholder.text = sel.dataset.originalText;
        }
        delete sel.dataset.hovering;
        return;
    }

    // Handle <button>
    const btn = e.target.closest('button[data-status]');
    if (btn && btn.dataset.hovering && !btn.contains(e.relatedTarget)) {
        if (btn.dataset.originalText) {
            btn.innerText = btn.dataset.originalText;
        }
        delete btn.dataset.hovering;
    }
});

function applyInitialApiUpdateButtonState() {
    var btn = document.getElementById("wrApiUpdateBtn");
    if (btn && typeof syncApiUpdateButton === "function") {
        syncApiUpdateButton(btn);
    }
}

if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", applyInitialApiUpdateButtonState);
} else {
    applyInitialApiUpdateButtonState();
}

function getApiUpdateButtonLabel() {
    var state = (window.WR_CONFIG && WR_CONFIG.updateState) || "";
    return (state === "OUTDATED" || state === "HASH_DIFF")
        ? "Click to Update"
        : "Check for Update";
}

function syncApiUpdateButton(btn) {
    if (!btn) {
        return;
    }
    btn.innerText = getApiUpdateButtonLabel();
}

function triggerUpdate(btn, actionText) {
    if (window._apiServiceBusy) {
        return;
    }
    var state = (window.WR_CONFIG && WR_CONFIG.updateState) || "";
    var serviceName = "start_wireless_webcheck";
    var isUpdateAction = (state === "OUTDATED" || state === "HASH_DIFF");

    if (isUpdateAction) {
        var confirmed = window.confirm("Do you want to update to the latest version?");
        if (!confirmed) {
            return;
        }
        serviceName = "start_wireless_update";
    }

    window._apiServiceBusy = true;
    if (btn) {
        btn.innerText = actionText || (isUpdateAction ? "Updating..." : "Checking...");
        btn.classList.add("refresh-pulse");
    }

    applyService(serviceName)
        .then(function() {
            setTimeout(function() {
                if (window._updateWasPerformed) {
                    window.location.reload();
                    return;
                }
                if (btn) {
                    btn.innerText = isUpdateAction ? "Updated" : "Up to Date";
                    setTimeout(function() {
                        btn.classList.remove("refresh-pulse");
                        syncApiUpdateButton(btn);
                        window._apiServiceBusy = false;
                    }, 5000);
                } else {
                    window._apiServiceBusy = false;
                }
            }, 2000);
        })
        .catch(function() {
            window._apiServiceBusy = false;
            if (btn) {
                btn.classList.remove("refresh-pulse");
                syncApiUpdateButton(btn);
            }
        });
}

function ipPadding() {
    const selectElem = document.getElementById('webPadding');
    if (!selectElem) return;
    const choice = selectElem.value;
    if (choice !== "1" && choice !== "2" && choice !== "3") return;
    selectElem.classList.add('refresh-pulse');

    applyService('start_wireless_ippadding' + choice)

    .then(function() {
        setTimeout(function() {
            window.location.reload();
        }, 1000);
    })
    .catch(function(err) {
        console.error("IP Padding failed:", err);
        selectElem.classList.remove('refresh-pulse');
    });
}

function webThemes() {
    const selectElem = document.getElementById('themeSelect');
    if (!selectElem) return;
    const choice = selectElem.value;
    if (choice !== '1' && choice !== '2' && choice !== '3') return;
    selectElem.classList.add('refresh-pulse');

    applyService('start_wireless_theme' + choice)

    .then(function() {
        setTimeout(function() {
            window.location.reload();
        }, 1000);
    })
    .catch(function(err) {
        console.error("Web Themes failed:", err);
        selectElem.classList.remove('refresh-pulse');
    });
}

function rssiHistory(btn) {
    if (btn) {
        btn.innerText = "Toggling On/Off";
        btn.classList.add('refresh-pulse');
    }

    applyService('start_wireless_rssihistory')

    .then(function() {
        for (var i = localStorage.length - 1; i >= 0; i--) {
            var key = localStorage.key(i);
            if (key && (key.toLowerCase().includes('rssi') || key.toLowerCase().includes('history'))) {
                localStorage.removeItem(key);
            }
        }
        setTimeout(function() {
            window.location.reload();
        }, 1000);
    })
    .catch(function(err) {
        console.error("RSSI Tooltips failed:", err);
        if (btn) {
            btn.innerText = "RSSI Tooltips";
            btn.classList.remove('refresh-pulse');
        }
    });
}

function runtimeTrackingweb(btn) {
    if (btn) {
        btn.innerText = "Toggling On/Off";
        btn.classList.add('refresh-pulse');
    }

    applyService('start_wireless_runtimetracking')

    .then(function() {
        localStorage.removeItem('wirelessReportRuntimeStats');
        var wrapper = document.querySelector('.button-refresh');
        var trgBtn = document.querySelector('.button-trigger');
        if (wrapper) wrapper.style.removeProperty('--avg-text');
        if (trgBtn) trgBtn.style.removeProperty('--highlow-text');
        setTimeout(function() {
            window.location.reload();
            if (btn) {
                btn.innerText = "Runtime Tracking";
                btn.classList.remove('refresh-pulse');
            }
        }, 1000);
    })
    .catch(function(err) {
        console.error("Runtime tracking failed:", err);
        if (btn) {
            btn.innerText = "Runtime Tracking";
            btn.classList.remove('refresh-pulse');
        }
    });
}

function LogRuntimeToSyslog(scantime, avg, min, max, count) {
    // produces: wireless_logruntime_3.21_2.78_2.34_3.21_2
    const svc = 'start_wireless_logruntime_' +
                scantime.toFixed(2) + '_' +
                avg.toFixed(2) + '_' +
                min.toFixed(2) + '_' +
                max.toFixed(2) + '_' +
                count;
    return applyService(svc);
    // → rc_service=start_wireless_logruntime_...
}

function timeDate() {
    const selectElem = document.getElementById('timeSelect');
    if (!selectElem) return;
    const choice = selectElem.value;
    if (choice < "1" || choice > "6") return;
    selectElem.classList.add('refresh-pulse');

    applyService('start_wireless_timedate' + choice)

    .then(function() {
        setTimeout(function() {
            window.location.reload();
        }, 1000);
    })
    .catch(function(err) {
        console.error("Set Time & Date failed:", err);
        selectElem.classList.remove('refresh-pulse');
    });
}

function wirelessBackhaul(btn) {
    if (btn) {
        btn.innerText = "Toggling On/Off";
        btn.classList.add('refresh-pulse');
    }

    applyService('start_wireless_wirelessbackhaul')

    .then(function() {
        setTimeout(function() {
            window.location.reload();
            if (btn) {
                btn.innerText = "Backhaul";
                btn.classList.remove('refresh-pulse');
            }
        }, 1000);
    })
    .catch(function(err) {
        console.error("Backhaul failed:", err);
        if (btn) {
            btn.innerText = "Backhaul";
            btn.classList.remove('refresh-pulse');
        }
    });
}

function hostColor(btn) {
    if (btn) {
        btn.innerText = "Colored⇄Numbered";
        btn.classList.add('refresh-pulse');
    }

    applyService('start_wireless_hostcolor')

    .then(function() {
        setTimeout(function() {
            window.location.reload();
            if (btn) {
                btn.innerText = "Hostname";
                btn.classList.remove('refresh-pulse');
            }
        }, 1000);
    })
    .catch(function(err) {
        console.error("Hostname coloring failed:", err);
        if (btn) {
            btn.innerText = "Hostname";
            btn.classList.remove('refresh-pulse');
        }
    });
}

function uptimePulse(btn) {
    const rawInput = window.prompt("Enter uptime pulse interval in minutes (0 - 1440):");
    if (rawInput === null) return;
    const trimmed = rawInput.trim();
    if (!/^\d+$/.test(trimmed)) {
        window.alert("Please enter a whole number between 0 and 1440.");
        return;
    }
    const minutes = Number(trimmed);
    if (minutes < 0 || minutes > 1440) {
        window.alert("Value must be between 0 and 1440 minutes.");
        return;
    }
    if (btn) btn.classList.add('refresh-pulse');

    applyService('start_wireless_utpulse' + minutes)

    .then(function() {
        setTimeout(function() {
            window.location.reload();
        }, 1000);
    })
    .catch(function(err) {
        console.error("Uptime Pulse failed:", err);
        if (btn) btn.classList.remove('refresh-pulse');
    });
}

async function triggerRefresh() {
    if (isRefreshing) return;
    isRefreshing = true;
    var btn = document.querySelector('.button-trigger');
    var started = (window.performance && performance.now) ? performance.now() : Date.now();
    if (btn) {
        btn.innerText = 'Refreshing...';
        btn.classList.add('refresh-pulse');
    }
    try {
        await loadWirelessReport();
        update_time();
    } catch (e) {
        WR_LAST_REFRESH_MARK = null;
        console.error('Wireless Report refresh failed', e);
        document.querySelectorAll('.wr-updated-time').forEach(function(el) { el.textContent = 'Unable to read controller APIs. Verify the primary WebUI session and reload.'; });
    } finally {
        var ended = (window.performance && performance.now) ? performance.now() : Date.now();
        var seconds = Math.max(0, (ended - started) / 1000);
        if (typeof WR_CONFIG !== 'undefined' && WR_CONFIG.runtimeTracking) {
            var currentSec = parseFloat(seconds) || 0.34;
            var stats = wrLoadJson('wirelessReportRuntimeStats', { total: 0, count: 0, min: null, max: 0, last: null });
            stats.total += currentSec;
            stats.count += 1;
            stats.min = stats.min === null ? currentSec : Math.min(stats.min, currentSec);
            stats.max = Math.max(stats.max, currentSec);
            stats.last = currentSec;
            localStorage.setItem('wirelessReportRuntimeStats', JSON.stringify(stats));
            var avg = stats.total / stats.count;
            if (WR_CONFIG.runtimeLog) {
                LogRuntimeToSyslog(currentSec, avg, stats.min, stats.max, stats.count);
            }
            var wrapper = document.querySelector('.button-refresh');
            if (wrapper) {
                wrapper.style.setProperty('--avg-text', '"Avg: ' + avg.toFixed(2) + 's over ' + stats.count + ' scans"');
            }
            if (btn) {
                btn.classList.remove('refresh-pulse');
                btn.innerHTML = 'Refresh <span>' + currentSec.toFixed(2) + 's</span>';
                btn.style.setProperty('--highlow-text', '"High: ' + stats.max.toFixed(2) + 's • Low: ' + stats.min.toFixed(2) + 's"');
            }
        } else {
            localStorage.removeItem('wirelessReportRuntimeStats');
            var wrapper = document.querySelector('.button-refresh');
            if (wrapper) wrapper.style.removeProperty('--avg-text');
            if (btn) {
                btn.classList.remove('refresh-pulse');
                btn.innerText = 'Refresh';
                btn.style.removeProperty('--highlow-text');
                btn.classList.add('runtime-off');
            }
        }
        isRefreshing = false;
    }
}

document.addEventListener("DOMContentLoaded", function() {
    var triggerBtn = document.querySelector('.button-trigger');
    if (typeof WR_CONFIG !== 'undefined' && WR_CONFIG.runtimeTracking) {
        var stats = wrLoadJson('wirelessReportRuntimeStats', { total: 0, count: 0, min: null, max: 0, last: null });
        if (stats.count > 0) {
            var avg = stats.total / stats.count;
            var shownSec = (typeof stats.last === 'number') ? stats.last : stats.max;
            var wrapper = document.querySelector('.button-refresh');
            if (wrapper) wrapper.style.setProperty('--avg-text', '"Avg: ' + avg.toFixed(2) + 's over ' + stats.count + ' scans"');
            if (triggerBtn) {
                triggerBtn.style.setProperty('--highlow-text', '"High: ' + stats.max.toFixed(2) + 's • Low: ' + stats.min.toFixed(2) + 's"');
                triggerBtn.innerHTML = 'Refresh <span>' + shownSec.toFixed(2) + 's</span>';
            }
        }

        // Right-click listener to reset runtime stats in localStorage
        if (triggerBtn) {
            triggerBtn.addEventListener('contextmenu', function(e) {
                e.preventDefault();

                if (confirm("Are you sure you want to reset stats?")) {
                    triggerBtn.innerText = "Resetting...";
                    triggerBtn.classList.add('refresh-pulse');

                    localStorage.removeItem('wirelessReportRuntimeStats');

                    setTimeout(function() {
                        window.location.reload();
                    }, 1000);
                }
            });
        }
    } else if (triggerBtn) {
        triggerBtn.classList.add('runtime-off');
    }
});

function initAutoRefresh(seconds) {
    clearInterval(refreshTimer);
    timeLeft = Number(seconds) || 0;
    var countdown = document.getElementById('refresh-countdown');
    if (countdown) countdown.innerHTML = timeLeft > 0 ? '&nbsp;' + timeLeft + 's' : '';
    if (timeLeft <= 0) return;
    refreshTimer = setInterval(function() {
        timeLeft--;
        if (timeLeft <= 0) {
            timeLeft = Number(seconds) || 0;
            triggerRefresh();
        }
        if (countdown) countdown.innerHTML = '&nbsp;' + timeLeft + 's';
    }, 1000);
}

window.addEventListener('DOMContentLoaded', function() {
    var selectEl = document.getElementById('refresh-option');
    if (selectEl) {
        selectEl.addEventListener('change', function() {
            localStorage.setItem('wifiReportAutoRefresh', this.value);
            initAutoRefresh(parseInt(this.value, 10));
        });
    }
});

function switchTab(view) {
    localStorage.setItem('wifiReportView', view);
    var split = document.getElementById('splitView');
    var all = document.getElementById('allCol');
    var btnSplit = document.getElementById('btnSplit');
    var btnAll = document.getElementById('btnAll');
	var allBar = document.getElementById('allDevicesQualityBar');
    if(view === 'all') {
        if (split) split.style.display = 'none';
        if (all) all.style.display = 'flex';
		if (allBar) allBar.style.display = 'flex';
        if (btnAll) btnAll.classList.add('active');
        if (btnSplit) btnSplit.classList.remove('active');
    } else {
        if (split) split.style.display = 'flex';
        if (all) all.style.display = 'none';
		if (allBar) allBar.style.display = 'none';
        if (btnSplit) btnSplit.classList.add('active');
        if (btnAll) btnAll.classList.remove('active');
    }
}

function toggleCols(tId, cls, header, labelA, labelB) {
    var table = document.getElementById(tId);
    if(!table) return;
    var isActive = table.classList.toggle(cls);
    header.innerHTML = (isActive ? labelB : labelA) + " ⇅";
    localStorage.setItem('toggle_' + tId + '_' + cls, isActive ? "true" : "false");
    var colIdx = (cls === 'show-ip') ? 1 : 4;
    sortTable(colIdx, tId, true);
}

function sortTable(n, tId, keepDir, forceDesc) {
    var table = document.getElementById(tId);
    if (!table) return;
    var tbody = table.tBodies[0];
    var rows = Array.prototype.slice.call(tbody.rows);
    if (!rows.length) return;
    var dir = table.getAttribute("data-dir-" + n) || "asc";
    if (forceDesc) {
        dir = "desc";
    } else if (!keepDir) {
        dir = (dir === "asc") ? "desc" : "asc";
    }
    table.setAttribute("data-dir-" + n, dir);
    localStorage.setItem('savedSortCol_' + tId, n);
    localStorage.setItem('savedSortDir_' + tId, dir);
    if (window.event && window.event.type === 'contextmenu' && n === 0) {
        localStorage.setItem('savedSortNodeMode_' + tId, 'true');
    } else if (window.event && window.event.type === 'click') {
        localStorage.removeItem('savedSortNodeMode_' + tId);
    }
    var headers = table.querySelectorAll('th');
    headers.forEach(function(h, idx) {
        var txt = h.innerText.toUpperCase();
        if (idx === 1) {
            h.innerHTML = table.classList.contains('show-ip') ? "IP ADDRESS ⇵" : "MAC ADDRESS ⇵";
        } else if (txt.includes("RSSI")) {
            h.innerHTML = "RSSI<span class='sup-header'>ᵈᴮᵐ</span>";
        } else if (txt.includes("RX/TX")) {
            h.innerHTML = "RX/TX<span class='sup-header'>ᵐᵇᵖˢ</span>";
        } else if (txt.includes("BAND")) {
            h.innerHTML = "BAND<span class='sup-header'>ᵐʰᶻ</span>";
        } else if (idx === 4) {
            h.innerHTML = table.classList.contains('show-iface') ? "IFACE ⇵" : "SSID ⇵";
        }
    });

    rows.sort(function(a, b) {
        var valA, valB;
        var cellA = a.cells[n];
        var cellB = b.cells[n];
        if (n === 0) {
            var getNodeNum = function(cell) {
                var hiddenSpan = cell.querySelector('.hidden-node-number');
                if (hiddenSpan) {
                    var text = hiddenSpan.innerText || hiddenSpan.textContent;
                    var numMatch = text.match(/\d+/);
                    if (numMatch) return parseInt(numMatch[0], 10);
                }
                var txt = cell.innerText.trim().toLowerCase();
                // If it's the main router or doesn't explicitly look like a node/ap, keep it at the top
                if (!txt.includes('node') && !txt.includes('ap') && !txt.includes('router')) {
                    return -1;
                }
                var match = txt.match(/\d+/);
                return match ? parseInt(match[0], 10) : -1;
            };

			var getCleanTxt = function(cell) {
				return cell.innerText.trim();
			};

			var isRightClick = (window.event && window.event.type === 'contextmenu');
			var isNodeModeSaved = (localStorage.getItem('savedSortNodeMode_' + tId) === 'true');
			if (isRightClick || isNodeModeSaved) {
				var nodeA = getNodeNum(cellA);
				var nodeB = getNodeNum(cellB);
				if (nodeA !== nodeB) {
					return dir === "asc" ? nodeA - nodeB : nodeB - nodeA;
				}
			}
			var txtA = getCleanTxt(cellA);
			var txtB = getCleanTxt(cellB);
			return dir === "asc" ? txtA.localeCompare(txtB) : txtB.localeCompare(txtA);
		}

        if (n === 1) {
            var sel = table.classList.contains('show-ip') ? '.ip-val' : '.mac-val';
            valA = cellA.querySelector(sel).getAttribute('data-sort');
            valB = cellB.querySelector(sel).getAttribute('data-sort');
            if (sel === '.mac-val') {
                return dir === "asc" ? valA.localeCompare(valB) : valB.localeCompare(valA);
            }

        } else if (n === 3) {
            // Custom RX/TX parsing for column 3: extracts both numbers (e.g., "52 / 65" -> RX: 52, TX: 65)
            var parseRxTx = function(cell) {
                var txt = cell.innerText.trim();
                var match = txt.match(/(\d+)\s*\/\s*(\d+)/);
                if (match) {
                    return {
                        rx: parseInt(match[1], 10),
                        tx: parseInt(match[2], 10)
                    };
                }
                var spanA = cell.querySelector('span[data-sort]');
                var val = spanA ? parseInt(spanA.getAttribute('data-sort'), 10) : 0;
                return { rx: val, tx: val };
            };

            var valA = parseRxTx(cellA);
            var valB = parseRxTx(cellB);

            // Primary sort by TX, secondary tie-breaker sort by RX
            if (valA.tx !== valB.tx) {
                return dir === "asc" ? valA.tx - valB.tx : valB.tx - valA.tx;
            }
            return dir === "asc" ? valA.rx - valB.rx : valB.rx - valA.rx;

        } else if (n === 4) {
            var sel = table.classList.contains('show-iface') ? '.iface-val' : '.ssid-val';
            valA = cellA.querySelector(sel).innerText.trim().toLowerCase();
            valB = cellB.querySelector(sel).innerText.trim().toLowerCase();

        } else if (n === 5) {
            // Custom Band & Width parsing for column 5
            var parseBand = function(cell) {
                var txt = cell.innerText.trim().toLowerCase();
                // Extract band prefix weight (2.4g -> 2.4, 5g -> 5, 6g -> 6)
                var bandVal = 0;
                if (txt.includes('2.4')) bandVal = 2.4;
                else if (txt.includes('5')) bandVal = 5.0;
                else if (txt.includes('6')) bandVal = 6.0;

                // Extract channel width inside parentheses if present (e.g., (160) -> 160)
                var widthVal = 0;
                var match = txt.match(/\((\d+)\)/);
                if (match) {
                    widthVal = parseInt(match[1], 10);
                }
                // Return a combined sortable number: Band * 1000 + Width (e.g., 5000 + 160 = 5160)
                return (bandVal * 1000) + widthVal;
            };
            var scoreA = parseBand(cellA);
            var scoreB = parseBand(cellB);
            return dir === "asc" ? scoreA - scoreB : scoreB - scoreA;

        } else if (n === 6) {
            var spanA = cellA.querySelector('span[data-sort]');
            valA = spanA ? parseInt(spanA.getAttribute('data-sort'), 10) : 0;
            var spanB = cellB.querySelector('span[data-sort]');
            valB = spanB ? parseInt(spanB.getAttribute('data-sort'), 10) : 0;
        } else if (cellA.hasAttribute('data-sort')) {
            valA = cellA.getAttribute('data-sort');
            valB = cellB.getAttribute('data-sort');
        } else {
            valA = cellA.innerText.trim();
            valB = cellB.innerText.trim();
        }
        var numA = parseFloat(valA);
        var numB = parseFloat(valB);
        if (!isNaN(numA) && !isNaN(numB)) {
            return dir === "asc" ? numA - numB : numB - numA;
        }
        return dir === "asc" ? valA.localeCompare(valB) : valB.localeCompare(valA);
    });

    rows.forEach(function(r) {
        tbody.appendChild(r);
    });
}

function toggleFullView(forceState) {
    var container = document.getElementById('wifiReportContainer');
    if (!container) return;

    var active = document.fullscreenElement === container;
    var next = (typeof forceState === 'boolean') ? forceState : !active;

    if (next) {
        // Turn off Wide mode first (without calling document.exitFullscreen())
        if (document.body.classList.contains('wr-wide-mode')) {
            toggleWideView(false);
        }

        if (container.requestFullscreen) {
            container.requestFullscreen().catch(function(err) {
                console.warn('Fullscreen failed:', err);
            });
        } else if (container.webkitRequestFullscreen) { // Safari
            container.webkitRequestFullscreen();
        }
    } else if (document.fullscreenElement) {
        document.exitFullscreen();
    }

    setFullButtonState(next);
}

function setFullButtonState(isFull) {
    var btn = document.getElementById('btnFull');
    if (!btn) return;
    btn.textContent = isFull ? 'Exit ⛶' : 'Full ⛶';
    btn.classList.toggle('active', isFull);
}

// Keep button state in sync when user presses Esc or exits fullscreen
document.addEventListener('fullscreenchange', function() {
    var container = document.getElementById('wifiReportContainer');
    setFullButtonState(document.fullscreenElement === container);
});

function toggleWideView(forceState) {
    var active = document.body.classList.contains('wr-wide-mode');
    var next = (typeof forceState === 'boolean') ? forceState : !active;

    if (next) {
        // Exit true fullscreen if currently active before enabling Wide mode
        var container = document.getElementById('wifiReportContainer');
        if (document.fullscreenElement) {
            document.exitFullscreen();
        } else if (document.webkitFullscreenElement) { // Safari
            document.webkitExitFullscreen();
        }
        setFullButtonState(false);
    }

    document.body.classList.toggle('wr-wide-mode', next);
    setWideButtonState(next);

    var reportContainer = document.getElementById('wifiReportContainer');
    if (next && reportContainer) reportContainer.scrollTop = 0;
}

function setWideButtonState(isWide) {
    var btn = document.getElementById('btnWide');
    if (!btn) return;
    btn.textContent = isWide ? 'Exit ⤡' : 'Wide ⤢';
    btn.classList.toggle('active', isWide);
}

function openPopout() {
    localStorage.setItem('wifiReportPopoutOpen', 'true');
    var body = document.getElementById('popoutBody'); body.innerHTML = "";
    var mCol = document.getElementById('mainCol');
    var nCol = document.getElementById('nodeCol');
    if (!mCol || !nCol) return;
    mCol = mCol.cloneNode(true);
    nCol = nCol.cloneNode(true);
    [mCol, nCol].forEach(c => {
        let h = c.querySelector('.cpu-mem-row'), s = c.querySelector('.section-header'), r = c.querySelector('.separator-line');
        if(h) Object.assign(h.style, { fontSize: "14px", lineHeight: "1.1", padding: "1px 0", margin: "0", height: "auto" });
        if(s) Object.assign(s.style, { paddingBottom: "0px", height: "auto" });
        if(r) Object.assign(r.style, { margin: "8px -11px 2px -11px" });
    });

    mCol.querySelector('table').id = "popMainTable";
    nCol.querySelector('table').id = "popNodeTable";
    mCol.querySelectorAll('th').forEach(function(th, i) {
        if(i===1) th.onclick = function() { toggleCols('popMainTable', 'show-ip', this, 'MAC ADDRESS', 'IP ADDRESS'); };
        else if(i===4) th.onclick = function() { toggleCols('popMainTable', 'show-iface', this, 'SSID', 'IFACE'); };
        else th.onclick = function() { sortTable(i, 'popMainTable'); };
    });

    nCol.querySelectorAll('th').forEach(function(th, i) {
        if(i===1) th.onclick = function() { toggleCols('popNodeTable', 'show-ip', this, 'MAC ADDRESS', 'IP ADDRESS'); };
        else if(i===4) th.onclick = function() { toggleCols('popNodeTable', 'show-iface', this, 'SSID', 'IFACE'); };
        else th.onclick = function() { sortTable(i, 'popNodeTable'); };
    });

    var mainWrapper = document.createElement('div');
    mainWrapper.className = 'popout-main-wrapper';
    Object.assign(mCol.style, { maxWidth: "100%", width: "100%", overflowX: "auto", WebkitOverflowScrolling: "touch" });
    mainWrapper.appendChild(mCol);
    var originalBar = document.querySelector('.rssi-quality-bar');
    if (originalBar) {
        var popoutBar = originalBar.cloneNode(true);
        popoutBar.id = "popoutQualityBar";
        Object.assign(popoutBar.style, { display: "flex", justifyContent: "center", margin: "15px auto 0 auto", width: "100%" });
        mainWrapper.appendChild(popoutBar);
    }
    body.appendChild(mainWrapper);
    body.appendChild(nCol);
    document.getElementById('popoutModal').style.display = 'flex';
}

function closePopout() {
    document.getElementById('popoutModal').style.display = 'none';
    localStorage.setItem('wifiReportPopoutOpen', 'false');
}

document.addEventListener('keydown', function(e) {
    if (e.key !== 'Escape') return;
    var modal = document.getElementById('popoutModal');
    if (modal && modal.style.display === 'flex') {
        closePopout();
        return;
    }
    if (document.body.classList.contains('wr-wide-mode')) {
        toggleWideView(false);
    }
});

document.addEventListener('contextmenu', function(e) {
    var h = e.target.closest('th');
    if (h && Array.prototype.indexOf.call(h.parentNode.children, h) === 0) {
        var table = h.closest('table');
        if (!table) return;
        if (table.closest('#mainCol')) {
            return;
        }
        e.preventDefault();
        sortTable(0, table.id, false, false);
    }
});

['mouseover', 'mousemove', 'mouseout'].forEach(eventType => {
    document.addEventListener(eventType, function(e) {
        const container = e.target.closest('.rssi-container');
        if (!container) return;
        const tooltip = container.querySelector('.rssi-tooltip');
        if (!tooltip) return;

        switch (e.type) {
            case 'mouseover':
                tooltip.style.visibility = 'visible';
                tooltip.style.opacity = '1';
                break;
            case 'mousemove':
                tooltip.style.left = (e.clientX + 15) + 'px';
                tooltip.style.top = (e.clientY - tooltip.offsetHeight - 15) + 'px';
                break;
            case 'mouseout':
                tooltip.style.visibility = 'hidden';
                tooltip.style.opacity = '0';
                break;
        }
    });
});
</script>
</body>
</html>
HTML

nvram set wirelessreport_gen="$WR_GENERATION" >/dev/null 2>&1
}

case "$1" in
    amtmupdate)
		shift
        ScriptUpdateFromAMTM "$@"
        exit "$?"
        ;;
    install)
        main_init
        ;;
	mount)
        mount_webpage
        ;;
    *hostcolor)
        do_host_color
        run_report
        ;;
    *ippadding*)
        do_ippadding "$1"
        run_report
        ;;
    *logruntime*)
        do_logruntime "$1"
        ;;
    *rssihistory)
        do_rssi_history
        run_report
        ;;
    *runtimetracking)
        do_runtime_tracking
        do_runtime_logcheck
        run_report
        ;;
    *theme*)
        do_change_theme "$1"
        run_report
        ;;
    *timedate*)
        do_timedate "$1"
        run_report
        ;;
    *update)
        check_github force
        sleep 4
        do_update
        webui_update
        ;;
    *webcheck)
        check_github force
        last_check
        sleep 4
        run_report
        ;;
    *utpulse*)
        do_uptime_pulse "$1"
        run_report
        ;;
    *wirelessbackhaul)
        do_backhaul
        run_report
        ;;
    *)
		run_report
        ;;
esac
#Signature: sigmon/1 project=Wireless_Report file=wirelessreport.sh version=3.9.3 sig=ecdsa-p521-sha512 key=sha256:684b7b8e1c0b01784cc323603e4ee0e7422b83d77f8ba48d0333723a2eaea4ab pq=ML-DSA-87 pqkey=sha256:cd19d37c928f379c31423555b3c9796c69bc952e6841a720f4467515381fa8a4
#Signed: 2026-12-27 11:23:33 UTC (v3.9.3)
#-----BEGIN ML-DSA-87 SIGNATURE-----
#w4hjK2bc+7kiIcv7kkAcOGASa706fjgY9XXFtAka54sBt2MgE6qR65iewAkI0tPA
#5kJtuiGrLuBpFxy8V+04b2gc54d9uaE2VYA56C3Fun6TbVQMjNNdCyMoXuT1LRwl
#XPU6572zifro1V91hjoeELsbt+5OzPFdw6mixZbKdnlVv+ggepR+iYifO2fXwCVB
#0GphOHx7wegnYlLqsrXskFTkZsPl4jX1TAujEAfubFjXsWiiLhYDM+yac+kk2gdi
#0wSQf7N+ZYoArt/PU50UKEeP55Ba7C+ZwJ2KHMFG9pbCa3gXr9TM5jaXrDuFv+9N
#QXCL0ohaxnke9ep9dOq5Mxota58ijuUvDUCNqWYaUf+P58UDQ8GZ3bmGM8BJu9C9
#H8ljK/RsB+lGR33x+9qldIow9qXjQy0UrX0NVeG3J4Ii64UnLNVku+0qqvwYuLfc
#zBlJW0zriPKEp1a8TqN9fkpy4sbHoUH/hVNzwUXwaR6DCnfTmFqFguvE6wEa/CAM
#tzLsmOEHJ36kaNpyagv23WgiPaqaE/xk5dWsZJpVOed6Q9TyyMasY0ROU6KENbfu
#lsRhfDyFUHdUBLRlX4NxXhy/UIOEM1qKGSveGRPEn26CCc/NJqVxinYqyBvvB1Vu
#m3uh1hFPwz23XkZ4TlgePbV69x60m6Dggc4Aw3hne3UAPQZfOIqCHQrLSJKYuxBU
#jNehdwEvR3g0N0YhW1Qqb0xRYdeVhkBgVLH7qY8rP+IB4VLBt8IG7PyX7nrE/Vf5
#GvHvFodc+OebhDb6ShgRNCuz2/aDiEzsWoUhPrNY6kh8awnsjV6PDSLrDMOJPCDi
#2uQXjCqi9hp822X4xND1PPG48dHC6CU3Nm3Hr0w8e455/hkybhjExltgOzF3hfNn
#VQDLoeQQ71At+iYJYnC3a1ZMQqDYZ5xKj9+/A/TN2I2It77Ww9lRbUOmd6Hn7PcH
#K3OfcDKTOlkW/mz2Ms0yyw1kO3c6tqw8u5nxfAz+ACIQwsWyKo4aWrw0qVL8Fz+p
#/9UWHPYY7UNjNkqOzQywb8WIPyQI6uPyRW8NoR1k8p3XZNpH7dkJvXMsezyjzG/C
#ttGJvB1OqIuKHuWKcjmtnvrDv1pDf3u2G+eqCfXJxg6dUkgYBSyQGsLyWo2wJq+5
#Lun6yLdSUe52V+Ap3UJmEAF62mHgOiloU8na498osaLGcRKOap4TBdcixAuKwxvB
#cWkBfiACJejlQuEkDSDq5J0/srzLmUIGlji78pOX/Enxo6RcjrQTbp2Kqx1l6ZIu
#vsYpEoph1VMGC7hG7mSlKb7aTJ95F0GLxXPPUUK7l0Y9mcb0/3JvFRs3CmnumWU0
#lbcCWVqpNQyDcoReSYgebsx7Uv6Cs7xWDy0c7yKlwEuWVr1wXNdDwSXxEZThpMHo
#XUQVNMATWPB/yUpchFHIbi2SgEhSAg9B6Ky6d9k1TTHvei3vG4xU38jAPReHThBD
#/nsfWBXG8KBBF5HYU8OOPKJGBKZ4L325wCr+/qfZVNTApdALpBOK0GintlBJR2hO
#zTxXnhB52xMDO966DARXulJALBNUES7znRdJ3XHHQIRB3JnlFZZrau0s+FL3pJMZ
#qLYnPKWsiKbjRdnW8BLdjyg7gIdD57TvoZXxPXH3dqSjw40SuZTEmicPmUPbGaku
#aOqzQcL6x4Ob/0Xj8sUre31yy0OvC0reyJrYDKNqPJy405kSWiPGhx3cyZwKvXUp
#sqZyYdpeySITOyVe95mkU2Bh5cioE+Ji6WYHHUtnAhi5Po77cqxr0Sd62SebsTyH
#rRcNAS7epwMSflece7jcpmPW/5YBJjXJDqxjOHISvEl5XE5QEfleeqbdTFGuSW39
#VFxs71O/IfXvlofRrP6BrTN2MxY8L287YysDxqEXprHU0yh06kJaVxggs/Nn+phP
#UbtVAtq1tWW8ShniyP9L9BqbaxFyw8pJNbjGbCWIWujjpuR/tBQvQlZ3Xdme/Usp
#e4ul94Rv+o5qYw3e3S3K7o4SA6Q0+Q5a0k3be9nNn/sFJ2MOxcoHSlHo5p6Lkg4i
#tfu2rtaZvsH35/zg6pwgpA1o0hMECSMz+UR0fQFxuko1wfaoQwXSd6efstyhg+K2
#1rjzTNseRDoXHOTGAYLLAreEJWFJJYOl+r8d9vXm8qksdFv/UD6YiLO42oZb3GuX
#x6qEKu0qQdEsKmp+b1qK5RYVrv+ItZ8N1XLQXvvKjPI/vSchge0PS8xxFBTsEvtn
#xR9Ir0ZV8dM7dky36EunbRnN5st1143WaDStTAv6+KzjWNC0jXTiuqX1/ClB/AqY
#b5/X6sYXBMN2MKD/FJ3hgaw9NB2CnUa4IEALnsAVAQxoZEfdjaChgvGrqEJYi95C
#6iVH71dFmsOyrh/sBLjTHpCcF5x32C8dNRV4zKTo/ZUs/in9p2X8IpVsyeL3NBv9
#c5LQ66Od4NOKV143ZqxsrO5yT1nGJHSA2LaEY6rO3PvrNKpY9+eOgSDmOjwPEC8j
#7t+liv6qOolYa7b8rzmzBDOt3G6UeWMoUnynC/GFMI/shDXC5vW701J8XQCeMwKF
#o4Tu0ZjpPJ9NaNmahfqODDzhLMzh+JZq7y3P1IxCeX6W+6nYsVsSZzyOEMd54eDJ
#TlaxoAVnaaRmPf+VSCsB/vO9tHWYcYIdHrzFPTwFuA2L1czmiosoQZI38P2kpY68
#ZE/LvbJKb9fsKB7Swm640WVVfkQU8/ZXrRXuqCqLY69FtObBOzJ5TgJv42I+z8Hl
#vWG0OCtfvfkxxzM/aJR+QBEzZJaBhWs/+5VIzE+kYnQuv7ec3WOXoo6+vNv/kYWO
#nhnd6XHqFfiR4M5L310F0crh7CI2mqrXTxz2Fq8xI8eLADFHQ29JaTY6Q5JIT9SZ
#HQDi1ikyMaAcveaXbmdm16+hpaPztCbOo88F2rURRDUoqGcm2GhKO6wNXH+nVap+
#QSP/17ZMqxYJzEILXZKEdhp7/X1QG6L3JyL5byo9n49pzsArVmSAgyTMgfe9q5Uu
#LFyF+IdGTKWRlEAHfIniWs60iRJ7bNNNdpzQs1QfWlsEBfCGG9ZJ6OVmVDAp3rTZ
#aKKsDEihTWe1TUE9LgBM/1hvnMep0FOOTy/BkuaqREG74HgDUqJxj4DfGNCGXSLA
#aymjbAFgDFTuJrNn1X3fpFZHschOE8a/m2uu1Uk2Lo0rpsJwLZDvRRA800deTY9K
#NYZLVDlKg5cCO52trLCIcUwzPPT8VbH/on3W57SkMX4haWiHnwyOjN4hHkDRon6A
#V0IIinlHMRy3OTbt+lhVvlTXwmc4av3z7T9bZJql7IU/c/uWFGXzQ+VTaLTv8c3L
#/cAGeLDdkuFC/4wnhLmYcRB9u7Fdpt3CaMI1Lvb9Re0bwKHA4MBQ13VPe6XGM/iq
#Bg3hZYAYvtIdfsM9d3DhMnCJcXydqYwlQ4hDDDO48MsrlvV4tJ2x001ZIEnOXZKY
#d3QY+qdusbSlhf0T2seeEs++m3pE1JSf0IHRDjaU8uo2Tn/3j+nVCE9Ccyk9hMRn
#Xy4dc79wTCsMaRMV/MCNAZ01D1dy/zGbzLG2fNBfCDIxzVDgSFkR0oIwfrLR4App
#P07QoxZv6+xWYMmBz4QvHEWLuZlR4Gjn4C9FILL/WQTz2crLQIVlur7AZtWXhwPC
#I/v+ATMMxRdx2TGLHhZ4xWcNPTorbRAFBFACMFvTw7HJEtBZlkEKvtRSon49O4wo
#pj8/ODV61QgO88TNa4hKLA8BGRbkr2EJJotnFpSukWdt2/p+hfrWEeoMRCfv6Wry
#9wTnL9DwMFrT+8BfUzCX/d3sGE12vrT93HmZiwJHOQilR73q7LX6yONFCZKuwH9o
#Hgowh4GpfjKvM4u1oX2M7hEWeHld9N4vvPcOL390vFMNTlpySNhNTzzH1Hj9kDiw
#4S9IkEh7oQg476QZJOiC9rzzeYE0AhnEA+UqO5P960rGvgUqE++fJN/06sVDBitP
#IYIxNHW/bH658qvk02jCNk6HJ+/ewjQvIEJl6Qb2zlQa0NvEo68iiFR6VUwRPien
#sWiT+APExTmk7F8MzOFhl1AEL8+KWDHsxyRCEyY7dFfKdCyqPVVy7rsGXk75+hs7
#Er6A9tj9M+yiOsyDr2V00ccBn2h/5BPl4UrFUhL+LvVSxAF0v9ChzX0BrE4HK3r8
#EVbgkApJNV9TkmI5aKxceY3MK9+84lDrV07Zviw0Pqx6yygSmmsaW6A8n6W2mqCG
#GNnZ7f2tguXvambaCQGvRGtSjfvn10JJ1m5na8k3srp1uH224PQDrbpjPVHGoFvV
#uagYBz+ifZsSSj5LXoYWDkV895Ad9qosaiqd672HZb6qLyghyoh6GuY9WO9sUtt2
#oYXQ73xZOp95RjdUKVsfgyxkWaGi2quHwT0eNqTrJRjgW3hhWS6g7JMVlSBVzeXs
#Xm/ydkMvHCwFd44PwX/GnSTE5yWJB1lsiruJGIqUiO6r518muhD5mze3oFsrx584
#m+gwsYCignt+QirJmdEVFwpwtdSs2FRHwG+foaIZStZeTCseuEFIWIMkN58xDINO
#Ep4Y5VxQSlFf2/xIvjpZd9UldLeT8ltqvqaas2rk0h0HkEGhnbBrZPOgG3fcByOs
#AM9m3lW+pnQcsXS2DaThCgHyfYu0YRrKa03pcMR6iOzqbMXTkcOnKpZ7ns9F5wKY
#VKRbkOfgHGs8WUXYcfXlUD7vKKJLTOCp/YJ4XVFm8Q1pdhS9pwlVl4mEWSdnyNM7
#vuExaan62DEWfFwk9LiA7Q+Q/jP4B2VO4L5OGnnHoRzMJhGIcTSKocZo/yE7Lf+r
#wChuxgV3L8Zpa15oP8/dXh1y9Z1algj1cCom7Y21S/F8PxMeaLPVgElkz7kSj2lj
#OYiN8MROBctMepNQtFSHqOQgA2fupOyEO0hG3esTo7gis1eSrvPjUL5iTp3ftCAZ
#PoK1HStrkLytkKjsbJXBXPoNoCLmwKyOgIyxwA2TU7lAJTIfyZpkxXRYdqvTuCOQ
#AIHuyJawx5lBzgUzWEPk1wWHbWk4w+LGKQZBG08XNLJKQLWoNTl4h5ZOrS5Xw1A1
#o4NZvpEwUZz76cO54xfdPIHKhw3E3mX5ZFAFIET6vnF0N8bsSDjPFeM4aqIVVYt8
#kaHwK3uBLJQ3OreaIoyUHTD5TIwOpIKteRTR1cYaSN5IKJ/JCnLKmy0loWJpfruP
#CZuISmEZemztPxR8+4TGOv2T45Os26xPHjCU4LLb3DihUWQUBVewbKBuf1oa5ihl
#uM0VWLVq2BVSjKPg+NDL4A27088yVZO1YOVjDLTzGIR4D+bmdsVHeEsgcEqDNhxN
#v/JMAcdFUp1m6UhII1KerCZehqqkg+Jd6dkv+m8W9InasKimHBCixTW/l6mR5M96
#+c4sV1m8UR8MFtA6bv+m/1lKHXTmOF4lliRmhiW3Zh27Q7RToHqbl1mF/9kf5HiR
#5OpcVeuqJt1oMaWh2P3A/xDzMAA76pne3OCyjPugJ8QkJILWpG0b5kZmCqsPYxux
#7FbH9LHBN+iTKs+TEXXqZZfy7pcdflMmm0g9arUfdj7piQeMsaq+9V0Pwb/eOuVI
#z5pFw3FWk+o15pT+sG3w4vTfC5eZMzYXKUQjf3MdjOJ8fidEMQF2XFVUQg/TrPka
#5hro2UgPbKebS0CO3Uliiv4nB+l5mlbyl8GMmZE3+t7KyHJb2wtVRhT9iDR+cdg6
#6jC550bGW8CQLK2C1cYL9Hc+mcJ3qqY9ego2LsRnTcfQZ8DGs2PepDBIE3ckrf7k
#WBjT03wmMrnZTdUqqtS7lcf9HGhZ17B41RSa6J+gvChehnDHtpIpv7CRTX2Jiyvx
#w9o1JtKZ3F86KolF0DpwBRT/bq7wCUdzDkhePkhoeNMAMLCeAI/wcnQlkI9takW3
#ETOR8jOwKBssDHJy/sHUCAPYoQuVWNmIOEK5s4rhTG3XFa77GGvullBqVDvY7emu
#WXcm8IVr3LzuCpwTr5Igd4KSipA+5w2yFcHU+4Yk95j6hLPNzfqhtiYzrsI+jIRP
#y4UWJtqEyR26smFm0KYythjmJEfEjmxfKjiRG694Zrg8dNDd5OgAOUWKNDo9WOz7
#/FyJkJ+iqM8ULFFZjpez2wNFYLcSIilqcTpRW5iq6OoAAAAAAAAAAAAAAAAAAAAA
#AAAAAAAAAAAAAAAGChEYICQpMA==
#-----END ML-DSA-87 SIGNATURE-----
#-----BEGIN SIGNATURE-----
#MIGHAkIA3p3lL/8zC2n1FElL1WHNfUHfjQn22lzMAtFBXU1w6qgYct0TxAIOu/s9
#njl2a0F0+yvw35gGeSCuXasHSwXIv7QCQVDfllZvZbGEqFJYtP3TV29HHKmfLKCb
#crtUZmaoOtjMGYOS4bXWNfyhT1YmO3AdpZQD4mMGiDykhXL5NSwZF4nM
#-----END SIGNATURE-----
