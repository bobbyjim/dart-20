package dart20.fw.log;

public class RedText extends ColorText
{
      private String msg;
      
   public RedText( String msg )
   {
      super( msg );
   }
   
   public String getColor()
   {
      return "990000";
   }
}