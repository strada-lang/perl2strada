# perl2strada

Converts Perl 5 programs and modules to [Strada](https://github.com/strada-lang).
Written in Strada.

The output is meant to be read and worked on: names, layout and comments stay
as they were in the Perl file. What cannot be converted gets a note with its
line number.

```perl
sub total {
    my ($self, %opt) = @_;
    my $sum = 0;
    $sum += $_->{price} * $_->{qty} for @{$self->{items}};   # net
    return $opt{tax} ? $sum * 1.2 : $sum;
}
```

becomes

```strada
func total($self, %opt) {
    my $sum = 0;
    $sum += $_->{price} * $_->{qty} for @{$self->{items}};   # net
    return $opt{tax} ? $sum * 1.2 : $sum;
}
```

## Build

```bash
make                    # needs `strada`; `make STRADA=/path/to/strada` for another one
make test               # needs perl and python3
make install            # PREFIX=/usr/local
```

It needs a Strada from 2026-12-29 or later. Older versions have bugs that
converted programs run into (`SUPER::new` called with a class name, for one).

## Use

```bash
perl2strada prog.pl                     # to standard output
perl2strada prog.pl -o prog.strada
perl2strada -r -d out prog.pl           # also its own modules, to out/lib
perl2strada -r -I lib -d out bin/prog.pl
cd out && strada -r prog.strada
```

`-c` puts the notes on top of the output, `-q` leaves them out. Exit status: 0
converted, 1 converted with notes, 2 a file could not be read or parsed.

`use lib` paths are relative to the current directory in Strada, so build the
result from its own directory.

### The package P5

Some of Perl's behaviour has no direct counterpart: messages that end in
`at FILE line N.`, `$@` after `eval`, `$?`, `@ARGV` read by `<>`, and so on.
Those become calls into `P5`, a module of Strada's standard library: a
converted program needs a Strada that has it (`lib/P5.strada`).

## CPAN modules: cpan2strada

    ./cpan2strada Text::Table::Tiny -d packages

downloads the distribution, converts it and the CPAN modules it needs, and
writes one [pacco](https://github.com/strada-lang/pacco-registry) package for
each. A module that Strada has itself is not converted; the packages use
Strada's. The original tests run in Perl and then converted, compiled and in
the VM, and `CONVERSION.md` in each package tells which pass and what needs a
look. Licence and author are kept.

- **The tests are programs from CPAN and run on this computer.** Use
  `--no-tests` for code you do not trust.
- **Modules written in C (XS)** are not converted. Their pure Perl version is
  taken when there is one (`Text::CSV_PP` for `Text::CSV_XS`); otherwise the
  functions written in C are stubs that throw and name the function.
- Expect work by hand. Modules that make functions while they run, evaluate
  strings as code or test for Perl's warnings pass few of their tests.

## What a note means

- **"... is not supported: this throws when it is reached"**: the place holds
  `P5::unsupported("...")`. The rest of the program works.
- **any other note**: the converted code runs, but look at that line.

Not supported:

- `eval` of a string that is put together while the program runs and is code.
  A text the converter can see becomes ordinary code, also with variables in it
  (`eval "sub $name { ... }"`, `eval "require $class"`, `eval "\$x $op \$y"`);
  a text that holds data (a number, a list, what `Data::Dumper` wrote) is read
  by `P5::eval_string`
- source filters, `format` / `write`
- symbol tables, most typeglob assignments (`*name = sub {...}` works), `tie`
  on file handles
- `(?{ code })` in patterns, `` $` `` and `$'`, setting `$;`
- `local` on a slice, `delete local`, `use bigint`, `threads`
- XS modules, Moose and Moo
- modules that neither Strada nor the program brings along: the `use` line
  stays, and compiling names the module

## Differences without a note

- `@_` holds copies: `$_[0] = ...` does not change the caller's variable.
- `&f;` passes a copy of `@_`: what `f` shifts off is still there afterwards
  (there is a warning when `f` does that).
- `rand` gives other numbers for the same `srand`, and hash order differs.
- A comparison that is false is `0` when it is stored and printed later (Perl:
  the empty string).
- `print` writes characters as UTF-8. Perl writes Latin-1 for characters up to
  255 unless the handle has a layer.
- Strada's modules stand in for Perl's modules of the same name. Each one lists
  its differences at the top of its file.

Test the result against the Perl program before relying on it.

## Layout

| File | |
|------|-|
| `lib/P2S/Parser.strada` | tokens and syntax tree, with white space and comments |
| `lib/P2S/Interp.strada` | strings and patterns with variables in them |
| `lib/P2S/Analyze.strada` | scopes, contexts, parameters |
| `lib/P2S/Gen.strada` | expressions and statements |
| `lib/P2S/Convert.strada` | files, packages, modules |
| `t/run.py` | converts, runs and compares with perl; takes files of your own |
