# Commenting guidelines

This is a personal configuration, and I do not expect contributions. These guidelines describe its comment style.

## Rules

1. **Two-line structure**: use a short header followed by a description, each on its own line.
2. **Clear headers**: use a concise noun phrase, usually two or three words.
3. **Natural descriptions**: explain useful context in plain language. Verbs are welcome when they clarify meaning.
4. **One main point**: keep each comment focused. Split unrelated details into separate comments when needed.
5. **No awkward repetition**: avoid repeated words or forced synonyms within a comment.
6. **Consistent terminology**: reuse headers when useful and adapt descriptions to context.
7. **Precise wording**: prefer familiar, specific terms over vague or inflated language.
8. **Abbreviations**: use widely understood acronyms. Spell out uncommon or unclear ones.
9. **Placement and length**: place comments directly above the code they describe, without a blank line. Keep lines within 80 characters and wrap longer descriptions at natural points.
10. **Punctuation and language**: use US English, periods on both lines, and `NOTE`, `TODO`, or `FIXME` for inline notes.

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
