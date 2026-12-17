package dart20.fw.log;

public class DartError extends DartLogMessage
{
   public DartError (String msg) 
   {
      super(msg);
   }

   public String toHtml()
   {
      return (new RedText( "ERROR    " + msg )).toString();
   }
   
   public String toString()
   {
      return "ERROR    " + msg;
   }
}
