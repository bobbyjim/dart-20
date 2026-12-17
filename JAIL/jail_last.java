package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailLast
*
*   SYNOPSIS: (last collection)
*   
*
***********************************************************/
class jail_last extends JailCommand
{
   public String describe()
   {
      return "last: last item in a collection";
   }

   public String synopsis()
   {
      return "(last collection)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object domain = eval( enum.nextElement() );
      
      if ( ( domain instanceof Vector ) == false )
      {
         return "error: element is not a list";
      }

      int size = ((Vector)domain).size();
      
      return ((Vector)domain).elementAt(size-1);
   }
}