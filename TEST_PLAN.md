# verilog2json Test Plan

This document lists the missing test cases organized by IEEE Verilog LRM chapter. Each entry gives the test file path, a short description, and whether it's a positive test (expects `.json`) or negative test (expects `.diag`).

**Current coverage:** 91 tests | **Planned additions:** ~80 tests

---

## Chapter 3 — Lexical Conventions (14 existing)

### Section 3.1 — Comments
| # | File | Type | Description |
|---|---|---|---|
| 1 | `test_3_1_4.v` | positive | Nested `/* */` inside single-line `//` comment |
| 2 | `test_3_1_5.v` | negative | Unterminated block comment `/* ... EOF` |

### Section 3.5 — Attributes
| # | File | Type | Description |
|---|---|---|---|
| 3 | `test_3_5_5.v` | positive | Multi-line attribute `(* ... *)` spanning 3 lines, stripped cleanly |
| 4 | `test_3_5_6.v` | positive | Attribute on a port declaration — port still parsed |

### Section 3.7 — Numbers (new section)
| # | File | Type | Description |
|---|---|---|---|
| 5 | `test_3_7_1.v` | positive | Underscore in numeric literal `32'hDEAD_BEEF` |
| 6 | `test_3_7_2.v` | positive | `?` as Z in literal `4'b10?1` |
| 7 | `test_3_7_3.v` | positive | Unsized literal `'b1` (target-width padding) |
| 8 | `test_3_7_4.v` | positive | Negative signed literal `-8'sd5` (two's complement) |

---

## Chapter 4 — Data Types (18 existing)

### Section 4.2 — Nets
| # | File | Type | Description |
|---|---|---|---|
| 9 | `test_4_2_2.v` | negative | `wand` declaration — `ERR_UNSUPPORTED_NET` |
| 10 | `test_4_2_3.v` | negative | `wor` declaration — `ERR_UNSUPPORTED_NET` |
| 11 | `test_4_2_4.v` | negative | `tri` declaration — `ERR_UNSUPPORTED_NET` |
| 12 | `test_4_2_5.v` | negative | `supply0` declaration — `ERR_UNSUPPORTED_NET` |
| 13 | `test_4_2_6.v` | negative | `uwire` declaration — `ERR_UNSUPPORTED_NET` |

### Section 4.3 — Regs / Section 4.6–4.9 — Types
| # | File | Type | Description |
|---|---|---|---|
| 14 | `test_4_3_2.v` | positive | `logic` declaration with initial value |
| 15 | `test_4_6_2.v` | positive | `integer` with negative initial value |
| 16 | `test_4_7_2.v` | positive | `real` with floating-point initial value `3.14` |
| 17 | `test_4_8_2.v` | positive | `realtime` with initial value |
| 18 | `test_4_9_2.v` | positive | `time` with initial value |

### Section 4.10 — Parameters
| # | File | Type | Description |
|---|---|---|---|
| 19 | `test_4_10_5.v` | positive | `localparam` with hex value |
| 20 | `test_4_10_6.v` | positive | Module-header parameter list `#(parameter W=8, parameter V=2)` |
| 21 | `test_4_10_7.v` | positive | Parameter type inheritance in header `#(parameter [7:0] A=1, B=2)` |
| 22 | `test_4_10_8.v` | negative | Parameter without assigned value — `ERR_PARAM_NO_VALUE` |
| 23 | `test_4_10_9.v` | negative | Redeclaration of parameter — `ERR_REDECLARATION` |

### Section 4.11 — Arrays (new section)
| # | File | Type | Description |
|---|---|---|---|
| 24 | `test_4_11_1.v` | positive | 2D packed array `reg [7:0][3:0] data` |
| 25 | `test_4_11_2.v` | positive | Unpacked array `reg [7:0] mem [0:3]` |
| 26 | `test_4_11_3.v` | positive | Array with initial value `'{...}` literal |

### Section 4.12 — Signed declarations (new section)
| # | File | Type | Description |
|---|---|---|---|
| 27 | `test_4_12_1.v` | positive | `wire signed [7:0] s` |
| 28 | `test_4_12_2.v` | positive | `reg signed [15:0] r` |

---

## Chapter 5 — Expressions (25 existing)

### Section 5.1 — Operators
| # | File | Type | Description |
|---|---|---|---|
| 29 | `test_5_1_19.v` | negative | Power operator `**` — `ERR_UNSUPPORTED_OPERATOR` |
| 30 | `test_5_1_20.v` | negative | Arithmetic shift `<<<` — `ERR_UNSUPPORTED_OPERATOR` |
| 31 | `test_5_1_21.v` | negative | Arithmetic shift `>>>` — `ERR_UNSUPPORTED_OPERATOR` |
| 32 | `test_5_1_22.v` | positive | Case equality `===` and inequality `!==` |
| 33 | `test_5_1_23.v` | positive | All unary reduction operators `&a`, `|a`, `^a`, `~&a`, `~|a`, `~^a` |

### Section 5.4 — Concatenation and replication (new section)
| # | File | Type | Description |
|---|---|---|---|
| 34 | `test_5_4_1.v` | positive | Nested concatenation `{a, {b, c}}` |
| 35 | `test_5_4_2.v` | positive | Replication `{4{a}}` in assign |
| 36 | `test_5_4_3.v` | positive | Mixed replication and concatenation `{2{a}, b}` |

### Section 5.7 — System functions (new section)
| # | File | Type | Description |
|---|---|---|---|
| 37 | `test_5_7_1.v` | negative | `$signed()` in expression — diagnostic failure |
| 38 | `test_5_7_2.v` | negative | `$unsigned()` in expression — diagnostic failure |

---

## Chapter 6 — Assignments (6 existing)

### Section 6.1 — Continuous assignments
| # | File | Type | Description |
|---|---|---|---|
| 39 | `test_6_1_4.v` | positive | `assign` with `#10` delay |
| 40 | `test_6_1_5.v` | positive | `assign` with parenthesized delay `#(5)` |
| 41 | `test_6_1_6.v` | positive | Multiple `assign` statements in one module |
| 42 | `test_6_1_7.v` | positive | `assign` with bit-select on LHS `assign out[3] = in` |
| 43 | `test_6_1_8.v` | positive | `assign` with part-select on LHS `assign out[3:0] = in[3:0]` |

### Section 6.2 — Procedural assignments
| # | File | Type | Description |
|---|---|---|---|
| 44 | `test_6_2_4.v` | negative | Blocking `=` in sequential always — fatal |
| 45 | `test_6_2_5.v` | negative | Non-blocking `<=` in combinational always — fatal |
| 46 | `test_6_2_6.v` | positive | `+=` compound assignment in initial block |
| 47 | `test_6_2_7.v` | positive | `-=` compound assignment in initial block |

---

## Chapter 7 — Gate & Module Instantiation (4 existing)

### Section 7.1 — Gate primitives (major gap)
| # | File | Type | Description |
|---|---|---|---|
| 48 | `test_7_1_2_1.v` | positive | `and` gate: `and g1(out, a, b);` |
| 49 | `test_7_1_2_2.v` | positive | `or` gate: `or g1(out, a, b);` |
| 50 | `test_7_1_2_3.v` | positive | `not` gate: `not g1(out, a);` |
| 51 | `test_7_1_2_4.v` | positive | `buf` gate: `buf g1(out, a);` |
| 52 | `test_7_1_2_5.v` | positive | `xor` gate: `xor g1(out, a, b);` |
| 53 | `test_7_1_2_6.v` | positive | `nand` gate: `nand g1(out, a, b);` |
| 54 | `test_7_1_2_7.v` | positive | `nor` gate: `nor g1(out, a, b);` |
| 55 | `test_7_1_2_8.v` | positive | `xnor` gate: `xnor g1(out, a, b);` |
| 56 | `test_7_1_2_9.v` | positive | `bufif0` tri-state: `bufif0 g1(out, in, ctrl);` |
| 57 | `test_7_1_2_10.v` | positive | `bufif1` tri-state: `bufif1 g1(out, in, ctrl);` |
| 58 | `test_7_1_2_11.v` | positive | `notif0`: `notif0 g1(out, in, ctrl);` |
| 59 | `test_7_1_2_12.v` | positive | `notif1`: `notif1 g1(out, in, ctrl);` |

### Section 7.1 — Module instantiation
| # | File | Type | Description |
|---|---|---|---|
| 60 | `test_7_1_3_1.v` | positive | Named port connections `.port(signal)` |
| 61 | `test_7_1_3_2.v` | positive | Positional port connections |
| 62 | `test_7_1_3_3.v` | positive | Unconnected port `.port()` |
| 63 | `test_7_1_3_4.v` | positive | Concatenation in port connection `.data({a, b})` |
| 64 | `test_7_1_3_5.v` | positive | Literal in port connection `.en(1'b1)` |
| 65 | `test_7_1_3_6.v` | positive | Array slice in port connection `.data(bus[3:0])` |
| 66 | `test_7_1_3_7.v` | positive | Parameterized instantiation `mod #(.W(8)) u1(...)` |

### Section 7.1 — Negative instantiation tests
| # | File | Type | Description |
|---|---|---|---|
| 67 | `test_7_1_4_1.v` | negative | Expression in port connection `.clk(a & b)` — `ERR_FATAL` |
| 68 | `test_7_1_4_2.v` | negative | Instance delay `and #(10) g1(...)` — unsupported |
| 69 | `test_7_1_4_3.v` | negative | Instance array range `mod u1 [3:0] (...)` — unsupported |

---

## Chapter 8 — User-Defined Primitives (0 existing)

| # | File | Type | Description |
|---|---|---|---|
| 70 | `test_8_1_1.v` | negative | Combinational UDP `primitive ... endprimitive` — parse crash |
| 71 | `test_8_1_2.v` | negative | Sequential UDP with state table — parse crash |

---

## Chapter 9 — Behavioral Modeling (22 existing)

### Section 9.1 — Procedural blocks
| # | File | Type | Description |
|---|---|---|---|
| 72 | `test_9_1_23.v` | positive | Empty `initial begin end` (no statements) |
| 73 | `test_9_1_24.v` | positive | `always_comb` keyword (not `always @*`) |
| 74 | `test_9_1_25.v` | positive | Deeply nested if/else if/else (3 levels) |
| 75 | `test_9_1_26.v` | positive | Multiple `always` blocks: one sequential + one combinational |
| 76 | `test_9_1_27.v` | positive | Multi-signal sensitivity `always @(posedge clk or negedge rst)` |

### Section 9.2 — Unsupported constructs (negative tests)
| # | File | Type | Description |
|---|---|---|---|
| 77 | `test_9_2_1.v` | negative | `case` statement — unsupported |
| 78 | `test_9_2_2.v` | negative | `casex` statement — unsupported |
| 79 | `test_9_2_3.v` | negative | `casez` statement — unsupported |
| 80 | `test_9_2_4.v` | negative | `for` loop — unsupported |
| 81 | `test_9_2_5.v` | negative | `while` loop — unsupported |
| 82 | `test_9_2_6.v` | negative | `forever` loop — unsupported |
| 83 | `test_9_2_7.v` | negative | `repeat` loop — unsupported |
| 84 | `test_9_2_8.v` | negative | `fork`/`join` — unsupported |
| 85 | `test_9_2_9.v` | negative | `wait` statement — unsupported |
| 86 | `test_9_2_10.v` | negative | Named event trigger `-> ev` — unsupported |
| 87 | `test_9_2_11.v` | negative | Intra-assignment event `a = @(posedge clk) b` — unsupported |
| 88 | `test_9_2_12.v` | negative | `assign`/`deassign` inside procedural — unsupported |
| 89 | `test_9_2_13.v` | negative | `force`/`release` inside procedural — unsupported |

---

## Edge Cases & Misc (new directory: `tests/edge_cases/`)

| # | File | Type | Description |
|---|---|---|---|
| 90 | `test_edge_1.v` | positive | Empty module — `module empty; endmodule` |
| 91 | `test_edge_2.v` | positive | Module with ports declared in header but no body logic |
| 92 | `test_edge_3.v` | positive | Wide bus `wire [127:0] wide` |
| 93 | `test_edge_4.v` | positive | Port ordering preserved across 10+ ports |
| 94 | `test_edge_5.v` | negative | Missing `endmodule` — error |
| 95 | `test_edge_6.v` | negative | Redeclaration of a wire — `ERR_REDECLARATION` |
| 96 | `test_edge_7.v` | negative | Undeclared port in body — `ERR_UNDECLARED_PORT` |
| 97 | `test_edge_8.v` | negative | Empty file — error |

---

## Design + Testbench Pairs (2 existing)

| # | Design File | TB File | Description |
|---|---|---|---|
| 98 | `and_gate.v` | `and_gate_tb.v` | Simple AND gate with testbench |
| 99 | `full_adder.v` | `full_adder_tb.v` | Full adder with carry, TB drives all input combos |
| 100 | `dff.v` | `dff_tb.v` | D flip-flop (posedge clk), TB with clock + stimulus |
| 101 | `mux4to1.v` | `mux4to1_tb.v` | 4:1 mux using ternary, TB tests all sel values |
| 102 | `counter.v` | `counter_tb.v` | Simple up-counter with reset, TB verifies count sequence |

---

## Summary

| Chapter | Existing | Planned | Total |
|---|---|---|---|
| Ch 3 — Lexical | 14 | 8 | 22 |
| Ch 4 — Data Types | 18 | 14 | 32 |
| Ch 5 — Expressions | 25 | 10 | 35 |
| Ch 6 — Assignments | 6 | 9 | 15 |
| Ch 7 — Instantiation | 4 | 22 | 26 |
| Ch 8 — UDPs | 0 | 2 | 2 |
| Ch 9 — Behavioral | 22 | 18 | 40 |
| Edge Cases | 0 | 8 | 8 |
| Design + TB | 2 | 10 | 12 |
| **Total** | **91** | **~101** | **~192** |

## Priority Order

1. **Chapter 7 gate primitives** — biggest functional gap, 12 gates with zero coverage
2. **Chapter 9 negative tests** — 13 unsupported constructs with no rejection tests
3. **Chapter 4 unsupported net types** — 5 negative tests for `wand`/`wor`/`tri`/`supply0`/`uwire`
4. **Chapter 6 assignment edge cases** — blocking/non-blocking enforcement
5. **Edge cases** — empty module, wide buses, redeclarations
6. **Design + TB pairs** — practical multi-module examples
7. **Remaining positive tests** — filling gaps in chapters 3, 4, 5
