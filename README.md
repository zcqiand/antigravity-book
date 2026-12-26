# Antigravity from Beginner to Project Practice - Code Listings

English | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [Deutsch](README.de.md) | [Español](README.es.md)

## About This Book

Autocomplete tools help you write code; agent platforms do the work for you: they accept a complete task, break it down, execute it, check it themselves, and finally hand you a deliverable you can accept. This book revolves around Google Antigravity's agent workflow: four volumes and 20 chapters turn platform understanding, execution models, engineering entry points, and project practice into reproducible, acceptance-ready engineering—each chapter has at least one reproducible deliverable (comparison table, decision card, checklist, SOP, script), and Volume 4 uses a real Next.js project—a vertical module of "tenant-level permission audit + compliance reporting" for the identity platform—to walk through both the CLI and IDE extension entry points end to end.

This book is written for engineers and independent developers who want to upgrade from "conversational autocomplete" to "delivering real projects with an agent platform," and also for beginner-to-intermediate readers who were drawn in by free tutorials but got stuck on English documentation and network-access friction. The book assumes basic development experience (can use the command line, knows Git) and at least one hands-on experience with AI coding tools; it does not teach programming from scratch.

After reading this book, you will walk away with a complete dual-entry workflow chain: an environment acceptance checklist, a project security boundary checklist, a command risk classification table, and a personal acceptance SOP, plus a full set of reproducible practices for the Volume 4 project across selection, skeleton, implementation, regression reconciliation, and dual-surface retrospective—every step closes with an acceptance receipt: if you built it, you built it; if you didn't, the book gives you the troubleshooting path.

## What Makes This Book Different

- A real end-to-end project pierces both entry points: the project vehicle is a real operating SaaS product family repository (Next.js form), referenced at frozen versions; every chapter has an acceptance-ready deliverable—the depth free tutorials cannot give.
- Each chapter notes the measured version and date: the platform has had two major versions in 13 months, and any UI step has a half-life; the official documentation is the final source of truth for behavior in the text—books get old, methods do not.
- Every chapter has explicit deliverables: comparison tables, decision cards, checklists, SOPs, scripts. At the end of each chapter you hold one more thing reproducible in your own environment; key environment steps are measured before writing, and untested parts are honestly marked.
- Real data speaks: all cost and quota numbers in the book come from real consumption records (no estimates), and untested boundaries are honestly booked as marked notes—no padding with script-level conclusions.
- Readers of neighboring tools can also get started seamlessly: readers using Claude Code or Cursor can directly transfer the book's dual-entry workflow and acceptance SOP to their own toolchains.

## Case Repositories

- saas-identity-platform-nextjs (Volume 4 end-to-end project vehicle): https://github.com/zcqiand/saas-identity-platform-nextjs
- lab-management-system-nextjs (chapter-level verification project vehicle): https://github.com/zcqiand/lab-management-system-nextjs
- Companion delivery package of this book: runnable deliverables and documents for the end-to-end project are released with the book; see the explanation in Chapter 20 of Volume 4 for how to obtain them.

## About the Code Listings

All code listings in this book are collected in this directory, corresponding to the (Listing N-M) caption blocks in the manuscript.

### Environment

```bash
- Operating system: Windows 11 (measured environment Windows 11 24H2); measured versions and dates of both the CLI and IDE extension entry points follow the annotated time points in the installation record of Chapter 2.
- Case repository tech stack: Next.js 15, React 19, data layer PostgreSQL (via Drizzle ORM); see each repository's README for how to start the case repositories.
- Offline boundary: the pre-test readings in the book come from the author's real consumption records; after checking out the case repositories locally, start them per their READMEs; untested places are honestly explained in the text with annotations.
```

### Directory Structure

```
src/
├── 代码清单2-* … 代码清单19-*   # Chapters 2-19, 10 listing files in total (named "代码清单N-M_ 描述.扩展名")
└── extracted_code_manifest.json   # Index of all listings (title/lang/chapter_file/line/extracted_file/source)
```
