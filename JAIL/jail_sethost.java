package dart20.jail;

import java.io.*;
import java.net.*;
import java.util.*;
/***********************************************************
*
*   JailSethost
*
***********************************************************/
class jail_sethost extends JailCommand
{
      static String loginTable = "login";
      
   public String describe()
   {
      return "sethost: attaches a user to a session.";
   }

   public String synopsis()
   {
      return "(sethost host port userid)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name
      
      String host = (String) eval( enum.nextElement() );
      String port = (String) eval( enum.nextElement() );
      String user = (String) eval( enum.nextElement() );
      
      System.out.println( "Host: " + host + ":" + port );
      
      Vector row  = new Vector();
      row.addElement( host );
      row.addElement( port );
      row.addElement( user );            
      JailContext.getInstance().putData( loginTable, row );
      
      return "Send() will be directed to " + host + ":" + port + " as " + user + "\n";
   }
}