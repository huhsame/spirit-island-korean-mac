# 정령섬 한글 패치 설치 스킬 (맥)

맥 스팀판 **정령섬(Spirit Island)** 을 한글로 바꾸는 일을 Claude Code가 대신 해 주는 스킬입니다. **본판과 확장판 「가지와 발톱」** 이 한글로 나옵니다.

번역과 패치는 [yeshjho님의 정령섬 한글 패치](https://github.com/yeshjho/SpiritIslandKoreanPatch)입니다. 여기에는 번역 파일이 없고, 설치할 때 원작자 저장소에서 최신판을 바로 받습니다.

## 준비물

- 맥, 그리고 스팀에 설치된 정령섬
- 「가지와 발톱」을 하려면 스팀에서 산 확장판 (이 패치가 확장판을 풀어 주지는 않습니다)

## 방법 1. Claude Code에 시키기

맥의 Claude Code에 아래 글을 붙여 넣으세요.

```text
이 스킬을 설치하고 SKILL.md대로 정령섬 한글패치를 해 줘.
git clone https://github.com/huhsame/spirit-island-korean-mac ~/.claude/skills/spirit-island-korean-mac
```

마지막에 스팀 「시작 옵션」 칸에 글 한 줄을 직접 붙여 넣어야 합니다. 어디에 넣는지는 Claude가 알려 줍니다. claude.ai 웹 채팅에서는 안 되고, 내 맥에서 도는 Claude Code여야 합니다.

## 방법 2. 직접 하기

1. 게임을 끄고, 「터미널」 앱에 아래 한 줄을 붙여 넣고 Enter를 누릅니다. (원작자의 공식 설치 명령입니다)

   ```bash
   curl -fsSL https://raw.githubusercontent.com/yeshjho/SpiritIslandKoreanPatch/main/install_mac.sh | bash
   ```

2. 스팀 라이브러리에서 Spirit Island를 오른쪽 클릭 → 속성 → 일반 → 「시작 옵션」 칸에 Command+V로 붙여 넣습니다. 넣을 글은 1번이 이미 복사해 두었습니다.
3. 스팀에서 게임을 켭니다.

## 알아 두면 좋은 것

- 왼쪽 Option 키를 누르고 있으면 영어 원문이 보입니다.
- 「시작 옵션」을 비우면 원래 영어판으로 돌아갑니다.
- 게임 원본 파일은 고치지 않습니다.
- 게임사와 관계없는 비공식 패치입니다. 번역 오류는 게임 안의 「한글 패치 제보」 버튼이나 [원작자 Issues](https://github.com/yeshjho/SpiritIslandKoreanPatch/issues)로 알려 주세요.
