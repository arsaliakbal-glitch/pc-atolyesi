#!/bin/bash
# PC Atölyesi kurulumu. Yönetici izni istemez, yalnızca kendi klasörüne yazar.
#   kur      wget -qO- https://arsaliakbal-glitch.github.io/pc-atolyesi/kur.sh | bash
#   kaldır   wget -qO- https://arsaliakbal-glitch.github.io/pc-atolyesi/kur.sh | bash -s kaldir
ana() {
ADRES="${PCA_ADRES:-https://arsaliakbal-glitch.github.io/pc-atolyesi}"; SHA=b1914ef29bcedb48bf936f905223adae188bd3436ce41c1f18c0a3ab73b75176; BOY=47609129
[ -n "$HOME" ] || { echo "Ev klasörü bulunamadı."; exit 1; }
KOK="${PCA_KLASOR:-$HOME/.local/share/pc-atolyesi}"; MENU="$HOME/.local/share/applications/pc-atolyesi.desktop"
DOSYALAR="PC-Atolyesi.x86_64 PC-Atolyesi.pck PC-Atolyesi.uyum baslat.sh simge.png OKUBENI.txt LISANSLAR.txt"
UYUM="libanl.so.1 libc.so.6 libdl.so.2 libm.so.6 libmvec.so.1 libnss_compat.so.2 libnss_dns.so.2 libnss_files.so.2 libpthread.so.0 libresolv.so.2 librt.so.1 libutil.so.1"
E=$'\e'; EKRAN=0; GEC=""; IS=""
kapat() { [ -n "$IS" ] && kill "$IS" 2>/dev/null; [ $EKRAN = 1 ] && printf '%s' "$E[0m$E[?7h$E[?25h$E[?1049l"; EKRAN=0; [ -n "$GEC" ] && rm -rf -- "${GEC:?}"; GEC=""; }
hata() { kapat; echo; echo "Kurulum tamamlanmadı: $1"; exit 1; }
trap 'kapat; echo "Kurulum durduruldu."; exit 130' INT TERM

if [ "$1" = kaldir ]; then # yalnızca oyunun kendi dosyaları silinir
  if [ -f "$KOK/baslat.sh" ]; then
    for f in $DOSYALAR tahta-raporu.txt; do rm -f -- "${KOK:?}/${f:?}"; done
    for f in $UYUM; do rm -f -- "${KOK:?}/uyum/${f:?}"; done
    rmdir "${KOK:?}/uyum" "${KOK:?}" 2>/dev/null; [ -z "$PCA_KLASOR" ] && rm -f -- "${MENU:?}"
    echo "PC Atölyesi kaldırıldı. Oyun kayıtların duruyor."
  else echo "PC Atölyesi bu bilgisayarda kurulu değil."; fi
  exit 0
fi

# ---- sistem
[ "$(uname -s)" = Linux ] || hata "Bu komut Linux için. Windows komutu sitede: $ADRES"
[ "$(uname -m)" = x86_64 ] || hata "Oyun 64 bit sistem ister. Bu sistem: $(uname -m)"
for k in tar gzip sha256sum; do command -v $k >/dev/null || hata "$k programı bulunamadı."; done
SIS=$( . /etc/os-release 2>/dev/null; s="${NAME:-Linux} $VERSION_ID"; echo "${s:0:28}" ); V=$(getconf GNU_LIBC_VERSION 2>/dev/null | awk '{print $2}')
if [ "$(printf '%s\n' 2.34 "${V:-0}" | sort -V | head -1)" = 2.34 ]; then KIP="normal kip"; else KIP="eski sistem, uyumlu kip"; fi
mkdir -p "$KOK/uyum" || hata "$KOK klasörü açılamadı."
BOS=$(df -Pk "$KOK" 2>/dev/null | awk 'NR==2{print $4}'); [ "${BOS:-999999}" -gt 220000 ] || hata "Diskte 220 MB boş yer gerekiyor."
GEC=$(mktemp -d "$KOK/.inen-XXXXXX") || hata "$KOK klasörüne yazılamıyor."
if command -v curl >/dev/null; then indir() { exec curl -fsSL --retry 2 -o "$2" "$1"; }
elif command -v wget >/dev/null; then indir() { exec wget -q -t 3 -O "$2" "$1"; }
else hata "curl ya da wget bulunamadı."; fi

# ---- çizim
AD=('Kasa' 'Güç kaynağı' 'Anakart' 'İşlemci' 'Soğutucu' 'Bellek' 'Disk' 'Ekran kartı' 'Kablolar'); RENK=(240 246 65 252 246 136 173 250 179); ESIK=(0 10 22 36 48 60 70 80 92); KAY=(24 14 8 4 2 0)
FANA=('   │   ' ' ──●── ' '   │   '); FANB=('  ╲ ╱  ' '   ●   ' '  ╱ ╲  ')
P() { O+="$E[$(($2+OY));$(($1+OX))H$E[38;5;$3m$4"; }
parca() { case $1 in
  0) P $((4+$2)) 2 $3 '╭────────────────────────────────────────────────╮'; P $((4+$2)) 3 $3 '│                                                │'; P $((4+$2)) 4 $3 '│                                                │'; P $((4+$2)) 5 $3 '│                                                │'; P $((4+$2)) 6 $3 '│                                                │'; P $((4+$2)) 7 $3 '│                                                │'; P $((4+$2)) 8 $3 '│                                                │'; P $((4+$2)) 9 $3 '│                                                │'; P $((4+$2)) 10 $3 '│                                                │'; P $((4+$2)) 11 $3 '│                                                │'; P $((4+$2)) 12 $3 '│                                                │'; P $((4+$2)) 13 $3 '├────────────────────────────────────────────────┤'; P $((4+$2)) 14 $3 '│                                                │'; P $((4+$2)) 15 $3 '│                                                │'; P $((4+$2)) 16 $3 '│                                                │'; P $((4+$2)) 17 $3 '╰────────────────────────────────────────────────╯'; P $((8+$2)) 18 $3 '▀▀▀'; P $((47+$2)) 18 $3 '▀▀▀'; P $((43+$2)) 3 $3 '┌───────┐'; P $((43+$2)) 4 $3 '│       │'; P $((43+$2)) 5 $3 '│       │'; P $((43+$2)) 6 $3 '│       │'; P $((43+$2)) 7 $3 '└───────┘'; P $((43+$2)) 8 $3 '┌───────┐'; P $((43+$2)) 9 $3 '│       │'; P $((43+$2)) 10 $3 '│       │'; P $((43+$2)) 11 $3 '│       │'; P $((43+$2)) 12 $3 '└───────┘' ;;
  1) P $((6+$2)) 14 $3 '┌──────────────────┐'; P $((6+$2)) 15 $3 '│ VOLKAN      850W │'; P $((6+$2)) 16 $3 '└──────────────────┘' ;;
  2) P $((8+$2)) 3 $3 '┌─ ANKA B650 ─────────────────┐'; P $((8+$2)) 4 $3 '│                             │'; P $((8+$2)) 5 $3 '│                             │'; P $((8+$2)) 6 $3 '│                             │'; P $((8+$2)) 7 $3 '│                             │'; P $((8+$2)) 8 $3 '│                             │'; P $((8+$2)) 9 $3 '│                             │'; P $((8+$2)) 10 $3 '│                             │'; P $((8+$2)) 11 $3 '│                             │'; P $((8+$2)) 12 $3 '└─────────────────────────────┘' ;;
  3) P $((15+$2)) 5 $3 '┌────┐'; P $((15+$2)) 6 $3 '│KORA│'; P $((15+$2)) 7 $3 '└────┘' ;;
  4) P $((13+$2)) 4 $3 '┏━━━━━━━┓'; P $((13+$2)) 5 $3 '┃       ┃'; P $((13+$2)) 6 $3 '┃       ┃'; P $((13+$2)) 7 $3 '┃       ┃'; P $((13+$2)) 8 $3 '┗━━━━━━━┛' ;;
  5) P $((26+$2)) 4 $3 '█ █'; P $((26+$2)) 5 $3 '█ █'; P $((26+$2)) 6 $3 '█ █'; P $((26+$2)) 7 $3 '█ █'; P $((26+$2)) 8 $3 '█ █' ;;
  6) P $((13+$2)) 9 $3 '▐ TAZI 1TB ▌' ;;
  7) P $((9+$2)) 10 $3 '█▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀█'; P $((9+$2)) 11 $3 '█  SİMURG X70                  █'; P $((9+$2)) 12 $3 '█▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄█' ;;
  8) P $((26+$2)) 15 $3 '━━━━━━━━━━━━━━━╯'; P $((41+$2)) 14 $3 '┃'; P $((41+$2)) 13 $3 '┃'; P $((41+$2)) 12 $3 '┃'; P $((41+$2)) 11 $3 '╮' ;;
