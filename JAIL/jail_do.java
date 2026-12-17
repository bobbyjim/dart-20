package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailDo
*
*   Runs expressions.
*
***********************************************************/
class jail_do extends JailCommand
{
   public String describe()
   {
      return "do: runs a group of expressions.";
   }

   public String synopsis()
   {
      return "(do expr expr ...)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

//      System.err.println( "do(): " );
      
      while( enum.hasMoreElements() )
      {
         Object next = enum.nextElement();
//         System.err.println( next );
         eval( next );
      }
      
      return null;
   }
}