# Workflow: Idea to Jira

Use this when CEO, Chief of Staff, customer notes, team feedback, or product QA produces a raw idea.

## Flow

1. Capture the raw idea without correcting it.
2. Ask Codex to use `$emplofy-idea-to-jira`.
3. Codex classifies the idea:
   - `clarify`
   - `experiment`
   - `implement`
   - `park`
4. If the state is `clarify`, Codex asks at most 3 blocking questions.
5. If the state is `experiment`, Codex proposes the smallest validation step.
6. If the state is `implement`, Codex drafts a Jira-ready ticket.
7. A human owner approves priority and ownership before engineering starts.

## Good Prompt

```text
Use $emplofy-idea-to-jira.

Raw idea:
...

Source:
CEO / Chief of Staff / customer / QA / team

Goal:
Create a Jira-ready item only if this is ready for implementation.
Otherwise classify it and tell us the next smallest step.
```

## Output

- Classification
- Brief
- Jira-ready ticket if applicable
- Open questions
- Suggested owner/next decision-maker
