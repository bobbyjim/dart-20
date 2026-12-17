package dart20.interfaces;

import java.io.*;
import java.util.*;

public abstract class ParsingState implements ParsingStateInterface
{
  private ParsingState nextState;
      
  public void setNextState( ParsingState ns )
   {
      nextState = ns;
   }
   
  public void changeState( ParserInterface pi )
   {
      pi.setState( nextState );
   }
   
   public abstract boolean     hasMoreTables    ( ParserInterface pi );
   public abstract String      getNextTableName ( ParserInterface pi );
   public abstract boolean     hasMoreRows      ( ParserInterface pi );
   public abstract Enumeration getNextRow       ( ParserInterface pi );
}