package dart20.jail;

import java.util.*;
import dart20.fw.*;
/***********************************************************
*
*   jail_build
*
*   Creates an EDO or Table row.  The entity created
*   depends solely on the object's naming convention:
*
*   EDO:     '<' + EDO name + '>'
*   Table:   everything else
*
*   Examples:
*
*       (build <Local SSP> (quote fubar))    # EDO <Local SSP>
*
*       (build yadda a b c d)                # Table yadda
*
*
***********************************************************/
public class jail_build extends JailCommand 
{
      JailContext  jc = JailContext.getInstance();
      TableManager tm = TableManager.getInstance();
      
      
   public String describe()
   {
      return "build: builds an EDO.";
   }

   public String synopsis()
   {
      return "(build <edo-name> (data))";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      String tableName  = toString( eval (enum.nextElement() ) );
      
      Object obj = eval( enum.nextElement() );
      
      if ( (obj instanceof Vector) == false )
      {
      	Vector v = new Vector(1);
      	v.add( obj );
      	obj = v;
      	//return obj;
         //System.err.println( "Syntax error: member must be a list" );
         //return "";
      }  
      
      Enumeration data = ((Vector)obj).elements();
      
      if ( tableName.startsWith( "<" ) ) 
      
         return "{ " 
              + tableName 
              + ((String)buildEdo( tableName, data ))
              + " }\n";
         
      else  
      
         return buildTable( tableName, data );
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
         
         if ( (dude instanceof String) && ((String)dude).startsWith( "{" ) )
         {
            adds += "\n   " + RowPrinter.println( dude ).trim();
         }
         else
         { 
            adds += RowPrinter.print( dude );
         }         
      }
      
      jc.putData( tableName, tab );
      
      return adds;
   }
   

   //
   //  Tables use the TableManager context
   //
   Object buildTable( String tableName, Enumeration data )
   {
      Vector tab = tm.getTable( tableName );
      
      while( data.hasMoreElements() )
      {
         Object dude = eval( data.nextElement() );
         Vector row;
         
         if ( ( dude instanceof Vector ) == false )
         {
            row  = new Vector();
            row.addElement( dude );
         }
         else
            row = (Vector) dude;
         
         tab.addElement( row );
      }
      
      tm.saveTable( tableName, tab );
      
      return "";
   }
}