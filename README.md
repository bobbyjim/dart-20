# DART 2.0

DART, the Data Analysis/Reformatter Tool, converts telephone-switch configuration data ("datafill") from release 1.6 of a media gateway controller (MGC) to release 2.0. It reads tables exported from the 1.6 Informix database and writes a text file that the 2.0 system can bulk import.

It was written in 2001, for Java 1.3 on Windows, to solve a real migration problem in the telecom industry. It is kept here as a historical project, but it still builds and runs. On Java 8, converting the `gps/` sample reproduces the output saved in October 2001, apart from the timestamp and blank lines.

## Background

An MGC is the part of a voice-over-IP phone network that controls calls. Its datafill describes the whole network: trunks, circuits, SS7 signalling, dial plans, routing, number portability, time zones, user accounts and more. Moving a site from release 1.6 to 2.0 meant carrying all of that across, but the two releases used different databases (Informix and Oracle) and different schemas. Re-entering it by hand was not realistic: the larger of the two sample conversions here read 110 tables and 506,728 rows.

The 2.0 schema was also still changing while DART was being written. Conversion rules compiled into Java would have been out of date almost as soon as they were built, so they were moved into scripts that could be edited and rerun straight away. That is why DART has its own small language, JAIL.

The repository shows how that went:

- **February to June 2001:** the Perl preprocessor is written and revised (see the history in [SCRIPT/DART20.PL](SCRIPT/DART20.PL)).
- **March 2001:** the [original user's guide](doc/Dart%2020%20User's%20Guide.html) describes an early design, with a Defaults Manager GUI and SQL and Oracle `.dmp` output. It was replaced by JAIL scripts that write bulk import files, and its code is not in this repository.
- **July 2001:** templates are tested against the 2.0 importer one at a time. The [test status page](doc/dart20test.html) tracks 100 2.0 applications, with notes such as "CODEC is G711" and "Do this before ISUP TG".
- **October 2001:** complete conversions run from start to finish. Their inputs, outputs and logs are in [gps/](gps/) and [btspain/](btspain/).

The result is 100 JAIL template files, plus the scripts that run them in order. They record, rule by rule, how one release's view of a phone network was translated into the next.

## How it works

```
Informix 1.6 database
   |  dbexport
   v
.sql + .unl files
   |  SCRIPT/DART20.PL             flattens the export into one text file
   v
TABLE file (e.g. gps/gps_db.txt)
   |  dart20.Dart + a conversion script + templates/*.jail
   v
2.0 bulk import file (e.g. gps/gps_db_20.out)
```

The mapping rules are in scripts, not in the Java code. Each 2.0 "application" (User Account, Local SSP, and so on) has its own template in [templates/](templates/), written in JAIL, a small Lisp-like language whose interpreter is in [JAIL/](JAIL/). Changing a rule means editing a template, with no recompiling.

## Building

You need **JDK 8 or older**. The source uses `enum` as a variable name, so it must be compiled with `-source 1.4`, which JDK 9 and later no longer accept.

On macOS or Linux, from the repository root:

```sh
mkdir -p build
javac -nowarn -source 1.4 -target 1.4 -encoding ISO-8859-1 -d build \
    interfaces/*.java FW/LOG/*.java FW/PARSER/*.java \
    UTIL/Variant.java UTIL/*Point*.java \
    FW/*.java JAIL/*.java Dart.java
```

`UTIL/ApplNameOrder.java` is left out on purpose: it depends on proprietary classes that are not in this repository. Nothing else uses it.

[MAKE.BAT](MAKE.BAT), [make.pl](make.pl) and [RUN.BAT](RUN.BAT) are the original Windows scripts, with 2001 paths hardcoded. The prebuilt `lib/dart20lib.jar` is slightly older than the source: it lacks the `warn` function that two templates use. Build from source instead.

## Running

```sh
java -cp build dart20.Dart <conversion-script>
```

- **Run it from the repository root.** Templates are always loaded from `./templates`.
- **DART deletes every `*.dart` file in the current directory** when it starts and finishes. It uses that extension for its temporary tables.
- The log is written next to the script, with the extension changed to `.log`. Check it for `WARNING` and `ERROR` lines.

## Example

This small conversion uses made-up data and three of the real templates. The files are in [examples/](examples/).

```sh
java -cp build dart20.Dart examples/mini_converter.txt
```

**The conversion script**, [examples/mini_converter.txt](examples/mini_converter.txt), names the output file, loads the data, and applies templates in order:

```lisp
(createBulkImportFile  examples/mini_db_20.out

   (read_dbexport examples/mini_db.txt)

   (apply User_Account.jail)
   (apply Treatment_Code_Configuration.jail)
   (apply Time_Zone_Configuration.jail)
)
```

**The input**, [examples/mini_db.txt](examples/mini_db.txt), is a series of tables with `|` after each field:

```
TABLE useraccountdata
operator|Night Shift Operator|LAB|t|
guest|Read-only Guest|LAB|f|
TABLE treatmentcode
011-US Busy|Busy Tone for US.|
013-US Vacant Treatment|Tone for vacant treatment.|
TABLE timezone
GMT+0:00|0|London - Greenwich Mean Time|
GMT+5:30|330|India|
GMT-6:00|-360|Central Time|
```

**One of the templates**, [templates/Time_Zone_Configuration.jail](templates/Time_Zone_Configuration.jail), reorders the columns and splits the offset in minutes into hours and minutes:

```lisp
(app "Time Zone Configuration" add null,null

(foreach $row (fetch timezone)
   (
      (build <Time Zone Configuration>
      (
        (q (index $row 2))
        (div (index $row 1) 60)
        (mod (index $row 1) 60)
        (build <Time Zone Name> ((q (index $row 0))))
      ))
   ))
)
```

