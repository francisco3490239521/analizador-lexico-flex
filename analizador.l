%{
#include <stdio.h>
%}

%%

/* Ignorar espacios en blanco */
[ \t\r\n]+ { }

/* Comentarios de una línea */
"//".* { printf("Comentario: %s\n", yytext); }

/* Comentarios multilínea */
"/*"([^*]|\*+[^*/])*\*+"/" { printf("Comentario multilinea\n"); }

/* Palabras clave */
"if"|"else"|"while"|"for" { printf("Palabra clave: %s\n", yytext); }

/* Operadores relacionales */
"=="|"<="|">="|"!=" { printf("Operador relacional: %s\n", yytext); }

/* Operadores aritméticos */
"+"|"-"|"*"|"/"|"=" { printf("Operador aritmetico: %s\n", yytext); }

/* Números decimales */
[0-9]+"."[0-9]+ { printf("Numero decimal: %s\n", yytext); }

/* Números enteros */
[0-9]+ { printf("Numero entero: %s\n", yytext); }

/* Identificadores válidos */
[a-zA-Z_][a-zA-Z0-9_]* { printf("Identificador: %s\n", yytext); }

/* Cualquier otro carácter */
. { printf("Caracter desconocido: %s\n", yytext); }

%%

int main(void) {
printf("Ingrese codigo (Ctrl+D para finalizar):\n");
yylex();
return 0;
}
