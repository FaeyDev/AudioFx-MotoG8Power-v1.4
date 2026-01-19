ui_print " "

# information
MODVER=`grep_prop version $MODPATH/module.prop`
MODVERCODE=`grep_prop versionCode $MODPATH/module.prop`
ui_print "id=$MODID"
ui_print "version=$MODVER"
ui_print "versionCode=$MODVERCODE"
ui_print " "

# check sdk
if [ "$API" -lt 28 ]; then
  ui_print "! Unsupported SDK $API. You have to upgrade your"
  ui_print "  Android version at least Pie SDK API 28 to use this"
  ui_print "  module."
  abort
else
  ui_print "- SDK $API"
  ui_print " "
fi

# cleaning
ui_print "- Cleaning..."
APP1=AudioFxMoto
APP2=MotoSignatureApp
PKG1=com.motorola.audiofx
PKG2=com.motorola.motosignature.app
PKGCACHE=/data/system/package_cache
rm -f `find /data/dalvik-cache -type f -name *$APP1*`
rm -f `find $PKGCACHE -type f -name $APP1*`
rm -f `find $PKGCACHE -type f -name $APP2*`
rm -f `find $PKGCACHE -type f -name $PKG1*`
rm -f `find $PKGCACHE -type f -name $PKG2*`
rm -f $MODPATH/LICENSE
ui_print " "

# set owner/group and se context
ui_print "- Setting owner/group and SE context..."
chown 0.2000 $MODPATH/system/vendor
chown 0.2000 $MODPATH/system/vendor/etc
chown 0.2000 $MODPATH/system/vendor/lib*
chown 0.2000 $MODPATH/system/vendor/lib*/soundfx
#chcon -R u:object_r:system_lib_file:s0 $MODPATH/system/lib*
chcon -R u:object_r:vendor_file:s0 $MODPATH/system/vendor
chcon -R u:object_r:vendor_configs_file:s0 $MODPATH/system/vendor/etc
ui_print " "




