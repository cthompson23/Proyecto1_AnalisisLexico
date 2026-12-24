/* Lexer.flex
 * Objetivo: reconocer los tokens del lenguaje y reportar errores léxicos.
 * Entradas: archivo fuente en UTF-8 (Reader recibido por el constructor).
 * Salidas: tokens de tipo java_cup.runtime.Symbol (tipo de la clase sym,
 *          lexema, línea y columna) mediante next_token(), y la lista
 *          "errores" con los errores léxicos encontrados.
 * Restricciones: cada token usado aquí debe estar declarado como terminal
 *          en Parser.cup. Después de modificar este archivo hay que correr
 *          generar.bat para regenerar Lexer.java.
 * Consiste de 3 partes:
 * 1. Código de usuario: imports
 * 2. Opciones y declaraciones: directivas, código Java auxiliar y macros
 * 3. Reglas léxicas: expresiones regulares y las acciones (código Java) que se ejecutan
 */

import java_cup.runtime.*;
import java.util.ArrayList;

%%
%class Lexer
%unicode
%cup
%line
%column
%xstate PANICO

%{ 
    // Crea un token con su tipo, línea, columna y lexema
      private Symbol symbol(int type) {
        return new Symbol(type, yyline+1, yycolumn+1,yytext());
      }

    // Lista de errores léxicos encontrados (modo pánico)
      public ArrayList<ErrorLexico> errores = new ArrayList<>();

    // Registra un error con la posición del lexema actual
      private void error(String descripcion) {
        errores.add(new ErrorLexico(descripcion, yytext(), yyline + 1, yycolumn + 1));
        yybegin(PANICO); //ignora el resto de la linea
    }   
%}

/*===== Macros =====*/
Identificador=([a-z]|[A-Z]|[_])([a-z]|[A-Z]|[0-9]|[_])*
Entero=0|[1-9][0-9]*
Flotante=(0|[1-9][0-9]*)\.([0-9]*[1-9]|0)
Espacio=[ \t\r\n\f]+
Char= \'[^\'\n\r]\' 
String= \"[^\"\n\r]*\" 
ComentarioLinea= "|"[^\r\n]*
ComentarioMultiLinea= "¡"[^!]*"!"
%%

/*===== Palabras reservadas =====*/
"loc"       {return symbol(sym.V_LOCAL);}
"glob"      {return symbol(sym.V_GLOBAL);}
"mod"       {return symbol(sym.MODULO);}
"pot"       {return symbol(sym.POTENCIA);}
"if"        {return symbol(sym.IF);}
"else"      {return symbol(sym.ELSE);}
"elif"      {return symbol(sym.ELIF);}
"loop"      {return symbol(sym.LOOP);}
"switch"    {return symbol(sym.SWITCH);}
"return"    {return symbol(sym.RETURN);}
"break"     {return symbol(sym.BREAK);}
"show"      {return symbol(sym.SHOW);}
"get"       {return symbol(sym.GET);}
"gift"      {return symbol(sym.GIFT);}
"navidad"   {return symbol(sym.NAVIDAD);}
"end"       {return symbol(sym.END);}
"coal"      {return symbol(sym.COAL);}
"exit"      {return symbol(sym.EXIT);}
"when"      {return symbol(sym.WHEN);}
"int"       {return symbol(sym.INT);}
"float"     {return symbol(sym.FLOAT);}
"bool"      {return symbol(sym.BOOLEAN);}
"char"      {return symbol(sym.CHAR);}
"string"    {return symbol(sym.STRING);}
"True"      {return symbol(sym.L_BOOL);}
"False"     {return symbol(sym.L_BOOL);}
"case"      {return symbol(sym.CASE);}
"default"   {return symbol(sym.DEFAULT);}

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

/* ===== Operadores =====*/
"++"        {return symbol(sym.INCREMENTO);}
"--"        {return symbol(sym.DECREMENTO);}
"+"         {return symbol(sym.SUMA);}
"-"         {return symbol(sym.RESTA);}
"*"         {return symbol(sym.MULTIPLICACION);}
"//"        {return symbol(sym.DIV_ENTERA);}
"/"         {return symbol(sym.DIV_DECIMAL);}
"λ"         {return symbol(sym.CONJUNCION);}
"θ"         {return symbol(sym.DISYUNCION);}
"Σ"         {return symbol(sym.NEGACION);}

/*===== Relacionales =====*/
"<="        {return symbol(sym.MENOR_IGUAL);}
">="        {return symbol(sym.MAYOR_IGUAL);}
"=="        {return symbol(sym.IGUAL);}
"!="        {return symbol(sym.DIFERENTE);}
"<"         {return symbol(sym.MENOR);}
">"         {return symbol(sym.MAYOR);}

/* ===== OTROS =====*/
"Ͱ"         {return symbol(sym.ASIGNACION);}
"»"         {return symbol(sym.FIN);}
","         {return symbol(sym.COMA);}

<PANICO> [^\r\n]+       { /* se descarta */ }
<PANICO> \r\n|\r|\n     { yybegin(YYINITIAL); }   // la nueva línea vuelve al estado normal

/*===== Errores =====*/
"0"[0-9]+(\.[0-9]+)?     {error("Número con ceros a la izquierda");}
(0|[1-9][0-9]*)\.[0-9]*0 {error("Flotante terminado en ceros innecesarios");}
\.[0-9]+                 {error("Flotante sin parte entera");}
(0|[1-9][0-9]*)\.        {error("Flotante sin parte decimal");}
([0-9])([a-z]|[A-Z]|[0-9]|[_])* {error("Identificador iniciado en digito");}
"¡"[^!]*                 {error("Comentario multilinea sin cerrar");}
\"[^\"\n\r]*             {error("String sin cerrar");}
\'[^\'\n\r]*\'           {error("Char debe tener exactamente un carácter");}
\'[^\'\n\r]*             {error("Char sin cerrar");}
[^]                      {error("Carácter no reconocido");}