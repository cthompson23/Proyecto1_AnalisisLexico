/* ErrorLexico
 * Representa un error léxico encontrado durante el análisis.
 * Entradas: descripción, lexema, línea y columna (desde 1)
 * Salida: toString() con el error formateado para el reporte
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
                + ": " + descripcion + " '" + lexema + "'";
    }
}