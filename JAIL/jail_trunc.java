package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailTrunc
*
*   SYNOPSIS: (trunc size string)
*   
*
***********************************************************/
class jail_trunc extends JailCommand
{
   public String describe()
   {
      return "trunc: Truncates a string to a given size.";
   }

   public String synopsis()
   {
      return "(trunc size string)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      int    size = Integer.parseInt( (String) eval( enum.nextElement() ) );
      String str  = (String) eval( enum.nextElement() );
      
      if ( str.length() < size )
         return str;
      else
         return str.substring( 0, size );
   }
}