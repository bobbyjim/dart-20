package dart20.jail;

import java.io.*;
import java.net.*;
import java.util.*;
import dart20.*;   // udp
/***********************************************************
*
*   JailListen
*
*   Fire up the Jail UDP server at the given port.
*
***********************************************************/
class jail_listen extends JailCommand implements Runnable
{
   String out = null;
   
   public String describe()
   {
      return "listen: fires up the Jail UDP server.";
   }

   public String synopsis()
   {
      return "(listen)";
   }
   
   Object run( Vector args )
   {
      run();
      return out;
   }
   
   public void run()
   {
      int port  = 10010;
      int pause = 1;
      
      System.out.println( "listening on port " + port );
      while( pause > 0 ) try
      {
         System.out.println( "Time: " + Calendar.getInstance().getTime() );
         
      	Vector      packet = UDP.receive( port );
      	InetAddress host   = (InetAddress) packet.elementAt(0);
      	Integer     rport  = (Integer)     packet.elementAt(1);
      	String      msg    = (String)      packet.elementAt(2);
      	
      	System.err.println( "Evaluating: " + msg + " from " + host + ":" + rport );
      	
      	Object parsed   = eval( JailParser.getInstance().parse( msg ) );
      	String response = jail_send.rebuildPayload( parsed );
      	
       	UDP.send( response, host, rport.intValue()+1 );
       	
         out = response;
       	
      	Thread.sleep( pause * 1000 );
      }
      catch( Exception e )
      {
      	e.printStackTrace();
      }
   }
}