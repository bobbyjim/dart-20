package dart20.jail;

import gen.eaglestone.gui.*;
import java.util.*;
/***********************************************************
*
*   JailGUI
*
***********************************************************/
class jail_gui extends JailCommand
{
   public String describe()
   {
      return "gui: opens up a GUI.";
   }

   public String synopsis()
   {
      return "(gui (args))";
   }
   
   Object run( Vector args )
   {
   	Gui gui = Gui.getInstance();
   	
   	Enumeration enum = args.elements();
   	enum.nextElement(); // function name
   	
   	while( enum.hasMoreElements() )
   	{
   		//System.out.println( eval( enum.nextElement() ) );
   		
   		Vector info = (Vector) eval( enum.nextElement() );
   		
   		String key  = (String) info.elementAt( 0 );
   		Vector val  = (Vector) info.elementAt( 1 );
   		
   		if ( key.equals( "center" ) ) gui.setCenter( val );
   		
   		   else
   		   
   		if ( key.equals( "north" ) ) gui.setNorth( val );
   		
   		   else
   		   
   		if ( key.equals( "south" ) ) gui.setSouth( val );
 
   	}
   
      return "<! gui opened !>";
   }
}