package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailAdd
*
*   Adds the members of the list into one numeric String.
*
***********************************************************/
class jail_add extends JailCommand
{
   public String describe()
   {
      return "add: adds members into one numeric string.\n"
           + "Escape delimiters: \\n (newline)\n";
   }

   public String synopsis()
   {
      return "(add num num ...)";
   }
   
   Object run( Vector args )
   {
      return add( args );
   }
   
   Object add( Vector args )
   {
      Enumeration enum = args.elements();
      String s         = new String();
      
      enum.nextElement(); // function name
      
      int result = 0;
      
      while( enum.hasMoreElements() ) 
         try
         {
            result += Integer.parseInt( toString( eval( enum.nextElement() ) ) );
         }
         catch( Exception e ) {}
      
      return "" + result;
            
   }
}