# Third-party notice — `1c-forms/compile`

This skill vendors the form compile script from a third-party project. The notice below is reproduced as the licence requires.

## Nikolay-Shirokov/cc-1c-skills

- Upstream: <https://github.com/Nikolay-Shirokov/cc-1c-skills>
- Merge base: [`29a3a9e`](https://github.com/Nikolay-Shirokov/cc-1c-skills/commit/29a3a9e46c6ecaa6d2d2baf4c00b8a7dc511a89e)
- Copy: `ai_rules_1c` `form-compile` v1.244, with local deltas listed in the script header
- Licence: MIT

Local deltas from the script header:

- From-object: a document choice form gets `ChoiceMode`; the document item preset writes `AutoTime` / `UsePostingMode` / `RepostOnWrite`; `Description` is bound only when `DescriptionLength > 0`.
- A missing `Configuration.xml` is reported instead of assuming 2.17.
- One event normalizer for three DSL spellings, with a refusal when two spellings are given at once.
- Support guard from `.dev.env` `SUPPORT_GUARD`, fail-closed.
- `input` key `autoEditMode` → `<AutoEditMode>` (format 2.21, boolean only).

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
