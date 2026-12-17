package dart20.jail;


import java.io.*;
import java.util.*;

public class JailInterpreter
{
      static JailInterpreter instance = null;
      JailContext jc;
      
   public static JailInterpreter getInstance()
   {
      if ( instance == null )
         instance = new JailInterpreter();
         
      return instance;
   }
   
   private JailInterpreter() 
   {
      jc = JailContext.getInstance();
   }

   
   /***********************************************************************
   *
   *  interpret
   *
   *  This method is the top level entry into the interpreter.
   *
   ***********************************************************************/
   public Object interpret (Object sExp) throws RunTimeException
   {
      // at the top level we want to evaluate each sexp in a quoted list
      // intstead of simply returning the list like evaluateSExp would do
      if (sExp instanceof Vector) 
      {
         Vector exprs = (Vector) sExp;
         Object result = null;

         Enumeration elems = exprs.elements();
         while ( elems.hasMoreElements() ) 
         {
            result = evaluateSExp( elems.nextElement() );
         }

         return result;
      } 
      else 
      {
         return evaluateSExp( sExp );
      }
   }
   
   /***********************************************************************
   *
   *  evaluateSExp
   *
   *  This method evaluates an S-Expression.
   *
   ***********************************************************************/
   Object evaluateSExp (Object sexp) throws RunTimeException
   {
      if ( sexp == null ) return "null";
      
         else 
      
      if ( sexp instanceof Literal )  // literals are just that!
         return sexp;
         
         else 
               
      if ( sexp instanceof Vector )
      {
      	// This might be a call, or it might simply be a collection.
      	// If the first member is a valid function call, then it's
      	// a function.

         Object first = ((Vector) sexp).elementAt( 0 );
         
         if ( first instanceof String )
         {  
            //
            //  Special ops
            //
            if ( ((String)first).equals( "+" ) ) first = "add"; else
            if ( ((String)first).equals( "-" ) ) first = "sub"; else
            if ( ((String)first).equals( "*" ) ) first = "mul"; else
            if ( ((String)first).equals( "/" ) ) first = "div"; else
            if ( ((String)first).equals( "%" ) ) first = "mod";
               
         	try
         	{
               JailCommand comm = jc.getFunction( (String) first );
                                 
               return comm.eval( this, (Vector) sexp ); // command + args
            }
            catch( ClassNotFoundException cnfe )
            {
            }
         }
         return parseStructure( sexp ); // simply a collection
      }
      
         else 
         
      if ( ((String) sexp).startsWith( "\"" )
        && ((String) sexp).endsWith( "\"" ) )
      {
         ////////////////////////////////////////////////////////
         //
         //  Special Case: expressions within double quotes
         //
         //  Expressions within double quotes are evaluated
         //  and retain their quotes.
         //
         ////////////////////////////////////////////////////////
         String inner = (String) sexp;
         inner = inner.substring( 1, inner.length()-1 );
         
         //if ( inner.startsWith( "$") )
         //   System.err.println( inner );
         
         return "\"" + evaluateSExp( inner ) + "\"";
      }
      if ( ((String) sexp).startsWith( "$" ) )
      {
         //
         //  This is a Jail ID
         //
         String e = (String) sexp;

         if ( e.endsWith( "]" ) ) // an index!
         {
            ////////////////////////////////////////////////////////////////
            //
            //  Special Case: array index shortcut
            //
            //  Identifiers with index brackets after them are
            //  treated like arrays, and are indexed accordingly.
            //
            ////////////////////////////////////////////////////////////////
            String id    = e.substring( 0, e.indexOf( "[" ) );
            String index = e.substring( e.indexOf( "[" )+1, e.length()-1 );
            int    i     = Integer.parseInt( (String)evaluateSExp( index ) );
            
            Object o = evaluateSExp( jc.getID( id ) );
            if ( o instanceof Vector )
            {
               return ((Vector)o).elementAt( i );
            }
            else
            {
               throw new RunTimeException( "Error: " + e + " is not a list", null );
            }
         }
         else
         {
            return evaluateSExp( jc.getID( sexp ) );
         }
      }
      else
         
      if ( ((String) sexp).startsWith( "@" ) )
      
         //
         //  This is a Jail table
         //
         return evaluateSExp( jc.getData( sexp ) );
         
      else
      
      if ( ((String) sexp).startsWith( "#" ) )
      
         //
         //  This is a static variable.
         //
         return evaluateSExp( jc.getData( sexp ) );
         
      else
      
      if ( ((String) sexp).startsWith( "&" ) )
      
         //
         //  This is a Jail script
         //
         return evaluateSExp( jc.getScript( (String)sexp ) );
      
      else
      
      if ( ((String) sexp).equals( "\\n" ) )
      
         return "\n";
         
      else
      
      if ( ((String) sexp).indexOf( ".." ) > 0 )
      {
         String range = (String)sexp;
         int i = range.indexOf( ".." );
         int begin = Integer.parseInt( range.substring( 0, i ) );
         int end   = Integer.parseInt( range.substring( i+2 )  );
         
         //System.err.println( begin + " to " + end );
         
         Vector v = new Vector( end - begin + 1 );
         
         for( int x=begin; x<=end; x++ )
            v.addElement( "" + x );
            
         return v;
      }
      
      else
      
         return sexp;  // an atom (String)
   }
   
   
   /****************************************************************
   *
   *   parseStructure
   *
   *   This method treats the passed-in object as a structure
   *   array -- that is, it is not a function call but a simple
   *   list.  Each member of this list is evaluated, and the
   *   resulting Vector of values is returned.
   *
   ****************************************************************/
   Object parseStructure( Object obj ) throws RunTimeException
   {
      Enumeration v = ((Vector) obj).elements();
      Vector out    = new Vector();
      
      while( v.hasMoreElements() )
         out.addElement( evaluateSExp( v.nextElement() ) );

      return out;
   }
}   
