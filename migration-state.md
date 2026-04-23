# NanoClaw Migration State

## Progress
- [x] Phase 0: Discovery
- [ ] Phase 1: Groups and Architecture
- [ ] Phase 2: Settings from Config
- [ ] Phase 3: Identity and Memory
- [ ] Phase 4: Channel Credentials
- [ ] Phase 5: Scheduled Tasks
- [ ] Phase 6: Webhooks, MCP, and Other Config
- [ ] Phase 7: Summary

## Discovery
- STATE_DIR: /home/neo/.openclaw
- IDENTITY_NAME: Claudio (per USER.md/SOUL.md — IDENTITY.md template not filled)
- CHANNELS: telegram (has_creds)
- AGENT_COUNT: 3 (claudio, main, neofreight)
- GROUP_COUNT: 30 (all Telegram; many are topics of -1003536212332 "Claudio 2.0")
- DAILY_MEMORY_FILES: 241
- SKILL_COUNT: 52 (all in workspace)
- CRON_JOBS: 62
- MCP_SERVERS: none
- CONFIG_PLUGINS: telegram, context-guardian, memory-wiki

## Decisions
- assistant_name: TBD (Phase 1)
- group_model: TBD (Phase 1)
- main_group: TBD (Phase 1)

## Registered Groups
TBD — Phase 1

## Settings Migrated
TBD — Phase 2

## Identity & Memory
TBD — Phase 3

## Channel Credentials
TBD — Phase 4

## Scheduled Tasks
TBD — Phase 5

## Deferred / Not Applicable
- TOOLS.md: not applicable (NanoClaw has own tool discovery)
- HEARTBEAT.md: not applicable (NanoClaw uses scheduled tasks)
- AGENTS.md: covered in Phase 1 groups
