package dart20.fw.log;

import dart20.interfaces.*;

public abstract class DartLogMessage implements MessageInterface
{
      String msg;
   
   public DartLogMessage( String msg )
   {
      setMessage( msg );
   }
   
   public void setMessage( String msg )
   {
      this.msg = msg;
   }
   
   public String getMessage()
   {
      return this.toString();
   }
}
