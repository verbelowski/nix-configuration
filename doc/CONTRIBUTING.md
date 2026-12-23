# Commenting guidelines

This is a personal configuration, and I do not expect contributions. These guidelines describe comment conventions in Nix files and documentation. `install.sh` uses detailed block comments, while `usr/modules/niri.nix` comments whole sections instead of single options.

## Rules

1. **Two-line structure**: pair a short header with a description, each on its own line.
2. **Clear headers**: choose a concise noun phrase, usually two or three words.
3. **Natural descriptions**: explain useful context in plain language with a concise imperative phrase.
4. **One main point**: keep each comment focused. Split unrelated details into separate comments when needed.
5. **No awkward repetition**: avoid repeated words or forced synonyms within a comment.
6. **Consistent terminology**: reuse headers when useful and adapt descriptions to context.
7. **Precise wording**: prefer familiar, specific terms over vague or inflated language.
8. **Abbreviations**: stick to widely understood acronyms. Spell out uncommon or unclear ones.
9. **Comment placement**: put comments directly above the code they describe, without a blank line.
10. **Punctuation and language**: use US English. End both lines with periods. Mark notes with `NOTE`, `TODO`, or `FIXME`.
11. **Distinct verbs**: vary opening verbs within a module when natural. Reuse a verb only when it is clearly the best fit.
12. **Limited repetition**: avoid repeating distinctive words within a file. Prefer precise wording to forced synonyms.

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
