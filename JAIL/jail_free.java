package dart20.jail;

import java.io.*;
import java.util.*;
import dart20.fw.*;
/***********************************************************
*
*   Jail Free
*
*   Removes a table from the data dictionary.
*
*   SYNOPSIS: (free table-name)
*
***********************************************************/
class jail_free extends JailCommand
{
      TableManager tm = TableManager.getInstance();
            
   public String describe()
   {
      return "free: removes a table from memory.";
   }

   public String synopsis()
   {
      return "(free table-name)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name
      
      String name    = (String) eval( enum.nextElement() );
      
      TableManager.getInstance().removeTable( name );
      
      return "";
   }
}