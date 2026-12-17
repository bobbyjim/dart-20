package dart20.jail;

import java.util.*;

/*********************************************************
*
*   jail_subcommand
*
**********************************************************/
abstract class jail_subcommand extends JailCommand
{
   Object run( Vector args )
   {  
      Enumeration elems = args.elements();
      
      if ( elems.hasMoreElements() )
         elems.nextElement();        // command name
         
      return run( elems );
   }
   
   abstract Object run( Enumeration enum );
}
