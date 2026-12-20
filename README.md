# Proyecto 1 – Análisis Léxico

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
git switch lexer-base
```

> Al clonar quedas en `main`. El avance del lexer está en la rama `lexer-base`.

En VS Code abre **esta carpeta** directamente (*File → Open Folder*), no una carpeta de más arriba.

---

## Compilar y ejecutar

Todos los comandos se corren desde la carpeta principal del proyecto.

```powershell
javac -encoding UTF-8 -cp lib\java-cup-runtime-11b.jar -d bin src\*.java
java -cp "bin;lib\java-cup-runtime-11b.jar" Main
```

Por ahora el `Main` lee `test/test1.txt` e imprime los tokens en consola (tipo, lexema, línea y columna).

### Si cambias `Lexer.flex` o `Parser.cup`

Primero hay que regenerar los archivos `.java`, y luego compilar y ejecutar de nuevo:

```powershell
.\generar.bat
```

Al terminar pide presionar una tecla. Revisa que en `src/` se hayan actualizado `Lexer.java`, `sym.java` y `parser.java`.

> **Importante:** cada token nuevo que uses en el `.flex` (`sym.ALGO`) también se tiene que declarar como `terminal` en el `Parser.cup`. Si no, no compila.

---

## Problemas comunes

| Problema | Solución |
|---|---|
| Los símbolos `є э ʃ ʅ` salen como `?` en la consola | Cuando se escriban en el archivo debería solucionarse |
| `cannot find symbol ... sym` al compilar | Falta `src/sym.java`: corre `.\generar.bat` |

Todos los archivos (`.flex`, `.cup`, `.java`, pruebas) deben estar guardados en **UTF-8** (se ve abajo a la derecha en VS Code).


## Estado actual

**Hecho**
- Identificadores, enteros (sin ceros a la izquierda), flotantes (sin ceros al final, excepto `0.0`), char (`'a'`) y string (`"hola"`, sin escapes)
- Espacios y comentarios `|` y `¡ ... !` (se ignoran)
- Símbolos de agrupación `є э`, `ʃ ʅ`, `¿ ?`
- Línea y columna de cada token (empiezan en 1)

**Pendiente**
- Operadores aritméticos, relacionales y lógicos, `Ͱ`, `»` y la coma
- Reglas de error: `007`, `6.91200`, string sin cerrar, comentario sin cerrar, char inválido y carácter no reconocido (modo pánico)
- Escribir los tokens y los errores en un archivo (UTF-8)
- Confirmar con el profesor si `5.0` es un flotante válido
