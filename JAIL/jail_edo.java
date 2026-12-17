package dart20.jail;

import java.util.*;
import dart20.fw.*;
/***********************************************************
*
*   jail_edo
*
*   Creates an EDO.
*
*   Examples:
*
*       (build (q(Local SSP)) (body))
*
*
***********************************************************/
public class jail_edo extends JailCommand 
{
      JailContext  jc = JailContext.getInstance();
      
      
   public String describe()
   {
      return "edo: builds an EDO.";
   }

   public String synopsis()
   {
      return "(edo edo-name (data))";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      String tableName  = "<" + toString( eval (enum.nextElement() ) ) + ">";
      
      String out = "{ " + tableName + " ";
      
      Object obj = eval( enum.nextElement() );
      
      if ( (obj instanceof Vector) == false )
      {
         System.err.println( "Syntax error: member must be a list" );
         return "";
      }  
      else
      {
         Enumeration data = ((Vector)obj).elements();
         
         return out + ((String)buildEdo( tableName, data )).trim() + " }\n";
      }
   }
   
   
   //
   //   EDOs use the JailContext object
   //
   Object buildEdo( String tableName, Enumeration data )
   {
      Vector tab  = (Vector) jc.getData( tableName );
      String adds = "";
      
      if ( tab == null )
         tab = new Vector();
         
      while( data.hasMoreElements() )
      {
         Object dude = eval( data.nextElement() );
         Vector row  = new Vector();
         row.addElement( dude );
         
         tab.addElement( row );
         
         adds += " " + RowPrinter.print( dude );
      }
      
      jc.putData( tableName, tab );
      
      return adds;
   }
}
