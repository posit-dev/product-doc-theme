# Posit Documentation Theme Example

## Level two

Some text for level two.

[Test link](https://docs.posit.co)

### Level three

Some text for level three and showing `inline-code` references.

### Another level three {.preview-header}

Here is a footnote reference,^1^ and another.

#### Level four

Four levels deep.
How far can we go?

##### Level five

Five is jive.

###### Level six

Six is deep enough!
Stop!

## Level two: coding

```r
cat("cats are cats\n")
```

```python
# Comment
print("snakes are not cats")
```

```bash
export PRODUCT_HOME="/opt/product"
echo "Installed in ${PRODUCT_HOME}"
```

```python
class Cat:
    def __init__(self, name):
        self.name = name
```

```yaml
product:
  name: example
```

::: {.code-with-filename}

```{.txt filename="Output or filenames"}
Checking Job Launcher configuration...
Ensuring server-user is a Job Launcher admin...
Getting list of Job Launcher clusters...
Job launcher configured with the following clusters: Kubernetes, Local
launcher-adhoc-clusters is empty - all clusters may be used to launch adhoc jobs
launcher-sessions-clusters is empty - all clusters may be used to launch session jobs
Waiting for job to finish...
Job has finished running
Job exited successfully
```

:::

```default
The default language identifier; used sometimes for logs.
```

And now for a code block without any language identifier.

```
This is some text in a code block without a language tag.
```

### Tabsets and pills

::: {.panel-tabset}

RHELUbuntu \| DebianSUSE

::: {.tab-content}

::: {#tabset-1-1 .tab-pane .active}

```bash
$ yum install rstudio-workbench-rhel
```

:::

::: {#tabset-1-2 .tab-pane}

```bash
$ dpkg
```

::: {.panel-tabset}

Ubuntu 22.04Ubuntu 20.04

::: {.tab-content}

::: {#tabset-2-1 .tab-pane .active}

```bash
$ You can nest tabsets
```

:::

::: {#tabset-2-2 .tab-pane}

```bash
$ Nesting
```

:::

:::

:::

:::

::: {#tabset-1-3 .tab-pane}

```bash
$ zypper
```

:::

:::

:::

::: {.panel-tabset .nav-pills}

PillsCodeTableImage

::: {.tab-content}

::: {#tabset-3-1 .tab-pane .active}

You can use tabs and pills for text, code blocks, tables, etc.

:::

::: {#tabset-3-2 .tab-pane}

A single code block

```bash
$ yum install rstudio-workbench-rhel
```

Nested pills

::: {.panel-tabset .nav-pills}

RHELUbuntu \| DebianSUSE

::: {.tab-content}

::: {#tabset-4-1 .tab-pane .active}

```bash
$ yum install rstudio-workbench-rhel
```

:::

::: {#tabset-4-2 .tab-pane}

```bash
$ dpkg
```

:::

::: {#tabset-4-3 .tab-pane}

```bash
$ zypper
```

:::

:::

:::

:::

::: {#tabset-3-3 .tab-pane}

|       |                           |
| ----- | ------------------------- |
| Table | some text about the table |
| Row   | More stuff                |

:::

::: {#tabset-3-4 .tab-pane}

Example of an [informative image](https://www.w3.org/WAI/tutorials/images/informative/), with relevant alt text: ![Posit logo](_extensions/posit-docs/assets/images/posit-logo-fullcolor-TM.svg){width="120"}

Example of a [decorative image](https://www.w3.org/WAI/tutorials/images/decorative/), with empty alt text: ![](_extensions/posit-docs/assets/images/posit-logo-fullcolor-TM.svg){width="120"}

:::

:::

:::

## Level two: callouts

Code-first means using code first.
Does that mean we never do things manually?
No.
Hands-on is delightful.

::: {.callout-note}

This is a note.

:::

::: {.callout-warning}

Explains hazards that could damage a product, including data loss.

:::

::: {.callout-important}

This is important; don't ignore this information.

:::

::: {.callout-note}

This is a collapsed note.

:::

::: {.callout-note}

## NoteSome notes are not

This is a note with an alternate title.

:::

::: {.callout-note}

This is a simple note.

:::

::: {.callout-important}

This is a simple note.

:::

::: {.callout-warning}

This is a simple note.

:::

## Level two: lists

### Unordered list

#### Compact

* ant
  * bear
  * cat
  * dog
* elephant
  * frog
  * giraffe
    * hyena
    * iguana
  * jaguar
* kangaroo
* lion
* mouse

#### Spaced

* This is some text that is presented as a spaced list.

  This type of list is a good fit when there are multiple paragraphs or complicated elements which span multiple lines.

* It is also good for code.

  ```python
  forty_two = 21 * 2
  ```

* Sometimes, lists need to breathe.

### Ordered list

#### Compact {#compact-1}

1.  ant
    1.  bear
    2.  cat
    3.  dog
2.  elephant
    1.  frog
    2.  giraffe
        1.  hyena
        2.  iguana
    3.  jaguar
3.  kangaroo
4.  lion
5.  mouse

#### Spaced {#spaced-1}

1.  This is some text that is presented as a spaced list.

    This type of list is a good fit when there are multiple paragraphs or complicated elements which span multiple lines.

2.  It is also good for code.

    ```python
    forty_two = 21 * 2
    ```

3.  Sometimes, lists need to breathe.

### Mixed list

1.  ant
    * bear
    * cat
    * dog
2.  elephant
    * frog
    * giraffe
      1.  hyena
      2.  iguana
    * jaguar
3.  kangaroo
4.  lion
5.  mouse

## Block quotes

> This is a block quote.

## Mermaids

## Footnotes

1.  Here is the footnote.
