# Contributing

## Add a skill

1. Create `skills/<skill-name>/SKILL.md`. Use lowercase letters, numbers and hyphens for the name:

   ```markdown
   ---
   name: <skill-name>
   description: What the skill does and when Claude should use it.
   ---

   # Skill title

   Instructions for Claude.
   ```

   The folder name and `name` must match. Claude decides when to use the skill from `description`, so include the words people would use to ask for it. Keep it to 200 characters or fewer, and use no other header fields than `name` and `description` unless you need them: Claude's skill upload rejects some.

2. Put helper scripts in `scripts/` and longer reference material in `references/`, and say in `SKILL.md` when to use them.

3. Add `skills/<skill-name>/README.md` for people: what it does, requirements, usage and limits.

4. Add an entry to `plugins` in [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json):

   ```json
   {
     "name": "<skill-name>",
     "description": "One short sentence",
     "source": "./",
     "strict": false,
     "skills": ["./skills/<skill-name>"]
   }
   ```

5. Add a row to the skills table in [README.md](README.md).

6. Commit the skill, then build its download file and commit that too. Repeat this whenever the skill changes:

   ```bash
   git -c core.autocrlf=false archive --format=zip -o downloads/<skill-name>.zip HEAD:skills <skill-name>
   ```

## Before you commit

- Check the plugin list from the repository root:

  ```bash
  claude plugin validate .
  ```

- Install the skill from your local copy with `/plugin marketplace add ./` and try it on a real task.
- Remove secrets, personal data and paths from your own machine.
- Make any skill that deletes or changes things ask the user first.
