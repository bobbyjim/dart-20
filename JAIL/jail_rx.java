package dart20.jail;

import java.util.*;

/*********************************************************
*
*   jail_rx - evaluates regular expressions.
*
**********************************************************/
class jail_rx extends jail_subcommand
{
   public String describe()
   {
   	return "rx: evaluates regular expressions.\n"
   	     + "    Currently, rx() only understands the most\n"
   	     + "    primitive matching techniques:\n"
   	     + "    ^string\n"
   	     + "    string$\n"
   	     + "    ^string$\n";
   }
   
   public String synopsis()
   {
   	return "(rx string \"regular expression\")";
   }
   
   Object run( Enumeration args )
   {
      String string = (String) eval( args.nextElement() );
      String rexp   = (String) eval( args.nextElement() );
      Vector out    = new Vector();

      System.err.println( "rexp=" + rexp );
      
      if ( rexp.startsWith( "^" ) )
      {
         rexp = rexp.substring( 1 );
               	
      	if ( rexp.endsWith( "$" ) )
      	{
      		rexp = rexp.substring( 0, rexp.length()-1);
      		
      		if ( string.equals( rexp ) )
      		   out.addElement( rexp );
         }
      	else if ( string.startsWith( rexp ) )
      	   out.addElement( rexp );
      }
      else if ( rexp.endsWith( "$" ) )
      {
    		rexp = rexp.substring( 0, rexp.length()-1);
      	if ( string.endsWith( rexp ) )
      	   out.addElement( rexp );
      }
      else
      {
      	if ( string.indexOf( rexp, 0 ) == 0 )
      	   out.addElement( rexp );
      }
      
      if ( out.size() == 0 )
         out = null;
         
      return out;
   }
}
