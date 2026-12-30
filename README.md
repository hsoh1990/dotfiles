# dotfiles

macOS 개발 환경 설정. `~/.config` 자체가 이 저장소다.

| 폴더 | 내용 |
|---|---|
| `ghostty/` | 터미널 설정, Wellstone Warm 테마 |
| `nvim/` | Neovim 설정 (LazyVim 제거 후 직접 조립 중) |
| `vscode/` | settings.json, keybindings.json |
| `zsh/` | `zshrc`. `~/.zshrc`가 이 파일을 가리키는 심링크 |
| `db/` | `db` 명령(lazysql로 PostgreSQL 접속)과 lazysql 키 설정. 접속 정보(`hosts`, `.pgpass`)는 추적 안 함 |
| `tmux/` | 로컬에서는 Ghostty 분할로 대체. 원격용으로만 보관 |

`.gitignore`는 화이트리스트 방식이다. 새 폴더를 추적하려면 `!/폴더명/`을 추가한다.

## 새 맥 초기 설정

위에서부터 순서대로 진행한다.

### 1. Homebrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### 2. 저장소 연결

`~/.config`가 이미 있으므로 clone 대신 그 안에서 초기화한다.

```bash
brew install git gh
cd ~/.config
git init
git remote add origin https://github.com/hsoh1990/dotfiles.git
git fetch origin
git checkout main
git submodule update --init
```

같은 이름의 파일이 이미 있으면 `checkout`이 멈춘다. 해당 파일을 옮긴 뒤 다시 실행한다.

### 3. 터미널과 폰트

```bash
brew install --cask ghostty font-hack-nerd-font
```

Ghostty는 `~/.config/ghostty/config`를 바로 읽는다. 수정 후 `Cmd+Shift+,`로 다시 읽고, 문법은 `ghostty +validate-config`로 확인한다.

### 4. 셸 (oh-my-zsh)

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
git clone https://github.com/zsh-users/zsh-autosuggestions ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
```

oh-my-zsh 설치가 만든 `~/.zshrc`를 저장소의 파일로 바꾼다.

```bash
mv ~/.zshrc ~/.zshrc.bak
ln -s ~/.config/zsh/zshrc ~/.zshrc
```

### 5. 기본 도구

```bash
brew install neovim im-select ripgrep fd lazygit imagemagick tree-sitter-cli openjdk@25
```

마크다운 속 mermaid 다이어그램을 nvim 안에 그림으로 표시하려면 `mermaid-cli`도 설치한다 (Node 필요, 7단계의 nvm 설치 후).

```bash
npm install -g @mermaid-js/mermaid-cli
```

### 6. 앱

```bash
brew install --cask google-chrome slack notion claude jetbrains-toolbox
```

Homebrew에 없어서 직접 설치하는 것:

- 카카오톡: App Store
- Spectacle: 개발 중단으로 cask가 없다. [GitHub 릴리스](https://github.com/eczarny/spectacle/releases)에서 받거나, 단축키가 같은 후속 앱 Rectangle로 대체한다 (`brew install --cask rectangle`).

### 7. 언어별 도구 (필요한 것만)

`zsh/zshrc`가 아래 도구들을 초기화한다. 설치 안 한 도구는 건너뛰도록 돼 있다.

```bash
brew install nvm                  # Node
brew install --cask zulu@17       # Java
brew install rbenv                # Ruby
brew install uv                   # Python
brew install libpq                # psql
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

### 8. macOS 설정

- 시스템 설정 → 키보드 → 입력 소스 "편집…" → "문서의 입력 소스로 자동 전환" 켜기
  (앱마다 마지막에 쓰던 한/영 상태를 기억)

## Neovim

기존 LazyVim 흔적이 있으면 먼저 치운다.

```bash
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak
```

플러그인은 내장 매니저 `vim.pack`으로 관리한다 (Neovim 0.12 이상). `nvim`을 처음 켜면 설치 확인을 묻고, `nvim-pack-lock.json`에 기록된 버전으로 내려받는다. 업데이트는 `:lua vim.pack.update()`.

한글 입력은 `im-select.nvim`이 자동으로 전환한다. 입력 모드를 벗어나면 영문으로 바뀌고, 다시 들어가면 직전에 쓰던 입력 소스로 돌아온다 (`im-select` 필요).

