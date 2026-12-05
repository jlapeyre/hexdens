# Changelog

Entries before 0.28 were rebuilt from git history (some of it squashed from
older bzr and tarball versions) and from notes that used to be in the script
header. Dates are when the change was made, where known.

## 0.48 (2026-12-05)

Documentation only.

* The example plots in `example_images/` are regenerated with the current
  version (they were from 2018), and include examples 25-28.
* The README shows images made by the current version, and is updated.

## 0.47 (2026-12-05)

Saving and restoring.

* `save` writes every plot setting. Settings that only `.hexdens` or Perl can
  set (`$KeySepGray`, the `NumberPoly` formats, `$TickInterval`,
  `@MagicIntervals` and others) were not saved, so `load` did not restore
  them. Settings for the computer (viewer and ghostscript programs and their
  options) are not saved; they belong in `.hexdens`.
* `load` printed the font name.
* `set demo` and `set paramfile` are no longer settings (they are not offered
  by tab completion); `set` reports options that are not settings instead of
  ignoring them.
* The docs said `save.hexdens` is loaded when hexdens starts; it is not (that
  was switched off long ago). Use `load`.

## 0.46 (2026-12-05)

Tab completion (with Term::ReadLine::Gnu).

* `show` completes settings, not every command line option (it offered
  `version`, `poddoc`, `man` and a garbled `h|help|?`).
* `set infile`, `set outfile` and `read` complete file names.
* `set viewer` offers `auto` and the viewers that are installed.
* `unset` leaves out the `no` forms (`noaxis`), and the command list leaves
  out the aliases `h`, `?` and `!`.

## 0.45 (2026-12-05)

* Tick labels for very large or very small coordinates are written in
  scientific notation with one power of ten per axis (0, 0.5×10⁻⁶,
  1×10⁻⁶, ...), instead of 5e-07 or 2000000.
* The y label is moved left when wide tick labels would run into it.
* A key value that is nearly zero is shown as 0.00, not as -8.52×10⁻⁴.
* Remove unreachable code for manual ticks, and its four settings
  (`$XTickStart` and so on), which had no effect.

## 0.44 (2026-12-05)

* `-keylabels N` sets how many color bars in the key are labeled with their
  values, evenly spaced from bottom to top (default 9, as before; 0 for none).
  `-keylabelskip` still works; setting `keylabels` turns it off.

## 0.43 (2026-12-05)

Friendlier everyday use.

* Each plot reports the file it is written to (`Wrote data.dat.pdf`).
* A warning when the points do not lie on a lattice: the tiles then cover
  little of the plot, which came out as a page of specks.
* Settings for every directory are read from `~/.hexdens` (such as
  `$Viewer = 'zathura';`), before `.hexdens`, which can override them.
* `rdbu`: white is always zero, so data of one sign is shown in reds or in
  blues only. Data far from zero, which would look uniform, is warned about.
* Interactive help for `colormap`, `cmlo` and `read` was cut off after one
  line.

## 0.42 (2026-12-04)

viridis is the default color map, and viewer fixes.

* The default color map is now `viridis` (perceptually uniform, color-blind
  safe) instead of the rainbow `hue`. `-cmhue` or `-colormap hue` gives the old
  look.
* `-listcolormaps` (`listcolormaps` in interactive mode) lists the color maps.
* Examples (`ex N`, `-demo`) use the color map that is set, unless the example
  chooses its own. Example 25 now shows `hue`, and example 28 `plasma`.
* xpdf 4 showed an empty window: hexdens passed the file in the form xpdf 3
  used. It now uses xpdf 4's `openFile`, raises the window on each plot, and
  closes xpdf 4's sidebar in a new window.
* `-demo` shows the plots, as documented; it only wrote them. It also stops at
  the end of input.
* `-viewer` turns on `-display`, so `hexdens -viewer zathura data.dat` shows
  the plot.
* Interactive mode says how to get line editing and history when no readline
  module is installed (`perl-Term-ReadLine-Gnu` on Fedora).
* Clearer documentation of `-viewer`.

## 0.41 (2026-12-04)

Color-blind-safe color maps and a key label.

* `-colormap NAME` chooses the color map. New maps from matplotlib: `viridis`,
  `cividis` and `plasma` are perceptually uniform and readable with color
  blindness and in grayscale; `rdbu` is a diverging blue-white-red map. With
  `rdbu`, data of both signs gets a color range symmetric about zero, so white
  is zero. The default is still `hue`.
* `-keylabel 'TEXT'` labels the color key (for example with the quantity and its
  units).
* The key labels were wrong with the default settings: they showed the value
  for the square of each bar's position, so they were unevenly spaced (the
  middle of data from -a to a was labeled -a/2, not 0). Only `-usepower` plots
  were labeled correctly. Plots are otherwise unchanged.
* Examples 25-27 show viridis, cividis and rdbu.
* The documented default of `-cmlo` is fixed (0.2, not 0).

## 0.40 (2026-12-04)

Modern viewers, png and svg output, and friendlier input.

