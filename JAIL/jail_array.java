package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailArray
*
*   Nests an expression within array brackets.
*
***********************************************************/
class jail_array extends JailCommand
{
   public String describe()
   {
      return "array: Nests an expression within array brackets.";
   }

   public String synopsis()
   {
      return "(array rows expr)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      try
      {
      	Vector v = (Vector) eval( enum.nextElement() );
      	Object e = enum.nextElement();
      	
      	return "[ <" + v.size() + "> "
      	     + eval( e )
      	     + "]";
      }
      catch( ClassCastException cce )
      {
      	System.err.println( "array() syntax error: rows must be a Vector" );
      }
      return null;
   }
}