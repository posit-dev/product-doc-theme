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

The theme adds this Help menu to the right side of the navbar:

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

If your `_quarto.yml` also has a Help menu, the navbar can show two Help menus, so remove your site Help menu.
Use `website.navbar.right` of your `_quarto.yml` to adjust your navbar and add entries that are specific to your site.

Do not edit the `_extension.yml` file of the theme.
For more information, see [Do not edit the theme files in a site](#do-not-edit-the-theme-files-in-a-site).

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

### Automatic theme updates

This repository has a reusable GitHub Actions workflow that keeps the theme in a site up to date.
The workflow does these steps:

1. It finds the latest theme release in the major version that the site uses.
2. It makes sure that the tag of this release points to a commit on the `main` branch of this repository.
3. It runs `quarto add` (Quarto 1) or `q2 add` (Quarto 2) in each project directory that has an older copy of the theme.
4. It makes sure that the installed theme files are the same as the files of that commit.
5. If it updated a copy, and `dry-run` is not `true`, it opens one pull request with the release notes for the update.
   If `open-pr` is `false`, it only pushes the update branch, and a job in the workflow of the site opens the pull request.

The workflow does not change the major version.
To move a site to a different major version, run `quarto add posit-dev/product-doc-theme@vX.Y.Z` in each project directory.
Update all copies of the theme together, because the workflow stops if the copies have different major versions.

The workflow supports Quarto 1 and Quarto 2.
If the `_quarto.yml` (or `_quarto.yaml`) file of a project directory has `quarto-required: "^2"` or `">=2"`, the workflow uses Quarto 2 for that directory.
The project directories in a repository must all use Quarto 1 or all use Quarto 2.
For Quarto 2, use `q2 add` in place of `quarto add` in all commands under Automatic theme updates.

#### Add the workflow to a site

Before you add the workflow, update the theme to version 8.0.0 or later in each project directory.
To do this, run `quarto add posit-dev/product-doc-theme@vX.Y.Z` in each project directory.
Use the workflow only with theme version 8.0.0 or later.
The workflow does not check that the theme version is 8.0.0 or later.
In some releases before 8.0.0, the `version` value in `_extension.yml` is different from the release tag.
The workflow reads this value, so it can skip an update without an error, or stop with an error.

In the repository of the site, add a `.github/workflows/update-theme.yml` file with this content:

```yaml
name: Update theme

on:
  schedule:
    # Scheduled runs act as the user who last changed this cron line. That
    # user gets failure notifications.
    - cron: '0 10 * * MON'  # 10:00 UTC every Monday
  workflow_dispatch:

permissions:
  contents: write
  pull-requests: write

jobs:
  update-theme:
    uses: posit-dev/product-doc-theme/.github/workflows/update-theme.yml@v8.2.3
    with:
      quarto-version: 1.10.18
```

The workflow accepts these inputs:

| Input | Required | Description |
|-------|----------|-------------|
| `quarto-version` | Yes | The Quarto version that the site renders with, for example `1.10.18` for Quarto 1 or `2.0.50` for Quarto 2. Use the same version as the build of the site, for example its publish workflow or Dockerfile. |
| `project-dirs` | No | The Quarto project directories that have a copy of the theme, relative to the repository root. Separate the directories with spaces or new lines. The default is `.`. |
| `render-check` | No | If `true`, the workflow renders each updated project directory before it opens the pull request or pushes the update branch. If a render fails, the workflow stops. The workflow installs only Quarto, so use this input only for sites that render without R, Python, or other tools. The default is `false`. |
| `dry-run` | No | If `true`, the workflow does all steps, but it does not push a branch or open a pull request. The workflow log shows the files that the pull request would change. Use this input to test the workflow. The default is `false`. |
| `open-pr` | No | If `true`, the workflow opens the pull request with the default `GITHUB_TOKEN`. If `false`, the workflow only pushes the update branch, and the site opens the pull request. See [Open the pull request with a GitHub App](#open-the-pull-request-with-a-github-app). The default is `true`. |

If a repository has more than one copy of the theme, list each project directory in the `with` section of the job:

```yaml
    with:
      quarto-version: 1.10.18
      project-dirs: |
        docs/desktop
        docs/server
```

The `uses` line refers to a release tag of this repository.
To get a later version of the workflow, change the tag.

If `open-pr` is `true`, the repository must let GitHub Actions open pull requests.
To do this, select the **Allow GitHub Actions to create and approve pull requests** checkbox in **Settings > Actions > General** of the repository.
If an organization policy turns off this checkbox, see [Open the pull request with a GitHub App](#open-the-pull-request-with-a-github-app).

To start the workflow before the scheduled time:

1. In the repository, open the **Actions** tab.
2. Select the **Update theme** workflow.
3. Select **Run workflow**.

The workflow looks for copies of the theme that are older than the latest release in their major version.
If it finds one, it pushes the update to a branch and opens a pull request.
If `open-pr` is `false`, it only pushes the branch.
On the default branch, the name of the update branch is `automated/update-theme`.
If `dry-run` is `true`, the workflow does not push a branch or open a pull request.

If you run the workflow on a branch that is not the default branch, the workflow uses a different branch for the update.
The name of this branch is `automated/update-theme-` followed by the name of your branch.
The pull request for this update has your branch as its base.
As a result, a run on a test branch does not change the pull request for the default branch.

When the workflow updates the update branch, it replaces all commits on the branch.
If you push a change to this branch, the next update removes it.

The workflow has two jobs:

- The `update-theme` job runs `quarto add` or `q2 add`, and it runs `quarto render` or `q2 render` if `render-check` is `true`.
  This job runs code that does not come from the workflow, so it gets only read permission.
- The `publish` job runs no code from outside the workflow.
  It makes sure that the update changes only the theme files in the directories of `project-dirs`.
  The update can also change the `_extensions/.gitattributes` file, because `q2 add` can create this file.
  Then it pushes the update branch with the GitHub API, and it opens the pull request if `open-pr` is `true`.
  This job gets the `contents: write` and `pull-requests: write` permissions.

The workflow of the site must give both permissions, as in the example.
This is also necessary when `open-pr` is `false`, because the `publish` job always requests both permissions.
GitHub signs the commits that the workflow makes with the GitHub API and `GITHUB_TOKEN`, so the push also works in repositories that require signed commits.

#### Open the pull request with a GitHub App

Use a GitHub App to open the pull request in either of these cases:

- An organization policy stops GitHub Actions from opening pull requests with `GITHUB_TOKEN`.
- You want the site preview to start without approval. If `GITHUB_TOKEN` opens the pull request, a person with write access must approve the workflow runs.

The private key of the app stays in the repository of the site.
The `update-theme.yml` workflow in this repository does not get the key.
It only pushes the update branch with `GITHUB_TOKEN`.
Then a second job in the workflow of the site opens the pull request as the app.

To set up the app and the workflow:

1. Install the GitHub App on the repository of the site.
   The app must have write permission for pull requests and read permission for repository contents.
   GitHub needs read permission for contents to open a pull request from the update branch.
   The app does not need write permission for contents.
2. Add the client ID and the private key of the app as secrets that the repository can use.
   If the repository has only an app ID secret, use `app-id` in place of `client-id` in the example.
   `actions/create-github-app-token` accepts `app-id`, but shows a deprecation warning.
3. Find out if the preview workflow removes the preview when a pull request closes.
   If it does, the preview and the removal must be in the same concurrency group.
   If one group that uses `github.ref` already includes both, do not change it.
   If not, add this setting at the top level of the preview workflow:

   ```yaml
   concurrency: preview-${{ github.ref }}
   ```

4. In the workflow file of the site, set `open-pr` to `false`, and add the `open-pr` job from this example.
   Keep the other sections of the file and your values for the other inputs.
   Then replace `APP_CLIENT_ID` and `APP_PRIVATE_KEY` with the names of the secrets for the app:

   ```yaml
   jobs:
     update-theme:
       uses: posit-dev/product-doc-theme/.github/workflows/update-theme.yml@v8.2.3
       with:
         quarto-version: 1.10.18
         open-pr: false

     open-pr:
       needs: update-theme
       if: needs.update-theme.outputs.pr-branch != ''
       runs-on: ubuntu-latest
       permissions: {}
       steps:
         - name: Create GitHub App token
           id: app-token
           uses: actions/create-github-app-token@f418cff399f7aef4c2f0ad47e25ca7a6abbdd6fc # v3.4.0
           with:
             client-id: ${{ secrets.APP_CLIENT_ID }}
             private-key: ${{ secrets.APP_PRIVATE_KEY }}
             permission-contents: read
             permission-pull-requests: write

         - name: Open or update the pull request
           env:
             GH_TOKEN: ${{ steps.app-token.outputs.token }}
             BRANCH: ${{ needs.update-theme.outputs.pr-branch }}
             BASE: ${{ needs.update-theme.outputs.pr-base }}
             UPDATED: ${{ needs.update-theme.outputs.branch-updated }}
             TITLE: ${{ needs.update-theme.outputs.pr-title }}
             BODY: ${{ needs.update-theme.outputs.pr-body }}
           run: |
             set -euo pipefail
             repo="$GITHUB_REPOSITORY"
             # Find only pull requests from this repository, not from forks.
             pr=$(gh api -X GET "repos/$repo/pulls" -f head="$GITHUB_REPOSITORY_OWNER:$BRANCH" \
               -f state=open --jq '.[0].number // empty')
             if [[ -z "$pr" ]]; then
               gh api "repos/$repo/pulls" -f title="$TITLE" -f body="$BODY" \
                 -f head="$BRANCH" -f base="$BASE" --jq '"Opened \(.html_url)"'
             elif [[ "$UPDATED" == "true" ]]; then
               gh api -X PATCH "repos/$repo/pulls/$pr" -f title="$TITLE" -f body="$BODY" \
                 -f base="$BASE" --jq '"Updated \(.html_url)"'
               # Close and reopen the pull request as the app, so that the site
               # preview runs on the new commit.
               gh api -X PATCH "repos/$repo/pulls/$pr" -f state=closed --jq '"Closed #\(.number)"'
               gh api -X PATCH "repos/$repo/pulls/$pr" -f state=open --jq '"Reopened #\(.number)"'
             else
               echo "Pull request #$pr already has this update."
             fi
   ```

   Keep the title and the body in the `env` section, as in the example.
   If you put them directly in the `run` script, text in the release notes can run as a command.

##### How the `open-pr` job updates a pull request

If the update branch already has the same update on the same base commit, the workflow does not push the branch.
If a pull request from this branch is open, the `open-pr` job does not change it.
The workflow pushes again only when the update or the base commit changes.
For example, it pushes again after a new theme release, or after a new commit on the branch that the workflow runs on.

If the workflow pushes a new commit, and a pull request from the branch is already open, the job updates the pull request.
The job sets the title, the body, and the base branch.
The workflow pushes the branch with `GITHUB_TOKEN`, so the site preview for the new commit waits for approval.
For this reason, the job closes the pull request, then reopens it as the app.
The `reopened` activity type starts the site preview with the new commit, without approval.

The `pull_request` event includes `reopened` by default.
If the preview workflow sets `types`, include `reopened`.

The `closed` activity type also starts the workflows that run when a pull request closes.
For example, the preview workflow can remove the preview of the pull request.
If the removal runs at the same time as the new preview, the removal can delete the new preview.

With the `concurrency` setting in step 3 of the setup, GitHub does not do the two runs at the same time.
But GitHub does not guarantee the order of the runs.
If the preview is missing, run the preview workflow again.

If the app is not installed on the repository, or does not have the permissions in step 1 of the setup, the `open-pr` job fails.
The update branch stays, so you can open a pull request from it.
If the job closes the pull request but cannot reopen it, select **Reopen pull request** on the pull request page.

#### When the workflow stops

In these conditions, the workflow stops with an error and does not open a pull request:

- The value of `quarto-version` is not in the `X.Y.Z` form, for example `1.10.18`.
- For Quarto 1: the theme release needs a later Quarto version than `quarto-version`. Update the Quarto version of the site first.
- The copies of the theme have different major versions. Update each copy to the same major version first.
- A directory in `project-dirs` does not have a copy of the theme in `_extensions/posit-dev/posit-docs/`.
- Some directories in `project-dirs` use Quarto 1, and others use Quarto 2. Move all project directories to Quarto 1 or to Quarto 2 first.
- The value of `quarto-version` does not agree with the Quarto version of the site. For example, `quarto-version` is `2.0.50`, but `_quarto.yml` does not have `quarto-required: "^2"`.
- For Quarto 2: `q2 add` fails. The workflow log shows the cause. A common cause is that someone changed the theme files after the last `q2 add`. `q2 add` does not replace changed files. Remove the changes, then run the workflow again.
- The tag of the theme release points to a commit that is not on the `main` branch of this repository. Tell the maintainers of this repository.
- The installed theme files are not the same as the files of the release commit. For example, someone moved the release tag while the workflow ran. Tell the maintainers of this repository.
- `render-check` is `true`, and the render of an updated project directory fails. The workflow log shows the cause.
- The workflow runs on a tag, not on a branch, and `dry-run` is not `true`.
- The update branch starts from a newer commit of your branch than the commit of this run. For example, someone ran an old workflow run again, or two runs overlapped. If you need a new update, start a new run.
- This run would replace the update branch, but a later theme release in the same major version came out after this run looked for one. Start a new run. Do not run this one again.
- The update commit changes a file other than the theme files and `_extensions/.gitattributes` in the directories of `project-dirs`.
- `open-pr` is `true`, and GitHub Actions cannot open pull requests in the repository. The update branch stays. See [Open the pull request with a GitHub App](#open-the-pull-request-with-a-github-app).

#### Review an update pull request

If a GitHub App opens the pull request, the site preview starts immediately.
The preview build runs the code of the new theme, for example its Lua filters, with the secrets that the preview workflow gets.
Check the changed files (step 1) before you trust the preview.

If `GITHUB_TOKEN` opens the pull request, the site preview waits for approval in step 2.

1. Make sure that the pull request changes only files in the `_extensions/posit-dev/posit-docs/` directory of each project directory.
   For Quarto 2, the pull request can also add the `_extensions/.gitattributes` file. `q2 add` creates this file.
2. If the workflow runs wait for approval, approve them on the pull request page.
3. Make sure that the site preview shows no errors.
4. Merge the pull request.

#### Do not edit the theme files in a site

Each update replaces the files in the `_extensions/posit-dev/posit-docs/` directory of each project directory.
As a result, the update removes all edits to these files.

- To change one site, put the change in the files of that site, such as `_quarto.yml` or a site stylesheet.
- To change all sites, change the theme in this repository.

## Development

The extension lives in `_extensions/posit-docs`.
The `example` directory holds a sample site that exercises the theme; its `_extensions` entry is a symlink back to the extension source, so a render there picks up your edits.

To preview your changes against the sample site:

```bash
cd example
quarto preview
```

### Quarto 2 sample site

The `example-q2` directory holds the same sample site for Quarto 2.
Most of its files are symlinks to the `example` files or to the extension.
Only two files are different:

- `_quarto.yml` sets `quarto-required: "^2"`.
  It uses the Markdown-image footer format from [Quarto 2 sites](#quarto-2-sites), and it adds the [version toast](#version-toast) with `include-after-body`.
- `index.qmd` uses ```` ```mermaid ```` code blocks, because Quarto 2 does not run `{mermaid}` cells.

If you change a page in `example` other than `index.qmd`, the change also applies to `example-q2`.
Make sure that the page renders in both Quarto 1 and Quarto 2.
If you change `example/_quarto.yml` or `example/index.qmd`, make the same change in the `example-q2` copy.

If you add a page to `example`, also add a symlink to it in `example-q2`.
Run this command from the root of the repository:

```bash
ln -s ../example/<page>.qmd example-q2/<page>.qmd
```

To preview your changes with Quarto 2:

1. Install `q2` from its [GitHub releases](https://github.com/quarto-dev/q2/releases).
   The Render and PR Preview workflows use the version that `.github/actions/setup-q2/action.yml` sets.
2. Start the preview with the `--static` option:

    ```bash
    cd example-q2
    q2 preview --static
    ```

    Without this option, `q2 preview` uses a different renderer.
    As a result, the preview can be different from the output of `q2 render`.

The Render workflow renders both sample sites on each push.

### Pull request previews

For every pull request, the PR Preview workflow renders both sample sites and publishes them to the GitHub Pages site of this repository:

- The Quarto 1 site (`example`) is at `/pr-preview/pr-<number>/`.
- The Quarto 2 site (`example-q2`) is at `/pr-preview/pr-<number>/q2/`.

While the pull request is open, two bot comments link to the previews, one for each site.
When the pull request closes, the workflow removes both previews.

Pages serves the `gh-pages` branch, which the [pr-preview action](https://github.com/rossjrw/pr-preview-action) writes to.

Record your changes in the `Unreleased` section at the top of [`changelog.md`](https://github.com/posit-dev/product-doc-theme/blob/main/changelog.md) as part of the pull request that makes them, adding the section if it is not there.
Writing the entry alongside the change is easier than reconstructing it from the commit log at release time, and it leaves the release with only a heading to rename.

### Release

To release a new version of this theme:

1. Make sure that the extension declares the target version and documents its
    changes.

    1. Update [`_extensions/posit-docs/_extension.yml`](https://github.com/posit-dev/product-doc-theme/blob/main/_extensions/posit-docs/_extension.yml); the extension declares its version.
       If you change `quarto-required`, use a lower limit only, for example `">=1.8.25"`.
       Do not use a range with an upper limit, such as `"^1.8"`. If Quarto 2 starts to check `quarto-required`, a range of this type excludes Quarto 2.
       Quarto 2 does not check `quarto-required` in `_extension.yml`, so the automatic theme updates do not stop a release that needs a later Quarto 2 version.
       Before you tag the release, use the [Quarto 2 sample site](#quarto-2-sample-site) to test the release with Quarto 2.
    2. Update [`changelog.md`](https://github.com/posit-dev/product-doc-theme/blob/main/changelog.md); make sure recent changes are announced.
    3. Update the release tag in the two caller workflow examples under [Automatic theme updates](#automatic-theme-updates).

    Commit and merge these changes to `main`.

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
