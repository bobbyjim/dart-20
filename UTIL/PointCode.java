package dart20.util;

public abstract class PointCode
{
   public String convert( String code )
   {
      try
      {
         int pc = Integer.parseInt( code );
         return getNetwork( pc )
           + "-"
           + getCluster( pc )
           + "-"
           + getMember( pc );
      }
      catch( Exception e )
      {
         return "error parsing:" + code;
      }
   }
   
   public abstract int getNetwork( int pc );
   public abstract int getCluster( int pc );
   public abstract int getMember ( int pc );
}
