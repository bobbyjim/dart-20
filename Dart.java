package dart20;

import java.io.*;
import java.util.*;

import dart20.fw.log.*;
import dart20.interfaces.*;
import dart20.fw.parser.*;
import dart20.fw.*;
import dart20.jail.*;

/********************************************************************************
*
*   Dart 2.0
*
*   The conversion from 1.6 datafill to a 2.0-acceptable bulk import file.
*
********************************************************************************/
public class Dart
{ 
      static  Dart instance = null;
      String       infile  = "dart.tmp";
      Enumeration  ados;
      
   // constructor
   
   private Dart() {}
   
   public static Dart getInstance()
   {
      if (instance == null)
         instance = new Dart();
         
      return instance;
   }
   
   
   
   /********************************************************************
   *
   *  getFilenames()
   *
   *  Returns an Enumeration of Strings encountered in the file.
   *  The assumption is that each String represents a file name.
   *
   ********************************************************************/
   /*
   Enumeration getFilenames( String filename )
   {
      Vector filenames = new Vector();
      try
      {
         BufferedReader in = new BufferedReader( new FileReader( filename ) );
         String foo;
         
         while( (foo = in.readLine()) != null )
         {
            if ( foo.length() > 3 )
               filenames.addElement( foo.trim() );
         }
         
         in.close();
      }
      catch( Exception e )
      {
         Log.getInstance().writeEvent
         (
            new DartError( "Cannot open " 
                         + filename 
                         + "\n" 
                         + "       " + e )
         );

         System.err.println( "Error reading " + filename );
         return null;
      }
      
      return filenames.elements();
   }
   */

   /********************************************************************
   *
   *   init()
   *
   *      opens the log system
   *      removes old temp files
   *      calls readTableData on command line args.
   *
   ********************************************************************/
   /*
   public void init( String datafile, String adofile ) 
   {           
   	Enumeration data = getFilenames( datafile );
   	            ados = getFilenames( adofile );
   	            
   	if ( data == null || data.hasMoreElements() == false )
   	   return;
   	   
   	String infile = (String) data.nextElement();
      this.infile = infile;
      
      try
      {
         Log.getInstance().open( infile );
      } 
      catch (IOException e) 
      {
         System.err.println( "Dart.init(): " + e );
      }

      cleanOutOldTables();

      System.out.println( "Reading in 1.6 data..." );
      readTableData( infile );
      while( data.hasMoreElements() )
         readTableData( (String) data.nextElement() );
         
      printTableStats();
   }
   */
   
   
   //
   //  Run the config file as a Jail script.
   //
   public void runJail( String script )
   {
      cleanOutOldTables();

      try
      {
         Log.getInstance().open( script );
      } 
      catch (IOException e) 
      {
         System.err.println( "Dart.init(): " + e );
      }

      Jail.getInstance().process( script );
      
      printTableStats();
      
      finish();
   }
   

   /********************************************************************
   *
   *  cleanOutOldTables()
   *
   *  Deletes any old tables left over from previous, unfinished work.
   *
   ********************************************************************/
   public void cleanOutOldTables()
   {
      String[] tableFiles = (new File( "." )).list
      ( 
         new FilenameFilter()
         {
            public boolean accept( File dir, String name )
            {
               if ( name.endsWith( ".dart" ) )
                  return true;
               else
                  return false;
            }
         }
      );
      
      if ( tableFiles.length > 0 )
         System.out.println( "Removing temporary files." );

      for( int i=0; i<tableFiles.length; i++ )
      {
         (new File( tableFiles[i] )).delete();
      }
   }
   
   ////////////////////////////////////////////////////////////////////
   //
   //  Table-statistic-related fields
   //
   ////////////////////////////////////////////////////////////////////
   int tableCount      = 0;
   int totalRows       = 0;
   int emptyTableCount = 0;
   
   String printTableStats()
   {
      String stats = "Table count: " 
                     + tableCount 
                     + " Empty: "
                     + emptyTableCount
                     + " Row count: " 
                     + totalRows;
                     
      Log.getInstance().writeEvent
      (
         new DartInfo( stats )
      );
      
      return "\nDone.\n" + stats; 
   }
   


   /********************************************************************
   *
   *   openParser() - Opens the parser.
   *
   ********************************************************************/
   private ParserInterface openParser( String filename )
   {
      ParserInterface parser = new Parser();
            
      try
      {
        parser.open( filename );
      }
      catch( IOException ioe )
      {
         Log.getInstance().writeEvent
         (
            new DartError( "Cannot open " 
                         + filename 
                         + "\n" 
                         + "       " + ioe )
         );

         finish();
      
         System.exit(1);
      }
      return parser;      
   }


