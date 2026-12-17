package dart20.fw.parser;

import java.util.*;

public class SmartDartParser
{
   String edo;
   
   public void setEdo( String name )
   {
      edo = name;
   }
   
   public String getEdoName()
   {
      return edo;
   }
   
   public void parse( String in )
   {
      StringTokenizer tok = new StringTokenizer( in, " " );
      
      if ( tok.hasMoreTokens() )
      {
         String edoname = tok.nextToken();
         setEdo( edoname );
         System.out.println( "{ <" + edoname + "> " );

         FieldParser fp = new FieldParser();
         
         while( tok.hasMoreTokens() )
         {
            String field = tok.nextToken();
            fp.parse( field );
            System.out.println( "   " + fp.toString() );
         }
         
         System.out.println( "}\n" );
      }
   }
   
   public class FieldParser
   {
      String dataType;
      String dataObject;
      String fieldName;
      
      public void parse( String in )
      {
         int    apos  = in.indexOf( '.' );
         int    bpos  = in.lastIndexOf( '.' );
         
         dataType   = in.substring( 0, apos );
         dataObject = in.substring( apos+1, bpos );
         fieldName  = in.substring( bpos+1 );
      }
      
      public String getType()      { return dataType;   }
      public String getObject()    { return dataObject; }
      public String getFieldName() { return fieldName;  }
      
      public String toString()
      {
         if ( dataType.equals( "TABLE" ) )
         {
            return dataObject + "." + fieldName;
         }
         else if ( dataType.equals( "ARRAY" ) )
         {
            return "[ <> " + dataObject + "." + fieldName + " ] ";
         }
         else if ( dataType.equals( "EDO" ) )
         {
            return "{ <" + dataObject + "> }";
         }
         else
            return "unknown type("
                 + dataObject + ":"
                 + fieldName  + ") ";
      }
   }
   
   public static void main( String[] args )
   {
      SmartDartParser sdp = new SmartDartParser();
      
      sdp.parse( "MyEDO TABLE.useradmin.name ARRAY.tablename.field EDO.OtherEdo.name" );
   }
   
}