**The output**, [examples/mini_db_20.out](examples/mini_db_20.out), with some blank lines removed:

```
<! File created on Thu Dec 17 08:33:51 CST 2026 >

@APP "User Account"
@OP  add
@CTX null,null

{ <User Account> true null null "operator" "Night Shift Operator" }
{ <User Account> false null null "guest" "Read-only Guest" }

@APP "Treatment Code Configuration"
@OP  add
@CTX null,null

{ <Treatment Code Configuration> "011-US Busy" "Busy Tone for US." }
{ <Treatment Code Configuration> "013-US Vacant Treatment" "Tone for vacant treatment." }

@APP "Time Zone Configuration"
@OP  add
@CTX null,null

{ <Time Zone Configuration> "London - Greenwich Mean Time" 0 0
   { <Time Zone Name> "GMT+0:00" } }
{ <Time Zone Configuration> "India" 5 30
   { <Time Zone Name> "GMT+5:30" } }
{ <Time Zone Configuration> "Central Time" -6 0
   { <Time Zone Name> "GMT-6:00" } }
```

`@APP` names the 2.0 application, `@OP` is the operation, and `@CTX` is the site and managed element the data belongs to. Each `{ <Name> ... }` is one record, and records can be nested.

### Writing your own

- **Template order matters.** For example, `SS7_Network_ID_Configuration.jail` defines `$NIDname`, which `Local_SSP.jail` and `Remote_SSP.jail` then use.
- **Put no blank lines or `#` comments in data files.** Either one makes DART silently ignore the rest of that file.
- Comments are fine in scripts and templates, on their own line, starting with `#`, `//` or `<!`.
- For a full conversion, see [gps/gps_converter.txt](gps/gps_converter.txt). It also loads a file of default values and [conversion_util.txt](conversion_util.txt). To run it on macOS or Linux, change the `gps\` paths to `gps/`.

## Preparing data from Informix

Run `dbexport` on the 1.6 database, copy [SCRIPT/DART20.PL](SCRIPT/DART20.PL) into the resulting `.exp` directory, and from there run:

```sh
perl DART20.PL < <database>.sql
```

This writes `<database>.txt`, replacing any existing copy. Along the way the script replaces numeric site and softswitch IDs with names, merges the service provider tables, and strips quotes.

## Relationship to jail-20

The [jail-20](https://github.com/bobbyjim/jail-20) repository also contains an interpreter called JAIL. **It is a different implementation, not another copy of the code in `JAIL/`.** The two share a name, a purpose and a Lisp-like style, but no source file is the same in both, and scripts written for one do not work in the other.

| | `JAIL/` in this repository | jail-20 |
|---|---|---|
| Java package | `dart20.jail` | `tag.util.jail` |
| Role | Embedded in DART, tied to its tables, log and output file | Standalone, general-purpose language |
| Written | First; compiled classes date from 2001-10-10 | Later; its User's Guide is dated 2002-03-15 |
| Variables | `$name`, or `#name` for static | `name` |
| Calling your own function | `(apply name (args))` | `(name args)` |
| Looping | `(foreach $x list (body))` | `(foreach x list body)`, or `(foreach list body)` with the item in `$_` |
| Printing | `print`, `println` | `pr` |
| Built-in functions | Found by class name: `foo` is class `jail_foo` | Registered by name in `Jail.java` |
| Found only here | `fetch`, `select`, `build`, `app`, `context`, `convertPointCode` and other conversion functions | Hashes, HTTP and TCP functions, remote evaluation |

**Which one is authoritative?** Each is authoritative for its own dialect:

- **For DART, use `JAIL/` in this repository.** The templates depend on it, and DART does not need jail-20 to build or run.
- **For JAIL as a language in its own right, use jail-20.** It came after DART and is the later design.

Do not copy files between them or try to keep them in sync. A fix in one has to be rewritten for the other, if it applies at all. Neither has version numbers, and both Git histories begin in 2026, long after the code was written.

## Repository layout

| Path | Contents |
|---|---|
| [Dart.java](Dart.java) | Main program |
| [JAIL/](JAIL/) | DART's JAIL interpreter, with one `jail_*.java` class per function |
| [FW/](FW/) | Table storage, input parser and logging |
| [interfaces/](interfaces/) | Java interfaces used by `FW/` |
| [UTIL/](UTIL/) | SS7 point code conversion |
| [templates/](templates/) | Conversion templates, about one per 2.0 application; `util_*.jail` files are shared helpers, and `CVS/Base/` holds seven earlier versions |
| [SCRIPT/](SCRIPT/) | Perl preprocessor for Informix exports |
| [examples/](examples/) | The small example above |
| [gps/](gps/), [btspain/](btspain/) | Complete conversions from 2001, with input, output and logs |
| [cli/](cli/) | Script that loads the `gps` data and opens an interactive JAIL prompt |
| `1_*.txt`, `2_*.txt`, `3_*.txt` | 2.0 import files for the GPS lab: hosts, managed elements, dial plans and protocols |
| [doc/](doc/) | Original notes, screenshots, test data and 2.0 schema examples |

The original user's guide describes the earlier design (see [Background](#background)), so follow this README instead.

License keys, passwords and a database login in the sample data have been replaced with `REMOVED`. DART never used their values.

## Known issues

- **ANSI point codes are converted with the ITU format.** `Local_SSP.jail` and `Remote_SSP.jail` pass the variant to `convertPointCode` with its quotation marks included (`"ANSI"`), so it does not match `ANSI`. For example, `1640961` becomes `1-64-1` instead of `25-10-1`. The 2001 sample output has the same problem.

## License

[MIT](LICENSE)
