package dart20.fw.log;

import dart20.interfaces.*;

import java.util.*;
import java.io.*;
import java.text.*;
/***********************************************************
*
*  Log <<singleton>>
*
*************************************************************/

/***********************************************************
*
*   This class manages the logfile.  It provides
*   methods for logging information to disk during
*   the data conversion process.
*
************************************************************/
public class Log implements LogInterface
{
      private static Log instance;
      private static PrintWriter out = null;
         

   private Log() { /* do nothing */ }

   
   public static Log getInstance()
   {
      if ( instance == null )
         instance = new Log();
         
      return instance;
   }



   public void open( String filename ) throws IOException
   {
      int dot = filename.lastIndexOf( '.' );
      
      if ( dot > -1 )
         filename = filename.substring( 0, dot )
                  + ".log";
      else
         filename += ".log";
         
      out = new PrintWriter( new FileWriter( filename ) );  
      
      writeEvent
      (
         new DartInfo( "Logfile " + filename + " opened on " + getDate() )
      );
   }
   


   public void close()
   {
      writeEvent
      (
         new DartInfo( "Logfile closed on " + getDate() )
      );
      out.close();
   }


   
   private String getDate()
   {
      DateFormat df = DateFormat.getDateTimeInstance( DateFormat.SHORT,
                                                      DateFormat.LONG );
      return df.format( new Date() );
   }   


   public PrintWriter getPrintWriter()
   {
      return out;
   }
   
   /**************************************************************
   *
   *  writeEvent()
   *
   *  The core method for the Log class.  It writes the given
   *  log message to the logfile.
   *
   **************************************************************/
   public void writeEvent( MessageInterface msg ) 
   {
      if ( out != null )
         out.println( msg.getMessage() );
      else
         System.err.println( msg.getMessage() );
   }

   /**************************************************************
   *
   *   HTML wrapper methods
   *
   **************************************************************/
   private static String htmlBullet( String msg )
   {
      return "<bl>" + msg + "</bl>";
   }

   private static String htmlHeader( String msg )
   {
      return "<font size=+2><i>" + msg + "</i></font>";
   }
   
}