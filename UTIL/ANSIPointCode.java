package dart20.util;

//
//  An 8-8-8 point code
//
public class ANSIPointCode extends PointCode
{
   public int getNetwork( int pc )
   {
      return ( ((int)(pc & 0x00ff0000)) >> 16 );
   }

   public int getCluster( int pc )
   {
      return ( ((int)(pc & 0x0000ff00)) >> 8 );
   }

   public int getMember( int pc )
   {
      return ( ((int)(pc & 0x000000ff)) >> 0 );
   }
}