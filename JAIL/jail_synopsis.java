package dart20.jail;

import java.util.*;

/*********************************************************
*
*   jail_synopsis - describes the syntax of commands
*
**********************************************************/
class jail_synopsis extends jail_subcommand
{
   public String describe()
   {
   	return "synopsis: describes the syntax of JAIL commands";
   }
   
   public String synopsis()
   {
   	return "(synopsis command-name)";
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
      
      return comm;
   }
}
