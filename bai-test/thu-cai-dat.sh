#!/bin/bash
# Thử nhóm A: cài, cập nhật, gỡ. Chạy ở thư mục kho:  bash bai-test/thu-cai-dat.sh
# Dùng cấu hình tạm và một địa chỉ GitHub giả trỏ về bản sao trên máy.
# Không đụng tới Claude đang dùng, không ra mạng. Chạy trên Mac hoặc Linux.
SRC="$(cd "$(dirname "$0")/.." && pwd)"; W="$(mktemp -d)"; TEN=hoi-dong-chien-luoc@10x-life-os
export CLAUDE_CONFIG_DIR="$W/cau-hinh"; mkdir -p "$CLAUDE_CONFIG_DIR"
export GIT_AUTHOR_NAME=thu GIT_AUTHOR_EMAIL=thu@example.com GIT_COMMITTER_NAME=thu GIT_COMMITTER_EMAIL=thu@example.com GIT_TERMINAL_PROMPT=0
HONG=0
ket(){ if [ "$2" = 0 ]; then echo "ĐẠT   $1"; else echo "CHƯA  $1"; HONG=$((HONG+1)); fi; }
hen(){ perl -e 'alarm 60; exec @ARGV' "$@"; }     # quá 60 giây thì coi là treo
trong_may(){ find "$CLAUDE_CONFIG_DIR/plugins/cache" -type d -name hop-chien-luoc 2>/dev/null | while read -r d; do printf '%s %s\n' "$(stat -f %m "$d" 2>/dev/null || stat -c %Y "$d")" "$d"; done | sort -n | tail -1 | cut -d' ' -f2-; }

mkdir "$W/nguon"; (cd "$SRC" && tar --exclude .git -cf - .) | tar -xf - -C "$W/nguon"; cd "$W/nguon" || exit 1
git init -q -b main . && git add -A && git commit -qm ban-dau && git clone -q --bare . "$W/kho.git" && git remote add origin "$W/kho.git"
export GIT_CONFIG_GLOBAL="$W/gitconfig"
printf '[url "file://%s/kho.git"]\n\tinsteadOf = https://github.com/vi-du/hoi-dong-chien-luoc.git\n\tinsteadOf = git@github.com:vi-du/hoi-dong-chien-luoc.git\n\tinsteadOf = https://github.com/vi-du/hoi-dong-chien-luoc\n' "$W" > "$GIT_CONFIG_GLOBAL"

claude plugin validate . >"$W/soat.txt" 2>&1; ket "Soát khuôn: không lỗi" $?

# Trang nào không ai dẫn tới thì Claude không đọc. nguon.md là trang cho người đọc, nên bỏ qua.
(cd plugins/hoi-dong-chien-luoc/skills/hop-chien-luoc && find . -name '*.md' ! -name SKILL.md ! -name nguon.md | while read -r f; do
  grep -rlF "$(basename "$f")" . | grep -qvxF "$f" || echo "bị bỏ quên: $f"; done) >"$W/trang.txt"
# Trang được nhắc mà không có thật. HO-SO.md và KIEM-V*.md chỉ có khi đội làm việc.
grep -rhoE '`[A-Za-z0-9_/.-]+\.(md|sh|json)`' --include='*.md' . | tr -d '`' | sort -u | while read -r r; do b="$(basename "$r")"
  case "$b" in HO-SO.md|KIEM-V*.md|CLAUDE.md) ;; *) [ -n "$(find . -name "$b")" ] || echo "không có thật: $r";; esac; done >>"$W/trang.txt"
cat "$W/trang.txt"; [ ! -s "$W/trang.txt" ]; ket "Soát trang: không trang nào bị bỏ quên hay trỏ sai" $?

