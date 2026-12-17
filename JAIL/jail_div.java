package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailMod
*
*   Returns the div of the given numbers.
*
***********************************************************/
class jail_div extends JailCommand
{
   public String describe()
   {
      return "div: evaluates a div b.";
   }

   public String synopsis()
   {
      return "(div a b)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      int    a = Integer.parseInt( (String)eval( enum.nextElement() ) );
      int    b = Integer.parseInt( (String)eval( enum.nextElement() ) );
      int    d = (int) (a / b);
      
      return "" + d;
   }
}