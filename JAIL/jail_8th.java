package dart20.jail;

import java.util.*;
/***********************************************************
*
*   Jail4th
*
*   SYNOPSIS: (8th collection)
*
*
***********************************************************/
class jail_8th extends JailCommand
{
   public String describe()
   {
      return "8th: returns the eigth element of a collection.";
   }

   public String synopsis()
   {
      return "(8th collection)";
   }

   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object list = eval( enum.nextElement() );

      if ( ( list instanceof Vector ) == false )
      	return list;

      return ((Vector) list).elementAt( 7 );
   }
}
