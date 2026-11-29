# Repository guidance

This repository builds a headless LibreOffice image. Keep the UNO listener on
port 8100 available to existing clients when updating the image. The unoserver
conversion endpoint is separate and stays inside the container.

When changing the Dockerfile, build the image and check that the UNO listener
starts and a sample document converts. Update the README when usage changes.

## Git commit messages

Follow the conventions used in `../unftp/libunftp/AGENTS.md`:

- Do not use Conventional Commits prefixes.
- Separate the subject from the body with a blank line.
- Keep the subject to roughly 50 characters, capitalize it, use the imperative
  mood, and omit a final period.
- Wrap the body at 72 characters.
- Use the body to explain what changed and why, with context for future readers.
- Make the subject specific enough to scan in `git log` without opening the diff.
