package dart20.jail;

import java.io.*;
import java.util.*;
import dart20.fw.*;  // for the RowPrinter pretty printer
import dart20.fw.log.*;
/*********************************************************************
*
*  JAIL - JAva Internal LISPlike engine
*
*********************************************************************/
public class Jail
{	
      private static Jail instance = null;
      Log log = Log.getInstance();
      
   public static Jail getInstance()
   {
      if ( instance == null )
         instance = new Jail();
      
      return instance;
   }
   
	private Jail() {}
	
	/******************************************************************
	*
	*   Run a JAIL string through the parser and interpreter.
	*
	******************************************************************/
	public String exec( String code )
	{
	   String out  = "[ no output ]";
	   
	   //System.out.println( code );
	   
	   try
	   {
         out = RowPrinter.print
         ( 
            JailInterpreter.getInstance().interpret
            ( 
               JailParser.getInstance().parse
               ( 
                  code 
               ) 
            )
         );
      }
      catch (RunTimeException rte) 
      {
         System.err.println(rte);
         System.err.println("SExp: " + rte.sexp);
         log.writeEvent
         (
            new DartError( rte + "SExp: " + rte.sexp )
         );
      } 
      catch (ParseException pe) 
      {
         System.err.println(pe);
         System.err.println("  Line: " + pe.lineNumber() +
                            " Token: " + pe.token());
         log.writeEvent
         (
            new DartError( "" + pe )
         );
      } 
      catch (Exception e) 
      {
         System.err.println("Jail Error: " );
         e.printStackTrace();

         log.writeEvent
         (
            new DartError( "Jail Error: " + e )
         );
      }	   
      
      return out + "\n";
	}
	
	/***************************************************************************
	*
	*   Gloms a file into a single line, in preparation for parsing.
	*
	***************************************************************************/
	public String process( String filename )
	{
	   String code = "";
	   String out  = "<! " + filename + " did not execute >";
	   
	   try
	   {
	      BufferedReader in = new BufferedReader( new FileReader( filename ) );
	      String foo;
	      
	      while( (foo = in.readLine()) != null )
	      {
	         if ( foo.trim().startsWith( "#"  ) == false
	          &&  foo.trim().startsWith( "//" ) == false
	          &&  foo.trim().startsWith( "<!" ) == false ) // comments
	            code += foo.trim() + " ";
	      }
	      	      
	      System.out.println( "Executing " + filename );
	      log.writeEvent( new DartInfo( "Executing " + filename ) );
	      out = exec( code );
	   }
	   catch (Exception e)
	   {
	      System.out.println( "File read error on " + filename );
	      log.writeEvent( new DartWarning( "File read error on " + filename ) );
	   }
	  
	   return out;
	}
	
   
   public static void main( String[] args )
   {
      Vector foo = new Vector();
      foo.addElement( "main()" );
      
      for( int i=0; i<args.length; i++ )
         foo.addElement( args[i] );
         
      JailCommand cli = new jail_cli();
      System.out.println
      ( 
         cli.eval
         ( 
            JailInterpreter.getInstance(), 
            foo
         ) 
      );
   }
}