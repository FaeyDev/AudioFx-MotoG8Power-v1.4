MODDIR=${0%/*}
MODID=AudioFxMoto

# aml
if [ -d /data/adb/modules/aml ]; then
  AML=/data/adb/aml/$MODID/system
  if [ ! -d $AML/etc ]; then
    mkdir -p $AML/etc
  fi
  if [ ! -d $AML/vendor/etc ]; then
    mkdir -p $AML/vendor/etc
  fi
fi

# etc
if [ -d /sbin/.magisk ]; then
  MAGISKTMP=/sbin/.magisk
else
  MAGISKTMP=`find /dev -mindepth 2 -maxdepth 2 -type d -name .magisk`
fi
ETC=$MAGISKTMP/mirror/system/etc
VETC=$MAGISKTMP/mirror/vendor/etc
METC=$MODDIR/system/etc
MVETC=$MODDIR/system/vendor/etc

# acdb
ACDB=/data/adb/modules/acdb
rm -f `find $MODDIR/system -type f -name *audio*effects*`
if [ ! -d $ACDB ] || [ -f $ACDB/disable ]; then

  # destinations
  AEC=`find $ETC -type f -name *audio*effects*.conf`
  VAEC=`find $VETC -type f -name *audio*effects*.conf`
  AEX=`find $ETC -type f -name *audio*effects*.xml`
  VAEX=`find $VETC -type f -name *audio*effects*.xml`
  cp -f $AEC $METC
  cp -f $VAEC $MVETC
  cp -f $AEX $METC
  cp -f $VAEX $MVETC
  MAEC=`find $MODDIR/system -type f -name *audio*effects*.conf`
  MAEX=`find $MODDIR/system -type f -name *audio*effects*.xml`
  LIBPATH="\/vendor\/lib\/soundfx"

  # store
  NAME=mmieffects
  LIB=libmmieffectswrapper.so
  UUID=bce61ec2-eca4-445c-9dcb-91cc7cce01ba

  # patch audio effects conf
  if echo $MAEC | grep -Eq conf; then
    sed -i "/^libraries {/a\  $NAME {\n    path $LIBPATH\/$LIB\n  }" $MAEC
    sed -i "/^effects {/a\  $NAME {\n    library $NAME\n    uuid $UUID\n  }" $MAEC
    sed -i "/^        ring_helper {/ {;N s/        ring_helper {\n        }//}" $MAEC
    sed -i "/^        alarm_helper {/ {;N s/        alarm_helper {\n        }//}" $MAEC
    sed -i "/^        music_helper {/ {;N s/        music_helper {\n        }//}" $MAEC
    sed -i "/^        voice_helper {/ {;N s/        voice_helper {\n        }//}" $MAEC
    sed -i "/^        notification_helper {/ {;N s/        notification_helper {\n        }//}" $MAEC
    sed -i "/^        music_post_proc {/ {;N s/        music_post_proc {\n        }//}" $MAEC
    sed -i "/^        voice_post_proc {/ {;N s/        voice_post_proc {\n        }//}" $MAEC
    sed -i "/^        notification_post_proc {/ {;N s/        notification_post_proc {\n        }//}" $MAEC
    sed -i "/^        sa3d {/ {;N s/        sa3d {\n        }//}" $MAEC
    sed -i "/^        fens {/ {;N s/        fens {\n        }//}" $MAEC
    sed -i "/^        lmfv {/ {;N s/        lmfv {\n        }//}" $MAEC
  fi

  # patch audio effects xml
  if echo $MAEX | grep -Eq xml; then
    sed -i "/<libraries>/a\        <library name=\"$NAME\" path=\"$LIB\"\/>" $MAEX
    sed -i "/<effects>/a\        <effect name=\"$NAME\" library=\"$NAME\" uuid=\"$UUID\"\/>" $MAEX
    sed -i 's/<apply effect="ring_helper"\/>//g' $MAEX
    sed -i 's/<apply effect="alarm_helper"\/>//g' $MAEX
    sed -i 's/<apply effect="music_helper"\/>//g' $MAEX
    sed -i 's/<apply effect="voice_helper"\/>//g' $MAEX
    sed -i 's/<apply effect="notification_helper"\/>//g' $MAEX
    sed -i 's/<apply effect="music_post_proc"\/>//g' $MAEX
    sed -i 's/<apply effect="voice_post_proc"\/>//g' $MAEX
    sed -i 's/<apply effect="notification_post_proc"\/>//g' $MAEX
    sed -i 's/<apply effect="sa3d"\/>//g' $MAEX
    sed -i 's/<apply effect="fens"\/>//g' $MAEX
    sed -i 's/<apply effect="lmfv"\/>//g' $MAEX
  fi

fi

# cleaning
if [ -f $MODDIR/cleaner.sh ]; then
  sh $MODDIR/cleaner.sh
  rm -f $MODDIR/cleaner.sh
fi

