package dart20.jail;


public class ParseException extends Exception
{
      int    lineno;
      String token;
   
   public ParseException (String msg, int lineno, String token)
   {
      super( msg );
      this.lineno = lineno;
      this.token = token;
   }

   public int lineNumber ()
   {
      return lineno;
   }

   public String token ()
   {
      return token;
   }
}