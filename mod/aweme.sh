id="GGAT_10007"
Magisk_mod=$(grep -w -q 'lite_modules' /data/adb/magisk/util_functions.sh && echo "lite_modules" || echo "modules")
MODPATH="/data/adb/$Magisk_mod/$id"

export PATH=/system/bin:$MODPATH/busybox:$(magisk --path)/.magisk/busybox:$PATH

source $MODPATH/mod/util_functions.sh

find /data/user/*/com.ss.android.ugc.aweme /data/data/com.ss.android.ugc.aweme /data/media/*/Android/data/com.ss.android.ugc.aweme -iname "offlineX" -type d -o -iname "plugins" -type d 2>/dev/null | while read adfile
do
	mkdir_file $adfile 2>/dev/null 
done




