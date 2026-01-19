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
rm -f /data/vendor/ap_gain*.bin

