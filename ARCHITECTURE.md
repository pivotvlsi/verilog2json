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
| **ModulePort.pm** | Handles all declarations: module ports (from the header port list—including multi-line headers—and standalone `input`/`output`/`inout`), `wire`/`reg`/`logic`/`integer`/`real`/`realtime`/`time` interconnects, `parameter`/`localparam`, and module-header parameter lists (`#(...)`). Preserves the signed flag (`चिह्नितम्`: `सत्यम्`) for `signed`, `integer`, `real`, and `realtime` declarations. Contains `convert_to_binary()` for literal evaluation. |
| **JsonOutput.pm** | Holds the global `%module_json` hash (the AST) and writes it to a JSON file. All other modules write directly into `%JsonOutput::module_json`. |
| **Diagnostics.pm** | Collects diagnostic messages (type, code, message, line number). Errors are fatal — `report_diagnostic("Error", ...)` prints all diagnostics and calls `die`. |

### Behavioral Block Handlers

| Module | Handles |
|---|---|
| **AlwaysBlock.pm** | `always`, `always_comb`, `always @(*)`, `always @(posedge/negedge ...)` blocks. Classifies as combinational (`कालाधीनम्: न`) or sequential (`कालाधीनम्: आम्`). |
| **AlwaysBlockIf.pm** | `if` branches inside `always` blocks; handles `end else` / `end else if` chaining via `$pending_line` handoff |
| **AlwaysBlockElseIf.pm** | `else if` branches inside `always` blocks (with `SemanticChecker` LHS validation) |
| **AlwaysBlockElseOnly.pm** | `else` (without if) inside `always` blocks (with `SemanticChecker` LHS validation) |
| **InitialBlock.pm** | `initial begin...end` blocks |
| **InitialBlockIf.pm** | `if` branches inside `initial` blocks; handles `end else` / `end else if` chaining via `$pending_line` handoff |
| **InitialBlockElseIf.pm** | `else if` branches inside `initial` blocks (with `SemanticChecker` LHS validation) |
| **InitialBlockElseOnly.pm** | `else` (without if) inside `initial` blocks |

### Expression and Type Handling

| Module | Responsibility |
|---|---|
| **CheckExpr.pm** | Expression parser. Converts infix expressions to postfix (RPN) using the shunting-yard algorithm. Defines operator precedence and associativity tables for all Verilog operators, supports `?` wildcard literals (e.g., `4'b10?1`), and lowers ternary `?:` expressions (`split_ternary`, `emit_ternary_if_else`, `emit_procedural_assignment`) into `if`/`else if`/`else` AST nodes. |
| **CombCkt.pm** | Handles continuous assignments (`assign` statements), including optional delays. Uses `CheckExpr` for RPN conversion, and lowers `assign` statements containing ternary `?:` into combinational `सदाङ्गम्` (`always`) blocks with `if`/`else if`/`else` branches. |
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
| `प्रकारः` | type | Entity type (`घटकः`=module, `तारः`=wire, `प्राचलम्`=parameter, `सदाङ्गम्`=always, `आद्यारम्भाङ्गम्`=initial, `यद्यङ्गम्`=if, `अन्यथायद्यङ्गम्`=else if, `अन्यथाऽङ्गम्`=else, `प्रतिरूपम्`=instance, `वाक्यम्`=statement, `तन्त्रम्`=system task) |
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

Expressions in the JSON are stored in **postfix (RPN)** notation (e.g., `a b & =` for `a & b`). Ternary `?:` expressions (including nested chains) are lowered directly into `यद्यङ्गम्` (`if`), `अन्यथायद्यङ्गम्` (`else if`), and `अन्यथाऽङ्गम्` (`else`) nodes.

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

The regression suite contains 249 tests organized by IEEE Verilog LRM chapter plus end-to-end design + testbench pairs:

```
tests/
├── chapter_3/              # Lexical Conventions (sections 3.1, 3.5, 3.7, 3.8, 3.9, 3.10)
├── chapter_4/              # Data Types (sections 4.2, 4.3, 4.6–4.12)
├── chapter_5/              # Expressions (sections 5.1, 5.4–5.7)
├── chapter_6/              # Assignments (sections 6.1, 6.2)
├── chapter_7/              # Gate/Module Instantiation (sections 7.1–7.4)
├── chapter_8/              # Gate-Level Modeling (section 8.1)
├── chapter_9/              # Behavioral Modeling (sections 9.1, 9.2, 9.3)
└── chapter_design_and_tb/  # Design + Testbench pairs
    ├── and_gate_tb/
    ├── counter_tb/
    ├── dff_tb/
    ├── full_adder_tb/
    ├── mux2to1_tb/
    └── mux4to1_tb/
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
   │   ├─ assign              ──▶ CombCkt::check_assign() ──▶ CheckExpr (RPN / ternary→if-else)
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
