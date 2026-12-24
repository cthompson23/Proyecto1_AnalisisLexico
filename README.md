# Proyecto 1 - Análisis Léxico

Compiladores e Intérpretes · TEC · Verano 2026

Scanner hecho con **JFlex** (directiva `%cup`) que devuelve tokens de tipo `Symbol` usando la clase `sym` generada por **CUP**.

---

## Requisitos

- **JDK 17 o superior** (recomendado 21). Para revisar si ya lo tienes:
  ```powershell
  java -version
  javac -version
  ```
  Si `javac` no se reconoce, instálalo con:
  ```powershell
  winget install EclipseAdoptium.Temurin.21.JDK
  ```
  Después cierra y vuelve a abrir la terminal.
- **Git**
- **VS Code** con la extensión *Extension Pack for Java* (opcional, pero recomendado)

No hace falta instalar JFlex ni CUP: sus jars ya vienen en la carpeta `lib/`.

---

## Estructura

```
├── lib/
│   ├── jflex-full-1.9.1.jar       # generador del lexer
│   ├── java-cup-11b.jar           # generador del parser y de sym
│   └── java-cup-runtime-11b.jar   # clase Symbol (se usa al ejecutar)
├── src/
│   ├── Lexer.flex                 # especificación léxica (se edita)
│   ├── Parser.cup                 # declaración de terminales (se edita)
│   ├── Main.java                  # programa principal (se edita)
│   ├── Lexer.java                 # GENERADO por JFlex, no editar
│   ├── sym.java                   # GENERADO por CUP, no editar
│   └── parser.java                # GENERADO por CUP, no editar
├── test/
│   └── test1.txt                  # archivo fuente de prueba
├── generar.bat                    # regenera Lexer.java, sym.java y parser.java
└── README.md
```

---

## Primera vez: clonar el repo

```powershell
git clone https://github.com/cthompson23/Proyecto1_AnalisisLexico.git
cd REPO
```

En VS Code abre **esta carpeta** directamente (*File → Open Folder*), no una carpeta de más arriba.

---

## Compilar y ejecutar

Todos los comandos se corren desde la carpeta principal del proyecto.

```powershell
javac -encoding UTF-8 -cp lib\java-cup-runtime-11b.jar -d bin src\*.java
java -cp "bin;lib\java-cup-runtime-11b.jar" Main
```

En el `Main` se indican los archivos que desee leer. Para este pryecto se usan `test/tokens_validos.txt` y `test/errores.txt` como archivos de entrada. La salida se imprime dentro de los archivos  `test/tokens_resultado.txt` y `test/errores_resultado.txt`

### Si cambias `Lexer.flex` o `Parser.cup`

Primero hay que regenerar los archivos `.java`, y luego compilar y ejecutar de nuevo:

```powershell
.\generar.bat
```

> **Importante:** cada token nuevo que uses en el `.flex` (`sym.ALGO`) también se tiene que declarar como `terminal` en el `Parser.cup`. Si no, no compila.

---

## Tokens reconocidos
| Categoría | Lexemas |
|---|---|
| Variables | `glob`, `loc` |
| Funciones y main | `gift`, `navidad`, `coal`, `return` |
| Control | `if`, `elif`, `else`, `switch`, `case`, `default`, `loop`, `exit`, `when`, `end`, `break` |
| Entrada / salida | `show`, `get` |
| Tipos | `int`, `float`, `bool`, `char`, `string` |
| Literales | enteros (`0`, `42`), flotantes (`12.0`, `3.726`), char (`'a'`), string (`"hola"`), booleanos (`true`, `false`) |
| Identificadores | `[a-zA-Z_][a-zA-Z0-9_]*` |
| Aritméticos | `+`, `-`, `*`, `/`, `//`, `mod`, `pot`, `++`, `--` |
| Relacionales | `<`, `<=`, `>`, `>=`, `==`, `!=` |
| Lógicos | `λ` (and), `θ` (or), `Σ` (not) |
| Agrupación | `є э` (paréntesis), `ʃ ʅ` (índices), `¿ ?` (bloques) |
| Otros | `Ͱ` (asignación), `»` (fin de sentencia), `,` (coma) |
| Ignorados | espacios, comentarios `!..¡` |

Los lexemas que el enunciado no especifica (tipos, booleanos, relacionales, `case`/`default`) son los de lenguajes conocidos, por indicación del profesor.

## Errores léxicos

| Error | Ejemplo |
|---|---|
| Número con ceros a la izquierda | `007`, `000.9898` |
| Flotante con ceros innecesarios al final | `12.00`, `6.91200` |
| Flotante sin parte entera | `.5` |
| Identificador iniciado en dígito | `9abc` |
| String sin cerrar | `"hola` |
| Char inválido / sin cerrar | `''`, `'ab'`, `'a` |
| Comentario multilínea sin cerrar | `¡ ...` |
| Carácter no reconocido | `@`, `#` |

**Modo pánico:** al encontrar un error, se registra y se descarta el resto de la línea; el análisis continúa en la línea siguiente.


## Problemas comunes

| Problema | Solución |
|---|---|
| Los símbolos `є э ʃ ʅ` salen como `?` en la consola | Cuando se escriban en el archivo debería solucionarse |
| `cannot find symbol ... sym` al compilar | Falta `src/sym.java`: corre `.\generar.bat` |

Todos los archivos (`.flex`, `.cup`, `.java`, pruebas) deben estar guardados en **UTF-8** (se ve abajo a la derecha en VS Code).