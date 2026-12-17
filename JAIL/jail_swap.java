package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailSwap
*
*   SYNOPSIS: (swap $var1 $var2)
*   
*
***********************************************************/
class jail_swap extends JailCommand
{
   public String describe()
   {
      return "swap: swaps the values of two variables.";
   }

   public String synopsis()
   {
      return "(swap $var1 $var2)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object key1 = enum.nextElement();
      Object key2 = enum.nextElement();

      JailContext jc = JailContext.getInstance();
            
      Object val1 = jc.getID( key1 );
      Object val2 = jc.getID( key2 );
      
      jc.putID( key1, val2 );
      jc.putID( key2, val1 );
      
      return "";
   }
}