<!-- LOVABLE:BEGIN -->
> [!IMPORTANT]
> This project is connected to [Lovable](https://lovable.dev). Avoid rewriting
> published git history — force pushing, or rebasing/amending/squashing commits
> that are already pushed — as it rewrites history on Lovable's side and the
> user will likely lose their project history.
>
> Commits you push to the connected branch sync back to Lovable and show up in
> the editor, so keep the branch in a working state.

## What Lovable manages

Rules outside this block are the project's own. Change the pieces below in
Lovable, not by hand. With the [Lovable MCP](https://mcp.lovable.dev)
connected, `send_message` asks Lovable to do it; otherwise ask the user to
use the editor.

- **Database.** Do not add or edit `supabase/migrations/` or `drizzle/`.
  Ask Lovable to change the schema.
- **Generated files.** Do not edit a file whose header says it is automatically
  generated.
- **AI gateway.** Keep model calls on Lovable's gateway, and keep
  `LOVABLE_API_KEY` out of browser code.
- **Connectors.** Lovable provides native connectors. `list_connectors` shows
  which are enabled; `add_connector` only returns the dashboard link. When a
  connector is enabled, calls go through the connector gateway and need
  `LOVABLE_API_KEY`. When Lovable does not provide one, users can bring their
  own key and store it in Secrets.
- **Secrets.** Lovable manages them. Do not put secret values in the repo.
<!-- LOVABLE:END -->

- Keep demo form additions and laboratory transitions in local React state, with regression tests; persistent storage belongs to a separately authorized migration.
- The Supabase integration design (table mapping, schema gaps, views, RLS checks, execution order) lives in `docs/INTEGRATION-SUPABASE.md`; read and update it before writing any database query, and keep it the single source of truth for the migration.
- Never wire a module to the database while its screen/schema mismatch is unresolved: list the mismatch in that document and get it arbitrated first.

- AI calls go only through createServerFn using LOVABLE_API_KEY (src/lib/*.functions.ts); never from the browser. Why: keeps the key server-side.
- Quiz pass rule lives in src/lib/quiz.ts (SEUIL_REUSSITE), tested in src/test/quiz.test.ts. Why: single source for certificate eligibility.
