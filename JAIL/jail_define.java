package dart20.jail;

import java.io.*;
import java.util.*;
/***********************************************************
*
*   Jail Define
*
*   Defines a jail procedure or variable...
*
*   SYNOPSIS: (define script-name formal-arguments body)
*         OR: (define variable value)
*
*   A Jail script is a Vector with two elements:
*
*   (1) an argument list
*   (2) a body
*
*   A Jail script is defined by its name only.
*
*
*   A Jail variable is a perl-like identifier with an
*      S-Expression as its value.
*
***********************************************************/
class jail_define extends JailCommand
{
      JailContext jc = JailContext.getInstance();
      
   public String describe()
   {
      return "define: defines a jail procedure.";
   }

   public String synopsis()
   {
      return "(define procedure-name formal-arguments body)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      String name    = (String) enum.nextElement();
      Object form    = enum.nextElement();
      
      
      //////////////////////////////////////////////////////////////
      //
      //  First, check to see if this is a new variable.
      //
      //////////////////////////////////////////////////////////////
      if ( name.startsWith( "$" ) ) // a dynamically bound variable
      
         jc.putID( name, form ); // do not evaluate the expression
         
      else
      
      if ( name.startsWith( "#" ) ) // a statically bound variable
      
         jc.putData( name, eval( form ) ); // evaluate the expression
      
      else
      {
      //////////////////////////////////////////////////////////////
      //
      //  Okay, it's not a variable.  Maybe it's a procedure.
      //
      //////////////////////////////////////////////////////////////
      
         if ( enum.hasMoreElements() == false )
         {
            System.err.println( "define(): procedure " +  name + " needs a body" );
            return null;
         }
         
         Object body = enum.nextElement();

         if ( form instanceof Vector == false )
         {
            System.err.println( "define(): argument list for " + name + " must be a Vector" );
            return null;
         }
      
         Vector script = new Vector();
         script.addElement( form );
         script.addElement( body );
      
         JailContext.getInstance().putScript( name, script );
      }
      
      return "";
   }
}