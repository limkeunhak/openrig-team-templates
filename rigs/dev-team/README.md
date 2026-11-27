# dev-team — 구현 전담팀 (설계 기반 구현·검증용)

## Seats

| Seat | 역할 | Runtime |
|---|---|---|
| dev-lead | Engineering Manager | claude-code (opus) |
| implementer | Core Developer | gemini |
| qa-tester | Automated QA Engineer | gemini |
| code-reviewer | Senior Code Reviewer | claude-code (opus) |

## 흐름

dev-lead가 `docs/spec/` 읽기 → TASKS.md 순서대로 implementer 배정 → qa-tester 테스트 + code-reviewer 리뷰 → dev-lead 완료 처리

**산출물:** 코드, 테스트, 갱신된 `docs/spec/TASKS.md`

각 seat의 지시문은 `agents/<seat>/guidance/role.md`에 있습니다. 프로젝트별 규칙(스택, 테스트 명령, 컨벤션)은
템플릿이 아니라 대상 프로젝트 루트의 `CLAUDE.md` / `AGENTS.md` / `GEMINI.md`에 적습니다.

## 실행

```sh
rig up <이 저장소>/rigs/dev-team/rig.yaml --cwd <대상 프로젝트> --name <프로젝트>-dev-team
```

모든 seat은 `builtin:yolo`(권한 확인 없음)로 실행됩니다.

## Gemini seat

Runtime이 `gemini`인 seat은 OpenRig 커뮤니티 하네스로 Gemini CLI를 실행합니다. 처음 한 번 저장소 루트에서
`./install-gemini-harness.sh`를 실행하세요. Gemini 없이 전부 Claude로 띄우려면:

```sh
rig up https://github.com/limkeunhak/openrig-team-templates/tree/<commit>/rigs/dev-team --preset all-claude --target <빈 폴더> --cwd <대상 프로젝트>
```
