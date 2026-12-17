package dart20.jail;

import java.io.*;
import java.util.*;
/***********************************************************
*
*   Jail Context
*
*   Begins a context object.
*
*   SYNOPSIS: (context site me  ...)
*
***********************************************************/
class jail_context extends JailCommand
{
   public String describe()
   {
      return "context: builds a context statement.";
   }

   public String synopsis()
   {
      return "(context site_name me_name)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      String site = (String) eval( enum.nextElement() );
      String me   = (String) eval( enum.nextElement() );

      if ( site.equals( "null" ) == false )
         site = "\"" + site + "\"";
         
      if ( me.equals( "null" ) == false )
         me = "\"" + me + "\"";
         
      String out = "\n@CTX " + site + "," + me + "\n";

      while( enum.hasMoreElements() )
         out += "\n" + eval( enum.nextElement() );

      return out;
   }
}