* Plots are shown with any viewer: `viewer` can be any program, and the default,
  `auto`, uses the first installed of xpdf, evince, okular, zathura, atril,
  qpdfview, xdg-open (open on macOS) and gv. Before, only xpdf and gv worked,
  and without them no plot was shown.
* `-png` (resolution set by `-dpi`, default 150) and `-svg` output.
* No more light seams between tiles in pdf viewers such as evince and okular,
  and in svg.
* Data files: a header line such as `x,y,z` is skipped (it was rejected as
  "single column data"); lines that are not data, such as ones with `nan`, are
  skipped with a warning (they were dropped silently); `-` reads the data from
  standard input, for use in a pipe.
* `-html` uses the desktop's browser (it always ran firefox); `gset`'s file
  chooser uses zenity, kdialog or macOS's; `-man` falls back to plain text
  where `man -l` is missing (macOS).
* `gset` failed for an option that had already been used.
* Remove unused PostScript procedures from the plot files.

## 0.39 (2026-12-04)

* `-pdfdoc` works again: it writes `hexdens.pdf` with pandoc and LaTeX, groff,
  or a headless chromium/chrome, whichever is installed, or the one named
  (`-pdfdoc groff`). It used pod2latex, which is no longer part of Perl.
* The `mark` option works and is documented: `set mark X Y [RADIUS]` draws a
  dot at data coordinates X, Y; `set mark delete N`, `set mark clear` and
  `show mark` manage them; `-mark 'X Y'` on the command line.
* Setting a string option a second time without quotes kept only its first
  word (`set title My second plot` gave the title `My`).
* Interactive `help` text is no longer wrapped twice (ragged lines).
* Options are processed in their intended priority order.
* Remove the code for `-hex`, which was broken and could not be used. Plot
  files lose three unused PostScript procedures; plots look the same.
* Fix the numbered list in the documentation.

## 0.38 (2026-12-04)

Code cleanup. Plots are unchanged.

* Test flags directly (`if ($DrawKey)`) instead of comparing them with TRUE
  and FALSE. Three numeric settings that were compared with TRUE or FALSE are
  now compared with 1 or 0.
* Remove outdated items from `TODO`, and note that `-pdfdoc` no longer works
  (it needs `pod2latex`, which is no longer part of Perl).

## 0.37 (2026-12-04)

Plots are unchanged.

