package dart20.fw.log;

public class GreenText extends ColorText
{
      private String msg;
      
   public GreenText( String msg )
   {
      super( msg );
   }
   
   public String getColor()
   {
      return "00cc00";
   }
}