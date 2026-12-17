package dart20.jail;

import java.util.*;
/***********************************************************
*
*   Jail4th
*
*   SYNOPSIS: (6th collection)
*
*
***********************************************************/
class jail_6th extends JailCommand
{
   public String describe()
   {
      return "6th: returns the sixth element of a collection.";
   }

   public String synopsis()
   {
      return "(6th collection)";
   }

   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object list = eval( enum.nextElement() );

      if ( ( list instanceof Vector ) == false )
      	return list;

      return ((Vector) list).elementAt( 5 );
   }
}
