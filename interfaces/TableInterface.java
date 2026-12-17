package dart20.interfaces;

import java.io.*;
import java.util.*;
/*********************************************************************
*
*  TableInterface
*
*  Accesors for the data for one row.
*
*********************************************************************/
public interface TableInterface extends Serializable
{
  public String getTableName();
  public void setTableName(String tn);
//  public Updatable getUpdater();
//  public void add(RowInterface tuple);
//  public Vector getRows();
  public void   setRows(Vector rows);
//  public RowInterface update ( RowInterface tuple);
//  public RowInterface format ( RowInterface tuple);
  public String toString();
}