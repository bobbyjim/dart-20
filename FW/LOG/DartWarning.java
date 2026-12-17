package dart20.fw.log;

public class DartWarning extends DartLogMessage
{
   public DartWarning (String msg) 
   {
      super(msg);
   }

   public String toString()
   {
      return "WARNING  " + msg; //(new YellowText( "WARNING  " + msg )).toString();
   }
   
   public String toHtml()
   {
      return (new YellowText( "WARNING  " + msg )).toString();
   }   
}
