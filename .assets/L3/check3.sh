ROOT="$(cat ./.gameroot)"
ASSETS="$ROOT/.assets"
LVL=3
NXT=$(($LVL+1))

NFOOD=$(find ./bucket -type f | wc -l)

if [[ ! -f cow ]]; then
    echo "the cow is already gone, proceed!"
elif [[ $NFOOD -eq 0 ]]; then
    echo "he has no food in his bucket!"
elif [[ $NFOOD -lt 3 ]]; then
    echo "give him more! he is still hungry"
else
    echo "the cow looks happy and decides to leave :)" 
    rm "./cow"
    cp -r "$ASSETS/L$NXT/" "./L$NXT"
    cp "$ASSETS/.gameroot" "./L$NXT"
fi

