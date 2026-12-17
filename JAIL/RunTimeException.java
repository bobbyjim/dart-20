package dart20.jail;


public class RunTimeException extends Exception
{
   Object sexp;

   RunTimeException (String msg, Object sexp)
   {
      super( msg );
      this.sexp = sexp;
   }
}
