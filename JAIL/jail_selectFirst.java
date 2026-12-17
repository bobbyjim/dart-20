package dart20.jail;

import java.util.*;
import dart20.fw.*;
/***********************************************************
*
*   JailSelectFirst
*
*   Returns the first row from an EDO or table which
*   meets the provided criteria.
*
*
***********************************************************/
class jail_selectFirst extends JailCommand
{
	   JailContext  jc = JailContext.getInstance();
      TableManager tm = TableManager.getInstance();


   public String describe()
   {
      return "selectFirst: returns the first row from an EDO or table where certain columns match a key.\n";
   }

   public String synopsis()
   {
      return "(selectFirst tablename (columns) key)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      if ( args.size() > 4 )
         return chainSelect( enum );
               
      Vector table    = (Vector) getTable( (String) eval( enum.nextElement() ) );
      Vector columns  = (Vector) eval( enum.nextElement() );
      String key      = (String) eval( enum.nextElement() );

      return TableAccessor.selectFirstRow( table, columns, (String) key );
   }
   

   Vector getTable( String tableName )
   {
      Vector tab = null;
      
      if ( tableName.startsWith( "<" ) )
         tab = (Vector) jc.getData( tableName );
      else
         tab = (Vector) tm.getTable( tableName );
         
      if ( tab == null ) tab = new Vector();
      
      return tab;
   }
   
   Vector chainSelect( Enumeration enum )
   {
      Vector first   = (Vector) getTable( (String) eval( enum.nextElement() ) );
      
      if ( enum.hasMoreElements() == false )
         return first;
      else
      {
         int col     =  Integer.parseInt( (String) eval( enum.nextElement() ) );
         int col2    =  Integer.parseInt( (String) eval( enum.nextElement() ) );
         
         return 
            TableAccessor.selectRows( first, col, col2, chainSelect( enum ) );
      }
   }
}