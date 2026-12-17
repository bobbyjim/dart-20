package dart20.jail;

import java.util.*;
/***********************************************************
*
*   Jail4th
*
*   SYNOPSIS: (7th collection)
*
*
***********************************************************/
class jail_7th extends JailCommand
{
   public String describe()
   {
      return "7th: returns the seventh element of a collection.";
   }

   public String synopsis()
   {
      return "(7th collection)";
   }

   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object list = eval( enum.nextElement() );

      if ( ( list instanceof Vector ) == false )
      	return list;

      return ((Vector) list).elementAt( 6 );
   }
}
