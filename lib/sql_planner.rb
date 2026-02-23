# frozen_string_literal: true

# SQL Query Planner
#
# A simplified SQL parser and query planner. Tokenize SQL strings, parse them
# into an AST (Abstract Syntax Tree), and generate query execution plans.
#
# Implement in order:
#   1. tokenize — split SQL into tokens
#   2. parse — build AST from tokens
#   3. validate — check AST against a schema
#   4. plan — choose between sequential scan and index scan
#   5. estimate_cost — cost model for plans
#   6. explain — human-readable plan description

class SqlPlanner
  # Token types. Provided for you — do not modify.
  Token = Struct.new(:type, :value, keyword_init: true)

  # AST node for a SELECT query. Provided for you — do not modify.
  SelectStatement = Struct.new(:columns, :table, :where, :order_by, :limit, keyword_init: true)

  # WHERE condition. Provided for you — do not modify.
  WhereClause = Struct.new(:column, :operator, :value, keyword_init: true)

  # ORDER BY clause. Provided for you — do not modify.
  OrderByClause = Struct.new(:column, :direction, keyword_init: true)

  # Query plan node. Provided for you — do not modify.
  QueryPlan = Struct.new(:type, :table, :index_name, :filter, :sort, :limit, :estimated_cost, keyword_init: true)

  # Table schema for planning. Provided for you — do not modify.
  TableSchema = Struct.new(:name, :columns, :indexes, :row_count, keyword_init: true)

  # Index definition. Provided for you — do not modify.
  IndexDef = Struct.new(:name, :column, keyword_init: true)

  # Tokenize a SQL string into an array of Tokens.
  # Handles keywords (SELECT, FROM, WHERE, ORDER, BY, LIMIT, AND, OR, ASC, DESC),
  # identifiers, numbers, strings (single-quoted), operators (=, !=, <, >, <=, >=),
  # and special characters (*, comma).
  #
  # @param sql [String] the SQL query string
  # @return [Array<Token>]
  #
  # Example:
  #   tokenize("SELECT name FROM users WHERE age > 21")
  #   #=> [Token(:keyword, "SELECT"), Token(:identifier, "name"), Token(:keyword, "FROM"), ...]
  def tokenize(sql)
    raise NotImplementedError, "Implement tokenize"
  end

  # Parse an array of tokens into a SelectStatement AST.
  # Supports: SELECT columns FROM table [WHERE conditions] [ORDER BY col [ASC|DESC]] [LIMIT n]
  #
  # @param tokens [Array<Token>] tokens from tokenize
  # @return [SelectStatement]
  # @raise [SyntaxError] if the query is malformed
  #
  # Example:
  #   tokens = tokenize("SELECT name, age FROM users WHERE age > 21 ORDER BY name LIMIT 10")
  #   parse(tokens)
  #   #=> SelectStatement(columns: ["name", "age"], table: "users", ...)
  def parse(tokens)
    raise NotImplementedError, "Implement parse"
  end

  # Validate an AST against a table schema.
  # Checks that the table exists, columns are valid, and WHERE columns exist.
  #
  # @param ast [SelectStatement] the parsed query
  # @param schemas [Hash<String, TableSchema>] table name -> schema
  # @return [Array<String>] list of validation errors (empty if valid)
  #
  # Example:
  #   validate(ast, {"users" => schema})  #=> []
  #   validate(bad_ast, {"users" => schema})  #=> ["Unknown column: foo"]
  def validate(ast, schemas)
    raise NotImplementedError, "Implement validate"
  end

  # Generate a query plan for a validated AST.
  # Chooses index scan when a WHERE clause matches an available index,
  # otherwise uses sequential scan.
  #
  # @param ast [SelectStatement] the parsed query
  # @param schema [TableSchema] the table schema
  # @return [QueryPlan]
  #
  # Example:
  #   plan(ast, schema)  #=> QueryPlan(type: :index_scan, index_name: "idx_age", ...)
  def plan(ast, schema)
    raise NotImplementedError, "Implement plan"
  end

  # Estimate the cost of a query plan.
  # Sequential scan: row_count * 1.0
  # Index scan: log2(row_count) * 2.0
  # Add sort cost if ORDER BY on non-indexed column: row_count * log2(row_count) * 0.5
  # Limit reduces cost proportionally.
  #
  # @param query_plan [QueryPlan] the plan to estimate
  # @param schema [TableSchema] the table schema
  # @return [Float] estimated cost
  def estimate_cost(query_plan, schema)
    raise NotImplementedError, "Implement estimate_cost"
  end

  # Generate a human-readable EXPLAIN output for a query plan.
  #
  # @param query_plan [QueryPlan] the plan to explain
  # @return [String]
  #
  # Example:
  #   "Seq Scan on users (cost=1000.0)\n  Filter: age > 21\n  Limit: 10"
  def explain(query_plan)
    raise NotImplementedError, "Implement explain"
  end
end
