set DISK=c:
set path=%DISK%\jdk1.3\bin
set classpath=%DISK%\java\classes

java -Xmx512m dart20.Dart %1 %2 %3 %4 %5 %6 %7 %8 %9
