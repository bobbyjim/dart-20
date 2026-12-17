package dart20.util;

import java.io.*;

import com.nortel.ipc.base.ems.cm.appl.dbio.api.DBExportOrder;
import com.nortel.foundation.collections.Iterator;

public class ApplNameOrder {
  private final static String adoConfigFile =
                              System.getProperty( "user.dir") +
                              System.getProperty( "file.separator" ) +
                              "ado.cfg";
  public ApplNameOrder() {}

  public void getAdoConfigFile () {
    DBExportOrder order = new DBExportOrder();
    Iterator apps = order.getApplications();
    try {
      PrintWriter out = new PrintWriter(new FileWriter( adoConfigFile ) );
      String name;
      String newName;
      while (apps.hasMoreElements()) {
        name = (String)apps.nextElement();
        newName=name.replace(' ', '_');
        newName=newName.replace('/', '_');

        out.println( newName+".jail" );
      }
      out.close();
    } catch (IOException e) {}
  }

  // How to run: java dart20.util.ApplNameOrder
  //
  public static void main( String[] args ) {
     ApplNameOrder order = new ApplNameOrder();
     order.getAdoConfigFile();
  }
}
