#!/bin/zsh
# Vault の原本（94_プライベート/ブッチングファイター/index.html）に、ページの外枠を付けて index.html を作る
SRC="$HOME/ObsidianVault/94_プライベート/ブッチングファイター/index.html"
cd "$(dirname "$0")"
{
cat <<'HEAD'
<!doctype html>
<html lang="ja">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<style>:root{padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0;font-size:14px}img{max-width:100%}[hidden]{display:none!important}</style>
</head>
<body>
HEAD
cat "$SRC"
echo '</body></html>'
} > index.html
