package dart20.interfaces;

import java.io.*;
/*********************************************************************
*
*  RowInterface
*
*  Accesors for the data for one row.
*
*********************************************************************/
public interface RowInterface extends Serializable
{
   /*
   public void   addField      ( String field );
   public int    fieldCounts();
   public String getFieldAt    ( int col );
   public void   insertFieldAt ( String field, int col );
   public void   removeFieldAt ( int col );
   public String getRemovedField(int col);
   public void   replaceFieldAt( String field, int col );
   public void   clearAll();
   */
   
   public  void          swapElements( int col1, int col2 );
   public  Object        lastElement();
   public  RowInterface  copyRow();
   public  String        toString();
}