package dart20.fw.parser;

import java.io.*;
import java.util.*;
import dart20.interfaces.*;

public class RowParsingState extends ParsingState
{
      static String KEYWORD = "TABLE";
      static String COMMENT = "#";
      static String FIELD_DELIMITER = "|";
      
      
   public boolean hasMoreTables( ParserInterface pi )
   {
      changeState( pi );
      return pi.hasMoreTables();
   }
   
   public String getNextTableName( ParserInterface pi )
   {
      return null;
   }
   
   public boolean hasMoreRows( ParserInterface pi ) 
   {
      String buffer = pi.getNextLine();
      
      if (buffer != null )
        if ((! buffer.startsWith( KEYWORD ))
           && (! buffer.startsWith( COMMENT ))
           && (buffer.length() > 0 ))
            return true;

      changeState( pi );
      return false;
   }
   
   
   public Enumeration getNextRow( ParserInterface pi )
   {
      return getNextRow( pi.getCurrentLine() );
   }  
   
   public Enumeration getNextRow( String line )
   {  
      Vector fields = new Vector();
      
      StringTokenizer tok = new StringTokenizer( line, FIELD_DELIMITER, true );
      
      while( tok.hasMoreElements() )
      {
         String dude = (String) tok.nextElement();
         
         if ( dude.equals( FIELD_DELIMITER ) == false )
         {
            fields.addElement( dude );
            
            // since we've read the field value, now
            // we can read the field's delimiter.
            if ( tok.hasMoreElements() )
               tok.nextElement();
         }
         else
         {
            // this IS the delimiter, implying that we have
            // read a null field.  So, add an empty string
            // to the row.
            fields.addElement( "" );
         }
         
         
      }
      
      return fields.elements();
   }
   
   public static void main( String[] args )
   {
      String foo = "christine buyang| b|c ||||f";

      RowParsingState rps = new RowParsingState();
      
      Enumeration e = rps.getNextRow( foo );
      
      //int count = 0;
      
      while( e.hasMoreElements() )
      {
         System.out.println( (String)e.nextElement() );
         
         if ( e.hasMoreElements() )
            System.out.println( "---" );
      }
   }
   
}