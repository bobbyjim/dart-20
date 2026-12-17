package dart20.jail;


import java.util.*;
import dart20.fw.*;  // for RowBuilder() pretty-printer
import dart20.fw.log.*;
/*********************************************************
*
*   JailCommand - parent class of all JAIL commands.
*
**********************************************************/
abstract class JailCommand
{
      JailInterpreter interpreter;
      JailContext     jc = JailContext.getInstance();
      
   public JailCommand() {}
   
   public abstract String describe();
   public abstract String synopsis();
   
   Object eval( JailInterpreter ji, Vector args )
   {
      this.interpreter = ji;
      
      //
      //  Parse and Interpret debugging statement
      //
      //System.out.println( args );
      
      if ( (args.size() > 1)
        && (args.elementAt(1) instanceof String) )
      {
         String arg = (String)args.elementAt(1);
         
         if ( arg.equals( "help" ) ) return synopsis();
         if ( arg.equals( "desc" ) ) return describe() + "\n" + synopsis();
      }
 
      Object response = null;
      
      try
      {
         response = run( args );
      }
      catch( ClassCastException cce )
      {
         Log.getInstance().writeEvent
         (
            new DartError( "Class cast exception in " 
                           + jc.getID( "template" ) 
                           + " "
                           + args.elementAt(0)
                           + "()" + cce )
         );
         cce.printStackTrace();
      }
      catch( ArrayIndexOutOfBoundsException aioobe )
      {
         Log.getInstance().writeEvent
         (
            new DartError( "Array index out of bounds in " 
                           + jc.getID( "template" ) 
                           + " "
                           + args.elementAt(0)
                           + "()" + aioobe )
         );
         aioobe.printStackTrace();
      }
      catch( NoSuchElementException nsee )
      {
         Log.getInstance().writeEvent
         (
            new DartError( "No such element exception in " 
                           + jc.getID( "template" ) 
                           + " "
                           + args.elementAt(0)
                           + "()" + nsee )
         );
         nsee.printStackTrace();
      }
      
      return response;
   }
   
   abstract Object run( Vector args );   
   
   public Object eval( Object dude )
   {
      if ( dude == null ) return "";
      
      try
      {
         return interpreter.evaluateSExp( dude );
      }
      catch( RunTimeException rte )
      {
         return "Runtime Exception";
      } 
   }


   //
   //  Adds all remaining args to the given Table.
   //
   void populate( Vector args, Vector tab )
   {
      Enumeration enum = args.elements();
      
      while( enum.hasMoreElements() )
      {
         Object critter = eval( enum.nextElement() );
         
         if ( critter instanceof Vector )
         
            tab.addElement( RowBuilder.buildRow( ((Vector)critter).elements() ) );
           
         else
         {
            Vector row = RowBuilder.buildRow( critter );
            tab.addElement( row );
         }
      }
   }
   

   String toString( Object elem )
   {
         String out = "";
         
      if ( elem instanceof Vector )
      {
         Enumeration e = ((Vector)elem).elements();
         
         if ( e.hasMoreElements() )
            out += toString( e.nextElement() );
            
         while ( e.hasMoreElements() )
            out += " " + toString( e.nextElement() );
      }
      else
         out = "" + elem;
         
      return out;
   }
}