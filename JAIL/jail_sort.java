package dart20.jail;

import java.util.*;
/***********************************************************
*
*   Jail Order
*
*   SYNOPSIS: (sort collection column-number)
*   
*   This is the insertion-sort algorithm.
*   Primitive, but fine for small sets of data.
*
***********************************************************/
class jail_sort extends JailCommand
{      
   public String describe()
   {
      return "sort: orders a collection by a column value.";
   }

   public String synopsis()
   {
      return "(sort collection column-number)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name
 
      Object list = eval( enum.nextElement() );
      int    col  = Integer.parseInt( (String)eval( enum.nextElement() ) );
      
      if ( ( list instanceof Vector ) == false )
      	return "sort error - parameter must be a Vector.";
      
      Enumeration e = ((Vector)list).elements();
      
      Vector sorted = new Vector(1);
      
      while( e.hasMoreElements() )
      {
         Vector dude = (Vector) e.nextElement();
         String dval = (String) dude.elementAt( col );
         
         int i=0;
         Enumeration f = sorted.elements();
         while( f.hasMoreElements() )
         {
            Vector placed = (Vector) f.nextElement();
            String pval   = (String) placed.elementAt( col );
            
            if( dval.compareTo( pval ) < 0 )
               break;
            
            i++;
         }
         sorted.insertElementAt( dude, i );         
      }
      
      return sorted;
   }
}