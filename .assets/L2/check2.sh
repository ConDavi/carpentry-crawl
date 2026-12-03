ROOT="$(cat ./.gameroot)"
ASSETS="$ROOT/.assets"
LVL=2
NXT=$(($LVL+1))

if [[ -f rockA || -f rockB ]]; then
  echo "A rock is still in the way!"
else
  echo "You cleared the rocks and a new level appears!"
  cp -r "$ASSETS/L$NXT/" "./L$NXT"
  cp "$ASSETS/.gameroot" "./L$NXT"
  mkdir -p "./L$NXT/bucket"
fi

