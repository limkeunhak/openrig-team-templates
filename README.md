# openrig-team-templates

여러 프로젝트에 그대로 재사용하는 [OpenRig](https://www.openrig.dev) 팀 템플릿 3종입니다.

| 팀 | 용도 | 구성 |
|---|---|---|
| [`fullstack-dev`](rigs/fullstack-dev) | 평소 개발(80%) — 계획부터 리뷰까지 한 팀 | lead, implementer, qa(Gemini), reviewer |
| [`design-team`](rigs/design-team) | 신규 구축·대규모 설계 — 코드 없이 명세만 | architect-lead, explorer, system-designer, spec-reviewer |
| [`dev-team`](rigs/dev-team) | design-team의 명세로 고속 구현·검증 | dev-lead, implementer(Gemini), qa-tester(Gemini), code-reviewer |

각 `rigs/<team>/` 폴더는 독립된 rig 번들입니다(`rig.yaml`, `agents/`, `README.md`, 필요하면 `configurations.yaml`).

## 공통 규칙

- **산출물 계약은 대상 프로젝트의 `docs/spec/`입니다.** design-team이 `PRD.md`, `ARCHITECTURE.md`, `TASKS.md`를 쓰고,
  dev-team은 그것을 입력으로 받습니다. fullstack-dev는 `PLAN.md` 하나로 계획합니다.
- **템플릿은 프로젝트마다 수정하지 않습니다.** 스택, 테스트 명령, 컨벤션 같은 프로젝트 규칙은 대상 프로젝트 루트의
  `CLAUDE.md`(Claude seat) / `GEMINI.md`(Gemini seat)에 적습니다.
- **런타임:** 판단이 중요한 리드·리뷰어는 Claude Code(opus), 반복 구현·테스트는 Claude Code(sonnet) 또는 Gemini CLI.
- **권한:** 모든 팀이 `builtin:yolo`(권한 확인 없음)로 실행됩니다. 신뢰하는 프로젝트에서만 쓰세요.

## 사용법

```sh
git clone https://github.com/limkeunhak/openrig-team-templates ~/openrig-team-templates
cd ~/openrig-team-templates && ./install-gemini-harness.sh      # Gemini seat을 쓸 때 한 번

rig up ~/openrig-team-templates/rigs/fullstack-dev/rig.yaml --cwd ~/Projects/my-app --name my-app-dev
```

설계 → 구현으로 나눠 갈 때는 같은 `--cwd`로 design-team을 먼저 띄워 명세를 승인받은 뒤 `rig down`하고 dev-team을 띄웁니다.

## Gemini seat

OpenRig 0.7.21에는 Gemini 내장 런타임이 없어서 `harness/gemini/`의 커뮤니티 하네스로 Gemini CLI를 실행합니다.

- `install-gemini-harness.sh`가 런처를 `~/.local/bin`에 링크하고, 프리셋을 `$OPENRIG_HOME/community-harnesses/`에 복사합니다.
- OpenRig는 커뮤니티 하네스에 guidance 파일을 넘기지 않습니다. 그래서 런처가 seat의 `GEMINI_SEAT_GUIDANCE`(이 저장소 기준
  경로)를 읽어 OpenRig 시작 메시지 앞에 붙여 첫 프롬프트로 넘깁니다. **런처가 이 clone을 가리키므로 clone을 옮기면 다시 설치하세요.**
- 모델은 `GEMINI_MODEL`, 승인 모드는 `GEMINI_APPROVAL_MODE`(기본 `yolo`)로 바꿉니다. 예: `rig up ... --env GEMINI_MODEL=<model>`
- 한계: 재개(resume) 미지원, 활동 상태와 승인 프롬프트는 화면으로만 판단합니다.
- **사용 한도에 걸리면 seat이 조용히 멈춥니다.** Gemini CLI가 `Usage limit reached` 선택 창을 띄우면 OpenRig는 이를
  알아보지 못해 `ATTN no` / 활동 `unknown`으로만 표시합니다. Gemini seat이 오래 조용하면 `rig capture <seat>`로 화면을 확인하세요.
- Gemini 없이 쓰려면 `--preset all-claude`(GitHub 링크로 실행할 때)를 쓰거나 `rig.yaml`의 `runtime: gemini`를 `claude-code`로 바꿉니다.

## License

[Apache-2.0](LICENSE)
