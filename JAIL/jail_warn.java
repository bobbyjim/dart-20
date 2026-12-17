package dart20.jail;

import java.util.*;
import dart20.fw.log.*;
/***********************************************************
*
*  Jail_warn: print a Log warning message.
*
***********************************************************/
class jail_warn extends JailCommand
{
   public String describe()
   {
      return "warn: print a Log warning message.";
   }

   public String synopsis()
   {
      return "(warn expr expr expr ...)";
   }
   
   Object run( Vector args )
   {  
      Enumeration elems = args.elements();
      Object head = elems.nextElement();
      
      String msg = "";
      
      while( elems.hasMoreElements() )
         msg += eval( elems.nextElement() ) + " ";
      
      Log.getInstance().writeEvent
      (
         new DartWarning( msg )
      );
      
      return "";
   }
}