# product-doc-theme

Shared theme for Posit product documentation

## Usage

First, install the extension:

```bash
quarto add posit-dev/product-doc-theme
```

Next, update your project type and format in `_quarto.yml`:

```yaml
project:
  title: Posit Documentation
  type: posit-docs
```

### Additional configuration entries

The following entries may be unique to each product.
Please review the following and make manual updates to your project, as required.

#### Navbar

**For existing sites**

If you have `website.navbar.right` entries in your `_quarto.yml`, you may have to merge the following with the existing entries in your `_quarto.yml`.

```yaml
website:
  navbar:
    right:
      - text: Help
        menu:
        - text: Return to Posit Docs
          href: https://docs.posit.co
        - text: Posit Support
          href: https://support.posit.co/hc/en-us/requests/new
```
Once merged, you should manually disable these entries by commenting them out in the `_extension.yml`.
This should be avoided, if possible.

##### Product logos

The extension sets a default navbar logo (`posit-icon-fullcolor.svg`).
Products with a product-specific logos should override this in `_quarto.yml`.

**Applies to: Workbench, Connect, Package Manager, Chronicle, Connect Cloud, Posit AI**

```yaml
website:
  navbar:
    logo: images/your-product-mark.svg
    logo-alt: Your Product documentation
```

The extension does not set a height for the navbar logo.
Add the following to your site stylesheet so the logo renders at a consistent size:

```css
.navbar-brand-logo .navbar-logo {
    height: 28px;
    max-height: 28px;
}
```

##### Sites with product logos: title

These sites with product logos should not include the "Posit" prefix in their website title.

In your `_quarto.yml`:

```yaml
project:
  title: Connect Documentation
```

Not:

```yaml
project:
  title: Posit Connect Documentation
```

#### Footer

The extension does not define a footer.
Add a `website.page-footer` to your `_quarto.yml`.
Quarto 1 sites and Quarto 2 sites use different versions of the footer.

##### Quarto 1 sites

Use the following `website.page-footer` in your `_quarto.yml`:

```
website:
  page-footer:
    left:
      - text: <img src="/images/posit-logos-2024_horiz-full-color.svg" alt="Posit" width="65px" class="light-content posit-footer-logo"><img src="/images/posit-logo-fullcolor-TM.svg" alt="Posit" width="65px" class="dark-content posit-footer-logo">
        href: "https://posit.co"
      - Copyright &copy; 2000-{{< env CURRENT_YEAR >}} Posit Software, PBC. All Rights Reserved.
    center: |
      Posit PRODUCT {{< env PRODUCT_VERSION >}}
    right:
      - text: '<a href="#" id="open_preferences_center" title="Update cookie preferences">
              <img src="/images/cookie.svg" alt="Cookie Preferences" class="light-content" style="width: 1em; height: 1em;">
              <img src="/images/cookie-copy.svg" alt="Cookie Preferences" class="dark-content" style="width: 1em; height: 1em;">
           </a>'
        aria-label: 'Cookie Prefs'
      - text: Support
        aria-label: 'Link to Posit Support'
        href: "https://support.posit.co/hc/en-us/requests/new"
      - text: Posit Docs
        aria-label: 'Link to Posit Docs'
        href: "https://docs.posit.co"
```

##### Quarto 2 sites

Use the following `website.page-footer` in your `_quarto.yml`:

```yaml
website:
  page-footer:
    left:
      - text: '![Posit](/images/posit-logos-2024_horiz-full-color.svg){.light-content .posit-footer-logo width="65px"}![Posit](/images/posit-logo-fullcolor-TM.svg){.dark-content .posit-footer-logo width="65px"}'
        href: "https://posit.co"
      - Copyright &copy; 2000-{{< env CURRENT_YEAR >}} Posit Software, PBC. All Rights Reserved.
    center: |
      Posit PRODUCT {{< env PRODUCT_VERSION >}}
    right:
      - text: '[![Cookie Preferences](/images/cookie.svg){.light-content style="width: 1em; height: 1em;"}![Cookie Preferences](/images/cookie-copy.svg){.dark-content style="width: 1em; height: 1em;"}](#){#open_preferences_center title="Update cookie preferences"}'
        aria-label: 'Cookie Prefs'
      - text: Support
        aria-label: 'Link to Posit Support'
        href: "https://support.posit.co/hc/en-us/requests/new"
      - text: Posit Docs
        aria-label: 'Link to Posit Docs'
        href: "https://docs.posit.co"
```

