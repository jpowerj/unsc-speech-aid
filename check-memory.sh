for d in /tmp /home/ubuntu /home/ubuntu/snlp_storage /home/ubuntu/spark-tmp /home/ubuntu/models; do
  mkdir -p "$d" 2>/dev/null
  if dd if=/dev/zero of="$d/_t" bs=1M count=50 status=none 2>/tmp/_err; then echo "OK    $d"; else echo "FAIL  $d: $(cat /tmp/_err)"; fi
  rm -f "$d/_t"
done
