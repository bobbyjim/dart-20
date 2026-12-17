package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailGT
*
*   Returns true if the first is greater than the second,
*   null otherwise.
*
***********************************************************/
class jail_gt extends JailCommand
{
   public String describe()
   {
      return "gt: true if the first is greater than the second.";
   }

   public String synopsis()
   {
      return "(gt a b)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object list1 = eval( enum.nextElement() );
      Object list2 = eval( enum.nextElement() );
      
      if ( ( list1 instanceof String )
        && ( list2 instanceof String ) 
        && ( ((String)list1).compareTo( (String)list2 ) > 0 ) )
           return "#t";
           
      return null;
   }   
}