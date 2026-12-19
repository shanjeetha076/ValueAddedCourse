# ResearchPilot AI

ResearchPilot AI is a student research-planning workspace. The static frontend is built with HTML, CSS, and browser JavaScript. Supabase provides email/password authentication and stores each researcher's workspace in one JSONB row protected by row-level security. Vercel hosts the public site.

## Student workflow

1. Refine a broad topic and review suggested research questions and methods.
2. Complete a project brief with the research problem, question, population or data source, setting, method, assignment requirements, paper length, and citation style.
3. Add paper abstracts and citation details to the private paper library.
4. Open the Topic Workspace resource finder for topic-matched starting points to publications, datasets, research methods, and technical architectures.
5. Review the Paper Draft checklist, create an editable section-by-section draft, then copy it or download an editable RTF file.
6. Add findings only after analyzing real data, verify citations with their original sources, and use the outline and weekly planner to organize the work.

## Important scope notes

The current MVP uses browser-side rules and writing templates. It does not connect to an AI model or search academic databases. Its draft is a structured starting point based on the student's brief and saved abstract notes. It does not generate study results, claim a research gap is verified, invent citations, or perform live website searches. Resource links are topic-matched starting points; students must check source quality, dataset licenses, privacy, and access terms. Students should check claims against full papers and review the design with their supervisor.

## Authentication setup

1. Create a Supabase project.
2. Run [supabase-schema.sql](./supabase-schema.sql) in its SQL Editor. The policy restricts workspace rows to their owner.
3. Enable email/password sign-in and email confirmation in Supabase Auth. Set the site's production URL and allowed redirect URL.
4. Put the project URL and public publishable/anon key in [auth-config.js](./auth-config.js). These browser credentials are public by design. Never include a service-role key.
5. Deploy `index.html`, `styles.css`, `app.js`, and `auth-config.js` to Vercel.

## Local development

Serve this folder over HTTP, then open the local URL. ES modules do not work through `file://`. A valid Supabase configuration is needed for account sign-in and workspace sync.
