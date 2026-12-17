package dart20.jail;

import java.util.*;

/*********************************************************
*
*   jail_desc - describes commands
*
**********************************************************/
class jail_desc extends jail_subcommand
{
   public String describe()
   {
   	return "desc: describes JAIL commands";
   }
   
   public String synopsis()
   {
   	return "(desc command-name)";
   }
   
   Object run( Enumeration args )
   {  
   	String cmd = (String) args.nextElement();
   	
      JailCommand comm;
         
      try
      {
         comm = JailContext.getInstance().getFunction( cmd );
      }
      catch( Exception e )
      {
         //
         //  This is not a call; therefore, make a call
         //  to "array", which builds a data structure.
         //
         comm = new jail_array();
      }
      System.out.println( comm.synopsis() );
      System.out.println( comm.describe() );
      
      return comm;
   }
}
