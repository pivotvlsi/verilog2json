# verilog2json Architecture

## Overview

`verilog2json` is a Perl-based Verilog HDL parser that converts a single Verilog module into a JSON AST (Abstract Syntax Tree) with Sanskrit-language keys. It is designed for schematic drawing tools that consume the JSON output.

```
┌─────────────┐     ┌─────────────────┐     ┌─────────────┐
│  .v file     │────▶│  verilog2json.pl │────▶│  .json file  │
│  (input)     │     │  (entry point)   │     │  (output)    │
└─────────────┘     └─────────────────┘     └─────────────┘
                            │
                    ┌───────┴────────┐
                    │  Diagnostics   │────▶ stderr / .diag
                    └────────────────┘
```

**Usage:** `perl verilog2json.pl <file.v>`

**Output directory:** `sam_आन्तरिककुञ्जीमूल्यरूपम्/` (auto-created)

## Entry Point

[verilog2json.pl](verilog2json.pl) loads all modules, validates the input file argument, then calls:

1. `VerilogParser::parse_verilog($ARGV[0])` — parse the file
2. `Diagnostics::print_diagnostics()` — print any accumulated diagnostics
3. `JsonOutput::write_json()` — write the JSON output

## Module Architecture

All Perl modules live in [verilog2json_perl/](verilog2json_perl/).

### Core Pipeline

| Module | Responsibility |
|---|---|
| **VerilogParser.pm** | Top-level parser. Reads the file, strips comments and attributes in a sanitization pass, then dispatches each line to the appropriate handler based on keyword matching (`wire`/`reg`, `assign`, `always`, `initial`, `parameter`, module instantiation, etc.). Parses exactly one `module ... endmodule`. |
| **ModulePort.pm** | Handles all declarations: module ports (from the header port list and standalone `input`/`output`/`inout`), `wire`/`reg`/`logic`/`integer`/`real`/`time` interconnects, `parameter`/`localparam`, and module-header parameter lists (`#(...)`). Contains `convert_to_binary()` for literal evaluation. |
| **JsonOutput.pm** | Holds the global `%module_json` hash (the AST) and writes it to a JSON file. All other modules write directly into `%JsonOutput::module_json`. |
| **Diagnostics.pm** | Collects diagnostic messages (type, code, message, line number). Errors are fatal — `report_diagnostic("Error", ...)` prints all diagnostics and calls `die`. |

### Behavioral Block Handlers

| Module | Handles |
|---|---|
| **AlwaysBlock.pm** | `always`, `always_comb`, `always @(*)`, `always @(posedge/negedge ...)` blocks. Classifies as combinational (`कालाधीनम्: न`) or sequential (`कालाधीनम्: आम्`). |
| **AlwaysBlockIf.pm** | `if` branches inside `always` blocks |
| **AlwaysBlockElseIf.pm** | `else if` branches inside `always` blocks |
| **AlwaysBlockElseOnly.pm** | `else` (without if) inside `always` blocks |
| **InitialBlock.pm** | `initial begin...end` blocks |
| **InitialBlockIf.pm** | `if` branches inside `initial` blocks |
| **InitialBlockElseIf.pm** | `else if` branches inside `initial` blocks |
| **InitialBlockElseOnly.pm** | `else` (without if) inside `initial` blocks |

### Expression and Type Handling

| Module | Responsibility |
|---|---|
| **CheckExpr.pm** | Expression parser. Converts infix expressions to postfix (RPN) using the shunting-yard algorithm. Defines operator precedence and associativity tables for all Verilog operators. |
| **CombCkt.pm** | Handles continuous assignments (`assign` statements), including optional delays. Uses `CheckExpr` for RPN conversion. |
| **CheckType.pm** | Handles module/gate instantiations. Recognizes `<type_name> <instance_name> (...)` patterns and parses port connections (named and positional). |
| **SemanticChecker.pm** | Post-parse validation: checks LHS validity for assignments, validates unpacked array indexing, and enforces blocking vs. non-blocking assignment rules in sequential/combinational contexts. |

## Parsing Strategy

1. **File-level sanitization:** Comments (`//`, `/* */`) and attributes (`(* *)`) are stripped from the entire file before parsing begins.
2. **Line-by-line dispatch:** `VerilogParser` iterates lines sequentially, matching leading keywords via regex to dispatch to the correct handler.
3. **Multi-line accumulation:** Statements spanning multiple lines are accumulated until a `;` is found.
4. **One variable per line:** The parser requires exactly one declaration per line (no `wire a, b, c;`).
5. **Single module:** Only the first `module ... endmodule` is parsed.

