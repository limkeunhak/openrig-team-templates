# fullstack-dev — 통합 개발팀 (평소 개발용)

## Seats

| Seat | 역할 | Runtime |
|---|---|---|
| lead | Tech Lead & Architect | claude-code (opus) |
| implementer | Software Engineer | claude-code (sonnet) |
| qa | QA & Test Engineer | gemini |
| reviewer | Code Reviewer | claude-code (opus) |

## 흐름

lead → `docs/spec/PLAN.md` 작성 → implementer 구현 → qa 테스트 + reviewer 리뷰 → lead 완료 판정

**산출물:** `docs/spec/PLAN.md`, 코드, 테스트

각 seat의 지시문은 `agents/<seat>/guidance/role.md`에 있습니다. 프로젝트별 규칙(스택, 테스트 명령, 컨벤션)은
템플릿이 아니라 대상 프로젝트 루트의 `CLAUDE.md` / `AGENTS.md` / `GEMINI.md`에 적습니다.

## 실행

```sh
rig up <이 저장소>/rigs/fullstack-dev/rig.yaml --cwd <대상 프로젝트> --name <프로젝트>-fullstack-dev
```

모든 seat은 `builtin:yolo`(권한 확인 없음)로 실행됩니다.

## Gemini seat

Runtime이 `gemini`인 seat은 OpenRig 커뮤니티 하네스로 Gemini CLI를 실행합니다. 처음 한 번 저장소 루트에서
`./install-gemini-harness.sh`를 실행하세요. Gemini 없이 전부 Claude로 띄우려면:

```sh
rig up https://github.com/limkeunhak/openrig-team-templates/tree/<commit>/rigs/fullstack-dev --preset all-claude --target <빈 폴더> --cwd <대상 프로젝트>
```
