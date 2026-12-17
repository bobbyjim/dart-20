package dart20.util;

//
//  A 3-8-3 point code
//
public class ITUPointCode extends PointCode
{
   public int getNetwork( int pc )
   {
      return ( ((int)(pc & 0x00003800)) >> 11 );
   }

   public int getCluster( int pc )
   {
      return ( ((int)(pc & 0x000007f8)) >> 3 );
   }

   public int getMember( int pc )
   {
      return ( ((int)(pc & 0x00000007)) >> 0 );
   }
}
