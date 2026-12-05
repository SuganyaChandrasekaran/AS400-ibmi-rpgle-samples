# IBM i (AS/400) RPGLE Practice Programs

A collection of **free-format ILE RPG (RPGLE)** programs that I wrote and tested while learning IBM i development. Each program focuses on one concept and includes comments explaining the idea, so the repository doubles as a set of study notes.


## What is covered

| Topic | Program | What it demonstrates |
|---|---|---|
| **Variables** | `variables1.rpgle` | Constants (`dcl-c`), standalone variables (`dcl-s`), character, varying, packed, zoned and integer types, `inz`, `snd-msg` with `%target`, a tax calculation |
| | `variables2.rpgle` | Price and tax calculation with zoned decimals and a varying-length name |
| **Logic** | `indicat1.rpgle` | The `ind` (indicator) type, `if / elseif / else`, `select / when / other` |
| **Loops** | `loops1.rpgle` | `for` (including `by` and `downto`), `iter`, `dow` and `dou` loops |
| | `loops2.rpgle` | Exiting early with `leave` in `for` and `dow` loops, manual counters |
| **Arrays and data structures** | `arrays1.rpgle` | Fixed arrays with `dim`, `inz`, `%elem`, `clear` vs `reset`, qualified data structures, arrays of data structures, a search loop |
| | `arrays2.rpgle` | Auto-growing arrays (`dim(*auto)`), `*next`, `for-each`, changing the active size with `%elem` |
| | `lists1.rpgle` | `%list`, `for-each`, `in %list`, `select` with `when-in` / `when-is`, `%range` |
| | `lookup1.rpgle` | `%lookup`, `sorta` (ascending and descending), nested data structures, searching and sorting subfields |
| **Parameters** | `params1.rpgle` | Program interface (`dcl-pi`), `const`, `options(*nopass)`, `%passed`. This is the *called* program, so it expects parameters from a caller |
| | `params2.rpgle` | The *calling* program: uses a prototype (`dcl-pr ... extpgm`) to call `PARAMS1` with and without the optional parameter. **Run this one.** |
| **Procedures** | `proced1.rpgle` | Procedures that take parameters and return values, local variables, `%editc`, procedures vs subroutines |
| **Error handling** | `errors1.rpgle` | `monitor / on-error / endmon` with specific status codes (division by zero, array index) |
| | `errors2.rpgle` | `monitor / on-excp` with CL messages, running a CL command (`CHKOBJ`) through `QCMDEXC` |
| | `errors3.rpgle` | Raising an escape message with `snd-msg *escape` in a procedure and handling it in the caller |
| | `errors4.rpgle` | Two scenarios in one program: division by zero and array out of bounds |
| **Embedded SQL** | `customer1.sqlrpgle` | A `SELECT INTO` query from a DB2 for i table, `SQLCODE` checking |

## Skills demonstrated

- Free-format RPGLE (`**free`) with `ctl-opt main(...)` style programs
- Data types, constants, indicators, arrays, data structures and lists
- Modular design with procedures, prototypes and parameters
- Error handling with `monitor`, `on-error` and `on-excp`
- Embedded SQL and basic DB2 for i access
- Developing and debugging on IBM i with VS Code (Code for IBM i), PDM-free workflow
- Comparing IBM i concepts with z/OS (RPG vs COBOL, CL vs JCL, libraries vs datasets)

## How to build and run

1. Connect VS Code to your IBM i system with the **Code for IBM i** extension.
2. Upload or open the `samples/` folder in the IFS (for example `/home/<your-user>/samples`).
3. Compile a program with the extension's *Run Action* (Ctrl+E), or from a command line:
   ```
   CRTBNDRPG PGM(<your-library>/HELLO) SRCSTMF('/home/<your-user>/samples/variables2.rpgle')
   ```
   For the embedded SQL program, use `CRTSQLRPGI` instead of `CRTBNDRPG`.
4. Run it with `CALL <your-library>/<program>` and read the messages in the terminal.

Some programs use hard-coded library names (for example `params2.rpgle` and `customer1.sqlrpgle`). Change them to your own library before compiling.

### Note on `params1` and `params2`
`PARAMS1` is a called program that requires a customer-name parameter, so running it on its own will fail. Compile **both** programs, then run **`PARAMS2`**, which calls `PARAMS1` once with only the name and once with the name and age.

### Setup for `customer1.sqlrpgle`
The program reads from a DB2 for i table named `MyCustomers`. Create and load it first by running [`sql/MyCustomers.sql`](sql/MyCustomers.sql). In VS Code with Code for IBM i, open the file and use **Run SQL Statement(s)**. You can also run it from `STRSQL` or with `RUNSQLSTM`. Change the library name `SUGANIBMI1` to your own library first.

The table has a customer number (primary key), a name and a balance, and the script loads three sample customers.

## Repository layout

```
.
├── README.md
├── sql/
│   └── MyCustomers.sql        (table setup for customer1.sqlrpgle)
└── samples/
    ├── variables1.rpgle   variables2.rpgle   indicat1.rpgle
    ├── loops1.rpgle       loops2.rpgle
    ├── arrays1.rpgle      arrays2.rpgle      lists1.rpgle     lookup1.rpgle
    ├── params1.rpgle      params2.rpgle
    ├── proced1.rpgle
    ├── errors1.rpgle      errors2.rpgle      errors3.rpgle    errors4.rpgle
    └── customer1.sqlrpgle
```
