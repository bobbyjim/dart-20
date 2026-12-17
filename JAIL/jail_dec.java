package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailDec
*
*   Subtracts one from the integer expression.
*
***********************************************************/
class jail_dec extends JailCommand
{
   public String describe()
   {
      return "dec: subtracts one from the integer expression'.";
   }

   public String synopsis()
   {
      return "(dec expr)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      String s = new String();
      Object x = eval( enum.nextElement() );
      int    i = Integer.parseInt( (String)x ) - 1;
      
      return "" + i;
   }
}