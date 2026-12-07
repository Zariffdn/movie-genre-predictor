# Security policy

This repository holds Movie Genre Predictor: a Python training pipeline and a Flutter app, with a web version at https://zriffdnny.github.io/movie-genre-predictor/. The app has no accounts and no server, and the text you paste never leaves your device, but I still want to hear about anything that could put its users at risk.

## Reporting a vulnerability

Please report it privately through GitHub: open the **Security** tab of this repository and choose **Report a vulnerability**. Do not open a public issue or pull request for a security problem.

Include what you found, the file or page it affects, and the steps to reproduce it. A screenshot or a short proof of concept helps.

I aim to reply within 7 days. This is a one-person project, so there is no bug bounty, but I will credit you in the fix if you would like.

## Scope

In scope:

- The code in this repository, the web version and the GitHub Actions workflows that build and publish it
- Cross-site scripting or any way to make the web version send your text somewhere
- A secret, token or piece of personal data committed to the repository by mistake

Out of scope:

- Problems in third-party services the project uses (GitHub Pages, GitHub Actions, the CMU Movie Summary Corpus); please report those to the vendor
- Wrong or biased genre predictions, which are a limit of the model, not a security issue
- Findings from automated scanners with no demonstrated impact
- Denial of service, social engineering, or anything that requires physical access to a device

## Supported versions

Only the current `main` branch, which is what the web version is built from, receives fixes.
