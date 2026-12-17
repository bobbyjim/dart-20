package dart20.util;

public class PointCodeFactory
{   
   private ANSIPointCode ANSI_POINT_CODE = new ANSIPointCode();
   private ITUPointCode  ITU_POINT_CODE  = new ITUPointCode();
   
   private static PointCodeFactory instance = null;
   
   /********************************************************
   *
   *
   *
   ********************************************************/
   private PointCodeFactory() {}
   
   /********************************************************
   *
   *
   *
   ********************************************************/
   public static PointCodeFactory getInstance()
   {
      if ( instance == null )
         instance = new PointCodeFactory();
         
      return instance;
   }
   
   /********************************************************
   *
   *
   *
   ********************************************************/
   public PointCode getPointCode( String variant )
   {
      if ( variant.equals( Variant.ANSI_CODE ) ) return ANSI_POINT_CODE;
      else                                       return ITU_POINT_CODE;
   }
   
   /********************************************************
   *
   *
   *
   ********************************************************/
   public static void main( String[] args )
   {
      PointCodeFactory pcf = PointCodeFactory.getInstance();
      
      PointCode pc0 = pcf.getPointCode( Variant.ANSI_CODE );
      PointCode pc1 = pcf.getPointCode( Variant.ITU_BASIC_CODE );
      
      String code = "12342";
      
      System.out.println( pc0.convert( code ) );      
      System.out.println( pc1.convert( code ) );
      
      code = "394758";
      
      System.out.println( pc0.convert( code ) );      
      System.out.println( pc1.convert( code ) );
      
   }
   
}