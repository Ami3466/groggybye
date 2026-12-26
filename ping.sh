#!/bin/bash
# Tell IndexNow about every page.
K=$(cat ~/.cache/groggybye/indexnow.key); cd "$(dirname "$0")"
python3 - "$K" <<'P' | curl -s -m 20 -o /dev/null -w "indexnow %{http_code}\n" -H 'Content-Type: application/json' --data @- https://api.indexnow.org/indexnow
import json,sys,glob,os
b='https://ami3466.github.io/groggybye/';k=sys.argv[1]
print(json.dumps({'host':'ami3466.github.io','key':k,'keyLocation':b+k+'.txt','urlList':[b]+[b+os.path.basename(f) for f in glob.glob('docs/*.html') if 'index' not in f]}))
P
