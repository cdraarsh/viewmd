# ViewMD

**Your AI gives you Markdown. ViewMD makes it readable.**

ViewMD is a native Mac app for opening AI-generated `.md` files, reading them as polished documents, and exporting clean PDFs beside the source file.

It is built for people who get reports, plans, research, specs, and notes from AI tools or coding agents and want the result to feel like a normal Mac document.

![Illustrated ViewMD preview](docs/assets/viewmd-feedback-beta-preview.png)

## The Workflow

1. Double-click a `.md` file.
2. Read it in a finished document view.
3. Click **Export PDF** to create a shareable PDF next to the original file.

No upload step. No browser tab. No moving a file back out of Downloads.

## Why It Exists

AI tools often hand you Markdown because Markdown is portable and easy to generate. That does not mean it is pleasant to read or share.

ViewMD closes the gap between raw AI output and a presentable document.

## Features

- Opens `.md`, `.markdown`, `.mdown`, and `.mkd` files on macOS.
- Renders headings, lists, tables, links, images, code blocks, and task lists.
- Shows Markdown in a PDF-style reading layout.
- Exports PDF using the same basename as the source file.
- Defaults export beside the source Markdown file.
- Confirms before replacing an existing PDF.
- Renders Markdown locally. Embedded image references can use relative paths or inline raster data. Web and email links open after a click.

## Availability

ViewMD is available to build from source. A public binary download is pending. The image above is an illustrated preview of the workflow.

[Build the macOS app](#build-from-source) · [Project page](https://cdraarsh.github.io/viewmd/)

## Privacy

ViewMD opens Markdown on your Mac. The preview blocks remote resources, and it displays arbitrary raw HTML as text. Selected formatting tags such as `<br>` still render. Clicking a web or email link opens its handler outside ViewMD.

## Feedback

ViewMD is looking for feedback from Mac users who already receive Markdown from ChatGPT, Claude, Cursor, Codex, or other AI tools.

The most useful test:

1. Open one real AI-generated `.md` file.
2. Read it in ViewMD.
3. Export one PDF.
4. Tell us where you got stuck.

- Send feedback: [Feedback form](https://github.com/cdraarsh/viewmd/issues/new?template=feedback.yml)
- Report a bug: [Bug report form](https://github.com/cdraarsh/viewmd/issues/new?template=bug_report.yml)

## Known Limitations

- ViewMD is reader-first. It is not a Markdown editor.
- The first launch is not planned for the Mac App Store.
- Very large documents may take longer to render or export.
- Some advanced Markdown extensions may render differently than your AI tool's preview. Linked local files and embedded remote images are outside the preview policy.

## Build From Source

Requirements:

- macOS 13 or newer
- Swift 6.2 or newer for the locked `swift-markdown` dependency
- Xcode.app if you want to run tests; Command Line Tools are enough for building

For technical users, building locally is the cleaner trust path.

```bash
git clone https://github.com/cdraarsh/viewmd.git
cd viewmd
./scripts/release-build.sh --unsigned-public-beta --skip-archive
```

Optional developer check:

```bash
cd ViewMD
bash scripts/prepare-mermaid.sh
swift test --disable-automatic-resolution
```

`swift test` requires the full Xcode.app toolchain because the tests use XCTest. It can fail with standalone Command Line Tools even when `swift build` succeeds.

For a quick local app bundle without the release zip:

```bash
cd ViewMD
./build-app.sh --unsigned-public-beta
```

Open `ViewMD/build/ViewMD.app` from Finder. To create a local archive and checksum under `ViewMD/build/dist/`, omit `--skip-archive`. The build script downloads Mermaid from npm at a pinned version and verifies checksums. The installed app uses the bundled runtime.

## Project Docs

- [Third-party notices](third-party/README.md)
- [Draft release notes](docs/RELEASE_NOTES_v1.0.0.md)
