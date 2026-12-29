# Commenting guidelines

This is a personal configuration, and I do not expect contributions. These guidelines describe the project's commenting conventions.

## When to comment

Comment every significant option and key in Nix files and in Nix code blocks.

A comment explains why the option is set. Where relevant, it covers:

- Why a value differs from its default.
- What would break without it.
- Where a workaround comes from (issue, wiki page, error message).
- What needs to be checked or removed later.

One comment may cover a group of adjacent options that share a purpose.

## How to write

- Use two lines: a short noun phrase as the header, followed by a description in your own words.
- End both lines with periods.
- Do not repeat the option name.
- Do not replace a precise word with a synonym just to avoid repetition.
- Explain things as if addressing your past self, six months from now.
- Write naturally. Vary sentence patterns instead of following a formula.
- Place comments directly above the code they describe.
- Use US English. Mark reminders and follow-up work with `NOTE`, `TODO`, or `FIXME`.

## Layouts

Most files use the two-line format above. The exceptions are:

- **Block comments**: longer explanations in `install.sh`. The Nix heredoc inside that script follows the two-line format.
- **Section banners**: `usr/modules/niri.nix` and `usr/modules/noctalia.nix` comment whole sections instead of single keys.
- **No comments**: `.github/workflows/checks.yml` and `.github/dependabot.yml`. Their keys and step names already describe what they do.

## Documenting options

Verify an option's behavior against its documentation rather than relying on memory or general knowledge.

- NixOS options: `man configuration.nix`.
- Home Manager options: `man home-configuration.nix`.
- Options from other flakes: the documentation for the relevant flake.
- Values passed to programs (mount options, kernel parameters, program settings): the relevant program manual.

Check the documentation for the release used by this configuration. If you cannot find a reliable source, do not describe the behavior.

Do not copy option descriptions into comments.

## Examples

> [!TIP]
> **Good.** Explains why the option is set.
>
> ```nix
> # Seed permissions.
> # Blocks other accounts from reading this random file.
> fileSystems."/boot".options = [ "umask=0077" ];
> ```

> [!WARNING]
> **Avoid.** Merely repeats what the option does.
>
> ```nix
> # Startup manager.
> # Turn on systemd-boot.
> boot.loader.systemd-boot.enable = true;
> ```
