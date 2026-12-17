package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailForeach
*
*   Creates a context which nested elements refer
*   back to.  Iterates a collection over that context.
*
*   SYNOPSIS: (foreach $var domain range)
*
*   foreach $var (@domain)
*   {
*      &range();
*   }
*
***********************************************************/
public class jail_foreach extends JailCommand
{
   public String describe()
   {
      return "foreach: perl-like collection iterator.";
   }

   public String synopsis()
   {
      return "(foreach $var (set) ( (expr) (expr) ... ) )";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

		String key   = (String) enum.nextElement();
		Object obj   = eval( enum.nextElement() );  // this ought to be a list!
		Object range = enum.nextElement();      // this one too!
		
		if ( ( obj instanceof Vector ) == false )
		   return "foreach: second parameter must be a list.";
		
		if ( ( range instanceof Vector ) == false )
		   return "foreach: third parameter must be a list.";
		   
		Enumeration set = ((Vector) obj).elements();
		
		String out   = "";
		while( set.hasMoreElements() )
		{
		   //
 		   //  Add this key and current value to a local namespace.
  		   //
		   Object value = set.nextElement();
		   JailContext.getInstance().putID( key, value );

//         System.err.println( range );
		   //
		   //  Iterate.
		   //
		   Enumeration elems = ((Vector)range).elements();
		   while( elems.hasMoreElements() )
		      out += eval( elems.nextElement() );
		}
		
		//
		//  Finally, remove the list name and value from the
		//  "localcontext" namespace.
		//
		JailContext.getInstance().removeID( key );
		
		return out;
	}
}