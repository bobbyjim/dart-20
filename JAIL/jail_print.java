package dart20.jail;

import java.util.*;
/***********************************************************
*
*
***********************************************************/
class jail_print extends JailCommand
{
   public String describe()
   {
      return "print: prints to stdout.";
   }

   public String synopsis()
   {
      return "(print elem elem ... )";
   }
   
   Object run( Vector args )
   {  
      for( int i=1; i<args.size(); i++ )
         System.out.print( args.elementAt(i) );
         
      return args;
   }
}