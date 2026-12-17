package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailInc
*
*   Adds one to the integer expression.
*
***********************************************************/
class jail_inc extends JailCommand
{
   public String describe()
   {
      return "inc: adds one to the integer expression'.";
   }

   public String synopsis()
   {
      return "(inc expr)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      String s = new String();
      Object x = eval( enum.nextElement() );
      int    i = Integer.parseInt( (String)x ) + 1;
      
      return "" + i;
   }
}