# Voxelcraft
This is Minecraft, but reamde with custom textures, redesigned UI, stripped of bloatware and isn't owned by Microslop. The game engine and shaders are running from WebGL, and updates are according to your ideas (let me know in my Discord or in here, in the Issues tab), and I also add updates, so enjoy custom Minecraft, called Voxelcraft. 





About Voxelcraft

Welcome to Voxelcraft, an independent project designed to capture the classic block-building experience while bringing a fresh and modern perspective to the genre. The repository is set up under the owner handle FitOfficial70 and serves as the central hub for the game's source code and development. This project is built by passion and creativity, aiming to provide a fun playground for everyone interested in block-based games.

The core vision behind Voxelcraft is to reimagine the traditional gameplay style with custom textures, a completely redesigned user interface, and the removal of unnecessary bloatware. By stripping away extra baggage, the game focuses purely on performance, smooth mechanics, and a clean aesthetic. Every texture and menu has been thoughtfully updated to give the project its own unique identity while keeping the gameplay familiar and engaging.

As a public repository, Voxelcraft invites players, developers, and enthusiasts to look into its progress and development stages. Being open to the public allows transparency and lets the community see how the project evolves over time. Whether you are here to check out the code structure or follow the updates, the repository provides a clear window into the creation process.

The development setup is streamlined to keep things simple and efficient. With the README option turned on, visitors are greeted with clear introductory information right when they land on the page. Meanwhile, other configurations like the .gitignore file are kept minimal, ensuring that the project workspace stays organized as new features and custom assets are added.

Ultimately, Voxelcraft represents a creative outlet for building a personalized spin on a beloved gaming concept. It stands as an independent endeavor focused on delivering a lightweight, customized experience without corporate backing or complex commercial layers. It's all about keeping things fun, lightweight, and true to the creator's vision.

License Information: No License. Because this project uses No license, copyright laws automatically apply by default. This means that even though the code is visible to the public, other people only have the legal right to read and look at it. Nobody else is allowed to copy, change, share, or use this code to make their own projects unless I, the owner, give them direct permission. If you want to send me any ideas, let me know in my Discord (https://discord.com/channels/1483591653318066372/1483591654123241493) and/or send me a pull request. 


## Cloudflare deployment

The repository includes a Cloudflare Workers configuration in `wrangler.jsonc` and a static-assets Worker entrypoint in `worker.js`. The configured bindings are:

- D1 database: `voxelcraft-prod` (`VOXELCRAFT_DB`)
- KV namespace: `voxelcraft-cache` (`VOXELCRAFT_CACHE`)
- D1 schema migration: `migrations/0001_initial.sql`

R2 is intentionally not listed in the deployment configuration yet because Cloudflare returned error 10042 and requires R2 to be enabled from the account Dashboard first. Once R2 is enabled, create the `voxelcraft-assets` bucket and add its binding as `VOXELCRAFT_ASSETS`.

The available Cloudflare connector in this task can provision D1 and KV, but it cannot deploy a Worker or complete the account-level R2 activation. After enabling R2 and authenticating Wrangler, deploy with `npx wrangler deploy` from the repository root.
