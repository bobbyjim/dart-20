package dart20.fw;

import java.io.*;
import java.util.*;
import java.util.zip.*;

public class Archiver
{
   Hashtable archives;
   int CRITICAL_MEMORY = 500000;
   
   public Archiver() 
   {
      archives = new Hashtable();
   }
      
   public void setCriticalMemoryLevel( int level )
   {
      CRITICAL_MEMORY = level;
   }
   
   public int getCriticalMemoryLevel()
   {
      return CRITICAL_MEMORY;
   }
   
   public boolean memoryAtCriticalLevel()
   {
      return Runtime.getRuntime().freeMemory() < CRITICAL_MEMORY;
   }
   
   /*******************************************************************
   *
   *    getArchive()
   *
   *    First check to see if the archive is in memory. 
   *    If it's not, then seek to disk for the requested archive.
   *    If it's not there, then create a new archive.
   *
   *******************************************************************/   
   public Serializable getArchive( String archiveName ) 
   {
      Serializable archive = (Serializable) archives.get( archiveName );
      
      if ( archive == null ) 
         archive = loadArchive( archiveName );
      
      if ( archive == null )
         archive = new Hashtable();
         
      return archive;
   }
   
   /********************************************************************
   *
   *  Save the archive to the dictionary.
   *  If we're low on memory, write the dictionary to disk first.
   *
   ********************************************************************/   
   public void setArchive( String name, Serializable archive )
   {
      archives.put( name, archive );
      
      if ( memoryAtCriticalLevel() )
         storeArchives( archives.keys() );      
   }
   
   /********************************************************************
   *
   *  This function reads the given archive from disk.
   *
   ********************************************************************/   
   public Serializable loadArchive( String archiveName )
   {
      Serializable archive = null;

      try
      {
         ObjectInputStream in = new ObjectInputStream
         (
            new GZIPInputStream
            (
               new FileInputStream( archiveName + ".r" )                 
            )
         );
         
         archive = (Serializable) in.readObject();
         in.close();
         
         setArchive( archiveName, archive );

         /*         
         Log.getInstance().writeEvent
         (
            new DartInfo( "Read from disk: " + archiveName )
         );
         */
         System.err.println( "Read from disk: " + archiveName );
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
      
      return archive;
   }
   
   
   /********************************************************************
   *
   *  This function stores all archives to disk and wipes out
   *  the local hashtable.
   *
   ********************************************************************/   
   public void storeArchives( Enumeration archiveNames )
   {
      while( archiveNames.hasMoreElements() )
      {
         String name = (String) archiveNames.nextElement();
         storeArchive( name, (Serializable) archives.get( name ) );
      }
      archives = null; // gc
      archives = new Hashtable();
   }
   
   
   /********************************************************************
   *
   *  This function stores the given archive to disk.
   *
   ********************************************************************/   
   public void storeArchive( String name, Serializable archive )
   {
      try
      {
         ObjectOutputStream out = new ObjectOutputStream
         (
            new GZIPOutputStream
            (
               new FileOutputStream( name + ".r" )
            )
         );
         
         out.writeObject( archive );
         out.close();
         /*
         Log.getInstance().writeEvent
         (
            new DartInfo( "Archived to disk: " + name )
         );
         */
         System.err.println( "Archived to disk: " + name );      
      }
      catch( IOException ioe )
      {
         ioe.printStackTrace();
      }
   }

   //
   //  Remove (and return) an archive.
   //
   public Object removeArchive( String name )
   {
      return archives.remove( name );
   }

}