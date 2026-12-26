# Samba auth_audit → „0 <IP> <Port> <Status> <Benutzer>“ (nur Fehlversuche), für node64-sperrwatch
/ Auth: / && /status \[NT_STATUS_/ && !/status \[NT_STATUS_OK\]/ {
  st = $0; sub(/.*status \[/, "", st); sub(/\].*/, "", st)
  u = $0; if (sub(/.* user \[[^]]*\]\\\[/, "", u)) sub(/\].*/, "", u); else u = "-"; if (u == "") u = "-"
  rh = $0; if (!sub(/.*remote host \[ipv[46]:/, "", rh)) next; sub(/\].*/, "", rh)
  n = split(rh, a, ":"); port = a[n]; ip = substr(rh, 1, length(rh) - length(port) - 1)
  print "0", ip, port, st, u >> out; fflush(out) }
