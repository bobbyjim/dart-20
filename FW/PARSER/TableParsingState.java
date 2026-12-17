package dart20.fw.parser;

import java.io.*;
import java.util.*;
import dart20.interfaces.*;

/************************************************************
*
*  TableParsingState
*
*  This State runs when the parser is reading table data.
*  It is responsible for detecting a table header, returning
*  the header information, and setting the parser to the row 
*  parsing state.
*
************************************************************/
public class TableParsingState extends ParsingState
{
      static String KEYWORD = "TABLE";
      
   public boolean hasMoreTables( ParserInterface pi ) 
   {
      String tableHeader;
      
      if ( (tableHeader = pi.getCurrentLine()) != null )
         return tableHeader.startsWith( KEYWORD );
      
      if ( (tableHeader = pi.getNextLine()) != null )
         return tableHeader.startsWith( KEYWORD );
         
      return false;
   }

   public String getNextTableName( ParserInterface pi )
   {
      StringTokenizer tok = new StringTokenizer( pi.getCurrentLine(), " " );
      String junk      = tok.nextToken();
      String tableName = tok.nextToken();
    
      changeState( pi );
      return tableName;
   }
   
   public boolean hasMoreRows( ParserInterface pi )
   {
      return false;
   }
   
   public Enumeration getNextRow( ParserInterface pi )
   {
      changeState( pi );
      return pi.getNextRow();
   }
}