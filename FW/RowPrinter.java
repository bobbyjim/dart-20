package dart20.fw;

import java.io.*;
import java.util.*;

public class RowPrinter
{   
   //
   //  entry method
   //
   public static String println( Object obj )
   {
      return RowPrinter.print( obj, "\n" ) + "\n";
   }

   //
   // entry method
   //
   public static String print( Object obj )
   {
      return RowPrinter.print( obj, " " );
   }
   
   public static String print( Object obj, String delimiter )
   {
   	if ( obj == null ) return "";
   	
      if ( obj instanceof Vector )
         return RowPrinter.format( (Vector) obj, delimiter );
      else
         return delimiter + obj.toString();
   }
   
   //
   //
   // Constructs a string from a Vector.
   // 
   // Example output: (item1, item2, item3, item4)
   //
   //
   public static String format( Vector v, String delimiter ) 
   {
      StringBuffer s = new StringBuffer();
      Enumeration  e = v.elements();
      
      if (e.hasMoreElements()) 
      {
         s.append( "\n   [" )
          .append( " <" + v.size() + ">\n   " )
          .append( RowPrinter.print( e.nextElement(), delimiter ));
      }
      else
      {
         s.append( "[ Empty Row ]" );
      }
    
      while (e.hasMoreElements())
         s.append("\n   " )
          .append( RowPrinter.print( e.nextElement(), delimiter ));
         
      if (s.length() > 0)
         s.append("  ]" +  delimiter);
         
      return s.toString();
   }
}