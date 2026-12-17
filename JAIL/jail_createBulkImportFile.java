package dart20.jail;

import java.io.*;
import java.util.*;
import dart20.fw.log.*;
/***********************************************************
*
*   JailCreateBulkImportFile
*
*   Runs expressions and appends output to the given file.
*
***********************************************************/
class jail_createBulkImportFile extends JailCommand
{
   public String describe()
   {
      return "createBulkImportFile: runs a group of expressions and sends output to a file.";
   }

   public String synopsis()
   {
      return "(createBulkImportFile  output_file  expr  expr...)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Log log = Log.getInstance();
      
      /////////////////////////////////////////////////
      
      String outname = (String) eval( enum.nextElement() );
      
      try
      {
         PrintWriter pw = new PrintWriter
         (
            new FileWriter( new File( outname ) )
         );
   
         JailContext.getInstance().setWriter( pw );
         
         log.writeEvent
         (
            new DartInfo( "Bulk Import file " + outname + " created." )
         );
   
         System.out.println( "\nBulk Import file " + outname + " created.\n" );      
   
         pw.println( "<! File created on " + Calendar.getInstance().getTime() + " >" );
   
         //////////////////////////////////////////////////
   
         while( enum.hasMoreElements() )
            pw.println( eval( enum.nextElement() ) );
   
            //Object next = enum.nextElement();
   //         System.err.println( next );
            //eval( next );
   
   
         pw.close();
   
         System.out.println( "\nBulk Import file " + outname + " closed.\n" );      

         log.writeEvent
         (
            new DartInfo( "Bulk Import file " + outname + " closed." )
         );
      }
      catch ( IOException ioe )
      {
         System.err.println( "Jail::createBulkImportFile(): IO ERROR: " + ioe );
         log.writeEvent
         (
            new DartError( "createBulkImportFile() I/O error: could not create file " + outname )
         );
         
         ioe.printStackTrace();
      }
      
      
      return null;
   }
}