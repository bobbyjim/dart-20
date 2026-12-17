package dart20.jail;

import java.util.*;
/***********************************************************
*
*   Jail1st
*
*   SYNOPSIS: (1st collection)
*   
*
***********************************************************/
class jail_1st extends JailCommand
{
   public String describe()
   {
      return "1st: returns the first element of a collection.";
   }

   public String synopsis()
   {
      return "(1st collection)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object list = eval( enum.nextElement() );

      if ( ( list instanceof Vector ) == false )
      	return list;
      
      return ((Vector) list).elementAt( 0 );
   }
}