* Explain the end test of the tick mark loop (it was marked "use < end or <=
  end ?"); it is correct, and a test now checks it.
* Fix a call to a function that does not exist (`array`) in the tick code,
  reached only when fewer than two ticks are computed.

## 0.36 (2026-12-04)

Code cleanup. Plots are unchanged.

* Remove about 110 lines of commented-out code: debugging prints, earlier
  versions of lines, and code switched off by commenting it out. The commit
  message ("Remove commented-out code") lists what each piece was.
* Remove `inv_scale_transform`, which was used only by commented-out code.

## 0.35 (2026-12-04)

Performance and idiomatic Perl. Plots are unchanged.

* The data file was read twice for each plot from the command line and for
  `replot`; now once. A 160,000-point plot takes 1.1 s instead of 1.6 s.
* `--help`, `-help` and `-?` print the help, like `-h`. They printed
  "Unknown option" and started interactive mode.
* Batch files are read, and temporary files removed, with Perl instead of
  `cat` and `rm`.
* Idiomatic Perl: range loops instead of C-style loops, calls without `&`,
  lexical filehandles. Remove seven functions that were never called.

## 0.34 (2026-12-04)

Settings are no longer changed by plotting. Example plots are unchanged.

* Shrinking an eps/pdf plot that is too big for the page no longer shrinks
  the `plotwidth` setting for the rest of the session.
* Reading grid data no longer sets `xsidelength` and `ysidelength` to 1 for
  later plots. Computed tile sizes are kept out of the settings.
* `xsidelength` and `ysidelength` default to `sidelength`. Before, with
  `noautolength` on square data the tiles had zero width.

## 0.33 (2026-12-04)

Viewer fixes. Example plots are unchanged.

* Switching the viewer from xpdf to gv killed hexdens (it sent gv's reload
  signal to itself).
* gv was started twice for each example; the old gv was told to reload when the
  plot file changed; the demo showed the wrong file name with gv.
* Without `holdview`, xpdf now opens a new window for each plot, as documented.
* Only the main process starts viewers, through one function, `show_plot`.
  The internal `-viewerpid` option is removed.
* Viewer tests use fake xpdf and gv programs.

## 0.32 (2026-12-04)

Less global state, and fixes for bugs it caused. Example plots are unchanged.

* A ps plot made after an eps or pdf plot in the same session kept the old
  bounding box and translation, and was shifted on the page.
* After the first plot in a session, every plot was written to the first
  plot's file name (e.g. `plot b.dat` after `plot a.dat` wrote `a.dat.ps`).
* Plotting two-column data turned off the key setting, so later plots had no key.
* Internal: the PostScript header, output file names and polygon/color
  procedure names are passed or computed instead of kept in 14 globals.
  Unused globals removed.

## 0.31 (2026-12-04)

* The output file suffix always matches the output format. With `-outfile`
  or `set outfile`, a `.ps`/`.eps`/`.pdf` suffix is replaced and any other
  name gets one appended. Before, `set eps` then `set outfile foo.pdf` wrote EPS
  into `foo.pdf`, and `set outfile foo` wrote `foo` with no suffix.

## 0.30 (2026-12-04)

Bug fixes. Plots from the examples are unchanged.

* Parameter files work again: `.hexdens`, `infilename.p` and `load`/`save.hexdens`
  were silently ignored, because `do FILE` no longer searches the current
  directory (perl 5.26) and ran the file in package `main`. Errors in a
  parameter file are now reported.
* Data files with leading whitespace on lines are read correctly. They were
  taken for grid data and no plot was written.
* Error messages for invalid option values are fixed ("must be a ." with a
  warning, or "must be a a ...").
* File::Which is used to find helper programs when installed; a typo meant it
  never was.
* Remove leftover debug output (`here is ...`) in batch mode.
* Remove unused code (`is_power_2_test`, an unfinished copy of the data line parser).

## 0.29 (2026-12-04)

New test suite. Plotting behavior is unchanged.

* Replace the old `-test`, which compared against files that were not in the
  repository and mostly failed, with a Test::More suite stored in the script after
  `__DATA__`. It has snapshots of all example plots, unit tests, command line and
  batch mode tests, and eps/pdf tests through ghostscript.
* `-generatetest` now prints new snapshot hashes for the suite.
* Known bugs are recorded as TODO tests.

## 0.28 (2026-12-04)

Repository cleanup. Plotting behavior is unchanged.

* Add a `LICENSE` file (GPL version 2; hexdens is GPL-2-or-later).
* Add this changelog.
* `-poddoc` and `clean.sh` now write `DOC.pod` (the doc was moved there from `README.pod` in 0.25).
* Ignore generated `.ps` and `.eps` files in git.
* Move old change notes and to-do items out of the script header into
  `CHANGELOG.md` and `TODO`.
* Remove abandoned commented-out code.
* Fix spelling and grammar in the documentation and comments.
* Expand the README.

## 0.27 (2018-09-10)

* Two-column data: lines of the form `x y` are read as `x y 1.0`.
* Hue, saturation and brightness can be set to 0.

## 0.26 (2018-09-10)

* Allow setting `cmlo` (ColorMapLo) to 0.
* Spelling fixes.

## 0.25 (2018-09-10)

* Move the full documentation to `DOC.pod`, and make the README shorter.
* Fix an empty output file name.
* Spelling fixes.

## 0.24 (2018-09-10)

* Add the `-poddoc` switch.
* Fix wrong output file name.
* Add `example_images/`.
* Remove trailing whitespace; update copyright.

## 0.22 (2014-06-16)

* Much better support for finding and using helper programs automatically.
  `File::Which` is loaded only if available.
* Error and warning improvements; many pod formatting fixes.
* Fix some bugs with viewing (bugs remain, especially with gv).
* Rename command `viewer` to `startviewer` (it clashed with the `viewer` variable).

## 0.21 (2014-06-15)

* Rename from `tridens` back to `hexdens`.
* Add `holdview` option: when set, the same viewer is used for each plot.
* Catch interrupt during the examples slideshow; allow going backwards in it.
* Fix formatting of some online help.
* Put the version in the EPS `%%Creator` line.
* Allow `quit` as well as `exit`, and `?` for `help`.
* Fix a bug preventing the pdf doc from building.
* Add `clean.sh`. Document more options.

## 0.19 (2011-05)

* Type checking of option values (float, int, string, ...).
* Filename completion in interactive mode; command completion built from option handlers.
* Interactive help extracted from the pod doc.
* Options to control ticks and frame; fix axis drawing.
* Fixes to batch mode and readline history.
* `latexrun` now requires escaped backslashes in LaTeX code.

## 0.18 (2011-05-06)

* Add `latexnumbers`: write numbers as LaTeX expressions for processing by
  another program, such as ipe.

## 0.17 (2011-05-04)

* Add `-nosameunits`.
* Tab completion.
* Fix switching between portrait and landscape.
* Set some fonts; strip trailing zeros in PostScript; use `x` instead of a dot in scientific notation.
* Correctly detect when the gv process is killed.
* Small bug fixes; improved docs.

## 0.16 (2010-02-25)

* Set ColorMapLo default to 0.2.
* Add `viewerscale`.

## 0.15 (2009-11)

* Large number of changes; the code doubles in size. Program renamed to `tridens`.
* Add `-square`, `-tri` and `-sidelength` options.
* Fix pdf output, `is_power_2`, pod complaints and other bugs.
* More refined calculation of superscript height.

## 0.10 (2003--2004)

* Compute the tile side length automatically from the data.
* Option to print numerical values in tiles.
* Clean up temporary ps file when writing eps or pdf.
* Verbose diagnostics (sum of data).

## 0.05 (2003-10-02)

* Grayscale or color.
* html doc option; title option.

## 0.01 (2003-09-26)

* First version.
