package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailConverttime
*
***********************************************************/
class jail_converttime extends JailCommand
{
   public String describe()
   {
      return "converttime: converts a 1.6 timestamp to 2.0 EDOs.";
   }

   public String synopsis()
   {
      return "(converttime 1.6_timestamp)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name
      int minutes      = Integer.parseInt( (String) eval( enum.nextElement() ) ); 
      int hour         = (int) (minutes / 60);
      int leftover     = (int) (minutes % 60);
      
      return "{ <Hour> " + hour + " }{ <Minute> " + leftover + " }";
   }
}