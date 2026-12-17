package dart20.jail;

import java.io.*;
import java.net.*;
import java.util.*;
import dart20.*;    // udp
/***********************************************************
*
*   JailSend
*
***********************************************************/
class jail_send extends JailCommand
{
   public String describe()
   {
      return "send: sends commands to remote machine.";
   }

   public String synopsis()
   {
      return "(send (payload) )";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name
      
      Vector destination = (Vector) JailContext.getInstance().getData( jail_sethost.loginTable );
      Object data        = (Object) enum.nextElement();
      
      if ( ( data instanceof Vector ) == false )
      {
         return "send: payload must be a Vector";
      }

      String payload = "";
      Enumeration pls = ((Vector)data).elements();
      while( pls.hasMoreElements() )
         payload += jail_send.rebuildPayload( pls.nextElement() );
      
      int port = Integer.parseInt( (String) destination.elementAt(1) );
      
      //System.out.println( "Host   : " + destination.elementAt(0) 
      //                              + ":" 
      //                              + port );
      System.err.print( "[" + destination.elementAt(2) + "] " );
      //System.out.println( "Payload: " + payload );
      
      Object out      = null;
      Vector response = null;
      try
      {
         UDP.send( payload, 
                   (String) destination.elementAt(0), 
                   (String) destination.elementAt(1) );
                   
         response = UDP.receive( port+1 );
         out = JailParser.getInstance().parse( (String)response.elementAt( 2 ) );
         out = ((Vector)out).elementAt(0); // throw away the casing.
      }
      catch( UnknownHostException uhe )
      {
         return "Unknown host";
      }
      catch( IOException ioe )
      {
         ioe.printStackTrace();
         return "Send failed: " + ioe;
      }
      catch( ParseException pe )
      {
         //pe.printStackTrace();
         return "Response data not parsable: " + response;
      }
      
      return out;
   }
   
   static String rebuildPayload( Object in )
   {
      String out = "";
      if ( in instanceof String )
         out += (String) in + " ";
         
      if ( in instanceof Vector )
      {
         out += "(";
         Enumeration enum = ((Vector)in).elements();
      
         while( enum.hasMoreElements() )
         {
            Object e = enum.nextElement();
            out += rebuildPayload( e );
            out.trim();
         }
         out += ")";
      }
      return out;
   }
}