# Năm vai, vai nào cũng có bản mô tả đủ sáu phần. COO là phiên đang mở, để trong agents/ sẽ bị gọi ra như vai phụ.
( cd plugins/hoi-dong-chien-luoc; NS=skills/hop-chien-luoc/NHAN-SU.md; COO=skills/hop-chien-luoc/COO.md
  for f in "$COO" agents/*.md; do for p in "Có mặt để" "Nhận" "Làm" "Trả ra" "Không được" "Đạt khi"; do grep -qF "**$p" "$f" 2>/dev/null || echo "$f thiếu phần: $p"; done; done
  for f in agents/*.md; do grep -qF "hoi-dong-chien-luoc:$(basename "$f" .md)" "$NS" 2>/dev/null || echo "NHAN-SU.md thiếu: $f"; done
  grep -qF 'COO.md' "$NS" 2>/dev/null || echo "NHAN-SU.md thiếu COO"
  # Tên và chức danh ở tiêu đề mỗi trang phải khớp bảng Nhân sự và dòng description.
  for f in "$COO" agents/*.md; do T="$(sed -n 's/^# Mô tả công việc: //p' "$f")"; case "$T" in *" · "*) ;; *) echo "$f chưa có tên"; continue;; esac
    grep -qF "**${T%% · *}** · ${T##* · }" "$NS" || echo "$f lệch tên với NHAN-SU.md"
    [ "$f" = "$COO" ] || grep -q "^description: $T" "$f" || echo "$f lệch tên ở description"; done
  if ls agents | grep -qi coo; then echo "COO nằm nhầm trong agents/"; fi ) >"$W/vai.txt"
cat "$W/vai.txt"; [ ! -s "$W/vai.txt" ]; ket "Soát vai: đủ năm vai, mỗi vai đủ sáu phần" $?

# Tên từng người phải khớp ở cửa vào, hiến chương, lời giải thích. Chủ đổi tên thì tên chủ đặt phải thắng, và có chỗ ghi.
( cd plugins/hoi-dong-chien-luoc/skills/hop-chien-luoc
  sed -n 's/^| \*\*\(.*\)\*\* · .*/\1/p' NHAN-SU.md >"$W/ten-doi.txt"; [ "$(wc -l <"$W/ten-doi.txt")" -eq 5 ] || echo "NHAN-SU.md không đủ năm tên"
  sed -n '/^description:/,/^---/p' SKILL.md >"$W/cua-vao.txt"
  while read -r t; do for f in "$W/cua-vao.txt" HIEN-CHUONG.md mau/loi-giai-thich.md; do grep -qF "$t" "$f" || echo "$(basename "$f") thiếu tên: $t"; done; done <"$W/ten-doi.txt"
  grep -qF "đổi tên" "$W/cua-vao.txt" || echo "cửa vào không nhận chuyện đổi tên"
  for f in SKILL.md HIEN-CHUONG.md; do grep -qF "tên chủ đặt" "$f" || echo "$f chưa nói tên chủ đặt thắng"; done
  grep -qF "## Tên gọi" khung-du-an/KINH-NGHIEM.md || echo "KINH-NGHIEM.md chưa có chỗ ghi tên" ) >"$W/ten.txt"
cat "$W/ten.txt"; [ ! -s "$W/ten.txt" ]; ket "Soát tên: khớp ở mọi trang, tên chủ đặt thắng" $?
grep -rnE 'tối đa [0-9]+' plugins/hoi-dong-chien-luoc/skills/hop-chien-luoc/mau/ho-so.md | grep -v 'cả cuộc.*tối đa 9' >"$W/so-cau.txt"
grep -q 'nhiều nhất chín câu' plugins/hoi-dong-chien-luoc/skills/hop-chien-luoc/SKILL.md && grep -q 'nhiều nhất chín câu' plugins/hoi-dong-chien-luoc/skills/hop-chien-luoc/HIEN-CHUONG.md && grep -q 'cả cuộc.*tối đa 9' plugins/hoi-dong-chien-luoc/skills/hop-chien-luoc/mau/ho-so.md || echo "Số câu tối đa chưa khớp ở ba trang" >>"$W/so-cau.txt"
cat "$W/so-cau.txt"; [ ! -s "$W/so-cau.txt" ]; ket "Soát số câu: ba trang cùng nói tối đa chín" $?

