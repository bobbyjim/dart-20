package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailIf
*
*   If the first arg evaluates to null, then return
*   the evaluation of arg 3.  Otherwise, return the
*   evaluation of arg 2.
*
***********************************************************/
class jail_if extends JailCommand
{
   public String describe()
   {
      return "if: if-then-else construct";
   }

   public String synopsis()
   {
      return "(if (bool-expr) (then-expr) (else-expr))";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object list1 = eval( enum.nextElement() );
      Object list2 = enum.nextElement();
      Object list3 = null;
      
      if ( enum.hasMoreElements() )
         list3 = enum.nextElement();
      
      if ( enum.hasMoreElements() )
      {
         System.err.println( "Incorrect syntax for if(): too many args." );
         return "Incorrect syntax for if()";
      }
      
      if ( list1 != null )
         return eval( list2 );
      else
         return eval( list3 );
   }
}