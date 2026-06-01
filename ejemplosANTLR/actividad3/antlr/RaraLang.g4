grammar RaraLang;

// RaraLang — Iteración 4: operadores Unicode (⊞ ⊠ ≈ ±).

prog : stmt* EOF ;

stmt
    : PRINT expr    #printStmt
    | ID ASSIGN expr #assignStmt
    ;

expr
    : expr PLUS  term  #add
    | expr MINUS term  #sub
    | term             #exprTerm
    ;

term
    : term MUL atom  #mul
    | term DIV atom  #div
    | term MOD atom  #mod
    | term DBL atom  #dbl
    | term AVG atom  #avg
    | atom           #termAtom
    ;

atom
    : NEG atom       #neg
    | INT            #int
    | BASED_NUMBER   #based
    | STRING         #string
    | ID             #var
    | LPAREN expr RPAREN #parens
    ;

// ─── Keywords ─────────────────────────────────────────────────────────────────

PRINT : 'print' ;
ASSIGN : '<--' ;

// ─── Identifiers ───────────────────────────────────────────────────────────────

ID : [a-zA-Z][a-zA-Z0-9_]* ;

// ─── Literales ────────────────────────────────────────────────────────────────

INT         : [0-9]+ ;
BASED_NUMBER : '[' [0-9a-fA-F]+ ':' [0-9]+ ']' ;
STRING      : '"' (~["\r\n])* '"' ;

// ─── Operadores ───────────────────────────────────────────────────────────────

PLUS  : '+' ;
MINUS : '-' ;
MUL   : '\u00D7' ;  // ×
DIV   : '\u00F7' ;  // ÷
MOD   : '\u229E' ;  // ⊞
DBL   : '\u22A0' ;  // ⊠
AVG   : '\u2248' ;  // ≈
NEG   : '\u00B1' ;  // ±
LPAREN : '(' ;
RPAREN : ')' ;

// ─── Infraestructura ──────────────────────────────────────────────────────────

NEWLINE : [\r\n]+ -> skip ;
COMMENT : '#' ~[\r\n]* -> skip ;
WS      : [ \t]+  -> skip ;
