package dart20.jail;

import java.util.*;
/***********************************************************
*
*   JailIndex
*
*   SYNOPSIS: (index collection row# [col#])
*   
*
***********************************************************/
class jail_index extends JailCommand
{
   public String describe()
   {
      return "index: index into a collection";
   }

   public String synopsis()
   {
      return "(index collection rownum [colnum])";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object domain = enum.nextElement();
      Object row    = enum.nextElement();
      Object col    = null;
      
      if ( enum.hasMoreElements() )
         col = enum.nextElement();
      
      domain = eval( domain );
      
      if ( ( domain instanceof Vector ) == false )
      {
         return "error: element is not a list";
      }

      Object target;
      try
      {
         target  = ((Vector) domain).elementAt( Integer.parseInt( toString( eval( row ) ) ) );
         
         if ( col != null )
         {
            if ( ( target instanceof Vector ) == false )
            {
               return "error: sub-element is not a list";
            }
            
            target = ((Vector)target).elementAt( Integer.parseInt( toString( eval( col ) ) ) );
         }
      }
      catch( ArrayIndexOutOfBoundsException aioobe )
      {
         target = "Array index [" + row + "][" + col + "] out of bounds.  Try again.";
      }
           
      return target;
   }
}