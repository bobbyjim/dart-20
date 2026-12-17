package dart20.interfaces;

import java.io.*;

public interface LogInterface
{
   public void open( String filename ) throws IOException;
   public void close();
   public void writeEvent( MessageInterface dlm );
}