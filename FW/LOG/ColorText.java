package dart20.fw.log;

public abstract class ColorText
{
      private String msg;
      
   public ColorText( String msg )
   {
      this.msg = msg;
   }
   
   public abstract String getColor();
   
   public String toString()
   {
      return "<font color=" 
           + getColor() 
           + ">" 
           + msg 
           + "</font>";
   }
}