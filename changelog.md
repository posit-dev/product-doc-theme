# Unreleased

* Adds a default social card image (`website.image`). Sites that set `open-graph` or `twitter-card` use it on pages that have no image of their own. A site-level `website.image` replaces it. #220
* Adds a reusable workflow that updates the theme in Quarto 1 and Quarto 2 sites and opens a pull request. Sites can also use their own GitHub App. #215
* Changes the **Preview feature** badge to Posit blue text with a 4px border radius, so that it meets WCAG AA contrast #211
* Changes the lettered step circles (`ol.groovyAlpha`) to Posit blue, so that the white text meets WCAG AA contrast #211
* Uses Posit colors and a 4px border radius for the page actions bar #211
* Replaces the 600 font weight with 700, also for callout titles, and stops loading the 600 weight from Google Fonts #211
* Removes the underline from the active navbar item in dark mode #211
* Restores the dark-mode color of variable and property names in code blocks. In v8.2.2, the light-mode color also applied in dark mode. #222
* Replaces the placeholder alt text and adds a lettered steps example to the example site #211
* Adds Bash, Python, and YAML code samples with variables to the example site #222
* Adds a Quarto 2 version of the example site and a preview of it for each pull request #223
* Documents `include-after-body` for the version toast in Quarto 2 sites #223

# v8.2.2

* Darkens variable and property names in light-mode code blocks to meet WCAG AA contrast.

# v8.2.1

* Makes the page action buttons legible on hover in dark mode #207
* Shows light tab cards on the example Grid page in light mode #197

# v8.2.0

* Adds a page actions bar with **Copy for LLM** and **View as Markdown** buttons below each page title
* Replaces the page actions bar from a project copy of `_page-actions.html` with the theme version
* Sets the inline code background explicitly.
* Adds support for Quarto 2's variant of llms-txt in the page actions.
* Fixes Mermaid subgraph titles rendering under Quarto 2.

# v8.1.5

* Renames the misspelled `$dark-constrast` SCSS variable to `$dark-contrast` #192
* Restores sidebar section label size and chevron alignment under Quarto 1.11 #195

# v8.1.4

* Repoints the navbar **Posit Support** link to the ticket-submission form #188
* Loads Posit colors as a theme layer so Quarto exports them as CSS variables without "variable used before declaration" warnings #190

# v8.1.3

* Raises Mermaid node and label contrast to WCAG AA in light and dark mode #186
* Sets `--mermaid-font-weight` so scaled-down diagram labels stay legible #186

# v8.1.2

* Fixes sidebar line-height so wrapped navigation labels stay readable #183
* Aligns the active sidebar item with its neighbours #183
* Documents navbar product logos and site titles in the README #181

# v8.1.1

- Adds fix for SCSS code cleanly formatted #175

# v8.1.0

- Bumps Quarto version to pre-release `1.8.25`
- Removes unnecessary assets
- New cookie and Posit footer icons
- Mermaid styles
- Other misc.
  changes

# v8.0.0

- Bumps Quarto version to pre-release `1.8.13`
- Removes unnecessary CSS/SCSS that is now natively supported by Quarto
- New "phase 2" dark theme look and feel
- Toast alert for version of docs viewing option added
- Footer and navbar entries adjusted/removed

# v7.0.1

- Corrects the version in the `_extensions` file

From this version, GTM manages cookie consent instead of the theme.
Contact WebOps before you upgrade, so that they can opt your site in for tracking.

# v7.0.0

- Bumps quarto version
- Removes GTM and Cookie Consent from theme

# v6.1.0

- Bumps `env` `CURRENT_YEAR=2025`
- Removes `display:none` footer style that hides footer below 1200px

# v6.0.1

- Bumps version in `_extensions`

# v6.0.0

- Adds Cookie Consent prompt and styles to theme (Posit requirement)

# v5.1.1

- Updated README with new patch version
- Updated extension version (failed to bump in v5.1.0)

# v5.1.0

- Corrected several theme issues identified in Connect docs product testing.

# v5.0.1

- Removed cookie consent added by default
- Updated README to provide additional direction for Google Analytics implementation due to lack of cookie consent

# v5.0.0

- Bumped minimum Quarto version requirement to `quarto-required: ">=1.5.57"`
- Fixed inline-code in headings style
- Fixed footer wrap (temp fixed) to hide footer once window hits a max-size
- Disabled Google Analytics by default (new sites cannot have GA w/out cookie consent)
- Adjusted font color, size, weight based on recommendations
- Ajusted navbar font styling.

# v4.0.2

- Fixed dark theme copy button "Copied" feedback that wasn't legible
- Fixed dark theme code block without language identifier (unreadable)
- Improved dark theme search window overlay styles
- Fixed dark theme selected tabset is now more distinguishable

# v4.0.1

- Fix path problem with callout icons by including them as inline Base64 data
- Add `_posit-colors.scss` file that is shared across style sheets

# v4.0.0

- Add Posit dark mode theme
- Resolves Callout colors issue (#57)
- Fixed several style issues in default theme
- Fixed several accessibility issues

Known issue:

- Dark mode reloads cause flashing (Quarto has an open issue with plans to address in v1.5 or v1.6)

# v3.1.0

- Add alt-text to footer logos/icons
- Navigation bar:
    - Correct the contrast for navigation bar text between color and background
    - Right menu drop-down: Adds `aria-label` to resolve focusable descendants `aria-hidden="true"` which prevented interactive elements from being available to users of assistive technologies.

# v3.0.0

- (Breaking) Automatically configure analytics.
  Projects no longer need a copy of `_analytics.html` or the `analytics.google` entry in `_variables.yml`

# v2.0.1

- Adjust body letter spacing
- Adjust sidebar and TOC style
- Adjust list style

# v2.0.0

- (Breaking) Remove `posit-docs-html` and have the `posit-docs` project type directly modify the `html` format

# v1.2.0

- Expanded example site to demonstrate multiple pages, callouts, sidebar, and analytics
- Remove `website.sidebar` from the extension
- Configure search copy button and item context
- Specify `posit-docs-html` as the default theme when using the `project.type: posit-docs`
- Style `<small>` in the navbar; used for product version

# v1.1.0

- Update instructions and theme inclusions
- Footer must be configured when used
- Navbar should be inherited

# v1.0.0

Initial release
