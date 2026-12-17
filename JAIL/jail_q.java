package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailQuote
*
*   Joins the members of the list into one string,
*   surrounded by double quotes.
*
***********************************************************/
class jail_q extends JailCommand
{
   public String describe()
   {
      return "q: join the list into one quoted string.";
   }

   public String synopsis()
   {
      return "(q elem elem...)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      String s = new String();
      
      enum.nextElement(); // function name
      
      while( enum.hasMoreElements() )
         s += "\"" + toString( eval( enum.nextElement() ) ) + "\" ";

      return s.trim();
   }
}