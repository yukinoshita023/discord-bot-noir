# ノワール
## Discordサーバー「わくせい」の常駐型BOT

![ノワール画像](ノワール.png)
*illust by yukinoshita*


### 機能
- 同じボイスチャット内における入退出者読み上げ機能
- 同じボイスチャット内においてミュートしているユーザーがメッセージを送った場合にそれを読み上げる機能
- 1時間に1回時間を知らせる時報機能(セリフを交えて)
- めいぼ(自己紹介)チャンネルにユーザーが自己紹介を投稿した際にリアクションをつける機能


### 起動・定期再起動
`restart.sh` で tmux セッション `noir` 内に bot を(再)起動する。

```bash
chmod +x restart.sh   # 初回のみ
./restart.sh
```

cron に登録すると決まった時間に自動で再起動できる(`crontab -e`)。
サーバーのタイムゾーンは UTC なので、日本時間から 9 時間引いた時刻で書くこと。
他の bot と再接続が重ならないように時間を少しずらしている(lily: 5:00, leo: 5:02, noir: 5:04)。

```
# 毎日 JST 5:04 (UTC 20:04) に再起動
4 20 * * * /home/ubuntu/discord-bot-noir/restart.sh >> /home/ubuntu/discord-bot-noir/restart.log 2>&1
# サーバー自体が再起動したときも自動で起動
@reboot sleep 30 && /home/ubuntu/discord-bot-noir/restart.sh >> /home/ubuntu/discord-bot-noir/restart.log 2>&1
```

※ 既に別名の tmux セッションで bot を動かしている場合は、先にそれを止めてから `restart.sh` を使うこと(二重起動になる)。

venv などで別の Python を使う場合は `PYTHON=/path/to/python` を先頭に付ける。
