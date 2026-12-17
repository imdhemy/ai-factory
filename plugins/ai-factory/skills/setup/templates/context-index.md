<!--
Context router. Loads in every session: keep it short.
One row per need. Need = what the agent is looking for (e.g. "MRs and pipelines", "ticket details", "production errors").
File = the context/<group>.md that holds the sources for that need. Several needs may point to one file.
Access, scope, and fallbacks live in the group files, not here.
Every row points to an existing file; every group file has at least one row. No placeholder rows.
-->

| Need | File |
|------|------|
