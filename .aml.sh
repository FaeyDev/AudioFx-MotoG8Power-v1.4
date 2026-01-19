MODDIR=${0%/*}

# destinations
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

# patch effects xml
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



