#!/bin/bash
set -euo pipefail
make_dmg() {
  local kind=$1 out=$2 dir
  dir=$(mktemp -d)
  mkdir -p "$dir/SampleMacApp.app/Contents/MacOS"
  sed "s/KIND/$kind/" mac/main.swift > "$dir/main.swift"
  swiftc "$dir/main.swift" -o "$dir/SampleMacApp.app/Contents/MacOS/SampleMacApp"
  cp mac/Info.plist "$dir/SampleMacApp.app/Contents/Info.plist"
  codesign --force --sign - "$dir/SampleMacApp.app"
  rm "$dir/main.swift"
  hdiutil create -volname SampleMacApp -srcfolder "$dir" -ov -format UDZO "$out"
}
for name in good crash olddata; do
  mkdir -p "out/$name"
  make_dmg old "out/$name/old.dmg"
  make_dmg "$name" "out/$name/SampleMacApp.dmg"
done
