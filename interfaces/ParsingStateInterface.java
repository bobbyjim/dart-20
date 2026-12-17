package dart20.interfaces;

import java.io.*;
import java.util.*;

public interface ParsingStateInterface
{
   public void        setNextState     ( ParsingState    ns );
   public void        changeState      ( ParserInterface pi );
   public boolean     hasMoreTables    ( ParserInterface pi );
   public String      getNextTableName ( ParserInterface pi );
   public boolean     hasMoreRows      ( ParserInterface pi );
   public Enumeration getNextRow       ( ParserInterface pi );
}