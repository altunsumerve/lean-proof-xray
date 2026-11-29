#!/bin/bash
# Dosyayı 256 MB'lık aralıklarla (HTTP Range) sırayla stdout'a akıtır; kopan parçayı yeniden ister.
# A chunk that cannot be fetched after 10 tries stops the stream with exit code 1; nothing is written for it.
URL=$1; BOY=$2; P=$((256*1024*1024)); bas=0
trap 'rm -f /dev/shm/parca' EXIT
while [ $bas -lt $BOY ]; do
  son=$((bas+P-1)); [ $son -ge $BOY ] && son=$((BOY-1))
  ok=0
  for d in 1 2 3 4 5 6 7 8 9 10; do
    rm -f /dev/shm/parca
    if curl -sSf -r $bas-$son "$URL" -o /dev/shm/parca 2>>/dev/stderr && [ $(stat -c %s /dev/shm/parca) -eq $((son-bas+1)) ]; then ok=1; break; fi
    echo "parca $bas tekrar $d" >&2; sleep 3
  done
  if [ $ok -ne 1 ]; then echo "chunk at byte $bas could not be fetched after 10 tries; stopping" >&2; exit 1; fi
  cat /dev/shm/parca; bas=$((son+1))
done
