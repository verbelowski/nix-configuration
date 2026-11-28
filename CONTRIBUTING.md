# Commenting guidelines

This is a personal configuration. These guidelines describe the comment style used in its source files.

## Rules

1. **Two-line structure**: use a short header followed by a description, each on its own line.
2. **Clear headers**: use a concise noun phrase, usually two or three words.
3. **Natural descriptions**: explain useful context in plain language. Verbs are welcome when they make the meaning clearer.
4. **One main point**: keep each comment focused. Split unrelated details into separate comments when needed.
5. **No awkward repetition**: avoid repeating the same word within a comment. Do not force unusual synonyms just to vary the wording.
6. **Consistent terminology**: use the same header for the same concept where that improves clarity. Adapt the description to the surrounding context.
7. **Precise wording**: prefer familiar, specific terms over vague or inflated language.
8. **Abbreviations**: use common technical acronyms when they are widely understood. Spell out uncommon or unclear abbreviations.
9. **Placement and length**: place comments directly above the code they describe, without a blank line. Keep lines within 80 characters and wrap longer descriptions at natural points.
10. **Punctuation and language**: use US English and end both lines with a period. Inline notes use a `NOTE`, `TODO`, or `FIXME` prefix.

## Examples

> [!TIP]
> **Good**
>
> The description explains a reason that is not obvious from the option:
>
> ```nix
> # Boot permissions.
> # Restrict access to the random seed file.
> fileSystems."/boot".options = [ "umask=0077" ];
> ```

> [!WARNING]
> **Avoid**
>
> ```nix
> # Boot config.
> # Sets up the boot loader.
> boot.loader.systemd-boot.enable = true;
> ```
>
> This example uses an abbreviation, repeats `boot`, and describes something already clear from the option name.
