# VS Code extension audit (VS Code 1.148, 75 extensions in the default profile, 7 more profiles)

Applied. The default profile went from 75 to 22 extensions (`configs/vscode-extensions.txt`). The 7 extra profiles were deleted: one profile and one extension list now. Tailwind was removed everywhere. Vim (`vscodevim.vim`) is the only Vim extension everywhere, and Container Tools replaced the Docker extensions.

## Now built in (remove)

| Extension | Replacement in VS Code |
| --- | --- |
| formulahendry.auto-close-tag | `html.autoClosingTags`, `javascript.autoClosingTags`, `typescript.autoClosingTags` |
| formulahendry.auto-rename-tag | `editor.linkedEditing` (already `true` in your settings) |
| waderyan.gitblame (installed twice in profiles) | `git.blame.editorDecoration.enabled`, `git.blame.statusBarItem.enabled`. GitLens also covers blame |
| ms-vscode.js-debug-nightly | Stable js-debug ships in the app (`extensions/ms-vscode.js-debug`) |
| christian-kohler.npm-intellisense | TS/JS auto-imports and `js/ts.suggest.paths` |
| christian-kohler.path-intellisense | Path completion for HTML, CSS and TS/JS imports is built in. Keep only if you rely on it in PHP or plain strings |
| bierner.markdown-mermaid (profile) | `mermaid-markdown-features` and `markdown-math` are bundled |
| vscodeintellicode, intellicode-api-usage-examples (profiles) | Deprecated by Microsoft. Copilot is bundled |

## Overlapping (keep one)

- **Vim:** resolved. `vscodevim.vim` kept, `vscode-neovim` removed.
- **Ruby:** `castwide.solargraph` and `shopify.ruby-lsp`. Keep ruby-lsp.
- **PHP:** `bmewburn.vscode-intelephense-client` and four `devsense.*` extensions are two language servers. Keep one family.
- **TS error prettifiers:** `yoavbls.pretty-ts-errors`, `mattpocock.ts-error-translator`, `better-ts-errors.better-ts-errors`.
- **Docker:** `ms-azuretools.vscode-docker`, `ms-azuretools.vscode-containers`, `docker.docker`. Microsoft split Docker support into Container Tools, so verify which of these still do anything for you.
- **Markdown:** `markdown-preview-enhanced` duplicates the built-in preview unless you use its export or diagram features.
- **Formatters:** Prettier, Biome (MD & Notes profile) and ESLint all appear. Pick one formatter per project.
- **Themes:** NightfallDev is the only one in use. Others: nightfox, night-owl, palenight, material-theme, github, eva.

## Dead or obsolete

- AI: `amazonwebservices.amazon-q-vscode` (two versions on disk), `codeium.codeium`, `tabbyml.vscode-tabby`. Copilot is bundled and Kiro is installed.
- 2021-era niche: `sianglim.slim`, `vortizhe.simple-ruby-erb`, `bung87.rails`, `bung87.vscode-gemfile`, `mrmlnc.vscode-apache`, `xyz.plsql-language`, `sensourceinc.vscode-sql-beautify`, `hridoy.wordpress`.
- Low value: `formulahendry.code-runner`, `joelday.docthis`, `yatki.vscode-surround` (vim covers it), `dsznajder.es7-react-js-snippets`.

## Niche extensions

WordPress, Expo, Stately, PlantUML, JSON Crack, Edit CSV, SQLite, XML and Twig were removed with the profiles. Install them per project if needed.

## Stale settings in `settings.json`

- `vsintellicode.*`, `amazonQ.*`, `totalTypeScript.*`, `materialTheme.accent`, `gulp.autoDetect`, `keyboard.touchbar.enabled` refer to removed features or extensions.
- `terminal.integrated.env.osx.FIG_NEW_SESSION`: Fig is gone.
- `yaml.schemas` points to `atlascode-2.9.1`, a path that no longer exists (installed: 4.0.31).
- `source.fixAll.eslin` is a typo for `source.fixAll.eslint`.
- `projectManager.git.baseFolders` uses Windows-style `$home\\\\Sites` paths.

## Restore strategy

VS Code Settings Sync is built in and also syncs profiles, extensions, keybindings and snippets, so it should be the primary restore path. Keep this repo as the fallback: copy `settings.json`, `keybindings.json` and `snippets/` into `configs/vscode/` once cleaned.
