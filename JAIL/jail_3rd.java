package dart20.jail;

import java.util.*;
/***********************************************************
*
*   Jail3rd
*
*   SYNOPSIS: (3rd collection)
*   
*
***********************************************************/
class jail_3rd extends JailCommand
{
   public String describe()
   {
      return "3rd: returns the third element of a collection.";
   }

   public String synopsis()
   {
      return "(3rd collection)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object list = eval( enum.nextElement() );

      if ( ( list instanceof Vector ) == false )
      	return list;
      
      return ((Vector) list).elementAt( 2 );
   }
}