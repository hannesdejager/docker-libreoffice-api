# Repository guidance

This repository builds a headless LibreOffice image. Keep the UNO listener on
port 8100 available to existing clients when updating the image. The unoserver
conversion endpoint is separate and stays inside the container.

When changing the Dockerfile, build the image and check that the UNO listener
starts and a sample document converts. Update the README when usage changes.

## Git commit messages

- No conventional commits please
- Separate subject from body with a blank line
- Limit the subject line to roughly 50 characters
- Capitalize the subject line
- Do not end the subject line with a period
- Use the imperative mood in the subject line
- Wrap the body at 72 characters
- Use the body to explain what and why and context vs. how
- Write thoughtful commit messages like David Tolnay
- Write for the next person reading git log: A good commit title should let you
  scan history quickly without needing to run git show for every minor bump
