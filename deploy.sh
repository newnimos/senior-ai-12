#!/bin/zsh
set -e
cd "$(dirname "$0")"
cp -f "AI첫걸음_4차시_통합학습사이트.html" "index.html"
git add index.html "AI첫걸음_4차시_통합학습사이트.html" "4차시_수업운영가이드_및_커리큘럼.md" samples/ "3차시_실습예시파일/" .nojekyll deploy.sh
git commit -m "${1:-Update senior AI course site}" || echo "변경사항 없음"
git push origin main
echo "✅ 배포 완료: https://newnimos.github.io/senior-ai-12/"
