package dart20.fw;

import java.io.*;
import java.util.*;
import java.util.zip.*;

import dart20.fw.log.*;
import dart20.interfaces.TableInterface;

public class TableManager
{
      private static TableManager instance;
      private static Hashtable    tables;
      private static Hashtable    data;
      private        int          CRITICAL_MEMORY = 500000;
   
   private TableManager() 
   {
      tables      = new Hashtable();
      data        = new Hashtable();
   }
   
   public static TableManager getInstance() 
   {
      if ( instance == null )
         instance = new TableManager();
      
      return instance;
   }
   
   public Enumeration getTableNames()
   {
   	return tables.keys();
   }

   public void setCriticalMemoryLevel( int level )
   {
      CRITICAL_MEMORY = level;
   }
   
   /*******************************************************************
   *
   *    getTable()
   *
   *    First check to see if the table's in memory. 
   *    If it's not, then seek to disk for the requested table.
   *    If it's not there, then create a new table.
   *
   *******************************************************************/   
   public Vector getTable( String tableName ) 
   {
      Vector table = (Vector) tables.get( tableName );
      
      if ( table == null ) 
         table = loadTable( tableName );
      
      if ( table == null ) 
         table = new Vector();
      
      return table;      
   }
   
   /********************************************************************
   *
   *  This function reads the given table from disk.
   *
   ********************************************************************/   
   public Vector loadTable( String tableName )
   {
      Vector table = null;

      try
      {
         ObjectInputStream in = new ObjectInputStream
         (
            new GZIPInputStream
            (
               new FileInputStream( tableName + ".dart" )                 
            )
         );
         
         table = (Vector) in.readObject();
         in.close();
         
         saveTable( tableName, table );
         
         Log.getInstance().writeEvent
         (
            new DartInfo( "Read from disk: " + tableName )
         );
      }
      catch( NotSerializableException nse )
      {
         // nse.printStackTrace();
      }
      catch( OptionalDataException ode )
      {
         ode.printStackTrace();
      }
      catch( IOException ioe )
      {
         //ioe.printStackTrace();
      }
      catch( ClassNotFoundException cnfe )
      {
         cnfe.printStackTrace();
      }
      
      return table;
   }
   
   /********************************************************************
   *
   *  Save the table to the dictionary.
   *  If we're low on memory, write the dictionary to disk first.
   *
   ********************************************************************/   
   public void saveTable( String name, Vector table )
   {
      tables.put( name, table );
      if ( Runtime.getRuntime().freeMemory() < CRITICAL_MEMORY )
         storeAllTables( tables.keys() );      
   }
   
   /********************************************************************
   *
   *  This function stores all tables to disk and wipes out
   *  the local hashtable.
   *
   ********************************************************************/   
   public void storeAllTables( Enumeration allTableNames )
   {
      while( allTableNames.hasMoreElements() )
      {
         String name = (String) allTableNames.nextElement();
         storeTable( name, (Vector)tables.get( name ) );
      }
      tables = null; // gc
      tables = new Hashtable();
   }
   /********************************************************************
   *
   *  This function stores the given table to disk.
   *
   ********************************************************************/   
   public void storeTable( String tableName, Vector table )
   {
      try
      {
         ObjectOutputStream out = new ObjectOutputStream
         (
            new GZIPOutputStream
            (
               new FileOutputStream( tableName + ".dart" )
            )
         );
         
         out.writeObject( table );
         out.close();
         Log.getInstance().writeEvent
         (
            new DartInfo( "Archived to disk: " + tableName + " (" + table.size() + " rows)" )
         );      
      }
      catch( IOException ioe )
      {
         ioe.printStackTrace();
      }
   }
   
   

   //
   //  Remove (and return) a table.
   //
   public Object removeTable( String tableName )
   {
      return tables.remove( tableName );
   }
   
      
   /**********************************************************************
   *
   *   Non-table-data can be stored and retrieved with these methods.
   *
   **********************************************************************/
   public void saveData( Object k, Object v )  
   {
      data.put(k, v);
   }

   public Object retrieveData( Object k ) 
   {
      return data.get(k);
   }

   public Object removeData( Object k )
   {
      return data.remove( k );
   }


   public static void main( String[] args )
   {
      Vector table = new Vector();
      
      //table.setTableName( "FuBar" );
      //table.add( new Row( new String[] { "a", "b", "c", "1", "2", "3" } ) );
      
      TableManager.getInstance().saveTable( "FuBar", table );
      
      Vector tobble = TableManager.getInstance().getTable( "FuBar" );
      
      System.out.println( "Memory: " + table.toString()  );
      System.out.println( "Disk:   " + tobble.toString() );
   }
   
}