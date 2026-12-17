package dart20.jail;

import java.io.*;
import java.util.*;
import dart20.fw.*;
import dart20.util.*;
/***********************************************************
*
*   Jail Convert Point Code
*
***********************************************************/
class jail_convertPointCode extends JailCommand
{
      JailContext jc = JailContext.getInstance();
      
   public String describe()
   {
      return "convertPointCode: converts a point code to 2.0 format.";
   }

   public String synopsis()
   {
      return "(convertPointCode pointcode variant)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name
  
      String pointcode = (String) eval( enum.nextElement() );
      String variant   = (String) eval( enum.nextElement() );
      
      return PointCodeFactory.getInstance().getPointCode( variant ).convert( pointcode );
   }
}