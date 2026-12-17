package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailEquals
*
*   Evaluates the two sublists, and returns #t
*   if they are equal and null is they are not.
*
***********************************************************/
class jail_equals extends JailCommand
{
   public String describe()
   {
      return "equals: compares two elements.";
   }

   public String synopsis()
   {
      return "(equals a b)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object list1 = eval( enum.nextElement() );
      Object list2 = eval( enum.nextElement() );
      
      if ( list1 == list2 ) return "#t";
      
      if ( ( list1 instanceof String )
        && ( list2 instanceof String ) 
        && ( list1.equals( list2 ) ) )
           return "#t";
           
      if ( ( list1 instanceof Vector )
        && ( list2 instanceof Vector ) )
           return vectorCompare( (Vector)list1, (Vector)list2 );
           
      return null;
   }
   
   Object vectorCompare( Vector list1, Vector list2 )
   {
   	return "?";
   }
   
}