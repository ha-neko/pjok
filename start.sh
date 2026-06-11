#!/bin/bash
cd /home/catlin/ulangan
python3 -m http.server 7070 --directory /home/catlin/ulangan &
SPID=$!
echo "Server PID: $SPID"
sleep 2
curl -s -o /dev/null -w "Server check: %{http_code}\n" http://localhost:7070/
ngrok http 7070 --log=stdout > /tmp/ngrok-final.log 2>&1 &
echo "Ngrok PID: $!"
sleep 6
URL=$(curl -s http://127.0.0.1:4040/api/tunnels 2>/dev/null | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['tunnels'][0]['public_url'])" 2>/dev/null)
echo "=== TUNNEL URL ==="
echo "$URL"
echo "=================="
echo "Server PID: $SPID"
# keep running
wait