esac; }
pervane() { local i; for i in 0 1 2; do if [ $((KARE/$4%2)) = 0 ]; then P $1 $(($2+i)) $3 "${FANA[i]}"; else P $1 $(($2+i)) $3 "${FANB[i]}"; fi; done; }
CIZGI=""; for i in 1 2 3 4 5; do CIZGI+="━━━━━━━━━━"; done; TAKILI=0; ADIM=0; KARE=0
DEGIS=1; ESKI=0
sahne() { # sahne yüzde durum isik; kasa yalnızca bir şey değişince yeniden çizilir, titremez
  local i n h=3 K=0; [ "$3" = 1 ] && h=1; O=""
  [ $TAKILI -lt ${#AD[@]} ] && [ $1 -ge ${ESIK[TAKILI]} ] && K=1
  [ $h != $ESKI ] && { DEGIS=1; ESKI=$h; }
  if [ $K = 1 ] || [ $DEGIS = 1 ]; then
    if [ $TAKILI = 0 ]; then n=1; else n=54; fi
    for ((i=2;i<18;i++)); do P $n $i 240 "$E[K"; done; P 1 18 240 "$E[K"
    for ((i=0;i<TAKILI;i++)); do n=${RENK[i]}; [ $h = 1 ] && [ $i = 5 ] && n=222; parca $i 0 $n; done
  fi
  if [ $TAKILI -gt 0 ]; then n=244; [ $h = 1 ] && n=179; pervane 44 4 $n $h; pervane 44 9 $n $h; fi
  [ $TAKILI -gt 4 ] && pervane 14 5 $n $h
  DEGIS=$K
  if [ $K = 1 ]; then parca $TAKILI ${KAY[ADIM]} ${RENK[TAKILI]}; ADIM=$((ADIM+1)); [ $ADIM -ge ${#KAY[@]} ] && { ADIM=0; TAKILI=$((TAKILI+1)); }; fi
  P 4 1 179 "PC Atölyesi"; P 49 1 240 "2.1.1"
  n=$(($1/2)); P 4 20 179 "${CIZGI:0:n}"; P $((4+n)) 20 237 "${CIZGI:n}"
  P 4 21 252 "$2$E[K"; P 4 22 240 "$SIS, $KIP$E[K"
  printf '%s' "$E[?2026h$O$E[?2026l"; KARE=$((KARE+1))
}
halka() { # açılış: altın rondela
  local X=(28 33 37 39 37 33 28 23 19 17 19 23) Y=(5 5 7 10 13 15 15 15 13 10 7 5) i
  for i in 0 1 2 3 4 5 6 7 8 9 10 11; do O=""; P ${X[i]} ${Y[i]} 179 "██"; printf '%s' "$O"; sleep 0.045; done
  O=""; P 23 10 252 "PC Atölyesi"; printf '%s' "$O"; sleep 0.45
  for i in 0 1 2 3 4 5 6 7 8 9 10 11; do O=""; P ${X[i]} ${Y[i]} 240 "  "; printf '%s' "$O"; sleep 0.02; done
  O=""; P 23 10 252 "           "; printf '%s' "$O"
}
SB=$( { stty size </dev/tty; } 2>/dev/null ) || SB="0 0"; SAT=${SB% *}; SUT=${SB#* }
if [ -t 1 ] && [ "$TERM" != dumb ] && [ "${SUT:-0}" -ge 60 ] && [ "${SAT:-0}" -ge 23 ]; then
  EKRAN=1; OX=$(((SUT-58)/2+1)); OY=$(((SAT-22)/2)); printf '%s' "$E[?1049h$E[?25l$E[?7l$E[2J"; halka
else echo "PC Atölyesi 2.1.1"; echo "$SIS, $KIP"; fi

# ---- indir: çizim gerçek yüzdeyi gösterir
F="$GEC/oyun.tar.gz"; indir "$ADRES/dosya/PC-Atolyesi-Linux.tar.gz" "$F" 2>"$GEC/hata" & IS=$!
SON=-1; BITTI=0
while :; do
  if [ $BITTI = 0 ] && ! kill -0 $IS 2>/dev/null; then
    BITTI=1; wait $IS || { IS=""; hata "dosya indirilemedi. İnternet bağlantısını kontrol et. $(head -c 200 "$GEC/hata")"; }; IS=""
  fi
  N=$(stat -c %s "$F" 2>/dev/null || echo 0); Y=$((N*100/BOY)); [ $Y -gt 100 ] && Y=100
  if [ $EKRAN = 1 ]; then
    if [ $TAKILI -lt ${#AD[@]} ] && [ $Y -ge ${ESIK[TAKILI]} ]; then D="${AD[TAKILI]} takılıyor"; else D="İndiriliyor"; fi
    sahne $Y "$D, $((N/1000000)) / $((BOY/1000000)) MB" 0
    [ $BITTI = 1 ] && { [ $TAKILI -ge ${#AD[@]} ] || [ $Y -lt 100 ]; } && break; sleep 0.04
  else
    [ $((Y/10)) != $SON ] && { SON=$((Y/10)); echo "İndiriliyor: %$Y"; }; [ $BITTI = 1 ] && break; sleep 0.3
  fi
done

# ---- denetle, aç, yerine koy
( [ "$(sha256sum "$F" | cut -d' ' -f1)" = "$SHA" ] || exit 3; tar -xzf "$F" -C "$GEC" || exit 4 ) 2>/dev/null & IS=$!
if [ $EKRAN = 1 ]; then i=0; while [ $i -lt 26 ] || kill -0 $IS 2>/dev/null; do sahne 100 "Dosyalar denetleniyor ve açılıyor" 1; i=$((i+1)); sleep 0.05; done; fi
wait $IS; K=$?; IS=""
[ $K = 3 ] && hata "inen dosya bozuk. Komutu yeniden çalıştır."; [ $K = 0 ] || hata "arşiv açılamadı."
for f in $DOSYALAR; do mv -f -- "$GEC/PC-Atolyesi/$f" "$KOK/$f" || hata "$f yerine konamadı."; done
for f in $UYUM; do mv -f -- "$GEC/PC-Atolyesi/uyum/$f" "$KOK/uyum/$f" || hata "$f yerine konamadı."; done
if [ -z "$PCA_KLASOR" ]; then
  mkdir -p "${MENU%/*}"
  printf '%s\n' "[Desktop Entry]" "Type=Application" "Name=PC Atölyesi" "Comment=Bilgisayar topla, devre kur" "Exec=bash \"$KOK/baslat.sh\"" "Icon=$KOK/simge.png" "Terminal=false" "Categories=Game;Education;" > "$MENU"
fi
[ $EKRAN = 1 ] && for ((i=0;i<14;i++)); do sahne 100 "Hazır. Oyun açılıyor" 1; sleep 0.05; done
kapat; trap - INT TERM
echo "PC Atölyesi kuruldu."; echo "Yeri:  $KOK"; [ -z "$PCA_KLASOR" ] && echo "Menüde PC Atölyesi adıyla duruyor."
echo "Terminalden açmak için:  bash \"$KOK/baslat.sh\""
if [ -z "$PCA_ACMA" ]; then
  if [ -n "$DISPLAY$WAYLAND_DISPLAY" ]; then
    echo "Oyun açılıyor. İlk açılış eski sistemlerde bir dakikayı bulabilir."
    if command -v setsid >/dev/null; then setsid bash "$KOK/baslat.sh" </dev/null >/dev/null 2>&1 & else nohup bash "$KOK/baslat.sh" </dev/null >/dev/null 2>&1 & fi
  else echo "Ekran bulunamadı, oyunu masaüstünden aç."; fi
fi
}
ana "$@"
