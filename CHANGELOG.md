# CHANGELOG

The `main` branch of the Agda-Pages repository may have been updated since
the latest release; significant unreleased updates are listed below.

Major updates are generally tested in the `dev` branch of the repository before
they are merged into the `main` branch.

The *released* versions of the Agda-Pages documentation website are built and
deployed from the latest commit of the `main` branch, and the `dev` version
of the website from the latest commit of the `dev` branch.

## Upgrading to the latest commit

Assuning that you have added the Agda-Pages repository to your repository as a
Git submodule, you can upgrade to the latest commit of the `main` branch by
executing the following command in your root directory:

```sh
git submodule update --remote
```

----

## [Unreleased]: 2026-12-27

### Added

-   Experimental support for generating LaTeX from `*.lagda.md` source files
    (not yet documented, and needing improvement re hiding and citations)

----

## [0.2.2]: 2026-12-27

### Changed

-   Fix CSS for `Background` class in LaTeX variant, see [issue #6]

The following changes are intended to make the styling less obtrusive, and
improve the contrast in the dark mode.

-   Use `glass` for topbar style
-   Use `purple` for primary and secondary colors

### Added

-   `AGDA := ...` in Makefile to set command to run Agda (default: `agda`)
-   `make gen-latex` to generate `*.lagda` and `*.tex` files from `*.lagda.md` code

----

## [0.2.1]: 2026-11-07

This release adds support for generating a website from HTML files copied from
other websites. The new command `make gen-pages` generates Markdown files in
`AGDA-PAGES/docs` from all HTML files found in `AGDA-PAGES/html`.

The changes do not affect webpage generation from Agda code: the new command
`make gen-html` uses Agda to generate HTML files in `AGDA-PAGES/html`,
and the command `make web` now simply combines `gen-html` and `gen-pages`.

### Changed

-   Separate the generation of HTML files and their transformation to Markdown
-   Generate the HTML files in `AGDA-PAGES/html` (was `AGDA-PAGES/temp`)
-   Refactor the Makefile `agda-pages.mk`
-   [doc] Update and clarify the User Guide

----

## [0.2.0]: 2026-10-15

### Changed

-   Add `Makefile` argument `AGDA`: the command to execute the Agda binary (default: `agda`)
-   Add the theme setting for the top bar style to the inherited website build settings
-   [doc] Update and clarify the User Guide
-   [doc] Set the top bar style to indigo

### Fixed

-   Replace links to [Material for MkDocs] by links to [MaterialX]
-   Correct the `font-size` for KaTeX

### Versioning

-   [doc] Deploy the current website as version `0.2`
-   [doc] Prefix logs of documentation changes by `[doc]`

----

## [0.1.0]: 2026-08-20

> [!IMPORTANT]
> **BREAKING CHANGES!**

*Agda-Pages* has **migrated**:

-   from *MkDocs* to [ProperDocs](https://properdocs.org), and
-   from *Material for MkDocs* to [MaterialX](https://jaywhj.github.io/mkdocs-materialx/).

For motivation see https://properdocs.org/about/who-we-are/ and
https://jaywhj.github.io/mkdocs-materialx/differences.html.

### Project migration

To migrate a project from *Agda-Pages* v0.0.1 to v0.1.0:

-   run `pip install mkdocs-materialx` (*not `... properdocs-materialx`!*)
-   run `pip install properdocs`
-   rename `mkdocs.yml` to `properdocs.yml`
-   update the `agda-pages` submodule

You should then be able to regenerate and deploy your website as before.
See the updated [User Guide](https://pdmosses.github.io/agda-pages/User-Guide/)
for details.

### Changed

-   Use *ProperDocs* instead of *MkDocs*
-   Use theme *MaterialX* instead of *Material for MkDocs*
-   Remove redundant theme feature `navigation.top`
-   Update dependencies

### Deprecated

-   Website builder *MkDocs*
-   Theme *Material for MkDocs*
-   Theme feature `navigation.top`

### Fixed

-   Non-POSIX-compatible use of `type` in `agda-pages.mk`

----

## [0.0.1]: 2026-08-16

This is the *initial alpha-release* of Agda-Pages. The following websites
were generated and deployed using this release:

-   [Agda-Pages Demo](https://pdmosses.github.io/agda-pages-demo/)
-   [XDS-Agda](https://pdmosses.github.io/xds-agda/dev/)
-   [Agda-StdLib Pages](https://pdmosses.github.io/agda-stdlib/pages/master/)
-   [TypeTopology Pages](https://pdmosses.github.io/TypeTopology/)

Much of the code in v0.0.1 was originally copied from the
[Agda-Material](https://github.com/pdmosses/agda-material/) template.
Agda-Material users should note the following *significant differences*:

-   The Agda-Pages repository is intended for use as a Git submodule.
-   Agda-Pages uses a subdirectory of your repository for website generation. 
-   Agda-Pages does not support inclusion in generated websites of the
    plain HTML pages produced by the Agda back-end.
-   Agda-Pages supports metadata in literate Markdown Agda files.
-   The names of the Makefile arguments differ from Agda-Material.
-   Argument value lists are space-separated.
-   The `docs`, `site`, and `temp` directories are siblings of your
    `Makefile` and `mkdocs.yml` files.
-   All non-generated Markdown source files in `docs` need to be listed
    as protected.
-   Extra javascripts and stylesheets can be added only in designated
    `custom` files.

----

## Format

The CHANGELOG format follows [keepachangelog]:

### Changed

### Deprecated

### Removed

### Fixed

### Security

(Empty subsections are to be omitted in future releases.)

## Versioning

The code release numbering follows [semantic versioning]: A version number is
of the form *X.Y.Z*, where *X* is the major version, *Y* is the minor version,
and *Z* is the patch version. When referring to version numbers, they are prefixed
by '*v*'.

Major version zero (*0.Y.Z*) is for initial development, where anything *may*
change at any time. In practice, the patch version *Z* is incremented for bug
fixes and backwards compatible changes; those that introduce new features,
affect the UI, or could break generated websites are indicated by incrementing
the minor version *Y*.

> [!NOTE]
> Minor updates to the Agda-Pages documentation are deployed silently,
> independently of code releases.

The `main` branch of the repo may include unreleased changes. A `dev` branch
will be used for development, and inherently unstable.

[keepachangelog]:      https://keepachangelog.com/en/1.1.0/
[semantic versioning]: https://semver.org

[MaterialX]:           https://jaywhj.github.io/mkdocs-materialx/index.html
[Material for MkDocs]: https://squidfunk.github.io/mkdocs-material/

[issue #6]:   https://github.com/pdmosses/agda-pages/issues/6

[unreleased]: https://github.com/pdmosses/agda-pages/compare/v0.2.2...HEAD
[0.2.2]:      https://github.com/pdmosses/agda-pages/compare/v0.2.1...v0.2.2
[0.2.1]:      https://github.com/pdmosses/agda-pages/compare/v0.2.0...v0.2.1
[0.2.0]:      https://github.com/pdmosses/agda-pages/compare/v0.1.0...v0.2.0
[0.1.0]:      https://github.com/pdmosses/agda-pages/compare/v0.0.1...v0.1.0
[0.0.1]:      https://github.com/pdmosses/agda-pages/releases/tag/v0.0.1
