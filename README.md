# 🌧️ ARA 5531 · Organizer · Rainwater

[![CI](https://github.com/allyxzs/ara5531/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5531/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5531/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5531/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5531/)

## About
A local-first, trilingual water agent for **Rainwater** in the **Organizer** role. Organize guests, RSVPs, tables and responsibilities.

- 🌧️ Rainwater goals
- 🌧️ Rainwater kit
- 🌧️ Rainwater calendar
- 🌧️ Rainwater favorites

## Screenshot
![ARA 5531 screenshot](docs/screenshot.png)

## Demo
![ARA 5531 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: general guidance that does not replace official agencies and professionals.

## Development
Crystal is the primary language: the tested core lives in `src/ara5531.cr` with specs in `spec/ara5531_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
