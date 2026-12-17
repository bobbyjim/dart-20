package dart20.jail;

import java.util.*;
/***********************************************************
*
*   Jail4th
*
*   SYNOPSIS: (5th collection)
*   
*
***********************************************************/
class jail_5th extends JailCommand
{
   public String describe()
   {
      return "5th: returns the fifth element of a collection.";
   }

   public String synopsis()
   {
      return "(5th collection)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object list = eval( enum.nextElement() );

      if ( ( list instanceof Vector ) == false )
      	return list;
      
      return ((Vector) list).elementAt( 4 );
   }
}
