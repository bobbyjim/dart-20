package dart20.jail;

import java.util.*;
/***********************************************************
*
*  Jail_sleep: suspends processing for a number of seconds.
*
***********************************************************/
class jail_sleep extends JailCommand
{
   static int count = 0;
   
   public String describe()
   {
      return "sleep: suspends processing for a number of seconds.";
   }

   public String synopsis()
   {
      return "(sleep seconds)";
   }
   
   Object run( Vector args )
   {  
      int millis = Integer.parseInt( (String) args.elementAt( 1 ) );
      try
      {
         Thread.sleep( millis * 1000  );
      }
      catch( Exception e ) {}
      
      return "";
   }
}