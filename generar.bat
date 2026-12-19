@echo off
cd /d %~dp0
java -jar lib\java-cup-11b.jar -parser parser -symbols sym -destdir src src\Parser.cup
java -jar lib\jflex-full-1.9.1.jar --encoding UTF-8 -d src src\Lexer.flex
pause