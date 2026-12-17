package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailSplit
*
*   Splits a string based on a token.
*
***********************************************************/
class jail_split extends JailCommand
{
   public String describe()
   {
      return "split: splits a string based on a token."
           + "Escape delimiters: \\@ (ampersand)\n"
           + "                   \\$ (dollar sign)\n"
           + "                   \\. (period)\n"
           + "                   \\s (space)\n";
   }

   public String synopsis()
   {
      return "(split token string)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name
 
      String token  = (String) eval( enum.nextElement() );
      String victim = (String) eval( enum.nextElement() );
      
      if ( token.equals( "\\s" ) ) token = " ";
      else
      if ( token.startsWith( "\\" ) )
         token = token.substring( 1 );
      
      StringTokenizer tok = new StringTokenizer( victim, token );
      Vector out    = new Vector( tok.countTokens() );
      
      while( tok.hasMoreTokens() )
         out.addElement( tok.nextToken() );
         
      return out;
   }
}