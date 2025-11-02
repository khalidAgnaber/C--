/* CLexical.jflex */

import java_cup.runtime.*;

%%

%public
%class CLexer
%cup
%unicode
%line
%column

/* Regular Definitions */
letter = [a-zA-Z]
digit = [0-9]
underbar = _
letdig = {letter} | {digit} | {underbar}

/* Lexical Rules */
<YYINITIAL>{
  "int" { return new Symbol(CSym.INT); }
  "void" { return new Symbol(CSym.VOID); }
  "bool" { return new Symbol(CSym.BOOL); }
  "if" { return new Symbol(CSym.IF); }
  "else" { return new Symbol(CSym.ELSE); }
  "while" { return new Symbol(CSym.WHILE); }
  "return" { return new Symbol(CSym.RETURN); }
  "break" { return new Symbol(CSym.BREAK); }
  "true" { return new Symbol(CSym.TRUE); }
  "false" { return new Symbol(CSym.FALSE); }
  {letter}{letdig}* { return new Symbol(CSym.ID, yytext()); }
  {digit}+ { return new Symbol(CSym.NUM, Integer.parseInt(yytext())); }
  "=" { return new Symbol(CSym.ASSIGN); }
  "+" { return new Symbol(CSym.PLUS); }
  "-" { return new Symbol(CSym.MINUS); }
  "*" { return new Symbol(CSym.TIMES); }
  "/" { return new Symbol(CSym.DIVIDE); }
  "<=" { return new Symbol(CSym.LE); }
  "<" { return new Symbol(CSym.LT); }
  ">" { return new Symbol(CSym.GT); }
  ">=" { return new Symbol(CSym.GE); }
  "==" { return new Symbol(CSym.EQ); }
  "!=" { return new Symbol(CSym.NE); }
  ";" { return new Symbol(CSym.SEMICOLON); }
  "{" { return new Symbol(CSym.LBRACE); }
  "}" { return new Symbol(CSym.RBRACE); }
  "(" { return new Symbol(CSym.LPAREN); }
  ")" { return new Symbol(CSym.RPAREN); }
  "[" { return new Symbol(CSym.LBRACKET); }
  "]" { return new Symbol(CSym.RBRACKET); }
  "||" { return new Symbol(CSym.OR); }
  "&&" { return new Symbol(CSym.AND); }
  "++" { return new Symbol(CSym.INCREMENT); }
  "--" { return new Symbol(CSym.DECREMENT); }
  "+=" { return new Symbol(CSym.PLUS_EQ); }
  "-=" { return new Symbol(CSym.MINUS_EQ); }
  "/=" { return new Symbol(CSym.DIVIDE_EQ); }
  "/*" { yystate = COMMENT; }
  "\n" { /* ignore newline characters */ }
  [ \t\r\f]+ { /* ignore whitespace */ }
  . { /* ignore other characters */ }
}