set DISK=c:

set classpath=%DISK%\java\classes
set path=%DISK%\jdk1.3\bin
set CLASSPATH=%DISK%\java\classes

javac -d %CLASSPATH%  interfaces\*.java fw\log\*.java fw\parser\*.java
javac -d %CLASSPATH%  util\Variant.java util\*Point*.java
javac -d %CLASSPATH%  fw\*.java jail\*.java *.java

