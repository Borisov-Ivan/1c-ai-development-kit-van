# Third-party notice — `1c-skd/edit`

This skill vendors the DCS edit script from a third-party project. The notice below is reproduced as the licence requires.

## Nikolay-Shirokov/cc-1c-skills

- Upstream: <https://github.com/Nikolay-Shirokov/cc-1c-skills>
- Merge base: [`168f10a`](https://github.com/Nikolay-Shirokov/cc-1c-skills/commit/168f10af75647d7832998384e876196c007643b5)
- Copy: `ai_rules_1c` `skd-edit` v1.53, with local deltas listed in the script header
- Licence: MIT

Local deltas from the script header:

- Support guard reads `.dev.env` `SUPPORT_GUARD` first and fails closed on an unreadable `Ext/ParentConfigurations.bin`.
- The compact-tag pass also skips processing instructions.

## MIT licence text

```
MIT License

Copyright (c) 2025-2026 Nick Shirokov

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
