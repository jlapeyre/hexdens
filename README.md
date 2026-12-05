# Hexdens

Make density plots of data on a triangular lattice, tiled with hexagons, or on
a square lattice. Output is PDF, PNG, SVG, EPS or PostScript.

![Hexagons with borders](example_images/hexagons.png)

![Squares](example_images/squares.png)

The default color map, viridis, is perceptually uniform and readable with color
blindness; others, such as the diverging `rdbu`, can be chosen. See the
[documentation](DOC.pod) and the [example plots](example_images/).

## Requirements

* Perl 5. `hexdens` is a single script; put it somewhere on your `PATH`.
* Ghostscript (`gs`) for PDF, PNG, SVG and EPS output, and `pdftocairo`
  (poppler-utils) or `pdf2svg` for SVG.
* Optional:
  * a viewer to show plots: any PDF viewer, such as evince, okular, zathura or
    xpdf, or `xdg-open` (`open` on macOS);
  * Term::ReadLine::Gnu, for line editing, history and tab completion in the
    interactive mode (`perl-Term-ReadLine-Gnu` on Fedora,
    `libterm-readline-gnu-perl` on Debian and Ubuntu);
  * the Perl module `File::Which`.

See "REQUIREMENTS AND DEPENDENCIES" in the [documentation](DOC.pod) for details.

## Quick start

```sh
hexdens                  # interactive mode; type 'help'
hexdens -demo            # show all the example plots
hexdens -tri data.dat    # write data.dat.pdf from lines of 'x y value'
hexdens -png data.csv    # write data.csv.png; a header line such as x,y,z is skipped
some_program | hexdens -           # read the data from a pipe; writes stdin.pdf
hexdens -keylabel 'Temperature (K)' data.dat   # label the color key
hexdens -colormap rdbu data.dat    # blue, white at zero, red
hexdens -listcolormaps   # list the color maps
hexdens -viewer zathura data.dat   # write the plot and show it in zathura
echo "\$Viewer = 'zathura';" >> ~/.hexdens   # make zathura the default viewer
hexdens -pdfdoc          # write the documentation to hexdens.pdf
hexdens -h               # list the options
```

## Development

The documentation is POD in the script itself. After editing it, regenerate
`DOC.pod` with `hexdens -poddoc` (or `./clean.sh`, which also removes generated
files).

The test suite is also in the script, after `__DATA__`. Run it with
`hexdens -test`. It needs only core Perl modules, plus Ghostscript for the EPS,
PDF, PNG and SVG tests and the programs for each `-pdfdoc` method; tests are
skipped when a program is missing. It checks internal functions, the command
line, batch and interactive mode, and that the example plots are unchanged,
compared against MD5 hashes of their PostScript. After an intended change to
the plots, run `hexdens -generatetest` and paste its output into the suite.

## License

GPL version 2 or later. See [LICENSE](LICENSE). Changes are listed in
[CHANGELOG.md](CHANGELOG.md).
