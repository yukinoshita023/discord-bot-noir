#!/bin/bash
# ノワールを tmux セッション内で(再)起動するスクリプト
# 手動でも cron からでも使える
#
# cron 登録例 (毎日 JST 5:04 = UTC 20:04 に再起動):
#   4 20 * * * /home/ubuntu/discord-bot-noir/restart.sh >> /home/ubuntu/discord-bot-noir/restart.log 2>&1

SESSION="noir"
BOT_DIR="$(cd "$(dirname "$0")" && pwd)"
PYTHON="${PYTHON:-python3}"

# cron は PATH が最小限なので補っておく
export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] restart start"

if tmux has-session -t "$SESSION" 2>/dev/null; then
  # まず Ctrl+C で正常終了させる
  tmux send-keys -t "$SESSION" C-c

  # 最大 15 秒待って、それでも残っていれば強制終了
  for _ in $(seq 1 15); do
    tmux has-session -t "$SESSION" 2>/dev/null || break
    sleep 1
  done
  if tmux has-session -t "$SESSION" 2>/dev/null; then
    tmux kill-session -t "$SESSION"
  fi
fi

tmux new-session -d -s "$SESSION" -c "$BOT_DIR" "$PYTHON bot.py"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] restart done (session: $SESSION)"
