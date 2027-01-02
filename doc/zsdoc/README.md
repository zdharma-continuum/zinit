# Code documentation

[Zshelldoc](https://github.com/zdharma-continuum/zshelldoc) generates these documents from the source files of Zinit. Each
function has an entry with its arguments, results, options, callees and callers.

- [zsdoc.adoc](zsdoc.adoc) - all files, with an alphabetical index of the functions
- [zinit.zsh](zinit.zsh.adoc) - always loaded, in `.zshrc`
- [zinit-side.zsh](zinit-side.zsh.adoc) - common functions, loaded by the install and autoload files
- [zinit-install.zsh](zinit-install.zsh.adoc) - functions that install a plugin or snippet
- [zinit-autoload.zsh](zinit-autoload.zsh.adoc) - functions behind commands that you run by hand, such as `zinit update`
- [zinit-additional.zsh](zinit-additional.zsh.adoc) - less common features, such as services and the `subst` ice

## HTML pages, man pages and PDF

This command needs Docker. From the root of the repo, run:

```zsh
make doc/container DOC_OPTS='--html --man --pdf'
```

It writes the pages to `html` and `man` in this directory, and the PDF to `zsdoc.pdf`. Git ignores all three.

To build one format, pass only its option. `make doc` takes the same `DOC_OPTS` without Docker. It then needs zshelldoc,
Asciidoctor and, for the PDF, Asciidoctor PDF.
