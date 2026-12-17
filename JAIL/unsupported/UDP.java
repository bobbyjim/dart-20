package dart20;

import java.net.*;
import java.io.*;
import java.util.*;

public class UDP
{
   public static void send( String msg, String host, String port )
                      throws IOException
   {
      send( msg, 
            InetAddress.getByName( host ), 
            Integer.parseInt( port ) );
   }
   
   public static void send( String msg, InetAddress addr, int port )
                      throws IOException
   {
      byte[] msgb = msg.getBytes();
         
      DatagramPacket packet = new DatagramPacket
      ( 
         msgb, msgb.length, addr, port+1
      );
      
      DatagramSocket socket = new DatagramSocket
      ( 
         port, addr 
      );
         
      socket.send( packet );
      socket.close();
   }
   
   public static Vector receive( int port )
                        throws IOException
   {
      DatagramSocket socket = new DatagramSocket( port+1 );

      DatagramPacket packet = new DatagramPacket
      ( 
         new byte[1023], 1023
      );

      socket.receive( packet );
      socket.close();
      
      Vector out = new Vector(3);
      out.addElement( packet.getAddress() );
      out.addElement( new Integer(packet.getPort()) );
      out.addElement( (new String( packet.getData() )).trim() );
      
      return out;
   }
}