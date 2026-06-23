# Idea Triage Prompt

Use `$emplofy-idea-to-jira`.

Review the incoming ideas and notes.

For each item:
- preserve the raw intent
- classify as `clarify`, `experiment`, `implement`, or `park`
- create a Jira-ready ticket only for `implement`
- ask at most 3 blocking questions for `clarify`
- suggest the smallest validation step for `experiment`
- keep parked items searchable

Do not create or update Jira without user confirmation of the exact ticket contents.
