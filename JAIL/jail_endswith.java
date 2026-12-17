package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailEndswith
*
*   Evaluates the two sublists, and returns "#t"
*   if they are equal and null if they are not.
*
***********************************************************/
class jail_endswith extends JailCommand
{
   public String describe()
   {
      return "endswith: compares two elements.";
   }

   public String synopsis()
   {
      return "(endswith string suffix)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object list1 = eval( enum.nextElement() );
      Object list2 = eval( enum.nextElement() );
      
      if ( (list1 instanceof String == false)
        || (list2 instanceof String == false) )
         return null;
      
      if ( ((String)list1).endsWith( (String)list2 ) )
         return "#t";
      else           
         return null;
   }
}