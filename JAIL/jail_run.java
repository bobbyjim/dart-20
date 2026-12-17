package dart20.jail;

import java.io.*;
import java.util.*;
import dart20.fw.log.*;
/***********************************************************
*
*   JailRun
*
*   Runs expressions and appends output to the given file.
*
***********************************************************/
class jail_run extends JailCommand
{
   public String describe()
   {
      return "run: runs a group of expressions and sends output to a file.";
   }

   public String synopsis()
   {
      return "(run output_file expr expr...)";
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
   
         log.writeEvent
         (
            new DartInfo( "Output file opened: " + outname )
         );
   
         System.out.println( "\nOutput file " + outname + " opened.\n" );      
   
         pw.println( "<! File created on " + Calendar.getInstance().getTime() + " >" );
   
         //////////////////////////////////////////////////
   
         while( enum.hasMoreElements() )
            pw.println( eval( enum.nextElement() ) );
   
            //Object next = enum.nextElement();
   //         System.err.println( next );
            //eval( next );
   
   
         pw.close();
   
         System.out.println( "\nOutput file " + outname + " closed.\n" );      

         log.writeEvent
         (
            new DartInfo( "Output file closed: " + outname )
         );
      }
      catch ( IOException ioe )
      {
         System.err.println( "Jail::run(): IO ERROR: " + ioe );
         log.writeEvent
         (
            new DartError( "run() I/O error: could not create file " + outname )
         );
         
         ioe.printStackTrace();
      }
      
      
      return null;
   }
}