코드 색칠은 treesitter를 쓴다. 언어별 파서는 `nvim-treesitter`가 처음 실행 때 내려받아 빌드한다 (`tree-sitter-cli`와 C 컴파일러 필요). 언어를 추가하려면 `nvim/lua/wellstone/plugins/treesitter.lua`의 목록에 넣는다.

언어 서버(LSP)는 `mason.nvim`이 처음 실행 때 내려받는다 (Node 필요). 서버를 추가하려면 `nvim/lua/wellstone/plugins/lsp.lua`의 목록에 넣는다. 설치 상태는 `:Mason`으로 본다.

Java는 `nvim-jdtls`가 프로젝트(Gradle/Maven 루트)마다 `jdtls` 서버를 띄운다. 서버 실행에는 JDK 25(`openjdk@25`)가 필요하고, 프로젝트 분석에는 설치된 JDK 8/11/17을 쓴다. Lombok을 지원한다. Gradle 프로젝트를 열면 프로젝트 폴더에 `bin/`과 `.gradle/`이 생긴다.

저장할 때 `conform.nvim`이 prettier로 코드를 정리한다. 프로젝트에 prettier 설정 파일이 있고 `node_modules`에 prettier가 설치돼 있을 때만 동작한다.

파일 아이콘은 Ghostty에서만 켠다. Nerd Font가 없는 터미널(예: Claude 데스크톱의 터미널 패널)에서는 네모로 깨지기 때문에 글자만 보여준다. 다른 터미널에서 켜려면 `NERD_FONT=1 nvim`으로 실행한다.

아래 상태줄은 `lualine.nvim`이 그린다. 왼쪽부터 모드, git 브랜치, 변경 줄 수, 파일 경로, 오른쪽에 파일 종류와 커서 위치.

## 단축키

### Neovim (리더: Space)

#### 기본 (플러그인 없음)

| 키 | 동작 |
|---|---|
| `Ctrl+h/j/k/l` | 창 이동 (터미널 안에서도 동작) |
| `Space w s` / `Space w v` | 아래 / 오른쪽으로 분할 |
| `Space w x` | 현재 창 닫기 |
| `Space w o` | 현재 창만 남기기 |
| `Space t t` | 플로팅 터미널 열기/숨기기 |
| `Space t s` / `Space t v` | 아래 / 오른쪽 터미널 |
| `Esc Esc` | 터미널에서 일반 모드로 |
| `za` | 커서가 있는 블록 접기/펼치기 (왼쪽 화살표 클릭도 가능) |
| `zM` / `zR` | 전부 접기 / 전부 펼치기 |
| `zz` | 커서가 있는 줄을 화면 가운데로 |
| `Ctrl+a` | 전체 선택 |
| `y` (선택 중) | 복사. 시스템 클립보드로 들어가서 다른 앱에 붙여넣을 수 있다 |

#### snacks.nvim 탐색기 (트리)

| 키 | 동작 |
|---|---|
| `Space e` | 플로팅 창으로 트리 열기. 파일을 열면 닫힌다 |
| `j` / `k`, `Ctrl+j` / `Ctrl+k` | 아래 / 위로 이동 |
| `l` 또는 `Enter` | 폴더 펼치기, 파일 열기 |
| `h` | 폴더 접기 |
| `Backspace` | 상위 폴더로 |
| `a` / `r` / `d` | 새로 만들기 (이름 끝에 `/`면 폴더) / 이름 바꾸기 / 삭제 |
| `c` / `m` | 복사 / 이동 |
| `H` / `I` | 숨김 파일 / git이 무시하는 파일 보이기 토글 |
| `Z` | 폴더 전부 접기 |
| `]g` / `[g` | 다음 / 이전 git 변경 파일로 |
| `Esc` | 닫기 |

#### oil.nvim (폴더를 문서처럼 편집)

| 키 | 동작 |
|---|---|
| `Space E` | 플로팅 창으로 열기/닫기. 현재 파일의 폴더에서 시작 |
| `Enter` | 파일이나 폴더 열기 |
| `-` | 상위 폴더로 |
| `Ctrl+j` / `Ctrl+k` | 아래 / 위 줄로 이동 |
| `Esc` | 닫기 |

이름을 고치거나 줄을 추가·삭제한 뒤 `:w`로 저장하면 실제 파일에 반영된다.

#### snacks.nvim (피커, lazygit)

