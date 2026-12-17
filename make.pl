
my $lib   = "C:\\ipcauto\\dart20\\lib";
my $out   = "C:\\java\\classes";
my $work  = "C:\\ipcauto\\dart20";
my $javac = "C:\\jdk1.3\\bin\\javac";
my $jar   = "C:\\jdk1.3\\bin\\jar";

{   
   my @cmds = 
   (
      "$javac -classpath $out -d $out  interfaces\\*.java fw\\log\\*.java fw\\parser\\*.java",
      "$javac -classpath $out -d $out  util\\Variant.java util\\*Point*.java",
      "$javac -classpath $out -d $out  fw\\*.java jail\\*.java *.java",
      "$jar cf $lib\\dart20lib\.jar -C $out .",
      "$jar cf $lib\\dart20\.zip -C $work *.* templates"
   );
   
   foreach $cmd (@cmds)
   {
      print "\n$cmd\n\n";
      `$cmd`;
   }   

}
