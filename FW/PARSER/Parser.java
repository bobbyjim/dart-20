package dart20.fw.parser;

import java.io.*;
import java.util.*;
import dart20.interfaces.*;

public class Parser implements ParserInterface
{
      private BufferedReader in;
      private String         buffer;
      
      private static RowParsingState   ROW_PARSER   = new RowParsingState();
      private static TableParsingState TABLE_PARSER = new TableParsingState();

      private ParsingState   state;
      
   public Parser()
   {
      ROW_PARSER.setNextState( TABLE_PARSER );
      TABLE_PARSER.setNextState( ROW_PARSER );
      
      setState( TABLE_PARSER );
   }
   
   public void open( String filename )
               throws FileNotFoundException
   {
      in = new BufferedReader
      (
         new FileReader( filename )
      );
   }
   
   public void close()
   {
      try
      {
         in.close();
      }
      catch( IOException ioe )
      {
         System.err.println( ioe );
      }
   }
   
   public String getNextLine()
   {
      try
      {
         buffer = in.readLine();
      }
      catch( IOException ioe )
      {
         System.err.println( ioe );
         buffer = null;
      }
      
      return buffer;
   }
   
   public String getCurrentLine()
   {
      return buffer;
   }
   
   public void setState( ParsingState state )
   {
      this.state = state;
   }

   public boolean hasMoreTables()
   {
      return state.hasMoreTables( this );
   }
   
   public String getNextTableName()
   {
      return state.getNextTableName( this );
   }
   
   
   public boolean hasMoreRows()
   {
      return state.hasMoreRows( this );
   }
   
   public Enumeration getNextRow()
   {
      return state.getNextRow( this );
   }
   
}
