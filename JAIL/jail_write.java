package dart20.jail;

import java.util.*;
/***********************************************************
*
*  Jail_write: writes to the printwriter in the JailContext.
*
***********************************************************/
class jail_write extends JailCommand
{
   static int count = 0;
   
   public String describe()
   {
      return "write: writes output to the JailContext printwriter.";
   }

   public String synopsis()
   {
      return "(write elem elem ... )";
   }
   
   Object run( Vector args )
   {  
      for( int i=1; i<args.size(); i++ )
         JailContext.getInstance().write( eval( args.elementAt(i) ) );
   
      count++;
      if ( count % 100 == 0 ) try
      {
         System.err.print( "." );
         Thread.sleep( 1000 );
      }
      catch( Exception e ) {}
      
      return "";
   }
}