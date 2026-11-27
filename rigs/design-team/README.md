# design-team — 설계 전담팀 (신규 구축·대규모 설계용)

## Seats

| Seat | 역할 | Runtime |
|---|---|---|
| architect-lead | Principal Architect | claude-code (opus) |
| explorer | Codebase & Tech Researcher | claude-code (sonnet) |
| system-designer | System Designer | claude-code (opus) |
| spec-reviewer | Critical Spec Reviewer | claude-code (opus) |

## 흐름

architect-lead 요구사항 확정 → explorer 조사 → system-designer 설계 → spec-reviewer 비판 검토 → 사람 승인

**산출물:** `docs/spec/PRD.md`, `docs/spec/ARCHITECTURE.md`, `docs/spec/TASKS.md` (코드는 쓰지 않음)

각 seat의 지시문은 `agents/<seat>/guidance/role.md`에 있습니다. 프로젝트별 규칙(스택, 테스트 명령, 컨벤션)은
템플릿이 아니라 대상 프로젝트 루트의 `CLAUDE.md` / `AGENTS.md` / `GEMINI.md`에 적습니다.

## 실행

```sh
rig up <이 저장소>/rigs/design-team/rig.yaml --cwd <대상 프로젝트> --name <프로젝트>-design-team
```

모든 seat은 `builtin:yolo`(권한 확인 없음)로 실행됩니다.
