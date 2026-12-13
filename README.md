# IEEE conference paper: build and checks

Every push builds the paper with latexmk (all passes) and checks it against the submission rules.
The build fails if any of these is broken:

- more than 6 pages
- any LaTeX error
- any undefined reference (shows as ?? in the PDF)
- any "Token not allowed in a PDF string" warning
- any overfull box wider than 1pt

Harmless placement warnings, such as "h float specifier changed to ht", do not fail the build.
The compiled PDF is attached to every run under Artifacts, named "paper".
