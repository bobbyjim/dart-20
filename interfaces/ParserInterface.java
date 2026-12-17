package dart20.interfaces;

import java.io.*;
import java.util.*;

public interface ParserInterface
{
   public void    open( String filename ) throws FileNotFoundException;
   public void    close();
   
   public void    setState( ParsingState state );
   public String  getCurrentLine();
   public String  getNextLine();
   
   public boolean hasMoreTables();
   public String  getNextTableName();
   
   public boolean hasMoreRows();
   public Enumeration getNextRow();
}
