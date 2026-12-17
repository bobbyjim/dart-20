package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailMod
*
*   Returns the modulo of the given numbers.
*
***********************************************************/
class jail_mod extends JailCommand
{
   public String describe()
   {
      return "mod: evaluates a modulo b.";
   }

   public String synopsis()
   {
      return "(mod a b)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      int    a = Integer.parseInt( (String)eval( enum.nextElement() ) );
      int    b = Integer.parseInt( (String)eval( enum.nextElement() ) );
      int    o = a % b;
      
      return "" + o;
   }
}