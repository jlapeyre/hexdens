# Hexdens

Make density plots on a triangular lattice, tiled with hexagons, or on a square lattice.
Output is PostScript, EPS or PDF.

See the [documentation](DOC.pod) and other [examples](example_images/).

![polyborder](https://user-images.githubusercontent.com/1969884/45273978-73391080-b4b5-11e8-868b-e22869e0489f.png)

![squares](https://user-images.githubusercontent.com/1969884/45274883-aed5d980-b4b9-11e8-800a-d1c8daf680ac.png)

## Requirements

* Perl 5. `hexdens` is a single script; put it somewhere on your `PATH`.
* Ghostscript (`gs`) for EPS and PDF output.
* Optional: `xpdf` or `gv` to view plots, a Perl readline module (preferably
  Term::ReadLine::Gnu) for a nicer interactive mode, and `File::Which`.

See "REQUIREMENTS AND DEPENDENCIES" in the [documentation](DOC.pod) for details.

## Quick start

```sh
hexdens -demo            # show all the example plots
hexdens -tri data.dat    # write data.dat.pdf from lines of 'x y val'
hexdens -h               # list options
```

## Development

The documentation is POD in the script itself. After editing it, regenerate
`DOC.pod` with `hexdens -poddoc` (or `./clean.sh`, which also removes generated files).

The script has a built-in regression test: `hexdens -generatetest` writes reference
output to `tests/` using a known-good version, and `hexdens -test` compares
against it. The reference output is not yet in the repository.

## License

GPL version 2 or later. See [LICENSE](LICENSE). Changes are listed in [CHANGELOG.md](CHANGELOG.md).
