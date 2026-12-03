ROOT="$(cat ./.gameroot)"
ASSETS="$ROOT/.assets"
LVL=5
NXT=$(($LVL+1))

if [[ -f key ]]; then
    echo "You found it! Continue on"
    cp -r "$ASSETS/L$NXT/" "./L$NXT"
    cp "$ASSETS/.gameroot" "./L$NXT"
    mkdir -p "./L$NXT/coup"
    while IFS= read -r line; do
      cp "./L$NXT/.chicken" "./L$NXT/coup/$line"
    done < "./L$NXT/.names"
else
  echo "Go find the key and bring it back here to unlock the next level!"
fi

