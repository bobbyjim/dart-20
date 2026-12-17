package dart20.fw.log;

public class YellowText extends ColorText
{
      private String msg;
      
   public YellowText( String msg )
   {
      super( msg );
   }
   
   public String getColor()
   {
      return "DD8800";
   }
}