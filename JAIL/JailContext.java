package dart20.jail;

import java.io.*;
import java.util.*;

public class JailContext
{
      static JailContext instance = null;

             Hashtable   data;
             Hashtable   ids;
             Hashtable   functions;
             Hashtable   scripts;
             Stack       argvStack;

             PrintWriter outputWriter = null;
                   
   private JailContext()
   {
      data          = new Hashtable();
      ids           = new Hashtable();
      functions     = new Hashtable();
      scripts       = new Hashtable();
      argvStack     = new Stack();
   }
   
   public static JailContext getInstance()
   {
      if ( instance == null )
         instance = new JailContext();
         
      return instance;
   }
   
   ///////////////////////////////////////////////////////
   //
   //  Allowing access to the bulk import writer
   //  may speed up processing time for large jobs.
   //   
   public void setWriter( PrintWriter pw )
   {
      outputWriter = pw;
   }
   
   public boolean write( Object o )
   {
      if ( outputWriter != null )
      {
         outputWriter.println( o );
         return true;
      }
      else
         return false;
   }
   //
   //////////////////////////////////////////////////////

      
   public void putData( Object key, Object value )
   {
      data.put( key, value );
   }
   
   public Object getData( Object key )
   {
      return data.get( key );
   }
   
   public void pushArgs()
   {
      argvStack.push( ids );
      ids = new Hashtable();  // clean slate
   }
   
   public void popArgs()
   {
      if ( argvStack.empty() == false )
      {
         ids = null; // gc
         ids = (Hashtable) argvStack.pop();
      }
   }
   
   public void putID( Object key, Object value )
   {
      if ( value != null )
         ids.put( key, value );
   }

   public Object getID( Object key )
   {
      return ids.get( key );
   }
   
   public void removeID( Object key )
   {
   	ids.remove( key );
   }
   
   public void putScript( String name, Vector script )
   {
      scripts.put( name, script );
   }
 
   public Vector getScript( String name )
   {
      return (Vector) scripts.get( name );
   }
   
   public void putFunction( String name, JailCommand command )
   {
      functions.put( name, command );
   }
   
   /*******************************************************************
   *
   *   This method is called whenever a function call is detected.
   *   If the function is not stored in our local hashtable, we
   *   will try to instantiate the class ourselves.
   *
   *   If everything seems normal we treat the data as just a
   *   collection rather than a function call.
   *
   *******************************************************************/
   public JailCommand getFunction( String key )

   throws RunTimeException,
          ClassNotFoundException

   {
         String function  = "dart20.jail.jail_" + key;
         JailCommand comm = (JailCommand) functions.get( function );
      
      if ( comm == null ) try
      {
         Class func = Class.forName( function );
         comm       = (JailCommand) func.newInstance();
         putFunction( function, comm );
      }
      catch( InstantiationException ie )
      {
         throw new RunTimeException
         (
            "Error instantiating implementation class for " 
          + "function: " + function, null
         );
      }
      catch( IllegalAccessException iae )
      {
         throw new RunTimeException
         (
            "Attempted use of class that does not conform to " 
          + "Function interface: " + function, null
         );
      }
      
      return comm;
   }
}