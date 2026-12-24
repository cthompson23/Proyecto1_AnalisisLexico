/* ErrorLexico.java
 * Representa un error léxico encontrado durante el análisis.
 * Entradas: descripción, lexema, línea y columna (desde 1)
 * Salida: toString() con el error formateado para el reporte
 * Restricciones: línea y columna deben venir contadas desde 1.
 */
public class ErrorLexico {
    private final String descripcion;
    private final String lexema;
    private final int linea;
    private final int columna;

    public ErrorLexico(String descripcion, String lexema, int linea, int columna) {
        this.descripcion = descripcion;
        this.lexema = lexema;
        this.linea = linea;
        this.columna = columna;
    }

    @Override
    public String toString() {
        return "Error léxico en línea " + linea + ", columna " + columna
                + ": " + descripcion  + " " + lexema;
    }
}