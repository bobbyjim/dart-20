package dart20.jail;

import java.util.*;
/***********************************************************
*
*   Jail2nd
*
*   SYNOPSIS: (2nd collection)
*   
*
***********************************************************/
class jail_2nd extends JailCommand
{
   public String describe()
   {
      return "2nd: returns the second element of a collection.";
   }

   public String synopsis()
   {
      return "(2nd collection)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object list = eval( enum.nextElement() );

      if ( ( list instanceof Vector ) == false )
      	return list;
      
      return ((Vector) list).elementAt( 1 );
   }
}