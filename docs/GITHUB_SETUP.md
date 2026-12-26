# Repository settings and releases

Settings to fill in on GitHub, and how to make a release.

## 1. Fill in the About box

On the repository page, choose the gear next to **About**.

- **Description:** A coding agent that runs on your computer, with your own API keys. It shows every change before it touches a file and stops at your spend limit.
- **Topics:** `coding-agent` `ai` `byok` `llm` `developer-tools` `python` `mcp` `ollama` `local-first` `windows` `macos` `linux`

## 2. Add the preview picture

**Settings > General > Social preview**: upload `docs/images/social-preview.png`. It shows when someone shares the link.

## 3. Make a release

On GitHub, choose **Releases > Draft a new release**, type a new tag such as `v2.0.0`, and publish. Or push the tag yourself:

```bash
git tag v2.0.0
git push origin v2.0.0
```

GitHub builds the Windows, macOS and Linux apps and attaches them to a release. This takes a few minutes. The download links in the README work after that.

## 4. Choose a licence

There is no licence yet. Without one, people can read the code but may not reuse it. Choose **Add file > Create new file**, name it `LICENSE`, and GitHub offers templates.
