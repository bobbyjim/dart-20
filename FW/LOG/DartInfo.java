package dart20.fw.log;

public class DartInfo extends DartLogMessage
{
   public DartInfo (String msg) 
   {
      super(msg);
   }

   public String toHtml()
   {
      return (new BlueText( "INFO     " + msg )).toString();
   }
   
   public String toString()
   {
      return "INFO     " + msg;
   }
}
