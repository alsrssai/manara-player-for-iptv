#!/bin/bash
# Checks finished release files. Read-only: it never publishes or changes anything.
# Usage: bash verify-release.sh <dir> <version>
set -u
D=$(realpath "$1"); V=$2; F=0; T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
REPO=https://github.com/alsrssai/manara-player-for-iptv/releases
CERT=3fa4ccd7c38c247cc2dbc45e9a3cadab946a5dde1eab838b81462c5381e1a91a
ok(){ echo "OK   $1"; }; bad(){ echo "FAIL $1"; F=1; }
check(){ local t=$1; shift; if "$@" >/dev/null 2>&1; then ok "$t"; else bad "$t"; fi; }
[[ $V =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "bad version: $V"; exit 1; }

P=$(ls "$D" | grep -Ei 'source|keys|\.pem$|\.jks$|\.keystore$|\.zip$' || true)
[ -z "$P" ] && ok "no source or key files" || bad "private file in release: $P"
for f in "Manara-Player-$V-Setup.exe" "Manara-Player-$V-Update.exe" "Manara-Player-$V.apk" Manara-Player.apk "com.manara.tv_${V}_all.ipk" latest.json Manara-Guide-AR-EN.pdf; do
  check "exists $f" test -s "$D/$f"
done

# Android
A="$D/Manara-Player-$V.apk"
aapt dump badging "$A" > "$T/badging" 2>/dev/null
check "apk id com.manara.tv, version $V" grep -q "^package: name='com.manara.tv' .*versionName='$V'" "$T/badging"
check "Manara-Player.apk is the same file" cmp "$A" "$D/Manara-Player.apk"
apksigner verify --print-certs "$A" > "$T/certs" 2>/dev/null && ok "apk signature valid" || bad "apk signature valid"
check "apk signed with the release key" grep -q "certificate SHA-256 digest: $CERT" "$T/certs"
unzip -p "$A" assets/app/ui.js > "$T/apk-ui.js" 2>/dev/null
check "apk APP_VER" grep -qF "APP_VER = '$V'" "$T/apk-ui.js"

# Windows
for k in Setup Update; do
  mkdir -p "$T/$k"
  (cd "$T/$k" && 7z x -y "$D/Manara-Player-$V-$k.exe" resources/app.asar && npx --yes @electron/asar@3 extract resources/app.asar a) >/dev/null 2>&1
  check "$k package version" grep -qF "\"version\": \"$V\"" "$T/$k/a/package.json"
  check "$k APP_VER" grep -qF "APP_VER = '$V'" "$T/$k/a/app/ui.js"
  check "$k auto-update address" grep -qF "$REPO/latest/download/latest.json" "$T/$k/a/update-config.json"
  if grep -Eq '"store": *true' "$T/$k/a/update-config.json" 2>/dev/null; then bad "$k has store:true, auto-update would be off"; else ok "$k is not a store build"; fi
done

# LG
mkdir -p "$T/ipk"; (cd "$T/ipk" && ar x "$D/com.manara.tv_${V}_all.ipk" && tar xzf data.tar.gz) >/dev/null 2>&1
L="$T/ipk/usr/palm/applications/com.manara.tv"
check "ipk version" grep -Eq "\"version\": *\"$V\"" "$L/appinfo.json"
check "ipk APP_VER" grep -rqsF "APP_VER = '$V'" "$L" --include=ui.js

# latest.json: version, address, checksum, size, signature
D="$D" V="$V" REPO="$REPO" node <<'J' || F=1
const fs=require('fs'),c=require('crypto'),{D,V,REPO}=process.env,r=[];
try{
 const PUB='-----BEGIN PUBLIC KEY-----\nMCowBQYDK2VwAyEARRqApt5+IP9GNJEtTNzw/Nq3KkCRMIVwRwCB5PX4Q2g=\n-----END PUBLIC KEY-----\n';
 const m=JSON.parse(fs.readFileSync(D+'/latest.json','utf8')),u=fs.readFileSync(`${D}/Manara-Player-${V}-Update.exe`);
 const p=JSON.stringify({app:'manara-tv',version:m.version,url:m.url,sha256:m.sha256,size:m.size,notes:m.notes||''});
 r.push([m.version===V,'latest.json version']);
 r.push([m.url===`${REPO}/download/v${V}/Manara-Player-${V}-Update.exe`,'latest.json address']);
 r.push([c.createHash('sha256').update(u).digest('hex')===m.sha256,'latest.json checksum']);
 r.push([m.size===u.length,'latest.json size']);
 r.push([c.verify(null,Buffer.from(p),PUB,Buffer.from(m.sig,'base64')),'latest.json signature']);
}catch(e){r.push([false,'latest.json: '+e.message])}
for(const [g,t] of r) console.log((g?'OK   ':'FAIL ')+t);
process.exit(r.every(x=>x[0])?0:1);
J
[ $F = 0 ] && echo "===== ALL OK: $V =====" || { echo "===== FAILED: $V ====="; exit 1; }
