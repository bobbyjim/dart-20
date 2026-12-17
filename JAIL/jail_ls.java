package dart20.jail;

import java.io.*;
import java.util.*;
import dart20.fw.*; // for TableManager to list tables.
/***********************************************************
*
*   Jail List
*
*   List all (tables|functions).
*
*   SYNOPSIS: (ls tables)
*             (ls functions)
*
***********************************************************/
class jail_ls extends JailCommand
{
   public String describe()
   {
      return "ls: list all tables or functions.";
   }

   public String synopsis()
   {
      return "(ls tables) or (ls functions)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      String s = (String) eval( enum.nextElement() );
      Enumeration list = null; // = new Enumeration();
      String out = "";
      
      if ( s.startsWith( "tab" ) ) list = listTables();
      
         else
      
      if ( s.startsWith( "fun" ) ) list = listFunctions();
      
      while( ( list != null ) && ( list.hasMoreElements() ) )
         out += (String) list.nextElement() + "\n";
         
      return out.trim();
   }
   
   Enumeration listTables()
   {
   	return TableManager.getInstance().getTableNames();
   }
   
   Enumeration listFunctions()
   {
   	String[] list =
      (new File( ".\\Jail" )).list
      ( 
         new FilenameFilter()
         {
            public boolean accept( File dir, String name )
            {
               if ( name.startsWith( "jail_" ) 
                 && name.endsWith( ".java" ) )
                  return true;
               else
                  return false;
            }
         }
      );
      
      Vector v = new Vector();
      for( int i=0; i<list.length; i++ )
      {
      	int u = list[i].indexOf( "_" );
      	int d = list[i].lastIndexOf( "." );
         v.addElement( list[i].substring( u+1,d ) );
      }
         
      return v.elements();
   }
}