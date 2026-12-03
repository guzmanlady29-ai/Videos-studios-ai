#!/bin/bash
# Sistema de Creación de Videos Animados - Auto-instalación de Skills
set -e

echo "🎬 Instalando Sistema de Videos Animados..."

# 1. YouTube Agent Skill
if [ ! -d "/home/user/youtube-agent-skill" ]; then
  git clone --depth=1 https://github.com/Jakeschincariol/youtube-agent-skill.git /home/user/youtube-agent-skill 2>/dev/null
fi
cp -rf /home/user/youtube-agent-skill/skills/yt-* ~/.claude/skills/ 2>/dev/null || true
echo "✓ YouTube skills (yt-script, yt-plan, yt-seo, etc.)"

# 2. Video Explainer
npx skills add petergyang/video-explainer --skill video-explainer --global --yes 2>/dev/null || true
echo "✓ Video Explainer (/video-explainer)"

# 3. Motion Skills - TikTok/Vertical 9:16
npx skills add iart-ai/tiktok-video-skills --global --yes 2>/dev/null || true
echo "✓ Motion Skills TikTok/Vertical"

# 4. Motion Skills - Web Animation
npx skills add iart-ai/web-animation-skills --global --yes 2>/dev/null || true
echo "✓ Motion Skills Web Animation"

echo ""
echo "✅ Sistema de Videos listo:"
echo "   INVESTIGACIÓN: /yt-script /yt-plan /yt-seo /yt-viral"
echo "   VIDEO:         /video-explainer"
echo "   ANIMACIÓN:     /short-form-video /caption-animation /lower-thirds"
echo "   EFECTOS:       /gsap-web /lottie-animation /svg-animation"
