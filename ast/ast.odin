package ast

import "../token"
import "core:strings"

Node :: union {
	^Statement,
	^Expression,
	^Program,
}

Statement :: union {
	^LetStatement,
	^ReturnStatement,
	^ExpressionStatement,
	^BlockStatement,
}

Expression :: union {
	^Identifier,
	^IntegerLiteral,
	^PrefixExpression,
	^InfixExpression,
	^Boolean,
	^IfExpression,
	^FunctionLiteral,
	^CallExpression,
	^StringLiteral,
	^ArrayLiteral,
	^IndexExpression,
	^HashLiteral,
	^MacroLiteral,
}

Program :: struct {
	statements: [dynamic]Statement,
}

LetStatement :: struct {
	token: token.Token,
	name:  ^Identifier,
	value: Expression,
}

Identifier :: struct {
	token: token.Token,
	value: string,
}

ReturnStatement :: struct {
	token:        token.Token, // `return` token
	return_value: Expression,
}

ExpressionStatement :: struct {
	token:      token.Token,
	expression: Expression,
}

IntegerLiteral :: struct {
	token: token.Token,
	value: i64,
}

PrefixExpression :: struct {
	token:    token.Token,
	operator: string,
	right:    Expression,
}

InfixExpression :: struct {
	token:    token.Token,
	operator: string,
	left:     Expression,
	right:    Expression,
}

Boolean :: struct {
	token: token.Token,
	value: bool,
}

IfExpression :: struct {
	token:       token.Token,
	condition:   Expression,
	consequence: ^BlockStatement,
	alternative: ^BlockStatement,
}

BlockStatement :: struct {
	token:      token.Token,
	statements: [dynamic]Statement,
}

FunctionLiteral :: struct {
	token:      token.Token,
	parameters: [dynamic]^Identifier,
	body:       ^BlockStatement,
}

CallExpression :: struct {
	token:     token.Token, // the `(` token
	function:  Expression, // Identifier or FunctionLiteral
	arguments: [dynamic]Expression,
}

StringLiteral :: struct {
	token: token.Token,
	value: string,
}

ArrayLiteral :: struct {
	token:    token.Token,
	elements: [dynamic]Expression,
}

IndexExpression :: struct {
	token: token.Token,
	left:  Expression,
	index: Expression,
}

HashPair :: struct {
	key:   Expression,
	value: Expression,
}

HashLiteral :: struct {
	token: token.Token,
	pairs: [dynamic]HashPair,
}

MacroLiteral :: struct {
	token:      token.Token,
	parameters: [dynamic]^Identifier,
	body:       ^BlockStatement,
}

token_literal :: proc {
	node_token_literal,
	statement_token_literal,
	expression_token_literal,
	program_token_literal,
}

node_token_literal :: proc(node: Node) -> string {
	switch n in node {
	case ^Statement:
		return token_literal(n^)
	case ^Expression:
		return token_literal(n^)
	case ^Program:
		return token_literal(n)
	}

	return ""
}

statement_token_literal :: proc(stmt: Statement) -> string {
	switch s in stmt {
	case ^LetStatement:
		return s.token.literal
	case ^ReturnStatement:
		return s.token.literal
	case ^ExpressionStatement:
		return s.token.literal
	case ^BlockStatement:
		return s.token.literal
	}

	return ""
}

expression_token_literal :: proc(expr: Expression) -> string {
	switch e in expr {
	case ^ArrayLiteral:
		return e.token.literal
	case ^Boolean:
		return e.token.literal
	case ^CallExpression:
		return e.token.literal
	case ^FunctionLiteral:
		return e.token.literal
	case ^HashLiteral:
		return e.token.literal
	case ^Identifier:
		return e.token.literal
	case ^IfExpression:
		return e.token.literal
	case ^IndexExpression:
		return e.token.literal
	case ^IntegerLiteral:
		return e.token.literal
	case ^MacroLiteral:
		return e.token.literal
	case ^StringLiteral:
		return e.token.literal
	case ^PrefixExpression:
		return e.token.literal
	case ^InfixExpression:
		return e.token.literal
	}
	return ""
}

program_token_literal :: proc(program: ^Program) -> string {
	if len(program.statements) > 0 {
		return token_literal(program.statements[0])
	}
	return ""
}

to_string :: proc {
	node_to_string,
	statement_to_string,
	expression_to_string,
	program_to_string,
}

node_to_string :: proc(node: Node, allocator := context.allocator) -> string {
	return ""
}

statement_to_string :: proc(stmt: Statement, allocator := context.allocator) -> string {
	return ""
}

expression_to_string :: proc(expr: Expression, allocator := context.allocator) -> string {
	return ""
}

program_to_string :: proc(prgm: ^Program, allocator := context.allocator) -> string {
	context.allocator = allocator

	builder := strings.builder_make()
	defer strings.builder_destroy(&builder)

	for stmt in prgm.statements {
		stmt_str := statement_to_string(stmt, allocator)
		strings.write_string(&builder, stmt_str)
		delete(stmt_str, allocator)
	}

	return strings.clone(strings.to_string(builder), allocator)
}

