package dart20.jail;

import java.util.*;
import dart20.fw.*;
/***********************************************************
*
*   JailFetch
*
*   Returns data from an EDO or table:
*
*   If no row or field is specified, return the whole table.
*   If a row is specified, return the row.
*   If a row and field is specified, return the field.
*
***********************************************************/
class jail_fetch extends JailCommand
{
	   JailContext  jc = JailContext.getInstance();
      TableManager tm = TableManager.getInstance();


   public String describe()
   {
      return "fetch: returns data from an EDO or table.\n"
           + "Similar to: (index (fetch tablename) rownum [colnum])";
   }

   public String synopsis()
   {
      return "(fetch tablename [rownum] [colnum])";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name
      
      Vector tab       = getTable( (String) eval( enum.nextElement() ) );
      Object target    = tab;
      
      if ( enum.hasMoreElements() )
      {
         int row = Integer.parseInt( toString( eval( enum.nextElement() ) ) );
         
         try
         {
            target = tab.elementAt( row );
         
            if ( enum.hasMoreElements() )
            {
               int col = Integer.parseInt( toString( eval( enum.nextElement() ) ) );
               
               try
               {
                  target = ((Vector)target).elementAt( col );
               }
               catch( ArrayIndexOutOfBoundsException e1 )
               {
                  System.err.println( "Fetch: column out of range (" 
                                      + col 
                                      + " of " 
                                      + ((Vector)target).size() 
                                      + ")" );
                  target = null;
               }
            }
         }
         catch( ArrayIndexOutOfBoundsException e2 )
         {
            System.err.println( "Fetch: row out of range (" 
                                + row 
                                + " of " 
                                + tab.size() 
                                + ")" );
            target = null;
         }
      }
      
      return target;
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
   
}