**English** | [Español](../../docs/es/implementations/claude-code/best-practices.md)

# Reference profile: best practices when working with Claude

1. **One claude.ai project per system**, with the main documents loaded (DECISIONS, specification).
2. **Start each conversation by asking it to read** `DECISIONS.md` and, if it is development work, the method in this repository.
3. **Ask it not to invent** and to mark what it does not know. Require sources for external facts.
4. **Explicit decisions:** when something is decided in the conversation, ask it to record it in `DECISIONS.md` in the same step.
5. **One change, everything aligned:** when something changes, ask it to update every affected document, not just one.
6. **Independent review for important work:** ask another session (or a subagent) to review without having written the work.
7. **Long conversations get summarized** and lose detail: what matters must live in files, not only in the chat.
8. **Claude Code works in the repository; claude.ai works on the design.** Do not mix them.
