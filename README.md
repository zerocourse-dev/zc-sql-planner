# SQL Query Planner

A ZeroCourse project for Course 8.1: Database Systems.

## What You'll Build

A simplified SQL parser and query planner. Tokenize SQL strings, parse them into an AST (Abstract Syntax Tree), validate against a schema, and generate query execution plans that choose between sequential scan and index scan.

### Methods

| Method | Description |
|--------|-------------|
| `tokenize(sql)` | Split SQL string into typed tokens |
| `parse(tokens)` | Build AST from tokens |
| `validate(ast, schemas)` | Check AST against table schemas |
| `plan(ast, schema)` | Choose seq scan vs index scan |
| `estimate_cost(plan, schema)` | Cost model for plans |
| `explain(plan)` | Human-readable EXPLAIN output |

## Getting Started

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Run the tests (they will all fail initially):
   ```bash
   bundle exec rspec
   ```

3. Open `lib/sql_planner.rb` and implement each method.

## Tips

- Start with `tokenize` — split on whitespace, then handle operators and strings.
- `parse` is a recursive descent parser: expect SELECT, columns, FROM, table, then optional clauses.
- `plan` checks if any WHERE column has a matching index.
- Cost model: seq scan = row_count, index scan = log2(row_count) * 2.

## Running Tests

```bash
bundle exec rspec                        # Run all tests
bundle exec rspec --format doc           # Verbose output
bundle exec rspec spec/ -e "tokenize"    # Run only specific tests
```
