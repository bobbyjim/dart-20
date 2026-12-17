package dart20.jail;

import java.io.*;
import java.util.*;
import dart20.fw.*;
/***********************************************************
*
*   Jail Apply
*
*   Calls a jail script or file.
*
*   SYNOPSIS: (apply script-name (args)) or (apply file.jail)
*
***********************************************************/
class jail_apply extends JailCommand
{
      JailContext jc = JailContext.getInstance();
      
   public String describe()
   {
      return "apply: calls a jail procedure or file";
   }

   public String synopsis()
   {
      return "(apply procedure-name (argument-list)) or (apply file.jail)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name
      
      String name    = (String) eval( enum.nextElement() );
      
      ////////////////////////////////////////////////////////////////
      //
      //  Load a template.
      //
      ////////////////////////////////////////////////////////////////
      if ( name.endsWith( ".jail" ) )
      {
         return Jail.getInstance().process( "." 
                                          + File.separator 
                                          + "templates" 
                                          + File.separator
                                          + name ); 
      }

      // else
      
      Object formals = eval( enum.nextElement() );
      Vector script  = (Vector) JailContext.getInstance().getScript( name );
  
      ///////////////////////////////////////////////////////////////
      //
      //  Make sure the script exists and the arguments are in a Vector.
      //
      ///////////////////////////////////////////////////////////////
      if ( script == null ) return null;
      if ( formals instanceof Vector == false )
      {
         System.err.println( "apply(): "
                           + name + "( " + formals + ")\n"
                           + "Argument list must be a Vector" );
         return null;
      }

      //////////////////////////////////////////////////////////////
      //
      //   Make sure our argument list matches the required number
      //   of formal arguments.
      //      
      //////////////////////////////////////////////////////////////
      Vector argnames = (Vector) script.elementAt( 0 );
      Vector arglist  = (Vector) formals;
      
      if ( argnames.size() != arglist.size() )
      {
         System.err.println( "apply(): " 
                           + name 
                           + " requires " 
                           + argnames.size() 
                           + " arguments." );
         return null;
      }
      
      
      /////////////////////////////////////////////////////////////
      //
      //   Push the dictionary stack and load in local arguments.
      //
      /////////////////////////////////////////////////////////////
      jc.pushArgs();
      for( int i=0; i<argnames.size(); i++ )
      {
         jc.putID( argnames.elementAt( i ), arglist.elementAt( i ) );
      }
      jc.putID( "template", name );

      ////////////////////////////////////////////////////////////
      //
      //  Fetch and execute the code.
      //
      //////////////////////////////////////////////////////////// 
      Object out = null;   
      try
      {  
         Vector code  = (Vector) script.elementAt( 1 );         
	      out = eval( code );
		}
		catch( ClassCastException cce )
		{
			System.err.println( "apply() syntax error: argument(s) should be in a list." );
		}
		       
		       
		////////////////////////////////////////////////////////////
		//                    
	   //  Restore the context and return the result.
	   //
	   ////////////////////////////////////////////////////////////
		   jc.popArgs();
      
      return out;
   }
}