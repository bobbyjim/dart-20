package dart20.fw;

import java.io.*;
import java.util.*;
/*********************************************************************
*
*  RowBuilder
*
*********************************************************************/
public class RowBuilder
{
   public static Vector newRow()
   {
      return new Vector();
   }
   
   public static Vector buildRow( Object item )
   {
      Vector v = new Vector(1);
      v.addElement( item );
      return v;
   }
   
   public static Vector buildRow( Object[] list )
   {
      Vector v = new Vector( list.length );
      
      for( int i=0; i<list.length; i++ )
         v.addElement( list[i] );
         
      return v;
   }
   
   public static Vector buildRow( Enumeration list )
   {
      Vector v = new Vector();
      
      while( list.hasMoreElements() )
         v.addElement( list.nextElement() );
         
      return v;
   }   
}