   /********************************************************************   
   *
   *   readTableData()
   *
   *   Iterates through all tables
   *   & processes all rows.
   *
   ********************************************************************/
   public void readTableData( String filename )
   {
      TableManager    mgr     = TableManager.getInstance();
      ParserInterface parser  = openParser( filename );
      Log             logfile = Log.getInstance();
      
      Log.getInstance().writeEvent
      (
         new DartInfo( "Parsing file: " + filename )
      );
      System.out.println( "Reading data from " + filename );
      
      while( parser.hasMoreTables() )
      {
         String tableName = parser.getNextTableName();         
         Vector table     = mgr.getTable( tableName );
         
         while( parser.hasMoreRows() )
            table.addElement( RowBuilder.buildRow( parser.getNextRow() ) );

         mgr.saveTable( tableName, table );
         
         if ( table.size() == 0 ) 
            emptyTableCount++;
            
         totalRows += table.size();
         tableCount++;
      }

      parser.close();
   }


   
   /********************************************************************
   *
   *   Iterates through all processed tables
   *      dumps them to output.
   *
   ********************************************************************/
   /*
   public void process() throws IOException 
   {
      Log log = Log.getInstance();
      
      StringTokenizer tok = new StringTokenizer( infile, "." );
      String outname = tok.nextToken();
      
      outname += "_conv.txt";

      PrintWriter pw = new PrintWriter
      (
         new FileWriter( new File( outname ) )
      );
   
      log.writeEvent
      (
         new DartInfo( "Output file opened: " + outname )
      );

      System.out.println( "\nOutput file " + outname + " opened.\n" );      

      pw.println( "<! File created on " + Calendar.getInstance().getTime() + " >" );
            
      Jail jail = Jail.getInstance();

      System.out.println( "Executing scripts..." );
      if ( ados != null )
         while( ados.hasMoreElements() )
         {
            String template = (String) ados.nextElement();
            if ( template.startsWith( "#" ) == template.startsWith( "//" ) )
            {
               JailContext.getInstance().putID( "template", template );
               pw.println( jail.process( ".\\templates\\" + template ) );
            }
         }
      
      pw.close();

      log.writeEvent
      (
         new DartInfo( "Output file closed: " + outname )
      );
   }
   */
   
   /********************************************************************
   *
   *   finish()
   *
   *   Shuts everything down.
   *
   ********************************************************************/
   public void finish()
   {
      cleanOutOldTables();  
      try
      {    
         Log.getInstance().close();
      }
      catch( Exception e )
      {
         //System.err.println( "log file error." );
      }
   }
   
   //
   //  SYNOPSIS
   //
   private static void synopsis()
   {
      System.err.println
      ( 
           "SYNOPSIS: Dart dart_config_script\n\n"
         + "The config script specifies the name of the output file plus\n"
         + "directives to load old datafill files and apply new conversion\n"
         + "scripts.  The config script begins with the main function call\n"
         + "and the name of the output file to create:\n\n"
         
         + "   (createBulkImportFile  gps_db_conv.txt\n\n"
         
         + "   After this comes a series of commands to read in old datafill,\n"
         + "   default data, etc:\n\n"
         
         + "      (read_dbexport gps_db.txt)\n"
         + "      (read_dbexport defaults.txt)\n"
         + "      (read_dbexport util.txt)\n\n"
         
         + "   The last set of commands apply conversion functions to the old\n"
         + "   datafill. Often, the command order here is critical.\n\n"
         
         + "      (apply Site.jail)\n"
         + "      (apply User_Administration.jail)\n"
         + "      (apply User_Account.jail)\n\n"
         
         + "   If the command-line interface is needed (for debugging, for instance),\n"
         + "   the cli script is appended:\n\n"
         
         + "      (apply cli.jail)\n\n"
         
         + "   Finally, the script ends with a close-parenthesis.\n\n"
         
         + "   )\n"
      );
                       
      System.exit(0);
   }
   
      
   /********************************************************************
   *
   *   Main loop.
   *
   ********************************************************************/
   public static void main( String[] args ) throws IOException
   {
      System.out.println( "\n\n"
                        + "vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvwvwvvvv\n\n"
                        + "               D A R T 2 0              \n\n"
                        + "vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvwvwvvvv\n" );


      String data = null;
      String ados = null;

      Dart dart = Dart.getInstance();
            
      if ( args.length == 0 )
         Dart.synopsis();
         
      for( int i=0; i<args.length; i++ )
      {
         dart.runJail( args[i] );
      }

      
      System.exit(0);
   }
}