claude plugin marketplace add vi-du/hoi-dong-chien-luoc >"$W/a1.txt" 2>&1 && claude plugin install $TEN >>"$W/a1.txt" 2>&1
D="$(trong_may)"; (cd plugins/hoi-dong-chien-luoc && find . -type f ! -name .DS_Store | sort) >"$W/can.txt"
(cd "$D/../.." 2>/dev/null && find . -type f ! -name .DS_Store | sort) >"$W/co.txt"
[ -z "$(comm -23 "$W/can.txt" "$W/co.txt")" ] && [ -s "$W/co.txt" ]; ket "A1 Cài lần đầu: đủ $(wc -l <"$W/can.txt" | tr -d ' ') file, có $(ls "$D/../../agents" 2>/dev/null | wc -l | tr -d ' ') vai" $?

mkdir -p "$W/viec/hoi-dong-chien-luoc"; echo "hồ sơ của chủ" >"$W/viec/hoi-dong-chien-luoc/HO-SO.md"; DAU="$(cksum <"$W/viec/hoi-dong-chien-luoc/HO-SO.md")"
echo "dong moi" >>plugins/hoi-dong-chien-luoc/skills/hop-chien-luoc/SKILL.md; git commit -qam ban-moi && git push -q origin main
claude plugin marketplace update 10x-life-os >"$W/a2.txt" 2>&1; claude plugin update $TEN >>"$W/a2.txt" 2>&1
grep -q "dong moi" "$(trong_may)/SKILL.md"; ket "A2 Cập nhật: có dòng mới" $?
[ "$DAU" = "$(cksum <"$W/viec/hoi-dong-chien-luoc/HO-SO.md")" ]; ket "A3 Cập nhật không đụng hồ sơ" $?

claude plugin uninstall $TEN >"$W/a4.txt" 2>&1 && claude plugin install $TEN >>"$W/a4.txt" 2>&1; M=$?
claude plugin list 2>/dev/null | grep -q "$TEN" && [ $M = 0 ] && [ "$DAU" = "$(cksum <"$W/viec/hoi-dong-chien-luoc/HO-SO.md")" ]; ket "A4 Gỡ rồi cài lại, hồ sơ còn nguyên" $?

printf '[url "file://%s/khong-co.git"]\n\tinsteadOf = https://github.com/vi-du/sai-dia-chi.git\n\tinsteadOf = git@github.com:vi-du/sai-dia-chi.git\n' "$W" >>"$GIT_CONFIG_GLOBAL"
hen claude plugin marketplace add vi-du/sai-dia-chi >"$W/a5.txt" 2>&1; M=$?
[ $M != 0 ] && [ $M != 142 ] && ! claude plugin marketplace list 2>/dev/null | grep -q sai-dia-chi; ket "A5 Sai địa chỉ: báo lỗi, không cài nhầm" $?

mkdir "$W/bin"; for l in claude node; do c="$(command -v $l)" && ln -s "$c" "$W/bin/$l"; done; PERL="$(command -v perl)"
CLAUDE_CONFIG_DIR="$W/cau-hinh-2" PATH="$W/bin" "$PERL" -e 'alarm 60; exec @ARGV' claude plugin marketplace add vi-du/hoi-dong-chien-luoc >"$W/a6.txt" 2>&1; M=$?
[ $M != 0 ] && [ $M != 142 ] && grep -qi git "$W/a6.txt"; ket "A6 Thiếu git: nói rõ, không treo" $?

echo; [ $HONG = 0 ] && echo "Cả nhóm A đạt." || echo "Còn $HONG bài chưa đạt."
echo "Bằng chứng từng bài ở: $W"; exit $HONG
