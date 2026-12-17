package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailSplitDate
*
*   Splits a day number into day and month numbers.
*
***********************************************************/
class jail_splitdate extends JailCommand
{
   public String describe()
   {
      return "splitdate: splits a day number into day and month numbers.";
   }

   public String synopsis()
   {
      return "(splitdate day-of-year)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name
 
      int[] doys = new int[]
      {
         31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 32
      };

      int doy   = Integer.parseInt( (String)eval( enum.nextElement() ) );
      int month = 0;
      
      while( doy > doys[ month ] )
      {
         doy -= doys[ month ];
         month++;
      }
      int dom = doy;
      month++;
      
      Vector out = new Vector();
      out.addElement( "" + dom );
      out.addElement( "" + month );
      
      return out;
   }
}