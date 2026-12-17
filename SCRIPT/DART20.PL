#!/usr/local/bin/perl -w
#####################################################################
#
# Purpose : This program is to extract table name and its data base on
#           two types of files: .sql and .unl, which are the results of
#           Informix command dbexport.
#           There are four things needed to point out regarding to run
#           this script. 
#           1. Make sure /usr/local/bin/perl is the correct path on the machine
#              Otherwise, change the first line to the right one.
#           2. This script has to be in the same directory as .sql and
#              .unl files are.
#           3. Make sure the script has executable permission.
#           4. To run this script, at Unix prompt, type 
#                infdbparser.perl < [xxxxx.sql] > [output file name]
#              where xxxxx.sql is the sql file resulting from dbexport
#                      
# Author :  Christine Buyang
# Version:  Feb.09 2001, Original
# 
# Modification History :
# Mar.05 2001 Christine Buyang    Removed row number from table line.
# Jun.04 2001 Rob Eaglestone      Replace site and ss id's with site and ss names.
# Jun.05 2001 Rob Eaglestone      Create separate network, site, and me files.
######################################################################

my $databaseName;

my %filemap;

my @orderedlist;
my @softswitchLevel;
my @siteLevel;
my @networkLevel;
my @sites;
my @softswitches;

my %sppData;
my %sppMapper;
my %sppDemapper;

my @isutrunkgroup;
my %isuptrunk;

$/ = "{ TABLE";
while (<>) 
{
   # database name
   $databaseName = $1 if /^{ DATABASE (\w+)/;

   # table name
   $table = $1 if /\.(\w+)/;

   # the data file name and # of rows 
   next unless /unload file name = (\w+\.unl)/;

   $filemap{ $table } = $1;        # map table to filename
   push( @orderedlist, $table );

   if ( /\bsiteid integer/ && /softswitchid integer/ )
   {
      push( @softswitchLevel, $table );
   }
   elsif ( /\bsiteid integer/ )
   {
      push( @siteLevel, $table );
   }
   else
   {
      push( @networkLevel, $table );
   }
}
$/ = "\n";

$databaseName = "data16" unless $databaseName;
$databaseName .= '.txt' unless $databaseName =~ /\.txt$/;
print STDERR "Dart20 input file name: $databaseName\n";

unlink $databaseName;

# unlink "datafill_network.txt";
foreach $table ( @networkLevel )
{
   my @dat = &readFile( $filemap{ $table } );

   if ( $table eq "sitetable" )
   {
      foreach( @dat )
      {
         push( @sites, $1 ) if /^(\w+)|/;
      }
   }
   elsif ( $table eq 'basespp' )
   {
      foreach ( @dat )  
      {
         my ($long, $junk1, $short) = split( /\|/, $_ );
         $sppMapper{ $long } = $short;
         #print "$long -> $short\n";
         $sppDemapper{ $short } = $long;

         $sppData{ $1 } = $_ if /^(\w+)|/;
      }

      next;  # skip this table!
   }
   elsif ( $table eq 'svcproviderprofile' )
   {
      foreach ( @dat )
      {
         if ( /^(\w+)|/ )
         {
            my $baseData = $sppData{ $1 };
            $baseData =~ s/^[^|]*|//; 

            chomp( $_ );
            $_ .= $baseData;
         }
      }
      $table = "dart-spp-table";  # rename the table!
   }
   elsif ( $table eq 'offnetspp' )
   {
      foreach ( @dat )
      {
         if ( /^(\w+)|/ )
         {
            my $baseData = $sppData{ $1 };
            $baseData =~ s/^[^|]*|//;
 
            chomp $_;
            $_ .= $baseData;
         }
      }
      $table = "dart-offnetspp-table";
   }
   #elsif ( $table eq 'ntscustomer' )
   #{
   #   foreach ( @dat )
   #   {
   #      my ( $j1, $spp ) = split( /\|/, $_ );
   #      my $map = $sppMapper{ $spp };
   #      #print "$spp -> $map\n";
   #      s/$spp/$map/;
   #   }
   #}
   elsif ( $table eq 'standardtimerange' )
   {
      foreach ( @dat )
      {
         chomp( $_ );
         $_ .= "standard|\n";
      }
   }
   elsif ( $table eq 'customntstrange' )
   {
      foreach ( @dat )
      { 
         chomp( $_ );
         $_ .= "ntscustom|\n";
      }
   }
   elsif ( $table eq 'parameter' )
   {
      foreach ( @dat )
      {
         #
         #  Add any other parameter string substitutions here...
         #
         s/Do not screen special numbers\|true/Screen Special Numbers\|False/;
         s/Do not screen special numbers\|false/Screen Special Numbers\|True/;
         s/Allow suspended users/AllowSuspendedUsers/;
         #s/ODT Profile/ODT Action/;

         # s/?/?
      }
   }

   print "$table\n" if $table =~ /(basespp|svcprov)/;

   printTable( $table, $databaseName, @dat );
}

#unlink "datafill_site.txt"; 
foreach $table ( @siteLevel )
{
   my @dat = &readFile( $filemap{ $table } );

   if ( $table eq "softswitchtable" )
   {
      foreach ( @dat )
      {
         push( @softswitches, $1 ) if /^(\w+)|/;
      }
   }

   foreach ( @dat )
   {
      if ( /\|(\d)\|$/ )
      {
         $i = $1;

         #print "$_";

         $site = $sites[$i-1];
         s/\|\d\|$/\|$site\|/;

         #print "$_\n";
      }
   }
   printTable( $table, $databaseName, @dat );
}

#unlink "datafill_softswitch.txt";
foreach $table ( @softswitchLevel )
{
   my @dat = &readFile( $filemap{ $table } );
   foreach ( @dat )
   {
      if ( /\|(\d)\|(\d)\|$/ )
      {
         $i = $1;
         $j = $2;

         #print "$_";
       
         $site = $sites[$i-1];
         $ss   = $softswitches[$j-1];
         s/\|\d\|\d\|$/\|$site\|$ss\|/;

         #print "$_\n";
      }
   }
   printTable( $table, $databaseName, @dat );
}


sub readFile
{
   my ( $filename ) = @_;

   open( IN, $filename ) || print STDERR "Cannot open $filename for reading.\n";
   my @dat = <IN>;
   close IN;

   return @dat;
}


sub printTable
{
   my ($tablename, $outfile, @dat) = @_;

   return if $#dat < 0;

   open( OUT, ">>$outfile" ) || print STDERR "Cannot open $outfile for writing.\n";

   print OUT "TABLE $tablename\n";
   foreach( @dat )
   {
      ##########################################################
      #
      #  Perform some necessary text substitutions...
      #
      ##########################################################
      s/\'//g;          # throw away single quotes
      s/\"//g;          # throw away double quotes too
      s/\&/and/g;       # replace & with _and_
      s/\.DAC1/\.DS3/g; # update trunk group naming convention (DAC1 to DS3)
      s/\.DAC2/\.DS1/g; # update trunk group naming convention (DAC2 to DS1)
      print OUT;
   }

   close OUT;
}
