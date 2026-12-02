ROOT="$(cat ./.gameroot)"
ASSETS="$ROOT/.assets"
LVL=6
NXT=$(($LVL+1))
NCHICKENS=45
ESTIMATE="$(cut -f 2 -d " " total)"

if [[ $NCHICKENS -eq $ESTIMATE ]]; then
  echo "CORRECT! Final level awaits!"
  cp -r "$ASSETS/L$NXT/" "./L$NXT"
  cp "$ASSETS/.gameroot" "./L$NXT"
elif [[ $NCHICKENS -gt $ESTIMATE ]]; then
  echo "Too low! Try again"
else
  echo "Too high! Try again"
fi

