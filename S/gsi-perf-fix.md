cat > /data/local/tmp/st_bench.sh <<'EOF'
> #!/system/bin/sh
> PKG=com.android.settings                        e/top-app/schedtune.prefer_idle)"; }            <
> bench() {
info "$PKG" reset >/dev/null 2>&1               <
>   i=0
>   while [ "$i" -lt 20 ]; do
 then input swipe 360 1200 360 400 120          <
>     else input swipe 360 400 360 1200 120; fi
>     i=$((i+1))
>   done
>   sleep 1
0th percentile|95th percentile|99th percentile' <
> }
ndroid.settings.SETTINGS >/dev/null 2>&1        <
> sleep 2
ASELINE (boost=0, prefer_idle=0) ====="         <
> echo 0 > /dev/stune/top-app/schedtune.boost
/stune/top-app/schedtune.prefer_idle            <
> readback; bench
WEAKED (boost=10, prefer_idle=1) ====="         <
> echo 10 > /dev/stune/top-app/schedtune.boost
/stune/top-app/schedtune.prefer_idle            <
> readback; bench
> EOF
:/ # sh /data/local/tmp/st_bench.sh
===== BASELINE (boost=0, prefer_idle=0) =====
applied: boost=0 prefer_idle=0
Total frames rendered: 281
Janky frames: 2 (0.71%)
Janky frames (legacy): 236 (83.99%)
50th percentile: 34ms
90th percentile: 34ms
95th percentile: 36ms
99th percentile: 44ms
===== TWEAKED (boost=10, prefer_idle=1) =====
applied: boost=10 prefer_idle=1
Total frames rendered: 279
Janky frames: 1 (0.36%)
Janky frames (legacy): 0 (0.00%)
50th percentile: 13ms
90th percentile: 17ms
95th percentile: 19ms
99th percentile: 20ms
:/ #

How do I fix the performance of GSI?
First, I have to know that GSI doesn't enable 
touch boost and every tweaks i added into my kernel,
so I had to enable it in termux, then
convert it to a boot script (if i do)

command i used to fix the performance
(in [:/] directory)
-------
cat > /data/local/tmp/st_bench.sh <<'EOF'
#!/system/bin/sh
PKG=com.android.settings
readback() { echo "applied: boost=$(cat /dev/stune/top-app/schedtune.boost) prefer_idle=$(cat /dev/stune/top-app/schedtune.prefer_idle)"; }
bench() {
  dumpsys gfxinfo "$PKG" reset >/dev/null 2>&1
  i=0
  while [ "$i" -lt 20 ]; do
    if [ $((i % 2)) -eq 0 ]; then input swipe 360 1200 360 400 120
    else input swipe 360 400 360 1200 120; fi
    i=$((i+1))
  done
  sleep 1
  dumpsys gfxinfo "$PKG" | grep -E 'Total frames rendered|Janky frames|50th percentile|90th percentile|95th percentile|99th percentile'
}
am start -a android.settings.SETTINGS >/dev/null 2>&1
sleep 2
echo "===== BASELINE (boost=0, prefer_idle=0) ====="
echo 0 > /dev/stune/top-app/schedtune.boost
echo 0 > /dev/stune/top-app/schedtune.prefer_idle
readback; bench
echo "===== TWEAKED (boost=10, prefer_idle=1) ====="
echo 10 > /dev/stune/top-app/schedtune.boost
echo 1 > /dev/stune/top-app/schedtune.prefer_idle
readback; bench
EOF
sh /data/local/tmp/st_bench.sh
