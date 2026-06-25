#!/opt/assure1/bin/RunScript
BEGIN {
    use Assure1::Config;
    $Config //= Assure1::Config->new();
    unshift(@INC, $Config->{BaseDir}.'/vendor/perl/site/lib', $Config->{BaseDir}.'/vendor/perl/lib');
}

use Data::Dumper;
use Assure1::Config;
use Assure1::Core;
use Assure1::Log;
use Assure1::Utils;
use Assure1::Metrics;
use Assure1::API;
use threads::shared;
use File::Basename;
use MCC::TelcoReportBuilder;
use MCC::ASR920ReportBuilder;
#use fp::lambda;
require '/opt/assure1/noc_tools/scripts/95th_reporting.pl';

my $Args = join( ' ', @ARGV );
my %Opts;
my @ReportIDList = ();
my $Config = new Assure1::Config;
my $filename = basename($0);
my $BaseLogFile  = "/opt/assure1/logs/" . $filename . ".log";
my $BaseLogLevel = 'DEBUG';
my $CurrentTime   = time();

# Grab arguments from the executed command for this script, currently the argument in "-r <reportid>"
GetOptions( \%Opts, 'ReportID=i@', 'Help|?' ) or pod2usage( -verbose => 1, -indent => 2 );
if ( defined( $Opts{Help} ) ) {
    pod2usage(
        -verbose  => 99,
        -indent   => 2,
        -sections => 'NAME|SYNOPSIS|OPTIONS|COPYRIGHT|VERSION'
    );
}

# check if there are arguments sent with the command
if ( $Opts{ReportID} ) {
    @ReportIDList = @{ $Opts{ReportID} };
}

# set the log for this execution
my $Log = new Assure1::Log(
    {
        LogFile  => $BaseLogFile,
        LogLevel => $BaseLogLevel
    }
);

# configure queryAPI
my $QueryAPI = Assure1::API->new(
    {
        url => '/api/database/queryTools/executeQuery'
    }
);

$Log->Message( 'INFO', 'Running Reports#' . Dumper(@ReportIDList) . ' from Node=[' . $Node . '] and Summary=[' . $Summary . ']' );

############################################################################
#
# Setting the Defaults for Carrier and Thresholding
#
###########################################################################

my %Thres = (

    'ATT' => {
        'DDR'   => 99.999,
        'RTD'   => 10.0,
        'FJ'    => 2.0,
        'Avail' => 99.99,
    },
    'TMobile' => {
        'DDR'   => 99.999,
        'RTD'   => 16.0,
        'FJ'    => 4.0,
        'Avail' => 99.999,
        'MarketAvail' => 99.99,
    },
    'Sprint' => {
        'DDR'   => 99.999,
        'RTD'   => 15.0,
        'FJ'    => 8.0,
        'Avail' => 99.99,
    },
    'GreatPlains' => {
        'DDR'   => 99.999,
        'RTD'   => 16.0,
        'FJ'    => 4.0,
        'Avail' => 99.999,
        'MarketAvail' => 99.99,
    },
    'NextLink' => {
        'DDR'   => 99.999,
        'RTD'   => 16.0,
        'FJ'    => 4.0,
        'Avail' => 99.999,
        'MarketAvail' => 99.99,
    },
);

my $Assure1DBH = DBConnect( $Config, 'Assure1', { AutoCommit => 1 } ) || die 'Cannot open connection to database: ' . $DBI::errstr . "\n";

#Create hash of Device, Instance, and MetricTypeName
#my $MetricTypeID = "1083,1087,1089,1093,1097,1099,1103,1105,1107,1111,1113,1117,1119,1121,1123,1125,1127,1129,1131,1133,1135,1137,1139,1141,1145,1147,1151,1153,1155,1157,1159,1161,1163,1165,1167,1169,1171,1173"; ### V6 Production MetricTypeIDs
#my $MetricTypeID = "1083,1085,1087,1089,1091,1095,1099,1101,1103,1105,1107,1109,1111,1113,1117,1121,1123,1125,1127,1129,1131,1133,1135,1137,1139,1141,1143,1149,1151,1153,1155,1157,1159,1161,1163,1165,1167,1169"; #### V6 Staging MetricTypeIDs

####### check if there is a report option, exit if not
if (! @ReportIDList) {
    $Log->Message( 'ERROR', "No Report ID in Arguments, Exited Custom Report.");
    print "No Arguments, exiting. \n";
    exit;
};

#Pull in ReportIDs passed in
my $ReportsSQL = "
        SELECT
                ReportName,
                StartTime,
                StopTime,
                DeviceGroupID
        FROM
                CustomReports
        WHERE
                ReportID in (@ReportIDList)
";


print Dumper($ReportsSQL);

$Log->Message( 'DEBUG', "ReportsSQL -> [$ReportsSQL]" );

# Execute query to get the specifics for the report
$STH = $Assure1DBH->prepare($ReportsSQL);
if ( $STH->execute() ) {
    while ( my $Row = $STH->fetchrow_hashref() ) {
        my $StartTime     = $Row->{'StartTime'};
        my $StopTime      = $Row->{'StopTime'};
        my $DeviceGroupID = $Row->{'DeviceGroupID'};
        my $CarrierName  = $Row->{'ReportName'};
        print "start1:" . $StartTime;

        if($CarrierName =~ /95th/i){
            build_95th_report($StartTime,$StopTime,$DeviceGroupID,$CarrierName,$Assure1DBH,$QueryAPI,$CurrentTime,$Config);
        }else{
            build_telco_report($StartTime,$StopTime,$DeviceGroupID,$CarrierName,$Assure1DBH,$QueryAPI,$Log,$CurrentTime,\%Thres);
            build_asr920_report($StartTime,$StopTime,$DeviceGroupID,$CarrierName,$Assure1DBH,$QueryAPI,$Log,$CurrentTime,\%Thres);
        }

    }
}

$Log->Message( 'ALWAYS', 'Completed CustomReport Runner' );