package dart20.jail;

import java.util.*;
/***********************************************************
*
*
***********************************************************/
class jail_println extends JailCommand
{
   public String describe()
   {
      return "println: prints to stdout + newline.";
   }

   public String synopsis()
   {
      return "(println elem elem ... )";
   }
   
   Object run( Vector args )
   {  
      for( int i=1; i<args.size(); i++ )
         System.out.println( args.elementAt(i) );
      
      System.out.println();
      return args;
   }
}