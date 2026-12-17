package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailDump
*
*   Dumps the contents of the data dictionary.
*
***********************************************************/
class jail_dump extends JailCommand
{
	   JailContext jc = JailContext.getInstance();
	   
   public String describe()
   {
      return "dump: dumps the contents of the data dictionary.";
   }

   public String synopsis()
   {
      return "(dump)";
   }
   
   Object run( Vector args )
   {
   	dump( "Data:   ", jc.data    );
   	dump( "IDs:    ", jc.ids     );
   	dump( "Funcs:  ", jc.functions   );
   	dump( "Scripts:", jc.scripts ); 
   	return "";
   }
   
   void dump( String header, Hashtable table )
   {
   	Enumeration keys = table.keys();
   	System.out.println( header );
   	while( keys.hasMoreElements() )
   	   System.out.println( keys.nextElement() );
   }
}