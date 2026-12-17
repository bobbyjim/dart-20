package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailQJoin
*
*   Joins the members of the list into one string,
*   delimited by the string provided.
*
*   EXAMPLE: (qjoin \n (hello there))   # newline
*            (qjoin \s (hello there))   # space
*            (qjoin \  (hello there))   # null delimiter
*
***********************************************************/
class jail_qjoin extends jail_join
{
   public String describe()
   {
      return "qjoin: join members into one string, delimited by the string provided.\n"
           + "See join() for escaped delimiters";
   }

   public String synopsis()
   {
      return "(qjoin delimiter (body))";
   }
   
   Object run( Vector args )
   {
      return " \"" + join( args ) + "\" ";
   }
}