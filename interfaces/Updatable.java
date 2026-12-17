package dart20.interfaces;

import java.util.*;

public interface Updatable 
{
   public boolean      nameChange();
   public String       getNewName();
   public boolean      printNow();
   public boolean      saveTable();
   public Enumeration  getLeadingTables();
   public Enumeration  getTrailingTables();
   public RowInterface run( RowInterface ti ) throws Exception;
}