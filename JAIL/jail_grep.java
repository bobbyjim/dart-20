package dart20.jail;

import java.util.*;
import dart20.fw.*;
/***********************************************************
*
*   JailGrep
*
*   Selects and returns data out of a list.
*
*
***********************************************************/
class jail_grep extends JailCommand
{
   public String describe()
   {
      return "grep: Selects and returns data out of a list.\n";
   }

   public String synopsis()
   {
      return "(grep (tablename [(columns) key]) [row [column]])";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name
      
      Object out = enum.nextElement();
      
      if ( out instanceof Vector ) try
      {
         Enumeration group = ((Vector)out).elements();
         
         try
         {
            out = (Vector) eval( group.nextElement() );
            
            if ( group.hasMoreElements() ) try
            {
               Vector columns = (Vector) eval( group.nextElement() );
               String key     = (String) eval( group.nextElement() );
               out            = TableAccessor.selectRows( (Vector)out, columns, key );         
            }
            catch( ClassCastException cce0 )
            {}
         }
         catch( ClassCastException cce1 )
         {}
      }
      catch( ClassCastException cce2 )
      {}
      
      out = eval( out );
      
      if ( enum.hasMoreElements() ) try
      {
         int row = Integer.parseInt( (String) eval( enum.nextElement() ) );
         out     = ((Vector)out).elementAt( row );
               
         if ( enum.hasMoreElements() )
         {
            int col = Integer.parseInt( (String) eval( enum.nextElement() ) );
            out     = ((Vector)out).elementAt( col );
         }
      }
      catch( ClassCastException cce01 )
      {}
      
      return out;
   }
}