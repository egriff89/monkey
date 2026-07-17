package lexer

import "../token"

Lexer :: struct {
	input:         string,
	position:      int, // current position in input (points to current char)
	read_position: int, // current reading position in input (after current char)
	ch:            byte, // current char under examination
}

new_lexer :: proc(input: string) -> ^Lexer {
	lex := new(Lexer)
	lex^.input = input
	read_char(lex)
	return lex
}

read_char :: proc(lex: ^Lexer) {
	if lex^.read_position >= len(lex^.input) {
		lex^.ch = 0
	} else {
		lex^.ch = lex^.input[lex^.read_position]
	}

	lex^.position = lex^.read_position
	lex^.read_position += 1
}

next_token :: proc(lex: ^Lexer) -> token.Token {
	tok: token.Token

	skip_whitespace(lex)
	switch lex^.ch {
	case '=':
		if peek_char(lex) == '=' {
			start_pos := lex^.position
			read_char(lex)
			literal := lex^.input[start_pos:lex^.position + 1]
			tok = token.Token {
				type    = token.EQ,
				literal = literal,
			}
		} else {
			tok = new_token(lex, token.ASSIGN, lex^.ch)
		}
	case '+':
		tok = new_token(lex, token.PLUS, lex^.ch)
	case '-':
		tok = new_token(lex, token.MINUS, lex^.ch)
	case '!':
		if peek_char(lex) == '=' {
			start_pos := lex^.position
			read_char(lex)
			literal := lex^.input[start_pos:lex^.position + 1]
			tok = token.Token {
				type    = token.NOT_EQ,
				literal = literal,
			}
		} else {
			tok = new_token(lex, token.BANG, lex^.ch)
		}
	case '/':
		tok = new_token(lex, token.SLASH, lex^.ch)
	case '*':
		tok = new_token(lex, token.ASTERISK, lex^.ch)
	case '<':
		tok = new_token(lex, token.LT, lex^.ch)
	case '>':
		tok = new_token(lex, token.GT, lex^.ch)
	case ',':
		tok = new_token(lex, token.COMMA, lex^.ch)
	case ';':
		tok = new_token(lex, token.SEMICOLON, lex^.ch)
	case ':':
		tok = new_token(lex, token.COLON, lex^.ch)
	case '(':
		tok = new_token(lex, token.LPAREN, lex^.ch)
	case ')':
		tok = new_token(lex, token.RPAREN, lex^.ch)
	case '{':
		tok = new_token(lex, token.LBRACE, lex^.ch)
	case '}':
		tok = new_token(lex, token.RBRACE, lex^.ch)
	case '[':
		tok = new_token(lex, token.LBRACKET, lex^.ch)
	case ']':
		tok = new_token(lex, token.RBRACKET, lex^.ch)
	case 0:
		tok.literal = ""
		tok.type = token.EOF
	case '"':
		tok.type = token.STRING
		tok.literal = read_string(lex)


	case:
		if is_letter(lex, lex^.ch) {
			tok.literal = read_identifier(lex)
			tok.type = token.lookup_ident(tok.literal)
			return tok
		} else if is_digit(lex^.ch) {
			tok.type = token.INT
			tok.literal = read_number(lex)
			return tok
		} else {
			tok = new_token(lex, token.ILLEGAL, lex^.ch)
		}
	}

	read_char(lex)
	return tok
}

new_token :: proc(lex: ^Lexer, token_type: token.TokenType, ch: byte) -> token.Token {
	literal := lex^.input[lex^.position:lex^.position + 1]
	return token.Token{type = token_type, literal = literal}
}

read_string :: proc(lex: ^Lexer) -> string {
	position := lex^.position + 1
	for {
		read_char(lex)
		if lex^.ch == '"' || lex^.ch == 0 {
			break
		}
	}
	return lex^.input[position:lex^.position]
}

read_identifier :: proc(lex: ^Lexer) -> string {
	position := lex^.position
	for is_letter(lex, lex^.ch) {
		read_char(lex)
	}
	return lex^.input[position:lex^.position]
}

is_letter :: proc(lex: ^Lexer, ch: byte) -> bool {
	return 'a' <= ch && ch <= 'z' || 'A' <= ch && ch <= 'Z' || ch == '_' || ch == '!' || ch == '?'
}

skip_whitespace :: proc(lex: ^Lexer) {
	for lex^.ch == ' ' || lex^.ch == '\t' || lex^.ch == '\n' || lex^.ch == '\r' {
		read_char(lex)
	}
}

read_number :: proc(lex: ^Lexer) -> string {
	position := lex^.position
	for is_digit(lex^.ch) {
		read_char(lex)
	}

	return lex^.input[position:lex^.position]
}

is_digit :: proc(ch: byte) -> bool {
	return '0' <= ch && ch <= '9'
}

peek_char :: proc(lex: ^Lexer) -> byte {
	if lex^.read_position >= len(lex^.input) {
		return 0
	} else {
		return lex^.input[lex^.read_position]
	}
}

