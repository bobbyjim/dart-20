package dart20.jail;

import java.io.*;
import java.util.*;

public class JailParser
{
      static JailParser instance = null;
      
	   class EndOfListException extends Exception {}
	
	public static JailParser getInstance()
	{
	   if ( instance == null )
	      instance = new JailParser();
	      
	   return instance;
	}
	
	private JailParser() {}
	
   public Vector parse( String foo ) 
   throws 
          ParseException
   {
   	StringTokenizer tokenizer = new StringTokenizer( foo, "<>()' ", true );
		Vector          list      = new Vector();
		
		try
		{
			Object expr;
			while( ( expr = parseSExp( tokenizer ) ) != null ) 
			   list.addElement( expr );
		}
      catch (EndOfListException eole) 
      {
         throw new ParseException
         (
            "Unbalanced close parenthesis.", 0, ")" // tokenizer.lineno(), ")"
         );
      }
      
      return list;      
	}
	
	
	Object parseSExp( StringTokenizer tokenizer ) 
	throws 
	       EndOfListException, 
	       ParseException
	{
	   if ( tokenizer.hasMoreTokens() == false ) return null;
	   
		String tok  = tokenizer.nextToken();
		Vector list = new Vector();

/*		
		if ( tok.equals( "'" ) )
		{
		   list = new Literal();
		   tok  = tokenizer.nextToken();
		}
*/		
		   
		if ( tok.equals( "<" ) ) tok = grabEdoName( tokenizer );
	

	   
		if ( tok.equals( "(" ) ) 
		{
         try 
         {
            Object expr;
            while( ( expr = parseSExp( tokenizer ) ) != null) 
               list.addElement( expr );

            // EOF
            throw new ParseException
            (
               "Premature end of sexp.", 0, "" // _scanner.lineno(), ""
            );

         } 
         catch (EndOfListException e) 
         {
            return list;
         }
      }
		
		else
		   
		   if ( tok.equals( ")" ) ) throw new EndOfListException();
		
		else
		
		   if ( tok.equals( " " ) ) return parseSExp( tokenizer ); 
		   
		return tok;
	}
	
	String grabEdoName( StringTokenizer tokenizer )
	{
      String id = "<";
      String tok;
     	do
      {
      	tok = tokenizer.nextToken();
      	id += tok;
      }
      while( tok.equals( ">" ) == false );
      	
      return id;
   }
}
