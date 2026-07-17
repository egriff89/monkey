#+feature dynamic-literals

package token

TokenType :: string

Token :: struct {
	type:    TokenType,
	literal: string,
}

ILLEGAL :: "ILLEGAL"
EOF :: "EOF"

// Identifiers and literals
IDENT :: "IDENT"
INT :: "INT"
STRING :: "STRING"
ASSIGN :: "="
PLUS :: "+"
MINUS :: "-"
BANG :: "!"
SLASH :: "/"
ASTERISK :: "*"
LT :: "<"
GT :: ">"
EQ :: "=="
NOT_EQ :: "!="

// Delimiters
COMMA :: ","
COLON :: ":"
SEMICOLON :: ";"
LPAREN :: "("
RPAREN :: ")"
LBRACE :: "{"
RBRACE :: "}"
LBRACKET :: "["
RBRACKET :: "]"

// Keywords
FUNCTION :: "FUNCTION"
LET :: "LET"
TRUE :: "TRUE"
FALSE :: "FALSE"
IF :: "IF"
ELSE :: "ELSE"
RETURN :: "RETURN"
MACRO :: "MACRO"

keywords := map[string]TokenType {
	"fn"     = FUNCTION,
	"let"    = LET,
	"true"   = TRUE,
	"false"  = FALSE,
	"if"     = IF,
	"else"   = ELSE,
	"return" = RETURN,
	"macro"  = MACRO,
}

lookup_ident :: proc(ident: string) -> TokenType {
	tok := keywords[ident] or_else IDENT
	return tok
}

