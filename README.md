# 🚲 ARA 5268 · Guide · Clean Mobility

[![CI](https://github.com/allyxzs/ara5268/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5268/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5268/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5268/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5268/)

## About
A local-first, trilingual circular agent for **Clean Mobility** in the **Guide** role. Record moments and build the retrospective.

- 🚲 Getting started with Clean Mobility
- 🚲 Clean Mobility routine
- 🚲 Common Clean Mobility mistakes
- 🚲 Clean Mobility review

## Screenshot
![ARA 5268 screenshot](docs/screenshot.png)

## Demo
![ARA 5268 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: general guidance that does not replace official rules and services.

## Development
Crystal is the primary language: the tested core lives in `src/ara5268.cr` with specs in `spec/ara5268_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