| 키 | 동작 |
|---|---|
| `Space o` | 파일 찾기 (이름으로) |
| `Space f` | 내용 검색 (모든 파일의 내부 내용) |
| `Space r` | 최근 파일 |
| `Space T` | 프로젝트 전체 TODO 목록 (`TODO:`, `FIXME:` 등. todo-comments.nvim이 강조) |
| `Space b` | 열린 파일 목록 |
| `Space x` | 현재 파일 닫기 (창은 그대로) |
| `Ctrl+j` / `Ctrl+k` (피커 안) | 아래 / 위로 이동 |
| `Space g g` | lazygit을 플로팅 창으로 열기. `q`로 닫기 |
| `Ctrl+h/j/k/l` (lazygit 안) | 패널 / 항목 이동 |

#### gitsigns.nvim (바뀐 줄 표시)

| 키 | 동작 |
|---|---|
| `Space g j` / `Space g k` | 다음 / 이전 변경으로 이동 |
| `Space g d` | 커서가 있는 변경을 이전 내용과 비교 |
| `Space g r` | 커서가 있는 변경만 되돌리기 |
| `Space g b` | 커서가 있는 줄을 고친 커밋 보기 (blame) |

#### diffview.nvim (diff 뷰어)

| 키 | 동작 |
|---|---|
| `Space g D` | 열기/닫기. 바뀐 파일 전체를 좌우로 비교 |
| `Tab` / `Shift+Tab` | 다음 / 이전 파일 |

#### render-markdown.nvim (마크다운 렌더링)

| 키 | 동작 |
|---|---|
| `Space m` | 렌더링 켜기/끄기 |

문서 속 이미지와 mermaid 다이어그램은 snacks.nvim의 이미지 기능이 그림으로 표시한다 (Ghostty 필요).

#### LSP (nvim-lspconfig, mason.nvim)

언어 서버가 붙은 파일에서만 동작한다. 대상: HTML, CSS, Tailwind, JavaScript, TypeScript, Lua, Java. 프로젝트에 eslint 설정이 있으면 규칙 위반도 오류로 표시한다.

| 키 | 동작 |
|---|---|
| `gd` | 정의로 이동 |
| `grr` | 쓰이는 곳 찾기 |
| `K` | 커서 아래 함수·변수의 타입과 설명 보기 |
| `grn` | 이름 바꾸기 (쓰이는 곳 전부) |
| `gra` | 코드 액션 (자동 수정 제안) |
| `]d` / `[d` | 다음 / 이전 오류로 |
| `Space d` | 이 파일의 오류 목록 |
| `Space c i` | 빠진 import 전부 추가 (JS/TS) |
| `Space c o` | 안 쓰는 import 삭제·정렬 (JS/TS) |
| `Space c f` | 지금 코드 정리 (prettier) |
| `Space c F` | 저장할 때 자동 정리 켜기/끄기 |
| `Ctrl+o` | 이동하기 전 위치로 돌아가기 |

#### blink.cmp (자동완성)

입력하는 동안 후보 목록이 뜬다. 다른 파일의 함수를 고르면 import도 같이 들어간다.

| 키 | 동작 |
|---|---|
| `Ctrl+j` / `Ctrl+k` | 후보 아래 / 위로 이동 |
| `Enter` | 선택 |
| `Ctrl+e` | 목록 닫기 |

#### which-key.nvim (키 안내)

`Space`를 누르고 잠깐 기다리면 이어서 누를 수 있는 키와 설명이 오른쪽 아래에 뜬다. `g`, `z` 같은 기본 키에서도 뜬다. 따로 외울 키는 없다.

#### noice.nvim (명령줄 입력창)

`:` 명령과 `/` 검색 입력이 화면 가운데 입력창으로 뜨고, 메시지는 알림으로 나온다.

| 키 | 동작 |
|---|---|
| `Tab` / `Shift+Tab`, `Ctrl+j` / `Ctrl+k` | 완성 목록 아래 / 위로 이동 |
| `:Noice` | 지나간 메시지 다시 보기 |

### Ghostty (prefix: Ctrl+g)

| 키 | 동작 |
|---|---|
| `Ctrl+g` `s` / `v` | 아래 / 오른쪽으로 분할 |
| `Ctrl+g` `h/j/k/l`, `Cmd+Shift+h/j/k/l` | 분할 이동 |
| `Ctrl+g` `Ctrl+h/j/k/l` | 분할 크기 조절 |
| `Ctrl+g` `x` | 현재 분할 닫기 |
| `Ctrl+g` `z` | 현재 분할 확대 토글 |
| `Ctrl+g` `c` | 새 탭 |
| `Ctrl+g` `o` | 현재 경로를 Finder로 열기 (셸 프롬프트에서만) |
| `Ctrl+g` `Ctrl+g` | 원래 `Ctrl+g`를 안쪽 프로그램에 전달 |

