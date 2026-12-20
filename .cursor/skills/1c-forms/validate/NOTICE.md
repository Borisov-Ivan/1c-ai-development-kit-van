# Third-party notice — `1c-forms/validate`

This skill vendors the form validation script from a third-party project. The notice below is reproduced as the licence requires.

## Nikolay-Shirokov/cc-1c-skills

- Upstream: <https://github.com/Nikolay-Shirokov/cc-1c-skills>
- Merge base: [`8b65398`](https://github.com/Nikolay-Shirokov/cc-1c-skills/commit/8b65398b696658ea26d41dcf1cc21eaba75b42d8)
- Copy: `ai_rules_1c` `form-validate` v1.45, with local deltas listed in the script header
- Licence: MIT

Local deltas from the script header:

- DynamicList attributes without `MainTable` and `QueryText` are an error.
- A type spelled with an export folder name (`cfg:Catalogs.X`) is an error (check 12).
- Handler check (22) refuses a handler declared twice (error) and warns on a missing or wrong compilation directive and on more mandatory parameters than the platform passes.
- Local checks numbered after upstream's last: 28 — the main attribute of a default object / record form belongs to the owner and a zero-length Description / Code is not bound; 29 — form-data conversion outside `&НаСервере`.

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
