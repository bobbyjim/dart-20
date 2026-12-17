package dart20.jail;

import java.io.*;
import java.util.*;
/***********************************************************
*
*   Jail Application
*
*   Begins an application object.
*
*   SYNOPSIS: (app "app name" op context body)
*
***********************************************************/
class jail_app extends JailCommand
{
   public String describe()
   {
      return "application: create an application header.";
   }
   
   public String synopsis()
   {
      return "(application \"app name\" [add|update] [context|-] body... )";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      String app  = (String) eval( enum.nextElement() );
      
      if ( app.startsWith( "\"" ) )
         while( app.endsWith( "\"" ) == false )
            app += " " + (String) eval( enum.nextElement() );
      
      String op   = (String) eval( enum.nextElement() );
      String ctx  = (String) eval( enum.nextElement() );

      if ( app.startsWith( "\"" ) == false )
         app = "\"" + app + "\"";
                     
      String out = "@APP " + app + "\n"
                 + "@OP  " + op  + "\n";
      
      if ( ctx != null && (ctx.equals( "-" ) == false) )
         out += "@CTX " + ctx + "\n\n";

      while( enum.hasMoreElements() )
         out += eval( enum.nextElement() );

      return "\n\n" + out.trim();
   }
}