### lazysql (`db <이름>`)

커서가 있는 영역(트리, 표, 편집기)에 따라 키가 다르다. **굵은 키**는 `db/lazysql.toml`에서 바꾼 것이다.

| 키 | 동작 |
|---|---|
| **`Ctrl+h`** / **`Ctrl+l`** | 트리(왼쪽) / 표(오른쪽)로 이동 (기본 `H` / `L`) |
| `?` / `q` | 도움말 / 종료 |
| `Backspace` | 접속 목록 화면으로 |

**트리**

| 키 | 동작 |
|---|---|
| `j` / `k`, `g` / `G` | 이동, 맨 위 / 맨 아래 |
| `/`, `n` / `N` | 테이블 검색, 다음 / 이전 결과 |
| `Enter` | 테이블 열기 |

**표**

| 키 | 동작 |
|---|---|
| `h` `j` `k` `l` | 칸 이동 |
| `>` / `<` | 다음 / 이전 페이지 (한 페이지 300줄) |
| `/` | `WHERE` 조건으로 걸러 보기 |
| **`Ctrl+k`** / **`Ctrl+j`** | 현재 컬럼 오름차순 / 내림차순 정렬 (기본 `K` / `J`) |
| `c` | 칸 수정 (`Enter`로 대기 목록에 추가) |
| `o` / `O` / `d` | 줄 추가 / 복제 / 삭제 |
| `Ctrl+s` | 대기 중인 수정의 쿼리 목록 보기. 거기서 `Ctrl+s`를 한 번 더 눌러야 DB에 반영 (`d`는 쿼리 하나 취소) |
| `Enter` | 외래 키 칸에서 가리키는 줄로 이동 |
| `y` | 칸 값 복사 |
| `1`~`5` | Records / Columns / Constraints / Foreign Keys / Indexes |
| `]` / `[` | 다음 / 이전 탭 |
| **`Ctrl+x`** | 탭 닫기 (기본 `X`) |

**쿼리 편집기**

| 키 | 동작 |
|---|---|
| `Ctrl+e` | 편집기 열기 |
| `Ctrl+r` | 쿼리 실행. 확인 단계 없이 바로 실행된다 |
| `Esc` | 입력 모드 → 일반 모드, 한 번 더 누르면 결과 표로 |
| `/` | 결과 표에서 편집기로 돌아가기 |
| **`Ctrl+o`** | 쿼리를 nvim으로 열기 (기본 `Ctrl+Space`) |

## DB (lazysql)

터미널용 DB 클라이언트. `db <이름>`으로 접속한다 (`db <이름> -r`은 읽기 전용).

```bash
brew install lazysql
```

접속 정보는 저장소에 없다. 새 맥에서는 `db/` 폴더에 두 파일을 직접 만든다.

- `hosts`: `hosts.example`을 복사해서 `이름 호스트 포트 DB 사용자`를 한 줄씩 적는다.
- `.pgpass`: `호스트:포트:DB:사용자:비밀번호`를 한 줄씩 적고 `chmod 600` 한다. 없는 DB는 접속할 때 비밀번호를 물어본다.

키 설정은 `db/lazysql.toml`에 있다. `db`가 실행할 때마다 이 파일을 `db/.lazysql.toml`로 복사해서 lazysql에 넘긴다. 앱에서 접속을 저장하면 비밀번호가 설정 파일에 들어가는데, 그게 추적하는 파일이 아니라 사본에 쓰이게 하려는 것이다. `lazysql`을 직접 실행하면 이 키 설정이 적용되지 않는다.

쿼리 편집기에서 여는 외부 편집기는 `zshrc`의 `SQL_EDITOR`로 정한다. 단축키는 위 "단축키" 섹션에 있다.

## VSCode

```bash
mkdir -p "$HOME/Library/Application Support/Code/User"
ln -sf ~/.config/vscode/settings.json "$HOME/Library/Application Support/Code/User/settings.json"
ln -sf ~/.config/vscode/keybindings.json "$HOME/Library/Application Support/Code/User/keybindings.json"
```

## tmux (원격에서 쓸 때만)

```bash
brew install tmux
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

tmux 실행 후 `Ctrl+t` `I`로 플러그인을 설치한다.
