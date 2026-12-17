package dart20.jail;

import java.util.*;
import java.io.*;
/*********************************************************
*
*   jail_cli - runs JAIL in CLI mode.
*
**********************************************************/
class jail_cli extends jail_subcommand
{
   public String describe()
   {
   	return "cli: runs JAIL in CLI mode.";
   }
   
   public String synopsis()
   {
   	return "(cli banner prompt)";
   }
   
   Object run( Enumeration args )
   {  
   	String         banner   = "\nJAIL Command-Line-Interface";
   	String         prompt   = "> ";
   	Object         response = null;	  
      BufferedReader in       = null;
      String         cmd;
      
      if ( args.hasMoreElements() )
         banner = (String) eval( args.nextElement() );

      if ( args.hasMoreElements() )
         prompt = (String) eval( args.nextElement() );
         
      System.out.println( banner );
      
      try
      {
         in  = new BufferedReader(new InputStreamReader(System.in));
         cmd = "";
         
         while( cmd.equals( "bye" ) == false )
         {
         	if ( cmd.equals( "exit" ) )
         	   System.exit( 0 );
         	   
         	System.out.print( prompt );
         	
         	cmd = in.readLine();
         	            
            response = JailParser.getInstance().parse( cmd );
         
            if ( response != null )
               response = JailInterpreter.getInstance().interpret( response );
               
            System.out.println( response );
         }
      }
      catch( Exception e )
      {
         e.printStackTrace();
      }      
   	   	
      return response;
   }
}
