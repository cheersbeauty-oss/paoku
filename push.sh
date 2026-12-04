#!/bin/zsh
# 后续更新推送脚本。用法：先 export GH_TOKEN="你的PAT"，再运行 zsh push.sh。
# 不要把 token 明文写进本文件。

: "${GH_TOKEN:?请先 export GH_TOKEN=你的GitHubToken}"

cd "$(dirname "$0")" || exit 1
git remote remove origin 2>/dev/null
git remote add origin "https://cheersbeauty-oss:${GH_TOKEN}@github.com/cheersbeauty-oss/paoku.git"
git add README.md .gitignore memory-rift-dashboard.html
git -c user.name="cheersbeauty-oss" -c user.email="cheersbeauty@outlook.com" commit -q -m "chore: update paoku assets" || echo "nothing to commit"
git push -q -u origin main 2>/dev/null && echo "PUSH_OK"
git remote set-url origin https://github.com/cheersbeauty-oss/paoku.git
