package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailSize
*
*   SYNOPSIS: (size collection)
*   
*
***********************************************************/
class jail_size extends JailCommand
{
   public String describe()
   {
      return "size: returns the size of the collection.";
   }

   public String synopsis()
   {
      return "(size collection)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object list = eval( enum.nextElement() );

      if ( ( list instanceof Vector ) == false )
      	return "1";
      
      return "" + ((Vector) list).size();
   }
}