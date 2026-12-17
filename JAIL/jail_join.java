package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailJoin
*
*   Joins the members of the list into one string,
*   delimited by the string provided.
*
*   EXAMPLE: (join \n (hello there))   # newline
*            (join \s (hello there))   # space
*            (join \  (hello there))   # null delimiter
*
***********************************************************/
class jail_join extends JailCommand
{
   public String describe()
   {
      return "join: joins members into one string, delimited by the string provided.\n"
           + "Escape delimiters: \\n (newline)\n"
           + "                   \\\\ (\\\\)\n"
           + "                   \\t (tab)\n"
           + "                   \\s (space)\n"
           + "                   \\@ (ampersand)\n"
           + "                   \\$ (dollar sign)\n"
           + "                   \\  (none)";
   }

   public String synopsis()
   {
      return "(join delimiter elem elem...)";
   }
   
   Object run( Vector args )
   {
      return join( args );
   }
   
   Object join( Vector args )
   {
      Enumeration enum = args.elements();
      String s         = new String();
      
      enum.nextElement(); // function name
      
      String delimiter = toString( eval( enum.nextElement() ) );
      
      delimiter = translate( delimiter );
      
      if ( enum.hasMoreElements() ) s += toString( eval( enum.nextElement() ) );
      
      while( enum.hasMoreElements() ) s += delimiter + toString( eval( enum.nextElement() ) );
         
      return s;
   }
   
   String translate( String d )
   {
      if ( d.equals( "\\n"  ) ) d = "\n";
      if ( d.equals( "\\s"  ) ) d = " ";
      if ( d.equals( "\\"   ) ) d = "";
      if ( d.equals( "\\\\" ) ) d = "\\";
      if ( d.equals( "\\t"  ) ) d = "\t";
      if ( d.equals( "\\@"  ) ) d = "@";
      if ( d.equals( "\\$"  ) ) d = "$";
      
      return d;
   }   
}