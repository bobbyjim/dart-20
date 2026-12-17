package dart20.jail;

import java.util.*;
/***********************************************************
*
*   Jail4th
*
*   SYNOPSIS: (4th collection)
*   
*
***********************************************************/
class jail_4th extends JailCommand
{
   public String describe()
   {
      return "4th: returns the fourth element of a collection.";
   }

   public String synopsis()
   {
      return "(4th collection)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object list = eval( enum.nextElement() );

      if ( ( list instanceof Vector ) == false )
      	return list;
      
      return ((Vector) list).elementAt( 3 );
   }
}