This version uses Markdown images, not raw `<img>` tags.
Quarto 2 copies Markdown images into the rendered site and updates their paths for each page.
Quarto 2 does not copy images that only raw HTML refers to.
A path that starts with `/` is relative to the project root.

##### Modify the footer

In both versions, the cookie preferences link has the ID `open_preferences_center`.
The `_analytics.html` script of the theme finds the link with this ID.
Do not change the ID.

Make the following modifications to the footer for your Quarto version:

- **Product name:** Replace the `PRODUCT` placeholder with the product name.

- **Product version:** Adapt the `PRODUCT_VERSION` variable for your product based on how that information is made available.
  The example project gets a default environment variable value from the [`_environment`](https://quarto.org/docs/projects/environment.html) file.

  You may need to dynamically define `PRODUCT_VERSION` before rendering your documentation.

    ```bash
    export PRODUCT_VERSION=$(cat version.txt)
    ```

- **Copyright:** Copyright dates are represented as a range from the year of first product release until now.
  Adapt the `CURRENT_YEAR` variable for your product and how that information is made available.
  The example project gets a default environment variable value from the [`_environment`](https://quarto.org/docs/projects/environment.html) file.

  You may need to dynamically define `CURRENT_YEAR` before rendering your documentation.

    ```bash
    export CURRENT_YEAR=$(date "+%Y")
    ```

-   **Images:** Copy the four images from the extension into your project and update the image paths.

    For example, you may have a top-level `images` directory:

    ```bash
    cp _extensions/posit-dev/posit-docs/assets/images/cookie.svg images
    cp _extensions/posit-dev/posit-docs/assets/images/cookie-copy.svg images
    cp _extensions/posit-dev/posit-docs/assets/images/posit-logo-fullcolor-TM.svg images
    cp _extensions/posit-dev/posit-docs/assets/images/posit-logos-2024_horiz-full-color.svg images
    ```

    These images are also available [from
    GitHub](https://github.com/posit-dev/product-doc-theme/tree/main/_extensions/posit-docs/assets/images).

### Version toast

Our version toast displays the current product version and provides a link to the latest release of the documentation.
This toast should be modified and added to your product documentation.
The `_version-toast.html` is included in the theme directory and can be copied to your project.
Enable the toast by adding the following to your `_quarto.yml`:

```yaml
format:
  html:
    include-in-header:
      - _version-toast.html
```

If your site uses Quarto 2, use `include-after-body` instead:

```yaml
format:
  html:
    include-after-body:
      - _version-toast.html
```

Quarto 2 puts `include-in-header` content in `<head>`.
The toast has visible content, so it must be in the page body.
`include-after-body` puts the toast at the end of the page body.

### Page actions

The extension adds a page actions bar below the title of each page.
The bar shows only on pages that have a title block.
The bar has two buttons:

- **Copy for LLM**: Copies the Markdown of the page to the clipboard, with the page URL at the top.
- **View as Markdown**: Opens the Markdown of the page in a new browser tab.

The buttons use the Markdown copy of each page that Quarto makes when you enable `llms-txt`.
This feature requires Quarto 1.9 or later, or Quarto 2.
To enable it, add the following to your `_quarto.yml`:

```yaml
website:
  llms-txt: true
```

If a page has no Markdown copy, **Copy for LLM** copies the text of the rendered page.
For the same page, **View as Markdown** opens a page that shows a 404 (not found) error.

To remove the bar from a page, add the following to the front matter of the page:

```yaml
body-classes: no-llms-txt
```

If the page already has `body-classes`, add `no-llms-txt` to the list, separated by a space.

#### Remove a project copy of the page actions

Some projects have their own older copy of `_page-actions.html`.
The extension removes the bar from this copy and shows its own bar.
The copy still adds code to each page, and changes to the copy do not show on the site.

To remove the copy:

1. Remove the `_page-actions.html` file from your project.
2. Remove the `_page-actions.html` entry from `format.html.include-in-header` in your `_quarto.yml`.

Do not copy `_page-actions.html` from the extension into your project.
The styles in a copy load after the styles of the extension.
As a result, the copy can override later style fixes to the extension, for example accessibility fixes.

## Development

The extension lives in `_extensions/posit-docs`.
The `example` directory holds a sample site that exercises the theme; its `_extensions` entry is a symlink back to the extension source, so a render there picks up your edits.

To preview your changes against the sample site:

```bash
cd example
quarto preview
```

### Quarto 2 sample site

The `example-q2` directory holds the same sample site for Quarto 2 (q2).
Most of its files are symlinks to the `example` files or to the extension.
Only two files are different:

- `_quarto.yml` sets `quarto-required: "^2"`.
  It uses the Markdown-image footer format from [Quarto 2 sites](#quarto-2-sites), and it adds the [version toast](#version-toast) with `include-after-body`.
- `index.qmd` uses ```` ```mermaid ```` code blocks, because q2 does not run `{mermaid}` cells.

If you change a page in `example` other than `index.qmd`, the change also applies to `example-q2`.
Make sure that the page renders in both Quarto 1 and q2.
If you change `example/_quarto.yml` or `example/index.qmd`, make the same change in the `example-q2` copy.

To preview your changes with q2:

```bash
cd example-q2
q2 preview --static
```

Use the `--static` option.
Without this option, `q2 preview` uses a different renderer.
As a result, the preview can be different from the output of `q2 render`.

The Render workflow renders both sample sites on each push.

### Pull request previews

Every pull request renders both sample sites and publishes them to this repository's GitHub Pages site:

- The Quarto 1 site (`example`) is at `/pr-preview/pr-<number>/`.
- The Quarto 2 site (`example-q2`) is at `/pr-preview/pr-<number>/q2/`.

While the pull request is open, two bot comments link to the previews, one comment for each site.
When the pull request closes, the workflow removes both previews.

Pages serves the `gh-pages` branch, which the [pr-preview action](https://github.com/rossjrw/pr-preview-action) writes to.

Record your changes in the `Unreleased` section at the top of [`changelog.md`](https://github.com/posit-dev/product-doc-theme/blob/main/changelog.md) as part of the pull request that makes them, adding the section if it is not there.
Writing the entry alongside the change is easier than reconstructing it from the commit log at release time, and it leaves the release with only a heading to rename.

### Release

To release a new version of this theme:

1. Make sure that the extension declares the target version and documents its
    changes.

    1. Update [`_extensions/posit-docs/_extension.yml`](https://github.com/posit-dev/product-doc-theme/blob/main/_extensions/posit-docs/_extension.yml); the extension declares its version.
    2. Update [`changelog.md`](https://github.com/posit-dev/product-doc-theme/blob/main/changelog.md); make sure recent changes are announced.

    Commit and merge both changes to `main`.

2. Tag the target commit and push the tag.

    ```bash
    git tag -a v1.1.0 -m 'Release 1.1.0'
    git push origin v1.1.0
    ```

3. Create a GitHub release from [that tag](https://github.com/posit-dev/product-doc-theme/tags).

## Additional resources

- [bslib](https://github.com/rstudio/bslib/)
- [Quarto](https://quarto.org/)
- [Bootstrap](https://getbootstrap.com/docs/5.0/getting-started/introduction/)
