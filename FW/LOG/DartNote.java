package dart20.fw.log;

public class DartNote extends DartLogMessage
{
   public DartNote( String msg ) 
   {
     super( msg );
   }

   public String toHtml()
   {
      return System.getProperty("line.separator")
            + "    " + new GreenText( msg );
   }
   
   public String toString()
   {
      return msg;
   }
}
