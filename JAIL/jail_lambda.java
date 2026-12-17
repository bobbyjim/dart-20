package dart20.jail;

import java.io.*;
import java.util.*;
/***********************************************************
*
*   Jail Lambda
*
*   Defines a lambda expression.
*
*   SYNOPSIS: (lambda <formal arguments> <body>)
*
***********************************************************/
class jail_lambda extends JailCommand
{
   public String describe()
   {
      return "lambda: defines a lambda expression.";
   }

   public String synopsis()
   {
      return "(lambda formal-arguments body)";
   }
   
   Object run( Vector args )
   {
      Enumeration enum = args.elements();
      enum.nextElement(); // function name

      Object formals = enum.nextElement();
      Object body    = enum.nextElement();
      
      Vector script = new Vector();
      script.addElement( formals );
      script.addElement( body );
      
      return script;
   }
}
