/* Main.java
 * Objetivo: Programa principal que ejecuta el lexer y el parser
 * Entradas: archivo fuente
 * Salida: archivo con los tokens y errores léxicos encontrados
 * Restricciones: el archivo fuente debe estar en UTF-8 y el lexer debe estar implementado correctamente
 */
import java.io.FileReader;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;

import java_cup.runtime.Symbol;

public class Main {
    public static void main(String[] args) throws Exception {
        Lexer lexer = new Lexer(new FileReader("test/errores.txt", java.nio.charset.StandardCharsets.UTF_8));

        try (PrintWriter salida = new PrintWriter("test/errores_resultado.txt", StandardCharsets.UTF_8)) {

            Symbol token = lexer.next_token();

            while (token.sym != sym.EOF) {
                salida.println(
                    sym.terminalNames[token.sym] + "  " + token.value
                    + "  línea " + token.left + ", columna " + token.right
                );

                token = lexer.next_token();
            }

            // Escribir los errores léxicos en el archivo
            for (ErrorLexico e : lexer.errores) {
                salida.println(e);
            }
        }

        System.out.println("Resultados guardados en test/tokens_resultado.txt");
    }
}