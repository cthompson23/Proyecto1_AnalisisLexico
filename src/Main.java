//Programa principal que ejecuta el lexer y el parser
//Lee el archivo fuente, le pide tokens al lexer hasta llegar al final y los escribe en un archivo

import java.io.FileReader;
import java_cup.runtime.Symbol;

public class Main {
    public static void main(String[] args) throws Exception {
        Lexer lexer = new Lexer(new FileReader("test/errores.txt", java.nio.charset.StandardCharsets.UTF_8));

        Symbol token = lexer.next_token();
        while (token.sym != sym.EOF) {
            System.out.println(sym.terminalNames[token.sym] + "  " + token.value
                    + "  línea " + token.left + ", columna " + token.right);
            token = lexer.next_token();
        }
        for (ErrorLexico e : lexer.errores) {
            System.out.println(e);
        }
    }
}