# Custom Database Management System (Python)

A learning-oriented database engine implemented in Python, extending an original **relational algebra interpreter** into a system with page-based storage, buffer management, SQL parsing, physical query execution, and cost-based optimization.

The project is designed to explore database internals rather than replace a production DBMS. Core implementation uses the Python standard library; optional plotting scripts use Matplotlib.

## Features

- **Storage engine:** slotted pages, heap-file records, a disk manager, and a persistent table catalog.
- **Buffer pool:** shared page cache with LRU and CLOCK replacement policy experiments.
- **Query execution:** sequential scan, filter, projection, limit, external sort, joins (block nested-loop, sort-merge, Grace hash), grouping, and set operations.
- **SQL frontend:** tokenize, parse, validate, compile, and execute a supported SQL subset; the command-line engine also provides an interactive prompt.
- **Query optimization:** logical rewrites, histogram/cardinality estimates, physical plan selection, and EXPLAIN / EXPLAIN ANALYZE instrumentation.
- **Relational algebra:** a hand-written lexer and recursive-descent parser for operators including select, project, rename, set operations, Cartesian product, and join.
- **Testing and benchmarking:** 98 Python `unittest` cases and reproducible experiment scripts, with accompanying design and results reports.

## Requirements

- Python 3 (no third-party package needed for core engine and tests).
- Optional: `matplotlib` for generating benchmark charts.

Commands below assume you are in the repository root. On Windows, use `python`; on macOS/Linux, `python3` may be needed.

## Quick start

### 1. Run tests

```bash
python -m unittest discover -s tests -v
```

The provided test suite contains **98 tests** (verified during preparation of this public-release archive).

### 2. Run the SQL engine demonstration

The first command creates demo tables and runs a query. Use the same database directory for the second command, which checks statistics and an optimized execution plan.

```bash
python engine.py --db demo_db --frames 4 --file sql_pipeline_demo.sql
python engine.py --db demo_db --frames 4 --file DEMO_CHECK.sql
```

Use a *new* directory (for example, `demo_db_2`) if repeating the initial creation script. Generated `*.db` files are ignored by Git.

To open the SQL prompt instead:

```bash
python engine.py --db demo_db
```

End statements with `;`; enter `.quit` to leave the prompt. To view CLI options, run `python engine.py --help`.

### 3. Try the original relational algebra interpreter

```bash
python ra.py --tree "A union B minus C"
python ra.py --data data.ra --stats 'project[Name](select[Age>30](Employees))'
```

The first command only parses and displays a tree. For the second command, create `data.ra` as described in the original relational algebra examples and [`GRAMMAR.md`](GRAMMAR.md).

## Project structure

| Files / folders | Purpose |
| --- | --- |
| `slotted_page.py`, `heap_file.py`, `disk_manager.py`, `catalog.py` | Page-based storage and named tables |
| `buffer_pool.py` | Page cache and replacement policies |
| `sql_parser.py`, `sql_compiler.py`, `sql_frontend.py` | SQL parsing, compilation, and CLI tools |
| `executor.py`, `joins.py`, `external_sort.py` | Physical query operators |
| `optimizer.py`, `optimizer_rewrite.py`, `optimizer_stats.py` | Query optimization and estimates |
| `engine.py` | Integrated database engine CLI |
| `ra_*.py` | Relational algebra parser, data handling, and evaluator |
| `tests/` | Unit and integration tests |
| `measure_*.py`, `benchmark.py`, `m4_results/` | Performance experiments and recorded results |

## Documentation and performance evidence

- [`ARCHITECTURE.md`](ARCHITECTURE.md): architecture, subsystem boundaries, and design tradeoffs.
- [`START_HERE_FINAL.md`](START_HERE_FINAL.md): detailed integrated demo commands and PostgreSQL comparison workflow.
- [`GRAMMAR_SQL.md`](GRAMMAR_SQL.md) and [`GRAMMAR.md`](GRAMMAR.md): supported language syntax.
- `DESIGN_M1.md` through `DESIGN_M4.md`: design details across storage, execution, SQL compilation, and optimization milestones.
- `REPORT_M1.md` through `REPORT_M4.md` (where applicable): recorded measurements and discussion.
- [`REPORT.md`](REPORT.md): relational algebra benchmarks, including sizes from 1,000 to 64,000 tuples.

**Benchmark results are environment- and workload-specific.** Refer to the reports for actual settings and results; no general speedup is claimed in this README.

## Notes and limitations

- This is an educational implementation, not a production database. Do not use it to store important data.
- The supported SQL subset and known limitations are documented in [`GRAMMAR_SQL.md`](GRAMMAR_SQL.md) and the design reports.
- Some demo scripts create local database files; these files are excluded from the repository.
- Generated measurement files and charts are retained where they help reproduce or explain the experiments.

## Attribution and usage

Developed as a computer science database systems project. If using this code for learning, follow your institution's academic integrity rules and do not submit another person's work as your own.
