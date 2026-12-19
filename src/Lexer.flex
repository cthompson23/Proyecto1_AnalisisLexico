/*Scanner: contiene las reglas lexicas del analizador. 
Consiste de 3 partes
1. usercode
2. options and declarations
3. lexical rules

*/

package src;
import static src.Tokens *;

 .{return Error;} //en caso de no encontrar la regla en la lista muestra "Error"