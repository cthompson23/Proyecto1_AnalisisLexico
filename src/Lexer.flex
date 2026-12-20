/*Scanner: contiene las reglas léxicas del analizador. 
 * Consiste de 3 partes:
 * 1. Código de usuario: imports
 * 2. Opciones y declaraciones: directivas, código Java auxiliar y macros
 * 3. Reglas léxicas: expresiones regulares y las acciones (código Java) que se ejecutan
 */

import java_cup.runtime.*;

%%
%class Lexer
%unicode
%cup
%line
%column

%{ 
    // Crea un token con su tipo, línea, columna y lexema
      private Symbol symbol(int type) {
        return new Symbol(type, yyline+1, yycolumn+1,yytext());
      }
%}

/*===== Macros =====*/
Identificador=([a-z]|[A-Z]|[_])([a-z]|[A-Z]|[0-9]|[_])*
Entero=0|[1-9][0-9]*
Flotante=0\.0|(0|[1-9][0-9]*)\.[0-9]*[1-9]
Espacio=[ \t\r\n\f]+
Char= \'[^\'\n\r]\' 
String= \"[^\"\n\r]*\" 
ComentarioLinea= "|"[^\r\n]*
ComentarioMultiLinea= "¡"[^!]*"!"
%%

{Identificador}   { return symbol(sym.ID); }
{Flotante}  {return symbol(sym.L_FLOTANTE);}
{Entero}    {return symbol(sym.L_ENTERO);}
{Char}      {return symbol(sym.L_CHAR);}
{String}    {return symbol(sym.L_STRING);}

/*===== Ignorados =====*/
{Espacio}   {/* se ignora */ }
{ComentarioLinea}   {/* se ignora */ }
{ComentarioMultiLinea}   {/* se ignora */ }

/* ===== Símbolos de agrupación =====*/
"є"         {return symbol(sym.PAR_ABRE);}
"э"         {return symbol(sym.PAR_CIERRA);}
"ʃ"         {return symbol(sym.INDICE_ABRE);}
"ʅ"         {return symbol(sym.INDICE_CIERRA);}
"¿"         {return symbol(sym.BLOQUE_ABRE);}
"?"         {return symbol(sym.BLOQUE_CIERRA);}

/*Resto de las reglas*/

 [^] {/*Reportar error y seguir*/}