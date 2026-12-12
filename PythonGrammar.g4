///// Deliverable 1 (11/13): 
// Arithmetic Operators: +, -, *, /, %,
// Assignment Operators: =, +=, -=, *=, /=

///// Deliverable 2 (11/20): 
// if/elif/else blocks
// Conditional Statements: <, <=, >, >=, ==, !=, and, or, not

///// Deliverable 3 (12/11): 
// while/for Loops
// Nested Structures
// Support for Comments

///// Documentation (12/11)
// Report
// README.md 
// Demo Video

////////////////////////// Grammar Start //////////////////////////
grammar PythonGrammar;

program
: (statement? NEWLINE)* statement? EOF
;

statement
: NAME ASSIGN expr  
| NAME augmentedAssign expr
| ifStatement
| whileStatement
| forStatement
;

expr
: operator=(ADD | SUB) expr              //Unary (eg -1000)
| expr operator=(MUL | DIV | MOD) expr   //Mul/Div/Mod
| expr operator=(ADD | SUB) expr         //Add/sub
| expr operator=(LESSER | LESSER_EQ | GREATER | GREATER_EQ | EQUALS | NOTEQUALS) expr   
| NOT expr                               //not 
| expr AND expr                          //and
| expr OR expr                           //or
| LPAREN expr RPAREN                     //(expr)
| list
| atom
;

list
: LBRACK (expr (COMMA expr)*)? RBRACK
;

ifStatement
: IF expr COLON block
  (NEWLINE ELIF expr COLON block)*
  (NEWLINE ELSE COLON block)?
;

whileStatement
: WHILE expr COLON block
;

forStatement
: FOR NAME IN expr COLON block
;

block
: (NL1 statementAt1)+
;

statementAt1
: simpleStatement
| IF expr COLON block2 (NL1 ELIF expr COLON block2)* (NL1 ELSE COLON block2)?
| WHILE expr COLON block2
| FOR NAME IN expr COLON block2
;

block2
: (NL2 statementAt2)+
;

statementAt2
: simpleStatement
| IF expr COLON block3 (NL2 ELIF expr COLON block3)* (NL2 ELSE COLON block3)?
| WHILE expr COLON block3
| FOR NAME IN expr COLON block3
;

block3
: (NL3 simpleStatement)+
;

simpleStatement
: NAME ASSIGN expr
| NAME augmentedAssign expr
;

augmentedAssign
: ADD_ASSIGN
| SUB_ASSIGN
| MUL_ASSIGN
| DIV_ASSIGN
| MOD_ASSIGN
;

atom
: INT
| FLOAT
| CHAR
| STRING
| functionCall
| NAME
| bool
;

functionCall
: NAME LPAREN (expr (COMMA expr)*)? RPAREN
;

bool
: TRUE
| FALSE
;


/////////////////////////////////////////////
///////         LEXER RULES           ///////
/////////////////////////////////////////////

ASSIGN : '=' ;

COLON : ':' ;

//Assignment Operators (longest match wins, so '+=' beats '+')
ADD_ASSIGN : '+=' ;
SUB_ASSIGN : '-=' ;
MUL_ASSIGN : '*=' ;
DIV_ASSIGN : '/=' ;
MOD_ASSIGN : '%=' ;


//Arithmetic Operators
ADD : '+' ;
SUB : '-' ;
MUL : '*' ;
DIV : '/' ;
MOD : '%' ;

LPAREN : '(' ;
RPAREN : ')' ;
LBRACK : '[' ;
RBRACK : ']' ;
COMMA  : ',' ;

//Conditional Operators
LESSER : '<' ;
GREATER: '>' ;
LESSER_EQ : '<=' ;
GREATER_EQ : '>=' ;
EQUALS : '==' ;
NOTEQUALS : '!=' ;




//Keywords have to be before NAME so they win the tie
TRUE  : 'True' ;
FALSE : 'False' ;

AND : 'and' ;
OR : 'or' ;
NOT : 'not' ;

IF : 'if' ;
ELIF : 'elif' ;
ELSE: 'else' ;

WHILE : 'while' ;
FOR : 'for' ;
IN : 'in' ;

NAME : [a-zA-Z_] [a-zA-Z_0-9]* ;

INT : [0-9]+ ;

FLOAT
    : [0-9]+ '.' [0-9]*
    | '.' [0-9]+
    ;

CHAR : '\'' ( ~['\\\r\n] | '\\' . ) '\'' ;

STRING
    : '"'  ( ~["\\\r\n]  | '\\' . )* '"'
    | '\'' ( ~['\\\r\n]  | '\\' . )* '\''
    ;


fragment INDENT_UNIT : '\t' | '    ' ;
fragment LINE_BREAK  : '\r'? '\n' ;
fragment BLANK_LINE  : LINE_BREAK [ \t]* ('#' ~[\r\n]*)? ;

NL3 : BLANK_LINE* LINE_BREAK INDENT_UNIT INDENT_UNIT INDENT_UNIT ;
NL2 : BLANK_LINE* LINE_BREAK INDENT_UNIT INDENT_UNIT ;
NL1 : BLANK_LINE* LINE_BREAK INDENT_UNIT ;
NEWLINE : BLANK_LINE* LINE_BREAK ;

TRIPLE_QUOTED : '\'\'\'' .*? '\'\'\'' -> skip ;
COMMENT : '#' ~[\r\n]* -> skip ;
WS      : [ \t]+       -> skip ;