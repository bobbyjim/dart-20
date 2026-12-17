package dart20.jail;

import java.io.*;
import java.util.*;
import dart20.fw.*;
import dart20.*;
/***********************************************************
*
*   Jail Apply
*
*
*
*   SYNOPSIS: (read_dbexport db_file)
*
***********************************************************/
class jail_read_dbexport extends JailCommand
{
      JailContext jc = JailContext.getInstance();
      
   public String describe()
   {
      return "read_dbexport: reads an Informix-dumped file";
   }

   public String synopsis()
   {
      return "(read_dbexport db_file)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name
      
      String file = (String) eval( enum.nextElement() );
      
      Dart.getInstance().readTableData( file );

      return "";
   }
}