## JSON Output Format

The output uses Sanskrit keys throughout. Key mappings:

| Sanskrit Key | English Meaning | Description |
|---|---|---|
| `प्रकारः` | type | Entity type (`घटकः`=module, `तारः`=wire, `प्राचलम्`=parameter, `सदाङ्गम्`=always, `आद्यारम्भाङ्गम्`=initial, `प्रतिरूपम्`=instance, `वाक्यम्`=statement, `तन्त्रम्`=system task) |
| `दिशा` | direction | Port direction (`प्रवेशः`=input, `निर्गमः`=output, `प्रवेशनिर्गमः`=inout) |
| `निश्चितवर्गः` | resolved type | `स्मृतिरहितम्`=wire (memoryless), `स्मृतिसम्पन्नम्`=reg/logic (memory) |
| `द्वारम्` | port | Whether it is a port (`सत्यम्`=true, `असत्यम्`=false) |
| `अवगाढता` | depth | Number of packed dimensions |
| `क्रमः` | order | Statement/port ordering (-1 for internal declarations) |
| `मूल्यम्` | value | Binary string value for literals |
| `चिह्नितम्` | signed | Signed flag (`सत्यम्`/`असत्यम्`) |
| `कालाधीनम्` | time-dependent | Sequential flag for always blocks (`आम्`=yes, `न`=no) |
| `संवेदनसूची` | sensitivity list | Always block sensitivity list |
| `वाक्यम्` | statement | Postfix (RPN) expression string |
| `रेखाङ्कः` | line number | Source line number |
| `सञ्चिकानाम` | filename | Source filename |

Expressions in the JSON are stored in **postfix (RPN)** notation (e.g., `a b & =` for `a & b`).

## Test Infrastructure

### Test Runner: [run_tests.pl](run_tests.pl)

- Discovers all `.v` files under [tests/](tests/) using `File::Find`
- Runs `perl verilog2json.pl <test.v>` on each
- Compares output against golden files:
  - **Success path:** generated `.json` vs golden `.json` (canonical JSON comparison)
  - **Error path:** generated `.diag` vs golden `.diag` (text comparison)
- Auto-bootstraps missing golden files on first run
- Supports filtering by test name via CLI arguments
- Exit code: 0 if all pass, 1 if any fail

### Test Organization

```
tests/
├── chapter_3/          # Lexical Conventions (IEEE Verilog LRM)
│   ├── section_3_1/
│   ├── section_3_5/
│   ├── section_3_8/
│   └── section_3_9/
├── chapter_4/          # Data Types
├── chapter_5/          # Expressions
├── chapter_6/          # Assignments
├── chapter_7/          # Gate/Module Instantiation
└── chapter_9/          # Behavioral Modeling
    └── section_9_1/
```

Each test is a `.v` file with a matching `.json` (expected output) or `.diag` (expected error) golden file.

## Data Flow

```
.v file
   │
   ▼
VerilogParser::parse_verilog()
   │
   ├─ Comment/attribute stripping (whole-file pass)
   │
   ├─ check_module() ──▶ ModulePort::get_ports() ──▶ port list + header params
   │
   ├─ Line dispatch loop:
   │   ├─ wire/reg/logic/...  ──▶ ModulePort::populate_interconnect()
   │   ├─ parameter/localparam ──▶ ModulePort::populate_parameter()
   │   ├─ input/output/inout  ──▶ ModulePort::populate_port_afterwards()
   │   ├─ assign              ──▶ CombCkt::check_assign() ──▶ CheckExpr (RPN)
   │   ├─ always              ──▶ AlwaysBlock::always_block() ──▶ If/ElseIf/Else handlers
   │   ├─ initial             ──▶ InitialBlock::initial_block() ──▶ If/ElseIf/Else handlers
   │   └─ <identifier>        ──▶ CheckType::check_type() (instantiation)
   │
   ▼
%JsonOutput::module_json  (global AST hash)
   │
   ▼
JsonOutput::write_json() ──▶ .json file
```

## Known Limitations

See [limitations.md](limitations.md) for the full list. Key constraints:

- Single module per file
- One declaration per line (no comma-separated lists)
- No `case`/`casex`/`casez`, loops, `fork`/`join`, or `wait`
- No UDPs, drive/charge strengths, or hierarchical identifiers
- No `**`, `<<<`, `>>>` operators
- No intra-assignment event controls or repeat event controls
- Sequential blocks enforce non-blocking only; combinational blocks enforce blocking only
