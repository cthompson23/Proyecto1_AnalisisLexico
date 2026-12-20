@echo off
cd /d %~dp0
java -cp "lib\java-cup-11b.jar;lib\java-cup-runtime-11b.jar" java_cup.Main -parser parser -symbols sym -destdir src src\Parser.cup
java -jar lib\jflex-full-1.9.1.jar --nobak src\Lexer.flex -d src
pause