ROOT="$(cat ./.gameroot)"
ASSETS="$ROOT/.assets"
LVL=4
NXT=$(($LVL+1))

REDS=$(grep "red" clothes | wc -l )
ORANGES=$(grep "orange" clothes | wc -l )

if [[ ! -f clothes ]]; then
  echo "You deleted his clothes! Luckily he has an extra set!"
  cp $ASSETS/L$LVL/clothes "./L$LVL"
elif [[ $(($REDS + $ORANGES)) == 0 ]]; then
  echo "SUCCESS. Continue on!"
  cp -r "$ASSETS/L$NXT/" "./L$NXT"
  cp "$ASSETS/.gameroot" "./L$NXT"
else
  echo "His clothes are still not all blue!"
fi


