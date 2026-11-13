# MCF Text Transform

Change the case of any text from the Omarchy 4 (Quattro) bar. A native shell
plugin, so it uses your active Omarchy theme and re-colours on theme switch.

## Install

```sh
cd mcf-text-transform
./install.sh
```

## Use

1. Click the icon to start it. Nothing beyond the icon is loaded until then.
2. Type or paste your text (Ctrl+V).
3. Pick a format. The result updates live, even as you keep typing.
4. **Copy result** puts it on the clipboard. **Use as input** lets you chain
   another conversion. **Clear** empties the box.

Formats: UPPERCASE, lowercase, Sentence case, Title Case, sWAP cASE,
camelCase, PascalCase, snake_case, CONSTANT_CASE, kebab-case, dot.case and
url-slug (accents removed). The code-style formats convert each line
separately, so a pasted list of names becomes a list of variables.

**Close** (or Esc) hides the panel and keeps your text. **Quit** (in the
panel, or right-click the icon) unloads it from memory. A dimmed icon means
it isn't running.

Optional keybinding: `omarchy-shell shell toggle mcf.text-transform '{}'`.

## Uninstall

```sh
./uninstall.sh
```

or `omarchy plugin remove mcf.text-transform`, or **Setup > Plugins**.
