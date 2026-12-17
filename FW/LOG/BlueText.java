package dart20.fw.log;

public class BlueText extends ColorText
{
      private String msg;
      
   public BlueText( String msg )
   {
      super( msg );
   }
   
   public String getColor()
   {
      return "0000cc";
   }
}