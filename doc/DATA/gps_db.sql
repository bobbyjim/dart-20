{ DATABASE gps_db  delimiter | }

grant dba to "mgcdb";



{ TABLE "mgcdb".useradmindata row size = 23 number of columns = 8 index size = 12 
              }
{ unload file name = usera00100.unl number of rows = 1 }

create table "mgcdb".useradmindata 
  (
    pkid integer 
        default 1,
    alphanumpwd char(1) 
        default 'T',
    alphanumuserid char(1) 
        default 'T',
    minpwdlen integer 
        default 0,
    maxpwdlen integer 
        default 8,
    minuseridlen integer 
        default 4,
    maxuseridlen integer 
        default 8,
    allowspaces char(1) 
        default 'F'
  );
revoke all on "mgcdb".useradmindata from "public";

create unique index "mgcdb".useradmindata_pkey on "mgcdb".useradmindata 
    (pkid);
alter table "mgcdb".useradmindata add constraint primary key 
    (pkid) constraint "mgcdb".useradmindata_pkey  ;
{ TABLE "mgcdb".useraccountdata row size = 100 number of columns = 4 index size = 
              111 }
{ unload file name = usera00101.unl number of rows = 1 }

create table "mgcdb".useraccountdata 
  (
    userid varchar(32),
    username varchar(32),
    password varchar(32),
    admin char(1) 
        default 'F',
    unique (username) 
  );
revoke all on "mgcdb".useraccountdata from "public";

create unique index "mgcdb".useraccountda_pkey on "mgcdb".useraccountdata 
    (userid);
alter table "mgcdb".useraccountdata add constraint primary key 
    (userid) constraint "mgcdb".useraccountda_pkey  ;
{ TABLE "mgcdb".networklicense row size = 287 number of columns = 2 index size = 
              52 }
{ unload file name = netwo00102.unl number of rows = 1 }

create table "mgcdb".networklicense 
  (
    networkname varchar(30),
    licensekey varchar(255) not null 
  );
revoke all on "mgcdb".networklicense from "public";

create unique index "mgcdb".networklicens_pkey on "mgcdb".networklicense 
    (networkname);
alter table "mgcdb".networklicense add constraint primary key 
    (networkname) constraint "mgcdb".networklicens_pkey  ;
{ TABLE "mgcdb".snmphost row size = 133 number of columns = 2 index size = 199 }
{ unload file name = snmph00103.unl number of rows = 1 }

create table "mgcdb".snmphost 
  (
    hostname varchar(128),
    hostport integer
  );
revoke all on "mgcdb".snmphost from "public";

create unique index "mgcdb".snmphost_pkey on "mgcdb".snmphost 
    (hostname);
alter table "mgcdb".snmphost add constraint primary key (hostname) 
    constraint "mgcdb".snmphost_pkey  ;
{ TABLE "mgcdb".virtualrouter row size = 51 number of columns = 3 index size = 88 
              }
{ unload file name = virtu00104.unl number of rows = 4 }

create table "mgcdb".virtualrouter 
  (
    name varchar(30),
    hostaddress varchar(15),
    port integer,
    unique (hostaddress,port) ,
    
    check ((port >= 0 ) AND (port <= 65535 ) )
  );
revoke all on "mgcdb".virtualrouter from "public";

create unique index "mgcdb".virtualrouter_pkey on "mgcdb".virtualrouter 
    (name);
alter table "mgcdb".virtualrouter add constraint primary key 
    (name) constraint "mgcdb".virtualrouter_pkey  ;
{ TABLE "mgcdb".dialplans row size = 62 number of columns = 2 index size = 52 }
{ unload file name = dialp00105.unl number of rows = 1 }

create table "mgcdb".dialplans 
  (
    name varchar(30),
    parser varchar(30) not null 
  );
revoke all on "mgcdb".dialplans from "public";

create unique index "mgcdb".dialplans_pkey on "mgcdb".dialplans 
    (name);
alter table "mgcdb".dialplans add constraint primary key (name) 
    constraint "mgcdb".dialplans_pkey  ;
{ TABLE "mgcdb".protocol row size = 97 number of columns = 4 index size = 157 }
{ unload file name = proto00106.unl number of rows = 5 }

create table "mgcdb".protocol 
  (
    protocolid integer,
    name varchar(30) not null ,
    organization varchar(30) not null ,
    version varchar(30) not null ,
    unique (name,organization,version)  constraint "mgcdb".protocol_spec
  );
revoke all on "mgcdb".protocol from "public";

create unique index "mgcdb".protocol_pkey on "mgcdb".protocol 
    (protocolid);
alter table "mgcdb".protocol add constraint primary key (protocolid) 
    constraint "mgcdb".protocol_pkey  ;
{ TABLE "mgcdb".localssp row size = 43 number of columns = 4 index size = 64 }
{ unload file name = local00107.unl number of rows = 2 }

create table "mgcdb".localssp 
  (
    name varchar(30),
    variant integer,
    netind integer,
    pointcode integer,
    unique (pointcode) ,
    
    check ((pointcode >= 0 ) AND (pointcode <= 16777215 ) ) constraint "mgcdb".localssp_pc
  );
revoke all on "mgcdb".localssp from "public";

create unique index "mgcdb".localssp_pkey on "mgcdb".localssp 
    (name);
alter table "mgcdb".localssp add constraint primary key (name) 
    constraint "mgcdb".localssp_pkey  ;
{ TABLE "mgcdb".remotessp row size = 39 number of columns = 3 index size = 64 }
{ unload file name = remot00108.unl number of rows = 3 }

create table "mgcdb".remotessp 
  (
    name varchar(30),
    variant integer,
    pointcode integer,
    unique (pointcode) ,
    
    check ((pointcode >= 0 ) AND (pointcode <= 16777215 ) ) constraint "mgcdb".remotessp_pc
  );
revoke all on "mgcdb".remotessp from "public";

create unique index "mgcdb".remotessp_pkey on "mgcdb".remotessp 
    (name);
alter table "mgcdb".remotessp add constraint primary key (name) 
    constraint "mgcdb".remotessp_pkey  ;
{ TABLE "mgcdb".country row size = 26 number of columns = 3 index size = 31 }
{ unload file name = count00109.unl number of rows = 2 }

create table "mgcdb".country 
  (
    name varchar(16) not null constraint "mgcdb".country__name,
    code varchar(4) not null constraint "mgcdb".country__code,
    daysavingobserved integer,
    
    check ((daysavingobserved >= 0 ) AND (daysavingobserved <= 1 ) ) constraint "mgcdb".country_daysavobs
  );
revoke all on "mgcdb".country from "public";

create unique index "mgcdb".country_pkey on "mgcdb".country (name);
    
alter table "mgcdb".country add constraint primary key (name) 
    constraint "mgcdb".country_pkey  ;
{ TABLE "mgcdb".cli row size = 50 number of columns = 2 index size = 112 }
{ unload file name = cli__00110.unl number of rows = 78 }

create table "mgcdb".cli 
  (
    address varchar(32),
    countryname varchar(16)
  );
revoke all on "mgcdb".cli from "public";

create unique index "mgcdb".cli_pkey on "mgcdb".cli (address,countryname);
    
alter table "mgcdb".cli add constraint primary key (address,countryname) 
    constraint "mgcdb".cli_pkey  ;
{ TABLE "mgcdb".serviceprovider row size = 33 number of columns = 1 index size = 
              55 }
{ unload file name = servi00111.unl number of rows = 6 }

create table "mgcdb".serviceprovider 
  (
    name varchar(32)
  );
revoke all on "mgcdb".serviceprovider from "public";

create unique index "mgcdb".serviceprovid_pkey on "mgcdb".serviceprovider 
    (name);
alter table "mgcdb".serviceprovider add constraint primary key 
    (name) constraint "mgcdb".serviceprovid_pkey  ;
{ TABLE "mgcdb".basespp row size = 92 number of columns = 4 index size = 268 }
{ unload file name = bases00112.unl number of rows = 6 }

create table "mgcdb".basespp 
  (
    sppname varchar(32),
    csc varchar(8),
    serviceprovider varchar(32),
    country varchar(16),
    unique (csc,country)  constraint "mgcdb".basespp_ukey1,
    unique (serviceprovider,country)  constraint "mgcdb".basespp_ukey2
  );
revoke all on "mgcdb".basespp from "public";

create unique index "mgcdb".basespp_pkey on "mgcdb".basespp (sppname);
    
alter table "mgcdb".basespp add constraint primary key (sppname) 
    constraint "mgcdb".basespp_pkey  ;
{ TABLE "mgcdb".svcproviderprofile row size = 74 number of columns = 4 index size 
              = 55 }
{ unload file name = svcpr00113.unl number of rows = 4 }

create table "mgcdb".svcproviderprofile 
  (
    name varchar(32),
    casualaccess integer,
    bearercapbitmap integer,
    defaultuserprofile varchar(32),
    
    check ((casualaccess >= 0 ) AND (casualaccess <= 1 ) ) constraint "mgcdb".svcprovprof_ca
  );
revoke all on "mgcdb".svcproviderprofile from "public";

create unique index "mgcdb".svcproviderpr_pkey on "mgcdb".svcproviderprofile 
    (name);
alter table "mgcdb".svcproviderprofile add constraint primary 
    key (name) constraint "mgcdb".svcproviderpr_pkey  ;
{ TABLE "mgcdb".offnetspp row size = 33 number of columns = 1 index size = 55 }
{ unload file name = offne00114.unl number of rows = 2 }

create table "mgcdb".offnetspp 
  (
    name varchar(32)
  );
revoke all on "mgcdb".offnetspp from "public";

create unique index "mgcdb".offnetspp_pkey on "mgcdb".offnetspp 
    (name);
alter table "mgcdb".offnetspp add constraint primary key (name) 
    constraint "mgcdb".offnetspp_pkey  ;
{ TABLE "mgcdb".errorhandlerconfig row size = 120 number of columns = 5 index size 
              = 186 }
{ unload file name = error00115.unl number of rows = 13 }

create table "mgcdb".errorhandlerconfig 
  (
    sppname varchar(32) not null constraint "mgcdb".errorconf_sppname,
    bc varchar(16) not null constraint "mgcdb".errorconf_bc,
    errorcode varchar(32) not null constraint "mgcdb".errorconf_code,
    errorpolicy varchar(32) not null constraint "mgcdb".errorconf_policy,
    parameterlistid integer
  );
revoke all on "mgcdb".errorhandlerconfig from "public";

create unique index "mgcdb".errorhandlerc_pkey on "mgcdb".errorhandlerconfig 
    (sppname,bc,errorcode);
alter table "mgcdb".errorhandlerconfig add constraint primary 
    key (sppname,bc,errorcode) constraint "mgcdb".errorhandlerc_pkey 
     ;
{ TABLE "mgcdb".treatmentcode row size = 162 number of columns = 2 index size = 55 
              }
{ unload file name = treat00116.unl number of rows = 7 }

create table "mgcdb".treatmentcode 
  (
    code varchar(32),
    description varchar(128)
  );
revoke all on "mgcdb".treatmentcode from "public";

create unique index "mgcdb".treatmentcode_pkey on "mgcdb".treatmentcode 
    (code);
alter table "mgcdb".treatmentcode add constraint primary key 
    (code) constraint "mgcdb".treatmentcode_pkey  ;
{ TABLE "mgcdb".calltype row size = 61 number of columns = 3 index size = 168 }
{ unload file name = callt00117.unl number of rows = 25 }

create table "mgcdb".calltype 
  (
    countryname varchar(16) not null constraint "mgcdb".calltype_country,
    name varchar(32),
    policy varchar(10),
    unique (countryname,name)  constraint "mgcdb".calltype_unique
  );
revoke all on "mgcdb".calltype from "public";

create unique index "mgcdb".calltype_pkey on "mgcdb".calltype 
    (name);
alter table "mgcdb".calltype add constraint primary key (name) 
    constraint "mgcdb".calltype_pkey  ;
{ TABLE "mgcdb".staction row size = 107 number of columns = 5 index size = 160 }
{ unload file name = stact00118.unl number of rows = 41 }

create table "mgcdb".staction 
  (
    calltype varchar(32),
    name varchar(32) not null constraint "mgcdb".staction_name,
    staction varchar(32) not null constraint "mgcdb".staction_staction,
    sequence integer,
    parameterlistid integer
  );
revoke all on "mgcdb".staction from "public";

create unique index "mgcdb".staction_pkey on "mgcdb".staction 
    (calltype,name);
alter table "mgcdb".staction add constraint primary key (calltype,
    name) constraint "mgcdb".staction_pkey  ;
{ TABLE "mgcdb".routingaction row size = 70 number of columns = 3 index size = 55 
              }
{ unload file name = routi00119.unl number of rows = 23 }

create table "mgcdb".routingaction 
  (
    calltype varchar(32),
    routingaction varchar(32) not null constraint "mgcdb".raction_action,
    parameterlistid integer
  );
revoke all on "mgcdb".routingaction from "public";

create unique index "mgcdb".routingaction_pkey on "mgcdb".routingaction 
    (calltype);
alter table "mgcdb".routingaction add constraint primary key 
    (calltype) constraint "mgcdb".routingaction_pkey  ;
{ TABLE "mgcdb".treatmentpolicy row size = 66 number of columns = 2 index size = 
              111 }
{ unload file name = treat00120.unl number of rows = 2 }

create table "mgcdb".treatmentpolicy 
  (
    calltype varchar(32),
    treatmentcode varchar(32)
  );
revoke all on "mgcdb".treatmentpolicy from "public";

create unique index "mgcdb".treatmentpoli_pkey on "mgcdb".treatmentpolicy 
    (calltype);
alter table "mgcdb".treatmentpolicy add constraint primary key 
    (calltype) constraint "mgcdb".treatmentpoli_pkey  ;
{ TABLE "mgcdb".criterialist row size = 148 number of columns = 4 index size = 168 
              }
{ unload file name = crite00121.unl number of rows = 25 }

create table "mgcdb".criterialist 
  (
    name varchar(32),
    countryname varchar(16) not null constraint "mgcdb".criterialist_cname,
    calltype varchar(32),
    verifier varchar(64) not null constraint "mgcdb".criterialist_verif
  );
revoke all on "mgcdb".criterialist from "public";

create unique index "mgcdb".criterialist_pkey on "mgcdb".criterialist 
    (name);
alter table "mgcdb".criterialist add constraint primary key (name) 
    constraint "mgcdb".criterialist_pkey  ;
{ TABLE "mgcdb".criteria row size = 99 number of columns = 3 index size = 160 }
{ unload file name = crite00122.unl number of rows = 153 }

create table "mgcdb".criteria 
  (
    criterialistname varchar(32) not null constraint "mgcdb".criteria_listname,
    criteriatype varchar(32) not null constraint "mgcdb".criteria_type,
    criteriavalue varchar(32) not null constraint "mgcdb".criteria_value
  );
revoke all on "mgcdb".criteria from "public";

create unique index "mgcdb".criteria_pkey on "mgcdb".criteria 
    (criterialistname,criteriatype);
alter table "mgcdb".criteria add constraint primary key (criterialistname,
    criteriatype) constraint "mgcdb".criteria_pkey  ;
{ TABLE "mgcdb".e164address row size = 33 number of columns = 5 index size = 12 }
{ unload file name = e164a00123.unl number of rows = 25 }

create table "mgcdb".e164address 
  (
    id serial not null ,
    cc varchar(4),
    nsn varchar(15),
    noa integer,
    npi integer
  );
revoke all on "mgcdb".e164address from "public";

create unique index "mgcdb".e164address_pkey on "mgcdb".e164address 
    (id);
alter table "mgcdb".e164address add constraint primary key (id) 
    constraint "mgcdb".e164address_pkey  ;
{ TABLE "mgcdb".countrysnumlist row size = 21 number of columns = 2 index size = 
              81 }
{ unload file name = count00124.unl number of rows = 6 }

create table "mgcdb".countrysnumlist 
  (
    country varchar(16),
    e164addressid integer
  );
revoke all on "mgcdb".countrysnumlist from "public";

create unique index "mgcdb".countrysnumli_pkey on "mgcdb".countrysnumlist 
    (country,e164addressid);
alter table "mgcdb".countrysnumlist add constraint primary key 
    (country,e164addressid) constraint "mgcdb".countrysnumli_pkey 
     ;
{ TABLE "mgcdb".timezone row size = 150 number of columns = 3 index size = 43 }
{ unload file name = timez00125.unl number of rows = 36 }

create table "mgcdb".timezone 
  (
    name varchar(16) not null constraint "mgcdb".timezone_tname,
    deviation integer,
    description varchar(128),
    unique (deviation)  constraint "mgcdb".timezone_unique
  );
revoke all on "mgcdb".timezone from "public";

create unique index "mgcdb".timezone_pkey on "mgcdb".timezone 
    (name);
alter table "mgcdb".timezone add constraint primary key (name) 
    constraint "mgcdb".timezone_pkey  ;
{ TABLE "mgcdb".timerange row size = 192 number of columns = 5 index size = 99 }
{ unload file name = timer00126.unl number of rows = 42 }

create table "mgcdb".timerange 
  (
    id serial not null ,
    name varchar(32),
    timezonename varchar(16) not null constraint "mgcdb".timerange_tzname,
    description varchar(128) not null constraint "mgcdb".timerange_desc1,
    timerangetype varchar(8) not null constraint "mgcdb".timerange_desc2,
    unique (id) 
  );
revoke all on "mgcdb".timerange from "public";

create unique index "mgcdb".timerange_pkey on "mgcdb".timerange 
    (name);
alter table "mgcdb".timerange add constraint primary key (name) 
    constraint "mgcdb".timerange_pkey  ;
{ TABLE "mgcdb".cosrulespec row size = 95 number of columns = 6 index size = 271 
              }
{ unload file name = cosru00127.unl number of rows = 15 }

create table "mgcdb".cosrulespec 
  (
    id serial not null ,
    name varchar(32),
    country varchar(16),
    timerangeid integer,
    calledaddressid integer,
    calltype varchar(32),
    unique (id) ,
    unique (timerangeid,calledaddressid,calltype)  constraint "mgcdb".cosrule_unique
  );
revoke all on "mgcdb".cosrulespec from "public";

create unique index "mgcdb".cosrulespec_pkey on "mgcdb".cosrulespec 
    (name,country);
alter table "mgcdb".cosrulespec add constraint primary key (name,
    country) constraint "mgcdb".cosrulespec_pkey  ;
{ TABLE "mgcdb".cosprofile row size = 166 number of columns = 3 index size = 67 }
{ unload file name = cospr00128.unl number of rows = 30 }

create table "mgcdb".cosprofile 
  (
    id serial not null ,
    name varchar(32),
    description varchar(128) not null constraint "mgcdb".cosprofile_desc,
    unique (id) 
  );
revoke all on "mgcdb".cosprofile from "public";

create unique index "mgcdb".cosprofile_pkey on "mgcdb".cosprofile 
    (name);
alter table "mgcdb".cosprofile add constraint primary key (name) 
    constraint "mgcdb".cosprofile_pkey  ;
{ TABLE "mgcdb".coslist row size = 141 number of columns = 4 index size = 54 }
{ unload file name = cosli00129.unl number of rows = 28 }

create table "mgcdb".coslist 
  (
    cosprofileid integer,
    restrictionid integer,
    overrideid integer,
    description varchar(128) not null constraint "mgcdb".coslist_lnppol
  );
revoke all on "mgcdb".coslist from "public";

create unique index "mgcdb".coslist_pkey on "mgcdb".coslist (cosprofileid,
    restrictionid);
alter table "mgcdb".coslist add constraint primary key (cosprofileid,
    restrictionid) constraint "mgcdb".coslist_pkey  ;
{ TABLE "mgcdb".standardcosprofile row size = 37 number of columns = 2 index size 
              = 67 }
{ unload file name = stand00130.unl number of rows = 28 }

create table "mgcdb".standardcosprofile 
  (
    cosprofileid integer,
    sppname varchar(32) not null constraint "mgcdb".stcospftb_sppname
  );
revoke all on "mgcdb".standardcosprofile from "public";

create unique index "mgcdb".standardcospr_pkey on "mgcdb".standardcosprofile 
    (cosprofileid);
alter table "mgcdb".standardcosprofile add constraint primary 
    key (cosprofileid) constraint "mgcdb".standardcospr_pkey  
    ;
{ TABLE "mgcdb".language row size = 85 number of columns = 3 index size = 57 }
{ unload file name = langu00131.unl number of rows = 9 }

create table "mgcdb".language 
  (
    name varchar(16) not null constraint "mgcdb".language_name,
    countryname varchar(16) not null constraint "mgcdb".language_cname,
    description varchar(50)
  );
revoke all on "mgcdb".language from "public";

create unique index "mgcdb".language_pkey on "mgcdb".language 
    (name,countryname);
alter table "mgcdb".language add constraint primary key (name,
    countryname) constraint "mgcdb".language_pkey  ;
{ TABLE "mgcdb".user row size = 116 number of columns = 4 index size = 192 }
{ unload file name = user_00132.unl number of rows = 60 }

create table "mgcdb".user 
  (
    name varchar(32) not null constraint "mgcdb".user_name,
    sppname varchar(32) not null constraint "mgcdb".user_sppname,
    cli varchar(32),
    countryname varchar(16) not null constraint "mgcdb".user_cname
  );
revoke all on "mgcdb".user from "public";

create unique index "mgcdb".user_pkey on "mgcdb".user (name);
alter table "mgcdb".user add constraint primary key (name) constraint 
    "mgcdb".user_pkey  ;
{ TABLE "mgcdb".userprofile row size = 62 number of columns = 5 index size = 55 }
{ unload file name = userp00133.unl number of rows = 67 }

create table "mgcdb".userprofile 
  (
    name varchar(32) not null constraint "mgcdb".userprof_name,
    status integer,
    bearercapbitmap integer,
    preflanguage varchar(16),
    type integer
  );
revoke all on "mgcdb".userprofile from "public";

create unique index "mgcdb".userprofile_pkey on "mgcdb".userprofile 
    (name);
alter table "mgcdb".userprofile add constraint primary key (name) 
    constraint "mgcdb".userprofile_pkey  ;
{ TABLE "mgcdb".usercosprofile row size = 54 number of columns = 3 index size = 148 
              }
{ unload file name = userc00134.unl number of rows = 29 }

create table "mgcdb".usercosprofile 
  (
    upname varchar(32) not null constraint "mgcdb".usercospftb_upname,
    bearercap varchar(16) not null constraint "mgcdb".usercosproftb_bc,
    cosprofileid integer
  );
revoke all on "mgcdb".usercosprofile from "public";

create unique index "mgcdb".usercosprofil_pkey on "mgcdb".usercosprofile 
    (upname,bearercap);
alter table "mgcdb".usercosprofile add constraint primary key 
    (upname,bearercap) constraint "mgcdb".usercosprofil_pkey  
    ;
{ TABLE "mgcdb".customcosprofile row size = 41 number of columns = 3 index size = 
              79 }
{ unload file name = custo00135.unl number of rows = 2 }

create table "mgcdb".customcosprofile 
  (
    cosprofileid integer,
    stdcosprofileid integer,
    userprofilename varchar(32) not null constraint "mgcdb".customcospf_upname
  );
revoke all on "mgcdb".customcosprofile from "public";

create unique index "mgcdb".customcosprof_pkey on "mgcdb".customcosprofile 
    (cosprofileid);
alter table "mgcdb".customcosprofile add constraint primary key 
    (cosprofileid) constraint "mgcdb".customcosprof_pkey  ;
{ TABLE "mgcdb".customcosoverride row size = 145 number of columns = 5 index size 
              = 66 }
{ unload file name = custo00136.unl number of rows = 1 }

create table "mgcdb".customcosoverride 
  (
    customcosprofileid integer,
    stdcosprofileid integer,
    restrictionid integer,
    customoverrideid integer,
    description varchar(128) not null constraint "mgcdb".customcosov_descr
  );
revoke all on "mgcdb".customcosoverride from "public";

create unique index "mgcdb".customcosover_pkey on "mgcdb".customcosoverride 
    (customcosprofileid,stdcosprofileid,restrictionid);
alter table "mgcdb".customcosoverride add constraint primary 
    key (customcosprofileid,stdcosprofileid,restrictionid) constraint 
    "mgcdb".customcosover_pkey  ;
{ TABLE "mgcdb".facilityprofile row size = 87 number of columns = 4 index size = 
              142 }
{ unload file name = facil00137.unl number of rows = 14 }

create table "mgcdb".facilityprofile 
  (
    name varchar(32),
    countryname varchar(16),
    bearercapbitmap integer,
    defsvcprovprofname varchar(32),
    
    check (name MATCHES '*@*.*' ) constraint "mgcdb".facprof_name
  );
revoke all on "mgcdb".facilityprofile from "public";

create unique index "mgcdb".facilityprofi_pkey on "mgcdb".facilityprofile 
    (name);
alter table "mgcdb".facilityprofile add constraint primary key 
    (name) constraint "mgcdb".facilityprofi_pkey  ;
{ TABLE "mgcdb".routelist row size = 50 number of columns = 2 index size = 168 }
{ unload file name = route00138.unl number of rows = 14 }

create table "mgcdb".routelist 
  (
    countryname varchar(16) not null constraint "mgcdb".rl_cname,
    name varchar(32),
    unique (countryname,name)  constraint "mgcdb".rl_unique
  );
revoke all on "mgcdb".routelist from "public";

create unique index "mgcdb".routelist_pkey on "mgcdb".routelist 
    (name);
alter table "mgcdb".routelist add constraint primary key (name) 
    constraint "mgcdb".routelist_pkey  ;
{ TABLE "mgcdb".route row size = 74 number of columns = 4 index size = 216 }
{ unload file name = route00139.unl number of rows = 18 }

create table "mgcdb".route 
  (
    routelistname varchar(32),
    facilityprofname varchar(32) not null constraint "mgcdb".route_facprof,
    priority integer,
    routeselruleid integer
  );
revoke all on "mgcdb".route from "public";

create unique index "mgcdb".route_pkey on "mgcdb".route (routelistname,
    facilityprofname);
alter table "mgcdb".route add constraint primary key (routelistname,
    facilityprofname) constraint "mgcdb".route_pkey  ;
{ TABLE "mgcdb".intle164routing row size = 67 number of columns = 3 index size = 
              169 }
{ unload file name = intle00140.unl number of rows = 12 }

create table "mgcdb".intle164routing 
  (
    countryname varchar(16) not null constraint "mgcdb".ie164rt_cname,
    e164range varchar(16) not null constraint "mgcdb".ie164rt_range,
    routelist varchar(32)
  );
revoke all on "mgcdb".intle164routing from "public";

create unique index "mgcdb".intle164routi_pkey on "mgcdb".intle164routing 
    (countryname,e164range);
alter table "mgcdb".intle164routing add constraint primary key 
    (countryname,e164range) constraint "mgcdb".intle164routi_pkey 
     ;
{ TABLE "mgcdb".natle164routing row size = 67 number of columns = 3 index size = 
              169 }
{ unload file name = natle00141.unl number of rows = 25 }

create table "mgcdb".natle164routing 
  (
    countryname varchar(16) not null constraint "mgcdb".nae164tb_countrynm,
    nsnrange varchar(16) not null constraint "mgcdb".nae164tb_nsnrange,
    routelist varchar(32)
  );
revoke all on "mgcdb".natle164routing from "public";

create unique index "mgcdb".natle164routi_pkey on "mgcdb".natle164routing 
    (countryname,nsnrange);
alter table "mgcdb".natle164routing add constraint primary key 
    (countryname,nsnrange) constraint "mgcdb".natle164routi_pkey 
     ;
{ TABLE "mgcdb".offnetrouting row size = 66 number of columns = 2 index size = 111 
              }
{ unload file name = offne00142.unl number of rows = 2 }

create table "mgcdb".offnetrouting 
  (
    offnetsppname varchar(32) not null constraint "mgcdb".offnetrt_ospname,
    routelist varchar(32)
  );
revoke all on "mgcdb".offnetrouting from "public";

create unique index "mgcdb".offnetrouting_pkey on "mgcdb".offnetrouting 
    (offnetsppname);
alter table "mgcdb".offnetrouting add constraint primary key 
    (offnetsppname) constraint "mgcdb".offnetrouting_pkey  ;
{ TABLE "mgcdb".parameter row size = 70 number of columns = 3 index size = 61 }
{ unload file name = param00143.unl number of rows = 47 }

create table "mgcdb".parameter 
  (
    id serial not null ,
    attribute varchar(32) not null constraint "mgcdb".param_attrib,
    value varchar(32) not null constraint "mgcdb".param_value
  );
revoke all on "mgcdb".parameter from "public";

create unique index "mgcdb".parameter_pkey on "mgcdb".parameter 
    (id,attribute);
alter table "mgcdb".parameter add constraint primary key (id,
    attribute) constraint "mgcdb".parameter_pkey  ;
{ TABLE "mgcdb".starsconfig row size = 66 number of columns = 2 index size = 55 }
{ unload file name = stars00144.unl number of rows = 1 }

create table "mgcdb".starsconfig 
  (
    attribute varchar(32),
    value varchar(32) not null constraint "mgcdb".starsconfig_value
  );
revoke all on "mgcdb".starsconfig from "public";

create unique index "mgcdb".starsconfig_pkey on "mgcdb".starsconfig 
    (attribute);
alter table "mgcdb".starsconfig add constraint primary key (attribute) 
    constraint "mgcdb".starsconfig_pkey  ;
{ TABLE "mgcdb".facilityname row size = 31 number of columns = 1 index size = 52 
              }
{ unload file name = facil00145.unl number of rows = 12 }

create table "mgcdb".facilityname 
  (
    name varchar(30),
    
    check (name MATCHES '*@*.*' ) constraint "mgcdb".facilityname_name
  );
revoke all on "mgcdb".facilityname from "public";

create unique index "mgcdb".facilityname_pkey on "mgcdb".facilityname 
    (name);
alter table "mgcdb".facilityname add constraint primary key (name) 
    constraint "mgcdb".facilityname_pkey  ;
{ TABLE "mgcdb".dstinfo row size = 25 number of columns = 3 index size = 43 }
{ unload file name = dstin00146.unl number of rows = 0 }

create table "mgcdb".dstinfo 
  (
    servedcountryname varchar(16),
    timerangeid integer,
    dstoffset integer
  );
revoke all on "mgcdb".dstinfo from "public";

create unique index "mgcdb".dstinfo_pkey on "mgcdb".dstinfo (servedcountryname);
    
alter table "mgcdb".dstinfo add constraint primary key (servedcountryname) 
    constraint "mgcdb".dstinfo_pkey  ;
{ TABLE "mgcdb".origtimezone row size = 51 number of columns = 3 index size = 120 
              }
{ unload file name = origt00147.unl number of rows = 0 }

create table "mgcdb".origtimezone 
  (
    nsnrange varchar(16) not null constraint "mgcdb".origtimezone_cnsn,
    servedcountryname varchar(16) not null constraint "mgcdb".origtimezone_cname,
    timezonename varchar(16) not null constraint "mgcdb".origtimezone_tname
  );
revoke all on "mgcdb".origtimezone from "public";

create unique index "mgcdb".origtimezone_pkey on "mgcdb".origtimezone 
    (nsnrange,servedcountryname);
alter table "mgcdb".origtimezone add constraint primary key (nsnrange,
    servedcountryname) constraint "mgcdb".origtimezone_pkey  ;
    
{ TABLE "mgcdb".exdaylightsavings row size = 34 number of columns = 2 index size 
              = 57 }
{ unload file name = exday00148.unl number of rows = 0 }

create table "mgcdb".exdaylightsavings 
  (
    servedcountryname varchar(16) not null constraint "mgcdb".exdaytb_cname,
    nsnrange varchar(16)
  );
revoke all on "mgcdb".exdaylightsavings from "public";

create unique index "mgcdb".exdaylightsav_pkey on "mgcdb".exdaylightsavings 
    (servedcountryname,nsnrange);
alter table "mgcdb".exdaylightsavings add constraint primary 
    key (servedcountryname,nsnrange) constraint "mgcdb".exdaylightsav_pkey 
     ;
{ TABLE "mgcdb".customusertrange row size = 37 number of columns = 2 index size = 
              67 }
{ unload file name = custo00149.unl number of rows = 0 }

create table "mgcdb".customusertrange 
  (
    timerangeid integer,
    upname varchar(32) not null constraint "mgcdb".customusertr_uname
  );
revoke all on "mgcdb".customusertrange from "public";

create unique index "mgcdb".customusertra_pkey on "mgcdb".customusertrange 
    (timerangeid);
alter table "mgcdb".customusertrange add constraint primary key 
    (timerangeid) constraint "mgcdb".customusertra_pkey  ;
{ TABLE "mgcdb".towrange row size = 24 number of columns = 6 index size = 12 }
{ unload file name = towra00150.unl number of rows = 10 }

create table "mgcdb".towrange 
  (
    timerangeid integer,
    starttod integer,
    endtod integer,
    dailyrange integer,
    dowbitmap integer,
    rawdowbitmap integer
  );
revoke all on "mgcdb".towrange from "public";

create unique index "mgcdb".towrange_pkey on "mgcdb".towrange 
    (timerangeid);
alter table "mgcdb".towrange add constraint primary key (timerangeid) 
    constraint "mgcdb".towrange_pkey  ;
{ TABLE "mgcdb".tdyrange row size = 32 number of columns = 8 index size = 12 }
{ unload file name = tdyra00151.unl number of rows = 16 }

create table "mgcdb".tdyrange 
  (
    timerangeid integer,
    startdoy integer,
    starttod integer,
    startyear integer,
    enddoy integer,
    endtod integer,
    endyear integer,
    dailyrange integer
  );
revoke all on "mgcdb".tdyrange from "public";

create unique index "mgcdb".tdyrange_pkey on "mgcdb".tdyrange 
    (timerangeid);
alter table "mgcdb".tdyrange add constraint primary key (timerangeid) 
    constraint "mgcdb".tdyrange_pkey  ;
{ TABLE "mgcdb".doyrange row size = 24 number of columns = 6 index size = 12 }
{ unload file name = doyra00152.unl number of rows = 8 }

create table "mgcdb".doyrange 
  (
    timerangeid integer,
    startdoy integer,
    starttod integer,
    enddoy integer,
    endtod integer,
    dailyrange integer
  );
revoke all on "mgcdb".doyrange from "public";

create unique index "mgcdb".doyrange_pkey on "mgcdb".doyrange 
    (timerangeid);
alter table "mgcdb".doyrange add constraint primary key (timerangeid) 
    constraint "mgcdb".doyrange_pkey  ;
{ TABLE "mgcdb".todrange row size = 12 number of columns = 3 index size = 12 }
{ unload file name = todra00153.unl number of rows = 8 }

create table "mgcdb".todrange 
  (
    timerangeid integer,
    starttod integer,
    endtod integer
  );
revoke all on "mgcdb".todrange from "public";

create unique index "mgcdb".todrange_pkey on "mgcdb".todrange 
    (timerangeid);
alter table "mgcdb".todrange add constraint primary key (timerangeid) 
    constraint "mgcdb".todrange_pkey  ;
{ TABLE "mgcdb".standardtimerange row size = 37 number of columns = 2 index size 
              = 67 }
{ unload file name = stand00154.unl number of rows = 21 }

create table "mgcdb".standardtimerange 
  (
    timerangeid integer,
    sppname varchar(32) not null constraint "mgcdb".stdtrange_sppname
  );
revoke all on "mgcdb".standardtimerange from "public";

create unique index "mgcdb".standardtimer_pkey on "mgcdb".standardtimerange 
    (timerangeid);
alter table "mgcdb".standardtimerange add constraint primary 
    key (timerangeid) constraint "mgcdb".standardtimer_pkey  ;
    
{ TABLE "mgcdb".zonemap row size = 167 number of columns = 4 index size = 100 }
{ unload file name = zonem00155.unl number of rows = 5 }

create table "mgcdb".zonemap 
  (
    id serial not null ,
    name varchar(16),
    servedcountryname varchar(16),
    description varchar(128),
    unique (id)  constraint "mgcdb".zonemap_id
  );
revoke all on "mgcdb".zonemap from "public";

create unique index "mgcdb".zonemap_pkey on "mgcdb".zonemap (name,
    servedcountryname);
alter table "mgcdb".zonemap add constraint primary key (name,
    servedcountryname) constraint "mgcdb".zonemap_pkey  ;
{ TABLE "mgcdb".stdzonemap row size = 37 number of columns = 2 index size = 129 }
{ unload file name = stdzo00156.unl number of rows = 3 }

create table "mgcdb".stdzonemap 
  (
    sppname varchar(32),
    zonemapid integer
  );
revoke all on "mgcdb".stdzonemap from "public";

create unique index "mgcdb".stdzonemap_pkey on "mgcdb".stdzonemap 
    (sppname,zonemapid);
alter table "mgcdb".stdzonemap add constraint primary key (sppname,
    zonemapid) constraint "mgcdb".stdzonemap_pkey  ;
{ TABLE "mgcdb".zonespec row size = 154 number of columns = 4 index size = 61 }
{ unload file name = zones00157.unl number of rows = 12 }

create table "mgcdb".zonespec 
  (
    id serial not null ,
    name varchar(16),
    zonemapid integer,
    description varchar(128),
    unique (id) 
  );
revoke all on "mgcdb".zonespec from "public";

create unique index "mgcdb".zonespec_pkey on "mgcdb".zonespec 
    (name,zonemapid);
alter table "mgcdb".zonespec add constraint primary key (name,
    zonemapid) constraint "mgcdb".zonespec_pkey  ;
{ TABLE "mgcdb".zonebyfacility row size = 41 number of columns = 3 index size = 141 
              }
{ unload file name = zoneb00158.unl number of rows = 2 }

create table "mgcdb".zonebyfacility 
  (
    facilityname varchar(32),
    zonespecid integer,
    zonemapid integer
  );
revoke all on "mgcdb".zonebyfacility from "public";

create unique index "mgcdb".zonebyfacilit_pkey on "mgcdb".zonebyfacility 
    (facilityname,zonespecid);
alter table "mgcdb".zonebyfacility add constraint primary key 
    (facilityname,zonespecid) constraint "mgcdb".zonebyfacilit_pkey 
     ;
{ TABLE "mgcdb".zonebyclirange row size = 37 number of columns = 2 index size = 73 
              }
{ unload file name = zoneb00159.unl number of rows = 17 }

create table "mgcdb".zonebyclirange 
  (
    clirange varchar(32),
    zonespecid integer
  );
revoke all on "mgcdb".zonebyclirange from "public";

create unique index "mgcdb".zonebyclirang_pkey on "mgcdb".zonebyclirange 
    (clirange,zonespecid);
alter table "mgcdb".zonebyclirange add constraint primary key 
    (clirange,zonespecid) constraint "mgcdb".zonebyclirang_pkey 
     ;
{ TABLE "mgcdb".ntscustomer row size = 50 number of columns = 2 index size = 87 }
{ unload file name = ntscu00160.unl number of rows = 2 }

create table "mgcdb".ntscustomer 
  (
    name varchar(16),
    sppname varchar(32)
  );
revoke all on "mgcdb".ntscustomer from "public";

create unique index "mgcdb".ntscustomer_pkey on "mgcdb".ntscustomer 
    (name);
alter table "mgcdb".ntscustomer add constraint primary key (name) 
    constraint "mgcdb".ntscustomer_pkey  ;
{ TABLE "mgcdb".ntsprofile row size = 89 number of columns = 6 index size = 157 }
{ unload file name = ntspr00161.unl number of rows = 4 }

create table "mgcdb".ntsprofile 
  (
    id serial not null ,
    name varchar(16),
    ntscustomername varchar(16),
    servedcountryname varchar(16),
    inboundnsn varchar(16),
    preferredlangname varchar(16),
    unique (id) ,
    unique (servedcountryname,inboundnsn)  constraint "mgcdb".ntsprofile_ukey1
  );
revoke all on "mgcdb".ntsprofile from "public";

create unique index "mgcdb".ntsprofile_pkey on "mgcdb".ntsprofile 
    (name,ntscustomername);
alter table "mgcdb".ntsprofile add constraint primary key (name,
    ntscustomername) constraint "mgcdb".ntsprofile_pkey  ;
{ TABLE "mgcdb".customzonemap row size = 21 number of columns = 2 index size = 81 
              }
{ unload file name = custo00162.unl number of rows = 2 }

create table "mgcdb".customzonemap 
  (
    ntscustomername varchar(16),
    zonemapid integer
  );
revoke all on "mgcdb".customzonemap from "public";

create unique index "mgcdb".customzonemap_pkey on "mgcdb".customzonemap 
    (ntscustomername,zonemapid);
alter table "mgcdb".customzonemap add constraint primary key 
    (ntscustomername,zonemapid) constraint "mgcdb".customzonemap_pkey 
     ;
{ TABLE "mgcdb".customntstrange row size = 21 number of columns = 2 index size = 
              43 }
{ unload file name = custo00163.unl number of rows = 21 }

create table "mgcdb".customntstrange 
  (
    timerangeid integer,
    ntscustomername varchar(16) not null constraint "mgcdb".cuntstrtb_ntscname
  );
revoke all on "mgcdb".customntstrange from "public";

create unique index "mgcdb".customntstran_pkey on "mgcdb".customntstrange 
    (timerangeid);
alter table "mgcdb".customntstrange add constraint primary key 
    (timerangeid) constraint "mgcdb".customntstran_pkey  ;
{ TABLE "mgcdb".xlastrategynode row size = 21 number of columns = 2 index size = 
              12 }
{ unload file name = xlast00164.unl number of rows = 71 }

create table "mgcdb".xlastrategynode 
  (
    id serial not null ,
    nodeidentifier varchar(16)
  );
revoke all on "mgcdb".xlastrategynode from "public";

create unique index "mgcdb".xlastrategyno_pkey on "mgcdb".xlastrategynode 
    (id);
alter table "mgcdb".xlastrategynode add constraint primary key 
    (id) constraint "mgcdb".xlastrategyno_pkey  ;
{ TABLE "mgcdb".xlastrategy row size = 25 number of columns = 3 index size = 24 }
{ unload file name = xlast00165.unl number of rows = 17 }

create table "mgcdb".xlastrategy 
  (
    id serial not null ,
    defaultxlanodeid integer,
    nodeidentifier varchar(16)
  );
revoke all on "mgcdb".xlastrategy from "public";

create unique index "mgcdb".xlastrategy_pkey on "mgcdb".xlastrategy 
    (id);
alter table "mgcdb".xlastrategy add constraint primary key (id) 
    constraint "mgcdb".xlastrategy_pkey  ;
{ TABLE "mgcdb".ntslogicnode row size = 70 number of columns = 7 index size = 109 
              }
{ unload file name = ntslo00166.unl number of rows = 57 }

create table "mgcdb".ntslogicnode 
  (
    id serial not null ,
    ntsprofileid integer,
    nodename varchar(32) not null constraint "mgcdb".ntslogicnode_nname,
    nodetype varchar(16) not null constraint "mgcdb".ntslogicnode_type,
    parent integer,
    level integer,
    xlastrategynodeid integer,
    unique (id) ,
    
    check (level >= 0 )
  );
revoke all on "mgcdb".ntslogicnode from "public";

create unique index "mgcdb".ntslogicnode_pkey on "mgcdb".ntslogicnode 
    (ntsprofileid,nodename);
alter table "mgcdb".ntslogicnode add constraint primary key (ntsprofileid,
    nodename) constraint "mgcdb".ntslogicnode_pkey  ;
{ TABLE "mgcdb".ntsannouncement row size = 25 number of columns = 3 index size = 
              12 }
{ unload file name = ntsan00167.unl number of rows = 10 }

create table "mgcdb".ntsannouncement 
  (
    ntslogicnodeid integer,
    announcementid varchar(16) not null constraint "mgcdb".ntsannc_anncid,
    repeatcount integer,
    
    check (repeatcount >= 0 ) constraint "mgcdb".ntsannc_repeat
  );
revoke all on "mgcdb".ntsannouncement from "public";

create unique index "mgcdb".ntsannounceme_pkey on "mgcdb".ntsannouncement 
    (ntslogicnodeid);
alter table "mgcdb".ntsannouncement add constraint primary key 
    (ntslogicnodeid) constraint "mgcdb".ntsannounceme_pkey  ;
{ TABLE "mgcdb".ntsdestdn row size = 25 number of columns = 3 index size = 12 }
{ unload file name = ntsde00168.unl number of rows = 34 }

create table "mgcdb".ntsdestdn 
  (
    ntslogicnodeid integer,
    cc varchar(4) not null constraint "mgcdb".ntsdestdn_cc,
    nsn varchar(15)
  );
revoke all on "mgcdb".ntsdestdn from "public";

create unique index "mgcdb".ntsdestdn_pkey on "mgcdb".ntsdestdn 
    (ntslogicnodeid);
alter table "mgcdb".ntsdestdn add constraint primary key (ntslogicnodeid) 
    constraint "mgcdb".ntsdestdn_pkey  ;
{ TABLE "mgcdb".ntspolicy row size = 25 number of columns = 3 index size = 24 }
{ unload file name = ntspo00169.unl number of rows = 13 }

create table "mgcdb".ntspolicy 
  (
    ntslogicnodeid integer,
    policytype varchar(16) not null constraint "mgcdb".ntspolicy_type,
    xlastrategyid integer
  );
revoke all on "mgcdb".ntspolicy from "public";

create unique index "mgcdb".ntspolicy_pkey on "mgcdb".ntspolicy 
    (ntslogicnodeid);
alter table "mgcdb".ntspolicy add constraint primary key (ntslogicnodeid) 
    constraint "mgcdb".ntspolicy_pkey  ;
{ TABLE "mgcdb".odrstrategy row size = 8 number of columns = 2 index size = 24 }
{ unload file name = odrst00170.unl number of rows = 11 }

create table "mgcdb".odrstrategy 
  (
    xlastrategyid integer,
    zonemapid integer
  );
revoke all on "mgcdb".odrstrategy from "public";

create unique index "mgcdb".odrstrategy_pkey on "mgcdb".odrstrategy 
    (xlastrategyid);
alter table "mgcdb".odrstrategy add constraint primary key (xlastrategyid) 
    constraint "mgcdb".odrstrategy_pkey  ;
{ TABLE "mgcdb".tdrstrategy row size = 4 number of columns = 1 index size = 12 }
{ unload file name = tdrst00171.unl number of rows = 3 }

create table "mgcdb".tdrstrategy 
  (
    xlastrategyid integer
  );
revoke all on "mgcdb".tdrstrategy from "public";

create unique index "mgcdb".tdrstrategy_pkey on "mgcdb".tdrstrategy 
    (xlastrategyid);
alter table "mgcdb".tdrstrategy add constraint primary key (xlastrategyid) 
    constraint "mgcdb".tdrstrategy_pkey  ;
{ TABLE "mgcdb".pdrstrategy row size = 4 number of columns = 1 index size = 12 }
{ unload file name = pdrst00172.unl number of rows = 3 }

create table "mgcdb".pdrstrategy 
  (
    xlastrategyid integer
  );
revoke all on "mgcdb".pdrstrategy from "public";

create unique index "mgcdb".pdrstrategy_pkey on "mgcdb".pdrstrategy 
    (xlastrategyid);
alter table "mgcdb".pdrstrategy add constraint primary key (xlastrategyid) 
    constraint "mgcdb".pdrstrategy_pkey  ;
{ TABLE "mgcdb".odrselector row size = 12 number of columns = 3 index size = 54 }
{ unload file name = odrse00173.unl number of rows = 38 }

create table "mgcdb".odrselector 
  (
    xlastrategyid integer,
    zonespecid integer,
    xlastrategynodeid integer
  );
revoke all on "mgcdb".odrselector from "public";

create unique index "mgcdb".odrselector_pkey on "mgcdb".odrselector 
    (xlastrategyid,zonespecid);
alter table "mgcdb".odrselector add constraint primary key (xlastrategyid,
    zonespecid) constraint "mgcdb".odrselector_pkey  ;
{ TABLE "mgcdb".tdrselector row size = 12 number of columns = 3 index size = 54 }
{ unload file name = tdrse00174.unl number of rows = 10 }

create table "mgcdb".tdrselector 
  (
    xlastrategyid integer,
    timerangeid integer,
    xlastrategynodeid integer
  );
revoke all on "mgcdb".tdrselector from "public";

create unique index "mgcdb".tdrselector_pkey on "mgcdb".tdrselector 
    (xlastrategyid,timerangeid);
alter table "mgcdb".tdrselector add constraint primary key (xlastrategyid,
    timerangeid) constraint "mgcdb".tdrselector_pkey  ;
{ TABLE "mgcdb".pdrselector row size = 12 number of columns = 3 index size = 48 }
{ unload file name = pdrse00175.unl number of rows = 9 }

create table "mgcdb".pdrselector 
  (
    xlastrategyid integer,
    percentvalue integer,
    xlastrategynodeid integer,
    
    check ((percentvalue >= 1 ) AND (percentvalue <= 100 ) ) constraint "mgcdb".pdrselector_perc
  );
revoke all on "mgcdb".pdrselector from "public";

create unique index "mgcdb".pdrselector_pkey on "mgcdb".pdrselector 
    (xlastrategyid,percentvalue,xlastrategynodeid);
alter table "mgcdb".pdrselector add constraint primary key (xlastrategyid,
    percentvalue,xlastrategynodeid) constraint "mgcdb".pdrselector_pkey 
     ;
{ TABLE "mgcdb".lnppolicydef row size = 67 number of columns = 3 index size = 112 
              }
{ unload file name = lnppo00176.unl number of rows = 0 }

create table "mgcdb".lnppolicydef 
  (
    countryname varchar(16) not null constraint "mgcdb".countryname,
    parmname varchar(32),
    parmvalue varchar(16)
  );
revoke all on "mgcdb".lnppolicydef from "public";

create unique index "mgcdb".lnppolicydef_pkey on "mgcdb".lnppolicydef 
    (countryname,parmname);
alter table "mgcdb".lnppolicydef add constraint primary key (countryname,
    parmname) constraint "mgcdb".lnppolicydef_pkey  ;
{ TABLE "mgcdb".lnphome row size = 34 number of columns = 2 index size = 88 }
{ unload file name = lnpho00177.unl number of rows = 0 }

create table "mgcdb".lnphome 
  (
    countryname varchar(16) not null constraint "mgcdb".lnphome_1,
    lnproutingnumber varchar(16) not null constraint "mgcdb".lnphome_2
  );
revoke all on "mgcdb".lnphome from "public";

create unique index "mgcdb".lnphome_pkey on "mgcdb".lnphome (countryname,
    lnproutingnumber);
alter table "mgcdb".lnphome add constraint primary key (countryname,
    lnproutingnumber) constraint "mgcdb".lnphome_pkey  ;
{ TABLE "mgcdb".lnptranslationmap row size = 67 number of columns = 3 index size 
              = 169 }
{ unload file name = lnptr00178.unl number of rows = 0 }

create table "mgcdb".lnptranslationmap 
  (
    countryname varchar(16) not null constraint "mgcdb".lnpxtranmap_cname,
    routingnumber varchar(16) not null constraint "mgcdb".lnpxtranmap_nrn,
    routelist varchar(32)
  );
revoke all on "mgcdb".lnptranslationmap from "public";

create unique index "mgcdb".lnptranslatio_pkey on "mgcdb".lnptranslationmap 
    (countryname,routingnumber);
alter table "mgcdb".lnptranslationmap add constraint primary 
    key (countryname,routingnumber) constraint "mgcdb".lnptranslatio_pkey 
     ;
{ TABLE "mgcdb".portedspenumbermap row size = 51 number of columns = 3 index size 
              = 88 }
{ unload file name = porte00179.unl number of rows = 0 }

create table "mgcdb".portedspenumbermap 
  (
    countryname varchar(16) not null constraint "mgcdb".portspenummap_1,
    portednumber varchar(16) not null constraint "mgcdb".portspenummap_2,
    lnproutingnumber varchar(16) not null constraint "mgcdb".portspenummap_3
  );
revoke all on "mgcdb".portedspenumbermap from "public";

create unique index "mgcdb".portedspenumb_pkey on "mgcdb".portedspenumbermap 
    (countryname,portednumber);
alter table "mgcdb".portedspenumbermap add constraint primary 
    key (countryname,portednumber) constraint "mgcdb".portedspenumb_pkey 
     ;
{ TABLE "mgcdb".portedsubnumbermap row size = 51 number of columns = 3 index size 
              = 88 }
{ unload file name = porte00180.unl number of rows = 0 }

create table "mgcdb".portedsubnumbermap 
  (
    countryname varchar(16) not null constraint "mgcdb".portsubnummap_1,
    portednumber varchar(16) not null constraint "mgcdb".portsubnummap_2,
    lnproutingnumber varchar(16) not null constraint "mgcdb".portsubnummap_3
  );
revoke all on "mgcdb".portedsubnumbermap from "public";

create unique index "mgcdb".portedsubnumb_pkey on "mgcdb".portedsubnumbermap 
    (countryname,portednumber);
alter table "mgcdb".portedsubnumbermap add constraint primary 
    key (countryname,portednumber) constraint "mgcdb".portedsubnumb_pkey 
     ;
{ TABLE "mgcdb".usergroup row size = 99 number of columns = 3 index size = 166 }
{ unload file name = userg00181.unl number of rows = 3 }

create table "mgcdb".usergroup 
  (
    name varchar(32) not null constraint "mgcdb".ugtb_name,
    groupprofile varchar(32) not null constraint "mgcdb".ugtb_groupprofile,
    sppname varchar(32) not null constraint "mgcdb".ugtb_sppname
  );
revoke all on "mgcdb".usergroup from "public";

create unique index "mgcdb".usergroup_pkey on "mgcdb".usergroup 
    (name);
alter table "mgcdb".usergroup add constraint primary key (name) 
    constraint "mgcdb".usergroup_pkey  ;
{ TABLE "mgcdb".usergroupmember row size = 99 number of columns = 3 index size = 
              216 }
{ unload file name = userg00182.unl number of rows = 11 }

create table "mgcdb".usergroupmember 
  (
    sppname varchar(32) not null constraint "mgcdb".ugpmem_sppname,
    cli varchar(32),
    usergroup varchar(32)
  );
revoke all on "mgcdb".usergroupmember from "public";

create unique index "mgcdb".usergroupmemb_pkey on "mgcdb".usergroupmember 
    (sppname,cli);
alter table "mgcdb".usergroupmember add constraint primary key 
    (sppname,cli) constraint "mgcdb".usergroupmemb_pkey  ;
{ TABLE "mgcdb".xlae164address row size = 8 number of columns = 2 index size = 24 
              }
{ unload file name = xlae100183.unl number of rows = 8 }

create table "mgcdb".xlae164address 
  (
    xlastrategynodeid integer,
    e164addressid integer
  );
revoke all on "mgcdb".xlae164address from "public";

create unique index "mgcdb".xlae164addres_pkey on "mgcdb".xlae164address 
    (xlastrategynodeid);
alter table "mgcdb".xlae164address add constraint primary key 
    (xlastrategynodeid) constraint "mgcdb".xlae164addres_pkey 
     ;
{ TABLE "mgcdb".xlaroutelist row size = 37 number of columns = 2 index size = 67 
              }
{ unload file name = xlaro00184.unl number of rows = 6 }

create table "mgcdb".xlaroutelist 
  (
    xlastrategynodeid integer,
    routelistname varchar(32)
  );
revoke all on "mgcdb".xlaroutelist from "public";

create unique index "mgcdb".xlaroutelist_pkey on "mgcdb".xlaroutelist 
    (xlastrategynodeid);
alter table "mgcdb".xlaroutelist add constraint primary key (xlastrategynodeid) 
    constraint "mgcdb".xlaroutelist_pkey  ;
{ TABLE "mgcdb".odtprofile row size = 54 number of columns = 3 index size = 99 }
{ unload file name = odtpr00185.unl number of rows = 2 }

create table "mgcdb".odtprofile 
  (
    name varchar(32),
    country varchar(16) not null constraint "mgcdb".odtpf_cntry,
    odrstrategyid integer
  );
revoke all on "mgcdb".odtprofile from "public";

create unique index "mgcdb".odtprofile_pkey on "mgcdb".odtprofile 
    (name);
alter table "mgcdb".odtprofile add constraint primary key (name) 
    constraint "mgcdb".odtprofile_pkey  ;
{ TABLE "mgcdb".suppserviceprofile row size = 41 number of columns = 3 index size 
              = 61 }
{ unload file name = supps00186.unl number of rows = 1 }

create table "mgcdb".suppserviceprofile 
  (
    id serial not null ,
    servicename varchar(32) not null constraint "mgcdb".ssp_servicename,
    instanceid integer
  );
revoke all on "mgcdb".suppserviceprofile from "public";

create unique index "mgcdb".suppservicepr_pkey on "mgcdb".suppserviceprofile 
    (id,servicename);
alter table "mgcdb".suppserviceprofile add constraint primary 
    key (id,servicename) constraint "mgcdb".suppservicepr_pkey 
     ;
{ TABLE "mgcdb".usersuppsvcprofile row size = 54 number of columns = 3 index size 
              = 148 }
{ unload file name = users00187.unl number of rows = 1 }

create table "mgcdb".usersuppsvcprofile 
  (
    userprofilename varchar(32) not null constraint "mgcdb".userssp_upname,
    bc varchar(16) not null constraint "mgcdb".userssp_bc,
    ssprofileid integer,
    unique (ssprofileid) 
  );
revoke all on "mgcdb".usersuppsvcprofile from "public";

create unique index "mgcdb".usersuppsvcpr_pkey on "mgcdb".usersuppsvcprofile 
    (userprofilename,bc);
alter table "mgcdb".usersuppsvcprofile add constraint primary 
    key (userprofilename,bc) constraint "mgcdb".usersuppsvcpr_pkey 
     ;
{ TABLE "mgcdb".groupmemberprofile row size = 107 number of columns = 5 index size 
              = 216 }
{ unload file name = group00188.unl number of rows = 1 }

create table "mgcdb".groupmemberprofile 
  (
    userprofilename varchar(32) not null constraint "mgcdb".gmemp_userpname,
    groupname varchar(32) not null constraint "mgcdb".gmemp_groupname,
    inheritgroupcos integer,
    inheritgroupspp integer,
    cli varchar(32),
    unique (cli,groupname)  constraint "mgcdb".gmemp_ucli,
    
    check ((inheritgroupcos >= 0 ) AND (inheritgroupcos <= 1 ) ) constraint "mgcdb".gmemp_igcos,
    
    check ((inheritgroupspp >= 0 ) AND (inheritgroupspp <= 1 ) ) constraint "mgcdb".gmemp_igspp
  );
revoke all on "mgcdb".groupmemberprofile from "public";

create unique index "mgcdb".groupmemberpr_pkey on "mgcdb".groupmemberprofile 
    (userprofilename);
alter table "mgcdb".groupmemberprofile add constraint primary 
    key (userprofilename) constraint "mgcdb".groupmemberpr_pkey 
     ;
{ TABLE "mgcdb".oproutingprofile row size = 79 number of columns = 5 index size = 
              198 }
{ unload file name = oprou00189.unl number of rows = 1 }

create table "mgcdb".oproutingprofile 
  (
    name varchar(32),
    sppname varchar(32),
    accesscode varchar(4),
    routingnumberid integer,
    odrstrategyid integer,
    unique (sppname,accesscode)  constraint "mgcdb".oprtprofile_ukey1
  );
revoke all on "mgcdb".oproutingprofile from "public";

create unique index "mgcdb".oproutingprof_pkey on "mgcdb".oproutingprofile 
    (name);
alter table "mgcdb".oproutingprofile add constraint primary key 
    (name) constraint "mgcdb".oproutingprof_pkey  ;
{ TABLE "mgcdb".odrprofile row size = 54 number of columns = 3 index size = 99 }
{ unload file name = odrpr00190.unl number of rows = 1 }

create table "mgcdb".odrprofile 
  (
    name varchar(32),
    country varchar(16),
    odrstrategyid integer
  );
revoke all on "mgcdb".odrprofile from "public";

create unique index "mgcdb".odrprofile_pkey on "mgcdb".odrprofile 
    (name);
alter table "mgcdb".odrprofile add constraint primary key (name) 
    constraint "mgcdb".odrprofile_pkey  ;
{ TABLE "mgcdb".vpndialplan row size = 8 number of columns = 2 index size = 12 }
{ unload file name = vpndi00191.unl number of rows = 0 }

create table "mgcdb".vpndialplan 
  (
    id serial not null ,
    dialplantype integer
  );
revoke all on "mgcdb".vpndialplan from "public";

create unique index "mgcdb".vpndialplan_pkey on "mgcdb".vpndialplan 
    (id);
alter table "mgcdb".vpndialplan add constraint primary key (id) 
    constraint "mgcdb".vpndialplan_pkey  ;
{ TABLE "mgcdb".vpnnumbermap row size = 21 number of columns = 2 index size = 12 
              }
{ unload file name = vpnnu00192.unl number of rows = 0 }

create table "mgcdb".vpnnumbermap 
  (
    id serial not null ,
    mapstrategytype varchar(16)
  );
revoke all on "mgcdb".vpnnumbermap from "public";

create unique index "mgcdb".vpnnumbermap_pkey on "mgcdb".vpnnumbermap 
    (id);
alter table "mgcdb".vpnnumbermap add constraint primary key (id) 
    constraint "mgcdb".vpnnumbermap_pkey  ;
{ TABLE "mgcdb".vpnprofile row size = 154 number of columns = 4 index size = 43 }
{ unload file name = vpnpr00193.unl number of rows = 0 }

create table "mgcdb".vpnprofile 
  (
    id serial not null ,
    acctcode varchar(16) not null constraint "mgcdb".vpnprofile_acct,
    status integer,
    bag varchar(128) not null constraint "mgcdb".vpnprofile_bag,
    unique (acctcode)  constraint "mgcdb".vpnprofile_unique
  );
revoke all on "mgcdb".vpnprofile from "public";

create unique index "mgcdb".vpnprofile_pkey on "mgcdb".vpnprofile 
    (id);
alter table "mgcdb".vpnprofile add constraint primary key (id) 
    constraint "mgcdb".vpnprofile_pkey  ;
{ TABLE "mgcdb".vpnprefixeddp row size = 38 number of columns = 3 index size = 12 
              }
{ unload file name = vpnpr00194.unl number of rows = 0 }

create table "mgcdb".vpnprefixeddp 
  (
    vpndialplanid integer,
    pstnprefix varchar(16),
    vpnprefix varchar(16)
  );
revoke all on "mgcdb".vpnprefixeddp from "public";

create unique index "mgcdb".vpnprefixeddp_pkey on "mgcdb".vpnprefixeddp 
    (vpndialplanid);
alter table "mgcdb".vpnprefixeddp add constraint primary key 
    (vpndialplanid) constraint "mgcdb".vpnprefixeddp_pkey  ;
{ TABLE "mgcdb".vpnnonprefixeddp row size = 38 number of columns = 3 index size = 
              12 }
{ unload file name = vpnno00195.unl number of rows = 0 }

create table "mgcdb".vpnnonprefixeddp 
  (
    vpndialplanid integer,
    pstnstartdigs varchar(16) not null constraint "mgcdb".vpnnonprefdp_pstn,
    vpnstartdigs varchar(16) not null constraint "mgcdb".vpnnonprefdp_vpn
  );
revoke all on "mgcdb".vpnnonprefixeddp from "public";

create unique index "mgcdb".vpnnonprefixe_pkey on "mgcdb".vpnnonprefixeddp 
    (vpndialplanid);
alter table "mgcdb".vpnnonprefixeddp add constraint primary key 
    (vpndialplanid) constraint "mgcdb".vpnnonprefixe_pkey  ;
{ TABLE "mgcdb".vpncustomer row size = 333 number of columns = 8 index size = 111 
              }
{ unload file name = vpncu00196.unl number of rows = 0 }

create table "mgcdb".vpncustomer 
  (
    id serial not null ,
    name varchar(16) not null ,
    sppname varchar(32),
    sitecodelength integer,
    dialplanid integer,
    callednumdlvformat integer,
    recalltypenums varchar(255),
    intlprefix varchar(10),
    unique (name)  constraint "mgcdb".vpncustomer_name
  );
revoke all on "mgcdb".vpncustomer from "public";

create unique index "mgcdb".vpncustomer_pkey on "mgcdb".vpncustomer 
    (id);
alter table "mgcdb".vpncustomer add constraint primary key (id) 
    constraint "mgcdb".vpncustomer_pkey  ;
{ TABLE "mgcdb".vpncoordnumbermap row size = 55 number of columns = 4 index size 
              = 12 }
{ unload file name = vpnco00197.unl number of rows = 0 }

create table "mgcdb".vpncoordnumbermap 
  (
    vpnnummapid integer,
    pstnprefix varchar(16) not null constraint "mgcdb".vpncoordnummap_pp,
    vpnprefix varchar(16) not null constraint "mgcdb".vpncoordnummap_vp,
    verifiername varchar(16) not null constraint "mgcdb".vpncoordnummap_vn
  );
revoke all on "mgcdb".vpncoordnumbermap from "public";

create unique index "mgcdb".vpncoordnumbe_pkey on "mgcdb".vpncoordnumbermap 
    (vpnnummapid);
alter table "mgcdb".vpncoordnumbermap add constraint primary 
    key (vpnnummapid) constraint "mgcdb".vpncoordnumbe_pkey  ;
    
{ TABLE "mgcdb".vpnsite row size = 46 number of columns = 5 index size = 111 }
{ unload file name = vpnsi00198.unl number of rows = 0 }

create table "mgcdb".vpnsite 
  (
    id serial not null ,
    vpncustomerid integer,
    name varchar(16) not null constraint "mgcdb".vpnsite_name,
    sitecode varchar(16) not null constraint "mgcdb".vpnsite_code,
    nummapstrategyid integer,
    unique (vpncustomerid,name)  constraint "mgcdb".vpnsite_unique1,
    unique (vpncustomerid,sitecode)  constraint "mgcdb".vpnsite_unique2
  );
revoke all on "mgcdb".vpnsite from "public";

create unique index "mgcdb".vpnsite_pkey on "mgcdb".vpnsite (id);
    
alter table "mgcdb".vpnsite add constraint primary key (id) constraint 
    "mgcdb".vpnsite_pkey  ;
{ TABLE "mgcdb".vpnusergroup row size = 29 number of columns = 4 index size = 73 
              }
{ unload file name = vpnus00199.unl number of rows = 0 }

create table "mgcdb".vpnusergroup 
  (
    id serial not null ,
    name varchar(16) not null constraint "mgcdb".vpnusergroup_name,
    vpncustomerid integer,
    vpnprofileid integer,
    unique (name,vpncustomerid)  constraint "mgcdb".vpnusergroup_uniq
  );
revoke all on "mgcdb".vpnusergroup from "public";

create unique index "mgcdb".vpnusergroup_pkey on "mgcdb".vpnusergroup 
    (id);
alter table "mgcdb".vpnusergroup add constraint primary key (id) 
    constraint "mgcdb".vpnusergroup_pkey  ;
{ TABLE "mgcdb".vpnfacility row size = 41 number of columns = 3 index size = 79 }
{ unload file name = vpnfa00200.unl number of rows = 0 }

create table "mgcdb".vpnfacility 
  (
    facprofilename varchar(32),
    vpncustid integer,
    vpnsiteid integer
  );
revoke all on "mgcdb".vpnfacility from "public";

create unique index "mgcdb".vpnfacility_pkey on "mgcdb".vpnfacility 
    (facprofilename);
alter table "mgcdb".vpnfacility add constraint primary key (facprofilename) 
    constraint "mgcdb".vpnfacility_pkey  ;
{ TABLE "mgcdb".vpnuser row size = 46 number of columns = 5 index size = 73 }
{ unload file name = vpnus00201.unl number of rows = 0 }

create table "mgcdb".vpnuser 
  (
    stationcode varchar(16),
    vpnsiteid integer,
    name varchar(16) not null constraint "mgcdb".vpnuser_name,
    vpnusergroupid integer,
    vpnprofileid integer
  );
revoke all on "mgcdb".vpnuser from "public";

create unique index "mgcdb".vpnuser_pkey on "mgcdb".vpnuser (stationcode,
    vpnsiteid);
alter table "mgcdb".vpnuser add constraint primary key (stationcode,
    vpnsiteid) constraint "mgcdb".vpnuser_pkey  ;
{ TABLE "mgcdb".treatment row size = 20 number of columns = 5 index size = 42 }
{ unload file name = treat00202.unl number of rows = 1 }

create table "mgcdb".treatment 
  (
    id serial not null ,
    protocol integer not null ,
    carrier integer not null ,
    cause integer not null ,
    location integer not null ,
    unique (protocol,carrier,cause,location)  constraint "mgcdb".treament_natkey
  );
revoke all on "mgcdb".treatment from "public";

create unique index "mgcdb".treatment_pkey on "mgcdb".treatment 
    (id);
alter table "mgcdb".treatment add constraint primary key (id) 
    constraint "mgcdb".treatment_pkey  ;
{ TABLE "mgcdb".annc_treatment row size = 38 number of columns = 3 index size = 67 
              }
{ unload file name = annc_00203.unl number of rows = 1 }

create table "mgcdb".annc_treatment 
  (
    treatment integer,
    billable char(1) 
        default 'f' not null ,
    annc_id varchar(32) not null 
  );
revoke all on "mgcdb".annc_treatment from "public";

create unique index "mgcdb".annc_treatmen_pkey on "mgcdb".annc_treatment 
    (treatment);
alter table "mgcdb".annc_treatment add constraint primary key 
    (treatment) constraint "mgcdb".annc_treatmen_pkey  ;
{ TABLE "mgcdb".rls_treatment row size = 12 number of columns = 3 index size = 12 
              }
{ unload file name = rls_t00204.unl number of rows = 0 }

create table "mgcdb".rls_treatment 
  (
    treatment integer,
    xlat_cause integer not null ,
    xlat_location integer not null 
  );
revoke all on "mgcdb".rls_treatment from "public";

create unique index "mgcdb".rls_treatment_pkey on "mgcdb".rls_treatment 
    (treatment);
alter table "mgcdb".rls_treatment add constraint primary key 
    (treatment) constraint "mgcdb".rls_treatment_pkey  ;
{ TABLE "mgcdb".sitetable row size = 35 number of columns = 2 index size = 64 }
{ unload file name = sitet00205.unl number of rows = 1 }

create table "mgcdb".sitetable 
  (
    name varchar(30),
    id serial not null ,
    unique (name)  constraint "mgcdb".unique_sname
  );
revoke all on "mgcdb".sitetable from "public";

create unique index "mgcdb".sitetable_pkey on "mgcdb".sitetable 
    (id);
alter table "mgcdb".sitetable add constraint primary key (id) 
    constraint "mgcdb".sitetable_pkey  ;
{ TABLE "mgcdb".softswitchtable row size = 295 number of columns = 4 index size = 
              88 }
{ unload file name = softs00206.unl number of rows = 2 }

create table "mgcdb".softswitchtable 
  (
    softswitchname varchar(30),
    licensekey varchar(255) not null ,
    id serial not null ,
    siteid integer,
    unique (softswitchname,siteid)  constraint "mgcdb".unique_ssname
  );
revoke all on "mgcdb".softswitchtable from "public";

create unique index "mgcdb".softswitchtab_pkey on "mgcdb".softswitchtable 
    (id,siteid);
alter table "mgcdb".softswitchtable add constraint primary key 
    (id,siteid) constraint "mgcdb".softswitchtab_pkey  ;
{ TABLE "mgcdb".ss7gw row size = 35 number of columns = 2 index size = 70 }
{ unload file name = ss7gw00207.unl number of rows = 1 }

create table "mgcdb".ss7gw 
  (
    name varchar(30),
    siteid integer
  );
revoke all on "mgcdb".ss7gw from "public";

create unique index "mgcdb".ss7gw_pkey on "mgcdb".ss7gw (name,
    siteid);
alter table "mgcdb".ss7gw add constraint primary key (name,siteid) 
    constraint "mgcdb".ss7gw_pkey  ;
{ TABLE "mgcdb".ss7gwinterface row size = 74 number of columns = 5 index size = 199 
              }
{ unload file name = ss7gw00208.unl number of rows = 2 }

create table "mgcdb".ss7gwinterface 
  (
    gateway varchar(30) not null ,
    interfaceid integer,
    remotehost varchar(30) not null ,
    remoteport integer,
    siteid integer,
    unique (remotehost,remoteport,siteid) ,
    
    check ((remoteport >= 1025 ) AND (remoteport <= 65535 ) ) constraint "mgcdb".ss7gwif_remoteport
  );
revoke all on "mgcdb".ss7gwinterface from "public";

create unique index "mgcdb".ss7gwinterfac_pkey on "mgcdb".ss7gwinterface 
    (gateway,interfaceid,siteid);
alter table "mgcdb".ss7gwinterface add constraint primary key 
    (gateway,interfaceid,siteid) constraint "mgcdb".ss7gwinterfac_pkey 
     ;
{ TABLE "mgcdb".ssinstancetable row size = 115 number of columns = 7 index size = 
              103 }
{ unload file name = ssins00209.unl number of rows = 4 }

create table "mgcdb".ssinstancetable 
  (
    role char(10),
    hostname varchar(30),
    baseport integer,
    version varchar(30),
    virtualrouter varchar(30),
    siteid integer,
    softswitchid integer,
    unique (virtualrouter) ,
    
    check (role IN ('PRIMARY' ,'SECONDARY' )),
    
    check ((baseport >= 1025 ) AND (baseport <= 65535 ) )
  );
revoke all on "mgcdb".ssinstancetable from "public";

create unique index "mgcdb".ssinstancetab_pkey on "mgcdb".ssinstancetable 
    (role,siteid,softswitchid);
alter table "mgcdb".ssinstancetable add constraint primary key 
    (role,siteid,softswitchid) constraint "mgcdb".ssinstancetab_pkey 
     ;
{ TABLE "mgcdb".softswitch_parms row size = 94 number of columns = 5 index size = 
              82 }
{ unload file name = softs00210.unl number of rows = 24 }

create table "mgcdb".softswitch_parms 
  (
    parmname varchar(30),
    parmvalue varchar(50),
    parmtype integer,
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".softswitch_parms from "public";

create unique index "mgcdb".softswitch_pa_pkey on "mgcdb".softswitch_parms 
    (parmname,siteid,softswitchid);
alter table "mgcdb".softswitch_parms add constraint primary key 
    (parmname,siteid,softswitchid) constraint "mgcdb".softswitch_pa_pkey 
     ;
{ TABLE "mgcdb".alarmnotifier row size = 43 number of columns = 4 index size = 82 
              }
{ unload file name = alarm00211.unl number of rows = 0 }

create table "mgcdb".alarmnotifier 
  (
    family varchar(30),
    severity integer,
    siteid integer,
    softswitchid integer,
    
    check ((severity >= 1 ) AND (severity <= 3 ) ) constraint "mgcdb".an_severity
  );
revoke all on "mgcdb".alarmnotifier from "public";

create unique index "mgcdb".alarmnotifier_pkey on "mgcdb".alarmnotifier 
    (family,siteid,softswitchid);
alter table "mgcdb".alarmnotifier add constraint primary key 
    (family,siteid,softswitchid) constraint "mgcdb".alarmnotifier_pkey 
     ;
{ TABLE "mgcdb".gatewayprotocol row size = 20 number of columns = 5 index size = 
              42 }
{ unload file name = gatew00212.unl number of rows = 2 }

create table "mgcdb".gatewayprotocol 
  (
    protocol integer,
    heartbeatinterval integer,
    acktimer integer,
    siteid integer,
    softswitchid integer,
    
    check ((heartbeatinterval >= 1 ) AND (heartbeatinterval <= 10 ) ),
    
    check ((acktimer >= 1 ) AND (acktimer <= 10 ) )
  );
revoke all on "mgcdb".gatewayprotocol from "public";

create unique index "mgcdb".gatewayprotoc_pkey on "mgcdb".gatewayprotocol 
    (protocol,siteid,softswitchid);
alter table "mgcdb".gatewayprotocol add constraint primary key 
    (protocol,siteid,softswitchid) constraint "mgcdb".gatewayprotoc_pkey 
     ;
{ TABLE "mgcdb".gateway row size = 78 number of columns = 8 index size = 166 }
{ unload file name = gatew00213.unl number of rows = 2 }

create table "mgcdb".gateway 
  (
    name varchar(15),
    remotehost varchar(30),
    remoteport integer,
    localport integer,
    codec varchar(10),
    gatewayprotocol integer,
    siteid integer,
    softswitchid integer,
    unique (remotehost,remoteport)  constraint "mgcdb".unique_remotehost,
    unique (localport,siteid,softswitchid)  constraint "mgcdb".unique_localport,
    
    check ((remoteport >= 1025 ) AND (remoteport <= 65535 ) ) constraint "mgcdb".gateway_remoteport,
    
    check ((localport >= 1025 ) AND (localport <= 65535 ) ) constraint "mgcdb".gateway_localport
  );
revoke all on "mgcdb".gateway from "public";

create unique index "mgcdb".gateway_pkey on "mgcdb".gateway (name,
    siteid,softswitchid);
alter table "mgcdb".gateway add constraint primary key (name,
    siteid,softswitchid) constraint "mgcdb".gateway_pkey  ;
{ TABLE "mgcdb".endpointgroup row size = 110 number of columns = 6 index size = 219 
              }
{ unload file name = endpo00214.unl number of rows = 4 }

create table "mgcdb".endpointgroup 
  (
    name varchar(40),
    endpointgroup varchar(40),
    gateway varchar(15),
    epgtype integer,
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".endpointgroup from "public";

create unique index "mgcdb".endpointgroup_pkey on "mgcdb".endpointgroup 
    (name,siteid,softswitchid);
alter table "mgcdb".endpointgroup add constraint primary key 
    (name,siteid,softswitchid) constraint "mgcdb".endpointgroup_pkey 
     ;
{ TABLE "mgcdb".endpoint row size = 99 number of columns = 5 index size = 189 }
{ unload file name = endpo00215.unl number of rows = 0 }

create table "mgcdb".endpoint 
  (
    name varchar(48),
    endpointgroup varchar(40),
    inuse char(1) 
        default 'F',
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".endpoint from "public";

create unique index "mgcdb".endpoint_pkey on "mgcdb".endpoint 
    (name,siteid,softswitchid);
alter table "mgcdb".endpoint add constraint primary key (name,
    siteid,softswitchid) constraint "mgcdb".endpoint_pkey  ;
{ TABLE "mgcdb".signalinggroup row size = 43 number of columns = 4 index size = 94 
              }
{ unload file name = signa00216.unl number of rows = 4 }

create table "mgcdb".signalinggroup 
  (
    name varchar(30),
    protocolid integer,
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".signalinggroup from "public";

create unique index "mgcdb".signalinggrou_pkey on "mgcdb".signalinggroup 
    (name,siteid,softswitchid);
alter table "mgcdb".signalinggroup add constraint primary key 
    (name,siteid,softswitchid) constraint "mgcdb".signalinggrou_pkey 
     ;
{ TABLE "mgcdb".resourcegroup row size = 105 number of columns = 6 index size = 199 
              }
{ unload file name = resou00217.unl number of rows = 12 }

create table "mgcdb".resourcegroup 
  (
    name varchar(30),
    type integer,
    signalinggroup varchar(30) not null constraint "mgcdb".res_sgname,
    dialplan varchar(30),
    siteid integer,
    softswitchid integer,
    
    check (name MATCHES '*@*.*' ) constraint "mgcdb".res_name
  );
revoke all on "mgcdb".resourcegroup from "public";

create unique index "mgcdb".resourcegroup_pkey on "mgcdb".resourcegroup 
    (name,siteid,softswitchid);
alter table "mgcdb".resourcegroup add constraint primary key 
    (name,siteid,softswitchid) constraint "mgcdb".resourcegroup_pkey 
     ;
{ TABLE "mgcdb".trunkgroup row size = 57 number of columns = 9 index size = 82 }
{ unload file name = trunk00218.unl number of rows = 12 }

create table "mgcdb".trunkgroup 
  (
    name varchar(30),
    direction integer,
    bearercap integer,
    trunkselpolicy integer,
    countrycode varchar(3) not null ,
    operator char(1),
    netboundary char(1),
    siteid integer,
    softswitchid integer,
    
    check ((direction >= 0 ) AND (direction <= 2 ) ) constraint "mgcdb".tg_direction
  );
revoke all on "mgcdb".trunkgroup from "public";

create unique index "mgcdb".trunkgroup_pkey on "mgcdb".trunkgroup 
    (name,siteid,softswitchid);
alter table "mgcdb".trunkgroup add constraint primary key (name,
    siteid,softswitchid) constraint "mgcdb".trunkgroup_pkey  ;
    
{ TABLE "mgcdb".trunk row size = 133 number of columns = 6 index size = 324 }
{ unload file name = trunk00219.unl number of rows = 112 }

create table "mgcdb".trunk 
  (
    trunkgroup varchar(30) not null ,
    trunkmem integer,
    endpointgroup varchar(40) not null ,
    endpoint varchar(48) not null ,
    siteid integer,
    softswitchid integer,
    unique (endpoint,siteid,softswitchid)  constraint "mgcdb".ep_trunk,
    
    check (trunkmem >= 0 )
  );
revoke all on "mgcdb".trunk from "public";

create unique index "mgcdb".trunk_pkey on "mgcdb".trunk (trunkgroup,
    trunkmem,siteid,softswitchid);
alter table "mgcdb".trunk add constraint primary key (trunkgroup,
    trunkmem,siteid,softswitchid) constraint "mgcdb".trunk_pkey 
     ;
{ TABLE "mgcdb".ss7pathset row size = 47 number of columns = 5 index size = 165 }
{ unload file name = ss7pa00220.unl number of rows = 2 }

create table "mgcdb".ss7pathset 
  (
    gateway varchar(30),
    prtcver integer,
    localport integer,
    siteid integer,
    softswitchid integer,
    unique (localport,siteid,softswitchid)  constraint "mgcdb".unique_localport2,
    
    check ((localport >= 1025 ) AND (localport <= 65535 ) ) constraint "mgcdb".pathset_localport
  );
revoke all on "mgcdb".ss7pathset from "public";

create unique index "mgcdb".ss7pathset_pkey on "mgcdb".ss7pathset 
    (gateway,siteid,softswitchid);
alter table "mgcdb".ss7pathset add constraint primary key (gateway,
    siteid,softswitchid) constraint "mgcdb".ss7pathset_pkey  ;
    
{ TABLE "mgcdb".ss7path row size = 47 number of columns = 5 index size = 288 }
{ unload file name = ss7pa00221.unl number of rows = 4 }

create table "mgcdb".ss7path 
  (
    pathid integer,
    pathset varchar(30) not null ,
    gwinterfaceid integer,
    siteid integer,
    softswitchid integer,
    unique (gwinterfaceid,pathset,siteid,softswitchid)  constraint "mgcdb".unique_gwifpath
  );
revoke all on "mgcdb".ss7path from "public";

create unique index "mgcdb".ss7path_pkey on "mgcdb".ss7path (pathid,
    pathset,siteid,softswitchid);
alter table "mgcdb".ss7path add constraint primary key (pathid,
    pathset,siteid,softswitchid) constraint "mgcdb".ss7path_pkey 
     ;
{ TABLE "mgcdb".routeset row size = 133 number of columns = 7 index size = 363 }
{ unload file name = route00222.unl number of rows = 4 }

create table "mgcdb".routeset 
  (
    name varchar(30),
    localssp varchar(30) not null ,
    remotessp varchar(30) not null ,
    ss7gateway varchar(30) not null ,
    inuse char(1) 
        default 'F',
    siteid integer,
    softswitchid integer,
    unique (localssp,remotessp,siteid,softswitchid) 
  );
revoke all on "mgcdb".routeset from "public";

create unique index "mgcdb".routeset_pkey on "mgcdb".routeset 
    (name,siteid,softswitchid);
alter table "mgcdb".routeset add constraint primary key (name,
    siteid,softswitchid) constraint "mgcdb".routeset_pkey  ;
{ TABLE "mgcdb".isupcircuitgroup row size = 70 number of columns = 4 index size = 
              147 }
{ unload file name = isupc00223.unl number of rows = 4 }

create table "mgcdb".isupcircuitgroup 
  (
    name varchar(30),
    routeset varchar(30) not null ,
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".isupcircuitgroup from "public";

create unique index "mgcdb".isupcircuitgr_pkey on "mgcdb".isupcircuitgroup 
    (name,siteid,softswitchid);
alter table "mgcdb".isupcircuitgroup add constraint primary key 
    (name,siteid,softswitchid) constraint "mgcdb".isupcircuitgr_pkey 
     ;
{ TABLE "mgcdb".isuptrunkgroup row size = 91 number of columns = 22 index size = 
              82 }
{ unload file name = isupt00224.unl number of rows = 12 }

create table "mgcdb".isuptrunkgroup 
  (
    name varchar(30),
    satellite char(1),
    echosup char(1),
    cot char(1),
    cotfreq integer,
    confusionmsg char(1),
    hopcounter char(1),
    calledpartynum char(1),
    chnumoriglineinfo char(1),
    carrierid char(1),
    jurisdictioninfo char(1),
    origcallednum char(1),
    redirectnum char(1),
    redirectinfo char(1),
    accesstransport char(1),
    genericaddr char(1),
    genericname char(1),
    redirectcap char(1),
    redirectcounter char(1),
    preferredlanguage varchar(30),
    siteid integer,
    softswitchid integer,
    
    check ((cotfreq >= 1 ) AND (cotfreq <= 16 ) ) constraint "mgcdb".isuptrkgrp_cotfreq
  );
revoke all on "mgcdb".isuptrunkgroup from "public";

create unique index "mgcdb".isuptrunkgrou_pkey on "mgcdb".isuptrunkgroup 
    (name,siteid,softswitchid);
alter table "mgcdb".isuptrunkgroup add constraint primary key 
    (name,siteid,softswitchid) constraint "mgcdb".isuptrunkgrou_pkey 
     ;
{ TABLE "mgcdb".isupcircuit row size = 78 number of columns = 6 index size = 358 
              }
{ unload file name = isupc00225.unl number of rows = 112 }

create table "mgcdb".isupcircuit 
  (
    trunkmem integer,
    isuptrunkgroup varchar(30) not null ,
    cic integer,
    isupcircuitgroup varchar(30) not null ,
    siteid integer,
    softswitchid integer,
    unique (cic,isupcircuitgroup,siteid,softswitchid)  constraint "mgcdb".cic_cktgrp,
    
    check ((trunkmem >= 0 ) AND (trunkmem <= 16383 ) ) constraint "mgcdb".isupckt_trunkmem,
    
    check ((cic >= 0 ) AND (cic <= 16383 ) ) constraint "mgcdb".isupckt_cic
  );
revoke all on "mgcdb".isupcircuit from "public";

create unique index "mgcdb".isupcircuit_pkey on "mgcdb".isupcircuit 
    (trunkmem,isuptrunkgroup,siteid,softswitchid);
alter table "mgcdb".isupcircuit add constraint primary key (trunkmem,
    isuptrunkgroup,siteid,softswitchid) constraint "mgcdb".isupcircuit_pkey 
     ;
{ TABLE "mgcdb".gr394circuitgroup row size = 39 number of columns = 3 index size 
              = 82 }
{ unload file name = gr39400226.unl number of rows = 4 }

create table "mgcdb".gr394circuitgroup 
  (
    name varchar(30),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".gr394circuitgroup from "public";

create unique index "mgcdb".gr394circuitg_pkey on "mgcdb".gr394circuitgroup 
    (name,siteid,softswitchid);
alter table "mgcdb".gr394circuitgroup add constraint primary 
    key (name,siteid,softswitchid) constraint "mgcdb".gr394circuitg_pkey 
     ;
{ TABLE "mgcdb".gr394trunkgroup row size = 39 number of columns = 3 index size = 
              82 }
{ unload file name = gr39400227.unl number of rows = 12 }

create table "mgcdb".gr394trunkgroup 
  (
    name varchar(30),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".gr394trunkgroup from "public";

create unique index "mgcdb".gr394trunkgro_pkey on "mgcdb".gr394trunkgroup 
    (name,siteid,softswitchid);
alter table "mgcdb".gr394trunkgroup add constraint primary key 
    (name,siteid,softswitchid) constraint "mgcdb".gr394trunkgro_pkey 
     ;
{ TABLE "mgcdb".gr394circuit row size = 43 number of columns = 4 index size = 88 
              }
{ unload file name = gr39400228.unl number of rows = 112 }

create table "mgcdb".gr394circuit 
  (
    trunkmem integer,
    isuptrunkgroup varchar(30) not null ,
    siteid integer,
    softswitchid integer,
    
    check ((trunkmem >= 1 ) AND (trunkmem <= 16383 ) ) constraint "mgcdb".gr394ckt_trunkmem
  );
revoke all on "mgcdb".gr394circuit from "public";

create unique index "mgcdb".gr394circuit_pkey on "mgcdb".gr394circuit 
    (trunkmem,isuptrunkgroup,siteid,softswitchid);
alter table "mgcdb".gr394circuit add constraint primary key (trunkmem,
    isuptrunkgroup,siteid,softswitchid) constraint "mgcdb".gr394circuit_pkey 
     ;
{ TABLE "mgcdb".etsiv1circuitgroup row size = 39 number of columns = 3 index size 
              = 82 }
{ unload file name = etsiv00229.unl number of rows = 0 }

create table "mgcdb".etsiv1circuitgroup 
  (
    name varchar(30),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".etsiv1circuitgroup from "public";

create unique index "mgcdb".etsiv1circuit_pkey on "mgcdb".etsiv1circuitgroup 
    (name,siteid,softswitchid);
alter table "mgcdb".etsiv1circuitgroup add constraint primary 
    key (name,siteid,softswitchid) constraint "mgcdb".etsiv1circuit_pkey 
     ;
{ TABLE "mgcdb".etsiv1trunkgroup row size = 47 number of columns = 5 index size = 
              82 }
{ unload file name = etsiv00230.unl number of rows = 0 }

create table "mgcdb".etsiv1trunkgroup 
  (
    name varchar(30),
    mindigs integer,
    maxdigs integer,
    siteid integer,
    softswitchid integer,
    
    check ((mindigs >= 0 ) AND (mindigs <= 30 ) ) constraint "mgcdb".etsiv1tg_mindigs,
    
    check ((maxdigs >= 0 ) AND (maxdigs <= 30 ) ) constraint "mgcdb".etsiv1tg_maxdigs
  );
revoke all on "mgcdb".etsiv1trunkgroup from "public";

create unique index "mgcdb".etsiv1trunkgr_pkey on "mgcdb".etsiv1trunkgroup 
    (name,siteid,softswitchid);
alter table "mgcdb".etsiv1trunkgroup add constraint primary key 
    (name,siteid,softswitchid) constraint "mgcdb".etsiv1trunkgr_pkey 
     ;
{ TABLE "mgcdb".etsiv1circuit row size = 43 number of columns = 4 index size = 88 
              }
{ unload file name = etsiv00231.unl number of rows = 0 }

create table "mgcdb".etsiv1circuit 
  (
    trunkmem integer,
    isuptrunkgroup varchar(30) not null ,
    siteid integer,
    softswitchid integer,
    
    check ((trunkmem >= 1 ) AND (trunkmem <= 16383 ) ) constraint "mgcdb".etsiv1ckt_trunkmem
  );
revoke all on "mgcdb".etsiv1circuit from "public";

create unique index "mgcdb".etsiv1circui1_pkey on "mgcdb".etsiv1circuit 
    (trunkmem,isuptrunkgroup,siteid,softswitchid);
alter table "mgcdb".etsiv1circuit add constraint primary key 
    (trunkmem,isuptrunkgroup,siteid,softswitchid) constraint 
    "mgcdb".etsiv1circui1_pkey  ;
{ TABLE "mgcdb".spanishv1circuitgp row size = 39 number of columns = 3 index size 
              = 82 }
{ unload file name = spani00232.unl number of rows = 0 }

create table "mgcdb".spanishv1circuitgp 
  (
    name varchar(30),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".spanishv1circuitgp from "public";

create unique index "mgcdb".spanishv1circ_pkey on "mgcdb".spanishv1circuitgp 
    (name,siteid,softswitchid);
alter table "mgcdb".spanishv1circuitgp add constraint primary 
    key (name,siteid,softswitchid) constraint "mgcdb".spanishv1circ_pkey 
     ;
{ TABLE "mgcdb".spanishv1trunkgrp row size = 39 number of columns = 3 index size 
              = 82 }
{ unload file name = spani00233.unl number of rows = 0 }

create table "mgcdb".spanishv1trunkgrp 
  (
    name varchar(30),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".spanishv1trunkgrp from "public";

create unique index "mgcdb".spanishv1trun_pkey on "mgcdb".spanishv1trunkgrp 
    (name,siteid,softswitchid);
alter table "mgcdb".spanishv1trunkgrp add constraint primary 
    key (name,siteid,softswitchid) constraint "mgcdb".spanishv1trun_pkey 
     ;
{ TABLE "mgcdb".spanishv1circuit row size = 43 number of columns = 4 index size = 
              88 }
{ unload file name = spani00234.unl number of rows = 0 }

create table "mgcdb".spanishv1circuit 
  (
    trunkmem integer,
    isuptrunkgroup varchar(30) not null ,
    siteid integer,
    softswitchid integer,
    
    check ((trunkmem >= 1 ) AND (trunkmem <= 16383 ) ) constraint "mgcdb".spanishv1ckt_tkmem
  );
revoke all on "mgcdb".spanishv1circuit from "public";

create unique index "mgcdb".spanishv1cir1_pkey on "mgcdb".spanishv1circuit 
    (trunkmem,isuptrunkgroup,siteid,softswitchid);
alter table "mgcdb".spanishv1circuit add constraint primary key 
    (trunkmem,isuptrunkgroup,siteid,softswitchid) constraint 
    "mgcdb".spanishv1cir1_pkey  ;
{ TABLE "mgcdb".defaultroute row size = 55 number of columns = 4 index size = 124 
              }
{ unload file name = defau00235.unl number of rows = 2 }

create table "mgcdb".defaultroute 
  (
    gatewayid varchar(15),
    route varchar(30),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".defaultroute from "public";

create unique index "mgcdb".defaultroute_pkey on "mgcdb".defaultroute 
    (gatewayid,siteid,softswitchid);
alter table "mgcdb".defaultroute add constraint primary key (gatewayid,
    siteid,softswitchid) constraint "mgcdb".defaultroute_pkey 
     ;
{ TABLE "mgcdb".isdngatewayprofile row size = 43 number of columns = 4 index size 
              = 106 }
{ unload file name = isdng00236.unl number of rows = 0 }

create table "mgcdb".isdngatewayprofile 
  (
    name varchar(30) not null ,
    localport integer,
    siteid integer,
    softswitchid integer,
    unique (localport,siteid,softswitchid)  constraint "mgcdb".isdngwcfg2,
    
    check ((localport >= 1025 ) AND (localport <= 65535 ) ) constraint "mgcdb".isdngwcfg1
  );
revoke all on "mgcdb".isdngatewayprofile from "public";

create unique index "mgcdb".isdngatewaypr_pkey on "mgcdb".isdngatewayprofile 
    (name,siteid,softswitchid);
alter table "mgcdb".isdngatewayprofile add constraint primary 
    key (name,siteid,softswitchid) constraint "mgcdb".isdngatewaypr_pkey 
     ;
{ TABLE "mgcdb".isdngateway row size = 105 number of columns = 6 index size = 217 
              }
{ unload file name = isdng00237.unl number of rows = 0 }

create table "mgcdb".isdngateway 
  (
    name varchar(30) not null ,
    remotehost varchar(30) not null ,
    remoteport integer,
    gatewayprofile varchar(30) not null ,
    siteid integer,
    softswitchid integer,
    unique (remotehost,remoteport,siteid,softswitchid)  constraint "mgcdb".isdngw2,
    
    check ((remoteport >= 1025 ) AND (remoteport <= 65535 ) ) constraint "mgcdb".isdngw1
  );
revoke all on "mgcdb".isdngateway from "public";

create unique index "mgcdb".isdngateway_pkey on "mgcdb".isdngateway 
    (name,siteid,softswitchid);
alter table "mgcdb".isdngateway add constraint primary key (name,
    siteid,softswitchid) constraint "mgcdb".isdngateway_pkey  
    ;
{ TABLE "mgcdb".isdndchannel row size = 132 number of columns = 6 index size = 258 
              }
{ unload file name = isdnd00238.unl number of rows = 0 }

create table "mgcdb".isdndchannel 
  (
    name varchar(30) not null ,
    role varchar(30) not null ,
    gateway varchar(30) not null ,
    endpoint varchar(30) not null ,
    siteid integer,
    softswitchid integer,
    unique (endpoint,siteid,softswitchid)  constraint "mgcdb".isdndch1,
    
    check (role IN ('PRIMARY' ,'SECONDARY' ))
  );
revoke all on "mgcdb".isdndchannel from "public";

create unique index "mgcdb".isdndchannel_pkey on "mgcdb".isdndchannel 
    (name,role,siteid,softswitchid);
alter table "mgcdb".isdndchannel add constraint primary key (name,
    role,siteid,softswitchid) constraint "mgcdb".isdndchannel_pkey 
     ;
{ TABLE "mgcdb".isdnprovisgp row size = 43 number of columns = 4 index size = 82 
              }
{ unload file name = isdnp00239.unl number of rows = 0 }

create table "mgcdb".isdnprovisgp 
  (
    pgname varchar(30),
    protocol integer,
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".isdnprovisgp from "public";

create unique index "mgcdb".isdnprovisgp_pkey on "mgcdb".isdnprovisgp 
    (pgname,siteid,softswitchid);
alter table "mgcdb".isdnprovisgp add constraint primary key (pgname,
    siteid,softswitchid) constraint "mgcdb".isdnprovisgp_pkey 
     ;
{ TABLE "mgcdb".isdncircuitgroup row size = 132 number of columns = 6 index size 
              = 258 }
{ unload file name = isdnc00240.unl number of rows = 0 }

create table "mgcdb".isdncircuitgroup 
  (
    cgname varchar(30),
    dchannel varchar(30) not null ,
    dchrole varchar(30) not null ,
    provisgrp varchar(30) not null ,
    siteid integer,
    softswitchid integer,
    
    check (dchrole IN ('PRIMARY' ,'SECONDARY' ))
  );
revoke all on "mgcdb".isdncircuitgroup from "public";

create unique index "mgcdb".isdncircuitgr_pkey on "mgcdb".isdncircuitgroup 
    (cgname,siteid,softswitchid);
alter table "mgcdb".isdncircuitgroup add constraint primary key 
    (cgname,siteid,softswitchid) constraint "mgcdb".isdncircuitgr_pkey 
     ;
{ TABLE "mgcdb".isdncarrierint row size = 74 number of columns = 5 index size = 153 
              }
{ unload file name = isdnc00241.unl number of rows = 0 }

create table "mgcdb".isdncarrierint 
  (
    circuitgrp varchar(30) not null ,
    interfaceid integer,
    endpointgrp varchar(30) not null ,
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".isdncarrierint from "public";

create unique index "mgcdb".isdncarrierin_pkey on "mgcdb".isdncarrierint 
    (interfaceid,circuitgrp,siteid,softswitchid);
alter table "mgcdb".isdncarrierint add constraint primary key 
    (interfaceid,circuitgrp,siteid,softswitchid) constraint "mgcdb"
    .isdncarrierin_pkey  ;
{ TABLE "mgcdb".isdntrunkgroup row size = 39 number of columns = 3 index size = 82 
              }
{ unload file name = isdnt00242.unl number of rows = 0 }

create table "mgcdb".isdntrunkgroup 
  (
    tgname varchar(30),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".isdntrunkgroup from "public";

create unique index "mgcdb".isdntrunkgrou_pkey on "mgcdb".isdntrunkgroup 
    (tgname,siteid,softswitchid);
alter table "mgcdb".isdntrunkgroup add constraint primary key 
    (tgname,siteid,softswitchid) constraint "mgcdb".isdntrunkgrou_pkey 
     ;
{ TABLE "mgcdb".isdnbchannel row size = 51 number of columns = 6 index size = 253 
              }
{ unload file name = isdnb00243.unl number of rows = 0 }

create table "mgcdb".isdnbchannel 
  (
    trunkmem integer,
    isdntrunkgroup varchar(30) not null ,
    slot integer,
    carrierinterface integer,
    siteid integer,
    softswitchid integer,
    unique (slot,carrierinterface,siteid,softswitchid)  constraint "mgcdb".slot_carrierint,
    
    check ((trunkmem >= 1 ) AND (trunkmem <= 16383 ) ) constraint "mgcdb".isdnbchan_trunkmem
  );
revoke all on "mgcdb".isdnbchannel from "public";

create unique index "mgcdb".isdnbchannel_pkey on "mgcdb".isdnbchannel 
    (trunkmem,isdntrunkgroup,siteid,softswitchid);
alter table "mgcdb".isdnbchannel add constraint primary key (trunkmem,
    isdntrunkgroup,siteid,softswitchid) constraint "mgcdb".isdnbchannel_pkey 
     ;
{ TABLE "mgcdb".priprovisgp row size = 39 number of columns = 3 index size = 82 }
{ unload file name = pripr00244.unl number of rows = 0 }

create table "mgcdb".priprovisgp 
  (
    pgname varchar(30),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".priprovisgp from "public";

create unique index "mgcdb".priprovisgp_pkey on "mgcdb".priprovisgp 
    (pgname,siteid,softswitchid);
alter table "mgcdb".priprovisgp add constraint primary key (pgname,
    siteid,softswitchid) constraint "mgcdb".priprovisgp_pkey  
    ;
{ TABLE "mgcdb".pricircuitgroup row size = 39 number of columns = 3 index size = 
              82 }
{ unload file name = prici00245.unl number of rows = 0 }

create table "mgcdb".pricircuitgroup 
  (
    cgname varchar(30),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".pricircuitgroup from "public";

create unique index "mgcdb".pricircuitgro_pkey on "mgcdb".pricircuitgroup 
    (cgname,siteid,softswitchid);
alter table "mgcdb".pricircuitgroup add constraint primary key 
    (cgname,siteid,softswitchid) constraint "mgcdb".pricircuitgro_pkey 
     ;
{ TABLE "mgcdb".pricarrierint row size = 43 number of columns = 4 index size = 88 
              }
{ unload file name = prica00246.unl number of rows = 0 }

create table "mgcdb".pricarrierint 
  (
    circuitgrp varchar(30) not null ,
    interfaceid integer,
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".pricarrierint from "public";

create unique index "mgcdb".pricarrierint_pkey on "mgcdb".pricarrierint 
    (interfaceid,circuitgrp,siteid,softswitchid);
alter table "mgcdb".pricarrierint add constraint primary key 
    (interfaceid,circuitgrp,siteid,softswitchid) constraint "mgcdb"
    .pricarrierint_pkey  ;
{ TABLE "mgcdb".pritrunkgroup row size = 48 number of columns = 6 index size = 82 
              }
{ unload file name = pritr00247.unl number of rows = 0 }

create table "mgcdb".pritrunkgroup 
  (
    tgname varchar(30),
    overlapallowed char(1),
    mindigs integer,
    maxdigs integer,
    siteid integer,
    softswitchid integer,
    
    check ((mindigs >= 1 ) AND (mindigs <= 30 ) ) constraint "mgcdb".pritg_mindigs,
    
    check ((maxdigs >= 1 ) AND (maxdigs <= 30 ) ) constraint "mgcdb".pritg_maxdigs
  );
revoke all on "mgcdb".pritrunkgroup from "public";

create unique index "mgcdb".pritrunkgroup_pkey on "mgcdb".pritrunkgroup 
    (tgname,siteid,softswitchid);
alter table "mgcdb".pritrunkgroup add constraint primary key 
    (tgname,siteid,softswitchid) constraint "mgcdb".pritrunkgroup_pkey 
     ;
{ TABLE "mgcdb".pribchannel row size = 43 number of columns = 4 index size = 88 }
{ unload file name = pribc00248.unl number of rows = 0 }

create table "mgcdb".pribchannel 
  (
    trunkmem integer,
    isdntrunkgroup varchar(30) not null ,
    siteid integer,
    softswitchid integer,
    
    check ((trunkmem >= 1 ) AND (trunkmem <= 16383 ) ) constraint "mgcdb".pribchan_trunkmem
  );
revoke all on "mgcdb".pribchannel from "public";

create unique index "mgcdb".pribchannel_pkey on "mgcdb".pribchannel 
    (trunkmem,isdntrunkgroup,siteid,softswitchid);
alter table "mgcdb".pribchannel add constraint primary key (trunkmem,
    isdntrunkgroup,siteid,softswitchid) constraint "mgcdb".pribchannel_pkey 
     ;
{ TABLE "mgcdb".etsipriprovisgp row size = 44 number of columns = 8 index size = 
              82 }
{ unload file name = etsip00249.unl number of rows = 0 }

create table "mgcdb".etsipriprovisgp 
  (
    pgname varchar(30),
    clipsubscr char(1),
    clirsubscr char(1),
    colpsubscr char(1),
    colrsubscr char(1),
    mcidsubscr char(1),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".etsipriprovisgp from "public";

create unique index "mgcdb".etsipriprovis_pkey on "mgcdb".etsipriprovisgp 
    (pgname,siteid,softswitchid);
alter table "mgcdb".etsipriprovisgp add constraint primary key 
    (pgname,siteid,softswitchid) constraint "mgcdb".etsipriprovis_pkey 
     ;
{ TABLE "mgcdb".etsipricircuitgp row size = 39 number of columns = 3 index size = 
              82 }
{ unload file name = etsip00250.unl number of rows = 0 }

create table "mgcdb".etsipricircuitgp 
  (
    cgname varchar(30),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".etsipricircuitgp from "public";

create unique index "mgcdb".etsipricircui_pkey on "mgcdb".etsipricircuitgp 
    (cgname,siteid,softswitchid);
alter table "mgcdb".etsipricircuitgp add constraint primary key 
    (cgname,siteid,softswitchid) constraint "mgcdb".etsipricircui_pkey 
     ;
{ TABLE "mgcdb".etsipricarrierint row size = 43 number of columns = 4 index size 
              = 88 }
{ unload file name = etsip00251.unl number of rows = 0 }

create table "mgcdb".etsipricarrierint 
  (
    circuitgrp varchar(30),
    interfaceid integer,
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".etsipricarrierint from "public";

create unique index "mgcdb".etsipricarrie_pkey on "mgcdb".etsipricarrierint 
    (interfaceid,circuitgrp,siteid,softswitchid);
alter table "mgcdb".etsipricarrierint add constraint primary 
    key (interfaceid,circuitgrp,siteid,softswitchid) constraint 
    "mgcdb".etsipricarrie_pkey  ;
{ TABLE "mgcdb".etsipritrunkgroup row size = 220 number of columns = 20 index size 
              = 82 }
{ unload file name = etsip00252.unl number of rows = 0 }

create table "mgcdb".etsipritrunkgroup 
  (
    tgname varchar(30),
    clippresind smallint,
    colppresind smallint,
    clirpresmode smallint,
    clirdefclidigs varchar(30),
    clirovercliton smallint,
    cliruserprovdigs integer,
    cliroverclidigs varchar(30),
    clirnoscreen char(1),
    colrpresmode smallint,
    colrdefconndigs varchar(30),
    colroverconnton smallint,
    colruserprovdigs integer,
    colroverconndigs varchar(30),
    colrnoscreen char(1),
    vpntrunkstate smallint,
    vpnclistate smallint,
    preferredlanguage varchar(30),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".etsipritrunkgroup from "public";

create unique index "mgcdb".etsipritrunkg_pkey on "mgcdb".etsipritrunkgroup 
    (tgname,siteid,softswitchid);
alter table "mgcdb".etsipritrunkgroup add constraint primary 
    key (tgname,siteid,softswitchid) constraint "mgcdb".etsipritrunkg_pkey 
     ;
{ TABLE "mgcdb".etsipribchannel row size = 43 number of columns = 4 index size = 
              88 }
{ unload file name = etsip00253.unl number of rows = 0 }

create table "mgcdb".etsipribchannel 
  (
    trunkmem integer,
    isdntrunkgroup varchar(30) not null ,
    siteid integer,
    softswitchid integer,
    
    check ((trunkmem >= 1 ) AND (trunkmem <= 16383 ) ) constraint "mgcdb".etprbchan_trunkmem
  );
revoke all on "mgcdb".etsipribchannel from "public";

create unique index "mgcdb".etsipribchann_pkey on "mgcdb".etsipribchannel 
    (trunkmem,isdntrunkgroup,siteid,softswitchid);
alter table "mgcdb".etsipribchannel add constraint primary key 
    (trunkmem,isdntrunkgroup,siteid,softswitchid) constraint 
    "mgcdb".etsipribchann_pkey  ;
{ TABLE "mgcdb".spanpriprovisgp row size = 39 number of columns = 3 index size = 
              82 }
{ unload file name = spanp00254.unl number of rows = 0 }

create table "mgcdb".spanpriprovisgp 
  (
    pgname varchar(30),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".spanpriprovisgp from "public";

create unique index "mgcdb".spanpriprovis_pkey on "mgcdb".spanpriprovisgp 
    (pgname,siteid,softswitchid);
alter table "mgcdb".spanpriprovisgp add constraint primary key 
    (pgname,siteid,softswitchid) constraint "mgcdb".spanpriprovis_pkey 
     ;
{ TABLE "mgcdb".spanpricircuitgp row size = 39 number of columns = 3 index size = 
              82 }
{ unload file name = spanp00255.unl number of rows = 0 }

create table "mgcdb".spanpricircuitgp 
  (
    cgname varchar(30),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".spanpricircuitgp from "public";

create unique index "mgcdb".spanpricircui_pkey on "mgcdb".spanpricircuitgp 
    (cgname,siteid,softswitchid);
alter table "mgcdb".spanpricircuitgp add constraint primary key 
    (cgname,siteid,softswitchid) constraint "mgcdb".spanpricircui_pkey 
     ;
{ TABLE "mgcdb".spanpritrunkgroup row size = 39 number of columns = 3 index size 
              = 82 }
{ unload file name = spanp00256.unl number of rows = 0 }

create table "mgcdb".spanpritrunkgroup 
  (
    tgname varchar(30),
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".spanpritrunkgroup from "public";

create unique index "mgcdb".spanpritrunkg_pkey on "mgcdb".spanpritrunkgroup 
    (tgname,siteid,softswitchid);
alter table "mgcdb".spanpritrunkgroup add constraint primary 
    key (tgname,siteid,softswitchid) constraint "mgcdb".spanpritrunkg_pkey 
     ;
{ TABLE "mgcdb".spanpricarrierint row size = 43 number of columns = 4 index size 
              = 88 }
{ unload file name = spanp00257.unl number of rows = 0 }

create table "mgcdb".spanpricarrierint 
  (
    circuitgrp varchar(30),
    interfaceid integer,
    siteid integer,
    softswitchid integer
  );
revoke all on "mgcdb".spanpricarrierint from "public";

create unique index "mgcdb".spanpricarrie_pkey on "mgcdb".spanpricarrierint 
    (interfaceid,circuitgrp,siteid,softswitchid);
alter table "mgcdb".spanpricarrierint add constraint primary 
    key (interfaceid,circuitgrp,siteid,softswitchid) constraint 
    "mgcdb".spanpricarrie_pkey  ;
{ TABLE "mgcdb".spanpribchannel row size = 43 number of columns = 4 index size = 
              88 }
{ unload file name = spanp00258.unl number of rows = 0 }

create table "mgcdb".spanpribchannel 
  (
    trunkmem integer,
    isdntrunkgroup varchar(30) not null ,
    siteid integer,
    softswitchid integer,
    
    check ((trunkmem >= 1 ) AND (trunkmem <= 16383 ) ) constraint "mgcdb".spprbchan_trunkmem
  );
revoke all on "mgcdb".spanpribchannel from "public";

create unique index "mgcdb".spanpribchann_pkey on "mgcdb".spanpribchannel 
    (trunkmem,isdntrunkgroup,siteid,softswitchid);
alter table "mgcdb".spanpribchannel add constraint primary key 
    (trunkmem,isdntrunkgroup,siteid,softswitchid) constraint 
    "mgcdb".spanpribchann_pkey  ;

alter table "mgcdb".cli add constraint (foreign key (countryname) 
    references "mgcdb".country  constraint "mgcdb".cli_fkey);

alter table "mgcdb".basespp add constraint (foreign key (serviceprovider) 
    references "mgcdb".serviceprovider  constraint "mgcdb".basespp_fkey1);
    

alter table "mgcdb".basespp add constraint (foreign key (country) 
    references "mgcdb".country  constraint "mgcdb".basespp_fkey2);
    

alter table "mgcdb".svcproviderprofile add constraint (foreign 
    key (name) references "mgcdb".basespp  constraint "mgcdb".svcprovprof_fkey1);
    

alter table "mgcdb".offnetspp add constraint (foreign key (name) 
    references "mgcdb".basespp  constraint "mgcdb".offnetspp_fkey1);
    

alter table "mgcdb".errorhandlerconfig add constraint (foreign 
    key (sppname) references "mgcdb".svcproviderprofile  constraint 
    "mgcdb".errorconf_fkey);

alter table "mgcdb".calltype add constraint (foreign key (countryname) 
    references "mgcdb".country  constraint "mgcdb".calltype_fkey1);
    

alter table "mgcdb".staction add constraint (foreign key (calltype) 
    references "mgcdb".calltype  constraint "mgcdb".staction_fkey);
    

alter table "mgcdb".routingaction add constraint (foreign key 
    (calltype) references "mgcdb".calltype  constraint "mgcdb".raction_fkey);
    

alter table "mgcdb".treatmentpolicy add constraint (foreign key 
    (calltype) references "mgcdb".calltype  constraint "mgcdb".trtmtpolicy_fkey1);
    

alter table "mgcdb".treatmentpolicy add constraint (foreign key 
    (treatmentcode) references "mgcdb".treatmentcode  constraint 
    "mgcdb".trtmtpolicy_fkey2);

alter table "mgcdb".criterialist add constraint (foreign key 
    (countryname) references "mgcdb".country  constraint "mgcdb"
    .criterialist_fkey1);

alter table "mgcdb".criterialist add constraint (foreign key 
    (countryname,calltype) references "mgcdb".calltype (countryname,
    name) constraint "mgcdb".criterialist_fkey2);

alter table "mgcdb".criteria add constraint (foreign key (criterialistname) 
    references "mgcdb".criterialist  constraint "mgcdb".criteria_fkey);
    

alter table "mgcdb".countrysnumlist add constraint (foreign key 
    (country) references "mgcdb".country  constraint "mgcdb".ctysnumlist_fkey1);
    

alter table "mgcdb".countrysnumlist add constraint (foreign key 
    (e164addressid) references "mgcdb".e164address  constraint 
    "mgcdb".ctysnumlist_fkey2);

alter table "mgcdb".timerange add constraint (foreign key (timezonename) 
    references "mgcdb".timezone  constraint "mgcdb".timerange_fkey1);
    

alter table "mgcdb".cosrulespec add constraint (foreign key (timerangeid) 
    references "mgcdb".timerange (id) constraint "mgcdb".cosrule_fkey1);
    

alter table "mgcdb".cosrulespec add constraint (foreign key (calledaddressid) 
    references "mgcdb".e164address  constraint "mgcdb".cosrule_fkey2);
    

alter table "mgcdb".cosrulespec add constraint (foreign key (calltype) 
    references "mgcdb".calltype  constraint "mgcdb".cosrule_fkey3);
    

alter table "mgcdb".cosrulespec add constraint (foreign key (country) 
    references "mgcdb".country  constraint "mgcdb".cosrule_fkey4);
    

alter table "mgcdb".coslist add constraint (foreign key (cosprofileid) 
    references "mgcdb".cosprofile (id) constraint "mgcdb".coslist_fkey1);
    

alter table "mgcdb".coslist add constraint (foreign key (restrictionid) 
    references "mgcdb".cosrulespec (id) constraint "mgcdb".coslist_fkey2);
    

alter table "mgcdb".coslist add constraint (foreign key (overrideid) 
    references "mgcdb".cosrulespec (id) constraint "mgcdb".coslist_fkey3);
    

alter table "mgcdb".standardcosprofile add constraint (foreign 
    key (cosprofileid) references "mgcdb".cosprofile (id) on delete 
    cascade constraint "mgcdb".stdcospf_fkey1);

alter table "mgcdb".standardcosprofile add constraint (foreign 
    key (sppname) references "mgcdb".svcproviderprofile  constraint 
    "mgcdb".stdcospf_fkey2);

alter table "mgcdb".user add constraint (foreign key (sppname) 
    references "mgcdb".svcproviderprofile  constraint "mgcdb".user_fkey1);
    

alter table "mgcdb".user add constraint (foreign key (cli,countryname) 
    references "mgcdb".cli  constraint "mgcdb".user_fkey2);

alter table "mgcdb".usercosprofile add constraint (foreign key 
    (upname) references "mgcdb".userprofile  constraint "mgcdb"
    .usercospftb_fkey1);

alter table "mgcdb".usercosprofile add constraint (foreign key 
    (cosprofileid) references "mgcdb".cosprofile (id) constraint 
    "mgcdb".usercospftb_fkey2);

alter table "mgcdb".customcosprofile add constraint (foreign 
    key (cosprofileid) references "mgcdb".cosprofile (id) on delete 
    cascade constraint "mgcdb".customcospf_fkey1);

alter table "mgcdb".customcosprofile add constraint (foreign 
    key (stdcosprofileid) references "mgcdb".standardcosprofile 
     constraint "mgcdb".customcospf_fkey2);

alter table "mgcdb".customcosprofile add constraint (foreign 
    key (userprofilename) references "mgcdb".userprofile  constraint 
    "mgcdb".customcospf_fkey3);

alter table "mgcdb".customcosoverride add constraint (foreign 
    key (customcosprofileid) references "mgcdb".customcosprofile 
     constraint "mgcdb".customcosov_fkey1);

alter table "mgcdb".customcosoverride add constraint (foreign 
    key (stdcosprofileid,restrictionid) references "mgcdb".coslist 
     constraint "mgcdb".customcosov_fkey2);

alter table "mgcdb".customcosoverride add constraint (foreign 
    key (customoverrideid) references "mgcdb".cosrulespec (id) 
    constraint "mgcdb".customcosov_fkey3);

alter table "mgcdb".facilityprofile add constraint (foreign key 
    (countryname) references "mgcdb".country  constraint "mgcdb"
    .facprof_fkey1);

alter table "mgcdb".facilityprofile add constraint (foreign key 
    (defsvcprovprofname) references "mgcdb".svcproviderprofile 
     constraint "mgcdb".facprof_fkey2);

alter table "mgcdb".routelist add constraint (foreign key (countryname) 
    references "mgcdb".country  constraint "mgcdb".rl_fkey);

alter table "mgcdb".route add constraint (foreign key (routelistname) 
    references "mgcdb".routelist  constraint "mgcdb".route_fkey1);
    

alter table "mgcdb".route add constraint (foreign key (facilityprofname) 
    references "mgcdb".facilityprofile  constraint "mgcdb".route_fkey2);
    

alter table "mgcdb".intle164routing add constraint (foreign key 
    (countryname) references "mgcdb".country  constraint "mgcdb"
    .ie164rt_fkey1);

alter table "mgcdb".intle164routing add constraint (foreign key 
    (countryname,routelist) references "mgcdb".routelist (countryname,
    name) constraint "mgcdb".ie164rt_fkey2);

alter table "mgcdb".natle164routing add constraint (foreign key 
    (countryname) references "mgcdb".country  constraint "mgcdb"
    .nae164tb_fkey1);

alter table "mgcdb".natle164routing add constraint (foreign key 
    (countryname,routelist) references "mgcdb".routelist (countryname,
    name) constraint "mgcdb".nae164tb_fkey2);

alter table "mgcdb".offnetrouting add constraint (foreign key 
    (offnetsppname) references "mgcdb".offnetspp  constraint "mgcdb"
    .offnetrt_fkey1);

alter table "mgcdb".offnetrouting add constraint (foreign key 
    (routelist) references "mgcdb".routelist  constraint "mgcdb"
    .offnetrt_fkey2);

alter table "mgcdb".dstinfo add constraint (foreign key (timerangeid) 
    references "mgcdb".timerange (id) constraint "mgcdb".dstinfo_fkey1);
    

alter table "mgcdb".dstinfo add constraint (foreign key (servedcountryname) 
    references "mgcdb".country  constraint "mgcdb".dstinfo_fkey2);
    

alter table "mgcdb".origtimezone add constraint (foreign key 
    (servedcountryname) references "mgcdb".country  constraint 
    "mgcdb".origtimezone_fkey1);

alter table "mgcdb".origtimezone add constraint (foreign key 
    (timezonename) references "mgcdb".timezone  constraint "mgcdb"
    .origtimezone_fkey2);

alter table "mgcdb".customusertrange add constraint (foreign 
    key (timerangeid) references "mgcdb".timerange (id) constraint 
    "mgcdb".customusertr_fkey1);

alter table "mgcdb".customusertrange add constraint (foreign 
    key (upname) references "mgcdb".userprofile  constraint "mgcdb"
    .customusertr_fkey2);

alter table "mgcdb".towrange add constraint (foreign key (timerangeid) 
    references "mgcdb".timerange (id) on delete cascade constraint 
    "mgcdb".towrange_fkey1);

alter table "mgcdb".tdyrange add constraint (foreign key (timerangeid) 
    references "mgcdb".timerange (id) on delete cascade constraint 
    "mgcdb".tdyrange_fkey1);

alter table "mgcdb".doyrange add constraint (foreign key (timerangeid) 
    references "mgcdb".timerange (id) on delete cascade constraint 
    "mgcdb".doyrange_fkey1);

alter table "mgcdb".todrange add constraint (foreign key (timerangeid) 
    references "mgcdb".timerange (id) on delete cascade constraint 
    "mgcdb".todrange_fkey1);

alter table "mgcdb".standardtimerange add constraint (foreign 
    key (timerangeid) references "mgcdb".timerange (id) constraint 
    "mgcdb".stdtimerange_fkey1);

alter table "mgcdb".standardtimerange add constraint (foreign 
    key (sppname) references "mgcdb".svcproviderprofile  constraint 
    "mgcdb".stdtimerange_fkey2);

alter table "mgcdb".zonemap add constraint (foreign key (servedcountryname) 
    references "mgcdb".country  constraint "mgcdb".zonemap_fkey1);
    

alter table "mgcdb".stdzonemap add constraint (foreign key (sppname) 
    references "mgcdb".basespp  constraint "mgcdb".stdzonemap_fkey1);
    

alter table "mgcdb".stdzonemap add constraint (foreign key (zonemapid) 
    references "mgcdb".zonemap (id) constraint "mgcdb".stdzonemap_fkey2);
    

alter table "mgcdb".zonespec add constraint (foreign key (zonemapid) 
    references "mgcdb".zonemap (id) constraint "mgcdb".zonespec_fkey);
    

alter table "mgcdb".zonebyfacility add constraint (foreign key 
    (facilityname) references "mgcdb".facilityprofile  constraint 
    "mgcdb".zonebyfac_fkey1);

alter table "mgcdb".zonebyfacility add constraint (foreign key 
    (zonespecid) references "mgcdb".zonespec (id) constraint "mgcdb"
    .zonebyfac_fkey2);

alter table "mgcdb".zonebyfacility add constraint (foreign key 
    (zonemapid) references "mgcdb".zonemap (id) constraint "mgcdb"
    .zonebyfac_fkey3);

alter table "mgcdb".zonebyclirange add constraint (foreign key 
    (zonespecid) references "mgcdb".zonespec (id) constraint "mgcdb"
    .zonebycli_fkey);

alter table "mgcdb".ntscustomer add constraint (foreign key (sppname) 
    references "mgcdb".svcproviderprofile  constraint "mgcdb".ntscust_fkey1);
    

alter table "mgcdb".ntsprofile add constraint (foreign key (ntscustomername) 
    references "mgcdb".ntscustomer  constraint "mgcdb".ntsprofile_fkey2);
    

alter table "mgcdb".customzonemap add constraint (foreign key 
    (ntscustomername) references "mgcdb".ntscustomer  constraint 
    "mgcdb".customzonemap_fk1);

alter table "mgcdb".customzonemap add constraint (foreign key 
    (zonemapid) references "mgcdb".zonemap (id) constraint "mgcdb"
    .customzonemap_fk2);

alter table "mgcdb".customntstrange add constraint (foreign key 
    (timerangeid) references "mgcdb".timerange (id) constraint 
    "mgcdb".cuntstrtb_fkey1);

alter table "mgcdb".customntstrange add constraint (foreign key 
    (ntscustomername) references "mgcdb".ntscustomer  constraint 
    "mgcdb".cuntstrtb_fkey2);

alter table "mgcdb".xlastrategy add constraint (foreign key (defaultxlanodeid) 
    references "mgcdb".xlastrategynode  constraint "mgcdb".xlastrat_fkey1);
    

alter table "mgcdb".ntslogicnode add constraint (foreign key 
    (parent) references "mgcdb".ntslogicnode (id) constraint "mgcdb"
    .ntslogicnode_fkey1);

alter table "mgcdb".ntslogicnode add constraint (foreign key 
    (ntsprofileid) references "mgcdb".ntsprofile (id) constraint 
    "mgcdb".ntslogicnode_fkey2);

alter table "mgcdb".ntslogicnode add constraint (foreign key 
    (xlastrategynodeid) references "mgcdb".xlastrategynode  constraint 
    "mgcdb".ntslogicnode_fkey3);

alter table "mgcdb".ntsannouncement add constraint (foreign key 
    (ntslogicnodeid) references "mgcdb".ntslogicnode (id) constraint 
    "mgcdb".ntsannc_fkey1);

alter table "mgcdb".ntsdestdn add constraint (foreign key (ntslogicnodeid) 
    references "mgcdb".ntslogicnode (id) constraint "mgcdb".ntsdestdn_fkey1);
    

alter table "mgcdb".ntspolicy add constraint (foreign key (ntslogicnodeid) 
    references "mgcdb".ntslogicnode (id) constraint "mgcdb".ntspolicy_fkey1);
    

alter table "mgcdb".ntspolicy add constraint (foreign key (xlastrategyid) 
    references "mgcdb".xlastrategy );

alter table "mgcdb".odrstrategy add constraint (foreign key (xlastrategyid) 
    references "mgcdb".xlastrategy  on delete cascade constraint 
    "mgcdb".odrstrategy_fkey1);

alter table "mgcdb".odrstrategy add constraint (foreign key (zonemapid) 
    references "mgcdb".zonemap (id) constraint "mgcdb".odrstrategy_fkey2);
    

alter table "mgcdb".tdrstrategy add constraint (foreign key (xlastrategyid) 
    references "mgcdb".xlastrategy  on delete cascade constraint 
    "mgcdb".tdrstrategy_fk1);

alter table "mgcdb".pdrstrategy add constraint (foreign key (xlastrategyid) 
    references "mgcdb".xlastrategy  on delete cascade constraint 
    "mgcdb".pdrstrat_fkey1);

alter table "mgcdb".odrselector add constraint (foreign key (xlastrategyid) 
    references "mgcdb".odrstrategy  constraint "mgcdb".zonespec_fkey1);
    

alter table "mgcdb".odrselector add constraint (foreign key (zonespecid) 
    references "mgcdb".zonespec (id) constraint "mgcdb".zonespec_fkey2);
    

alter table "mgcdb".odrselector add constraint (foreign key (xlastrategynodeid) 
    references "mgcdb".xlastrategynode  constraint "mgcdb".zonespec_fkey3);
    

alter table "mgcdb".tdrselector add constraint (foreign key (xlastrategyid) 
    references "mgcdb".tdrstrategy  on delete cascade constraint 
    "mgcdb".tdrselector_fkey1);

alter table "mgcdb".tdrselector add constraint (foreign key (timerangeid) 
    references "mgcdb".timerange (id) constraint "mgcdb".tdrselector_fkey2);
    

alter table "mgcdb".tdrselector add constraint (foreign key (xlastrategynodeid) 
    references "mgcdb".xlastrategynode  constraint "mgcdb".tdrselector_fkey3);
    

alter table "mgcdb".pdrselector add constraint (foreign key (xlastrategyid) 
    references "mgcdb".pdrstrategy  constraint "mgcdb".pdrselector_fkey1);
    

alter table "mgcdb".pdrselector add constraint (foreign key (xlastrategynodeid) 
    references "mgcdb".xlastrategynode  constraint "mgcdb".pdrselector_fkey2);
    

alter table "mgcdb".lnppolicydef add constraint (foreign key 
    (countryname) references "mgcdb".country  constraint "mgcdb"
    .lnppolicydef_fkey1);

alter table "mgcdb".lnphome add constraint (foreign key (countryname) 
    references "mgcdb".country  constraint "mgcdb".lnphome_fk1);
    

alter table "mgcdb".lnptranslationmap add constraint (foreign 
    key (countryname) references "mgcdb".country  constraint "mgcdb"
    .lnpxtranmap_fkey1);

alter table "mgcdb".lnptranslationmap add constraint (foreign 
    key (countryname,routelist) references "mgcdb".routelist (countryname,
    name) constraint "mgcdb".lnpxtranmap_fkey2);

alter table "mgcdb".portedspenumbermap add constraint (foreign 
    key (countryname) references "mgcdb".country  constraint "mgcdb"
    .portspenummap_fk1);

alter table "mgcdb".portedsubnumbermap add constraint (foreign 
    key (countryname) references "mgcdb".country  constraint "mgcdb"
    .portsubnummap_fk1);

alter table "mgcdb".usergroup add constraint (foreign key (groupprofile) 
    references "mgcdb".userprofile  constraint "mgcdb".usergroup_fkey1);
    

alter table "mgcdb".usergroup add constraint (foreign key (sppname) 
    references "mgcdb".svcproviderprofile  constraint "mgcdb".usergroup_fkey2);
    

alter table "mgcdb".usergroupmember add constraint (foreign key 
    (sppname) references "mgcdb".svcproviderprofile  constraint 
    "mgcdb".usergroupmem_fkey1);

alter table "mgcdb".usergroupmember add constraint (foreign key 
    (usergroup) references "mgcdb".usergroup  constraint "mgcdb"
    .usergroupmem_fkey2);

alter table "mgcdb".xlae164address add constraint (foreign key 
    (xlastrategynodeid) references "mgcdb".xlastrategynode  constraint 
    "mgcdb".xlae164addr_fkey1);

alter table "mgcdb".xlae164address add constraint (foreign key 
    (e164addressid) references "mgcdb".e164address  constraint 
    "mgcdb".xlae164addr_fkey2);

alter table "mgcdb".xlaroutelist add constraint (foreign key 
    (xlastrategynodeid) references "mgcdb".xlastrategynode  constraint 
    "mgcdb".xlartlt_fkey1);

alter table "mgcdb".xlaroutelist add constraint (foreign key 
    (routelistname) references "mgcdb".routelist  constraint "mgcdb"
    .xlartlt_fkey2);

alter table "mgcdb".odtprofile add constraint (foreign key (country) 
    references "mgcdb".country  constraint "mgcdb".odtpf_fkey1);
    

alter table "mgcdb".odtprofile add constraint (foreign key (odrstrategyid) 
    references "mgcdb".odrstrategy  constraint "mgcdb".odtpf_fkey2);
    

alter table "mgcdb".usersuppsvcprofile add constraint (foreign 
    key (userprofilename) references "mgcdb".userprofile  constraint 
    "mgcdb".userssp_fkey1);

alter table "mgcdb".groupmemberprofile add constraint (foreign 
    key (userprofilename) references "mgcdb".userprofile  constraint 
    "mgcdb".gmemp_fkey1);

alter table "mgcdb".groupmemberprofile add constraint (foreign 
    key (groupname) references "mgcdb".usergroup  constraint "mgcdb"
    .gmemp_fkey2);

alter table "mgcdb".oproutingprofile add constraint (foreign 
    key (sppname) references "mgcdb".basespp  constraint "mgcdb"
    .oprtpf_fkey1);

alter table "mgcdb".oproutingprofile add constraint (foreign 
    key (routingnumberid) references "mgcdb".e164address  constraint 
    "mgcdb".oprtpf_fkey2);

alter table "mgcdb".oproutingprofile add constraint (foreign 
    key (odrstrategyid) references "mgcdb".odrstrategy  constraint 
    "mgcdb".oprtpf_fkey3);

alter table "mgcdb".odrprofile add constraint (foreign key (country) 
    references "mgcdb".country  constraint "mgcdb".odrpf_fkey1);
    

alter table "mgcdb".odrprofile add constraint (foreign key (odrstrategyid) 
    references "mgcdb".odrstrategy  constraint "mgcdb".odrpf_fkey2);
    

alter table "mgcdb".vpnprefixeddp add constraint (foreign key 
    (vpndialplanid) references "mgcdb".vpndialplan  constraint 
    "mgcdb".vpnprefixeddp_fk1);

alter table "mgcdb".vpnnonprefixeddp add constraint (foreign 
    key (vpndialplanid) references "mgcdb".vpndialplan  constraint 
    "mgcdb".vpnnonprefdp_fkey);

alter table "mgcdb".vpncustomer add constraint (foreign key (sppname) 
    references "mgcdb".basespp  constraint "mgcdb".vpncustomer_fkey1);
    

alter table "mgcdb".vpncustomer add constraint (foreign key (dialplanid) 
    references "mgcdb".vpndialplan  constraint "mgcdb".vpncustomer_fkey2);
    

alter table "mgcdb".vpncoordnumbermap add constraint (foreign 
    key (vpnnummapid) references "mgcdb".vpnnumbermap  constraint 
    "mgcdb".vpncoordnummap_fk);

alter table "mgcdb".vpnsite add constraint (foreign key (vpncustomerid) 
    references "mgcdb".vpncustomer  constraint "mgcdb".vpnsite_fkey1);
    

alter table "mgcdb".vpnsite add constraint (foreign key (nummapstrategyid) 
    references "mgcdb".vpnnumbermap  constraint "mgcdb".vpnsite_fkey2);
    

alter table "mgcdb".vpnusergroup add constraint (foreign key 
    (vpncustomerid) references "mgcdb".vpncustomer  constraint 
    "mgcdb".vpnusergroup_fkey1);

alter table "mgcdb".vpnusergroup add constraint (foreign key 
    (vpnprofileid) references "mgcdb".vpnprofile  constraint "mgcdb"
    .vpnusergroup_fkey2);

alter table "mgcdb".vpnfacility add constraint (foreign key (vpncustid) 
    references "mgcdb".vpncustomer  constraint "mgcdb".vpnfacility_fkey1);
    

alter table "mgcdb".vpnfacility add constraint (foreign key (vpnsiteid) 
    references "mgcdb".vpnsite  constraint "mgcdb".vpnfacility_fkey2);
    

alter table "mgcdb".vpnfacility add constraint (foreign key (facprofilename) 
    references "mgcdb".facilityprofile  constraint "mgcdb".vpnfacility_fkey4);
    

alter table "mgcdb".vpnuser add constraint (foreign key (vpnsiteid) 
    references "mgcdb".vpnsite  constraint "mgcdb".vpnuser_fkey1);
    

alter table "mgcdb".vpnuser add constraint (foreign key (vpnusergroupid) 
    references "mgcdb".vpnusergroup  constraint "mgcdb".vpnuser_fkey2);
    

alter table "mgcdb".vpnuser add constraint (foreign key (vpnprofileid) 
    references "mgcdb".vpnprofile  constraint "mgcdb".vpnuser_fkey3);
    

alter table "mgcdb".annc_treatment add constraint (foreign key 
    (treatment) references "mgcdb".treatment  constraint "mgcdb"
    .announcement_fkey);

alter table "mgcdb".annc_treatment add constraint (foreign key 
    (annc_id) references "mgcdb".treatmentcode  on delete cascade 
    constraint "mgcdb".treatment_anncid);

alter table "mgcdb".rls_treatment add constraint (foreign key 
    (treatment) references "mgcdb".treatment  on delete cascade 
    constraint "mgcdb".release_fkey);

alter table "mgcdb".softswitchtable add constraint (foreign key 
    (siteid) references "mgcdb".sitetable  on delete cascade);
    

alter table "mgcdb".ss7gw add constraint (foreign key (siteid) 
    references "mgcdb".sitetable  on delete cascade);

alter table "mgcdb".ss7gwinterface add constraint (foreign key 
    (siteid) references "mgcdb".sitetable  on delete cascade);
    

alter table "mgcdb".ss7gwinterface add constraint (foreign key 
    (gateway,siteid) references "mgcdb".ss7gw );

alter table "mgcdb".ssinstancetable add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".ssinstancetable add constraint (foreign key 
    (virtualrouter) references "mgcdb".virtualrouter );

alter table "mgcdb".softswitch_parms add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".alarmnotifier add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".gatewayprotocol add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".gateway add constraint (foreign key (softswitchid,
    siteid) references "mgcdb".softswitchtable  on delete cascade);
    

alter table "mgcdb".gateway add constraint (foreign key (gatewayprotocol,
    siteid,softswitchid) references "mgcdb".gatewayprotocol );
    

alter table "mgcdb".endpointgroup add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".endpointgroup add constraint (foreign key 
    (endpointgroup,siteid,softswitchid) references "mgcdb".endpointgroup 
    );

alter table "mgcdb".endpointgroup add constraint (foreign key 
    (gateway,siteid,softswitchid) references "mgcdb".gateway );
    

alter table "mgcdb".endpoint add constraint (foreign key (softswitchid,
    siteid) references "mgcdb".softswitchtable  on delete cascade);
    

alter table "mgcdb".endpoint add constraint (foreign key (endpointgroup,
    siteid,softswitchid) references "mgcdb".endpointgroup );

alter table "mgcdb".signalinggroup add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".signalinggroup add constraint (foreign key 
    (protocolid) references "mgcdb".protocol );

alter table "mgcdb".resourcegroup add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".resourcegroup add constraint (foreign key 
    (signalinggroup,siteid,softswitchid) references "mgcdb".signalinggroup 
    );

alter table "mgcdb".resourcegroup add constraint (foreign key 
    (dialplan) references "mgcdb".dialplans );

alter table "mgcdb".trunkgroup add constraint (foreign key (softswitchid,
    siteid) references "mgcdb".softswitchtable  on delete cascade);
    

alter table "mgcdb".trunkgroup add constraint (foreign key (name,
    siteid,softswitchid) references "mgcdb".resourcegroup );

alter table "mgcdb".trunk add constraint (foreign key (softswitchid,
    siteid) references "mgcdb".softswitchtable  on delete cascade);
    

alter table "mgcdb".trunk add constraint (foreign key (trunkgroup,
    siteid,softswitchid) references "mgcdb".trunkgroup );

alter table "mgcdb".trunk add constraint (foreign key (endpointgroup,
    siteid,softswitchid) references "mgcdb".endpointgroup );

alter table "mgcdb".ss7pathset add constraint (foreign key (softswitchid,
    siteid) references "mgcdb".softswitchtable  on delete cascade);
    

alter table "mgcdb".ss7pathset add constraint (foreign key (gateway,
    siteid) references "mgcdb".ss7gw );

alter table "mgcdb".ss7path add constraint (foreign key (softswitchid,
    siteid) references "mgcdb".softswitchtable  on delete cascade);
    

alter table "mgcdb".ss7path add constraint (foreign key (pathset,
    siteid,softswitchid) references "mgcdb".ss7pathset );

alter table "mgcdb".ss7path add constraint (foreign key (pathset,
    gwinterfaceid,siteid) references "mgcdb".ss7gwinterface );
    

alter table "mgcdb".routeset add constraint (foreign key (softswitchid,
    siteid) references "mgcdb".softswitchtable  on delete cascade);
    

alter table "mgcdb".routeset add constraint (foreign key (localssp) 
    references "mgcdb".localssp );

alter table "mgcdb".routeset add constraint (foreign key (remotessp) 
    references "mgcdb".remotessp );

alter table "mgcdb".routeset add constraint (foreign key (ss7gateway,
    siteid,softswitchid) references "mgcdb".ss7pathset );

alter table "mgcdb".isupcircuitgroup add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".isupcircuitgroup add constraint (foreign 
    key (routeset,siteid,softswitchid) references "mgcdb".routeset 
    );

alter table "mgcdb".isupcircuitgroup add constraint (foreign 
    key (name,siteid,softswitchid) references "mgcdb".signalinggroup 
    );

alter table "mgcdb".isuptrunkgroup add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".isuptrunkgroup add constraint (foreign key 
    (name,siteid,softswitchid) references "mgcdb".trunkgroup );
    

alter table "mgcdb".isupcircuit add constraint (foreign key (softswitchid,
    siteid) references "mgcdb".softswitchtable  on delete cascade);
    

alter table "mgcdb".isupcircuit add constraint (foreign key (isuptrunkgroup,
    trunkmem,siteid,softswitchid) references "mgcdb".trunk );

alter table "mgcdb".isupcircuit add constraint (foreign key (isupcircuitgroup,
    siteid,softswitchid) references "mgcdb".isupcircuitgroup );
    

alter table "mgcdb".isupcircuit add constraint (foreign key (isuptrunkgroup,
    siteid,softswitchid) references "mgcdb".isuptrunkgroup );

alter table "mgcdb".gr394circuitgroup add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".gr394circuitgroup add constraint (foreign 
    key (name,siteid,softswitchid) references "mgcdb".isupcircuitgroup 
    );

alter table "mgcdb".gr394trunkgroup add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".gr394trunkgroup add constraint (foreign key 
    (name,siteid,softswitchid) references "mgcdb".isuptrunkgroup 
    );

alter table "mgcdb".gr394circuit add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".gr394circuit add constraint (foreign key 
    (trunkmem,isuptrunkgroup,siteid,softswitchid) references 
    "mgcdb".isupcircuit );

alter table "mgcdb".etsiv1circuitgroup add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".etsiv1circuitgroup add constraint (foreign 
    key (name,siteid,softswitchid) references "mgcdb".isupcircuitgroup 
    );

alter table "mgcdb".etsiv1trunkgroup add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".etsiv1trunkgroup add constraint (foreign 
    key (name,siteid,softswitchid) references "mgcdb".isuptrunkgroup 
    );

alter table "mgcdb".etsiv1circuit add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".etsiv1circuit add constraint (foreign key 
    (trunkmem,isuptrunkgroup,siteid,softswitchid) references 
    "mgcdb".isupcircuit );

alter table "mgcdb".spanishv1circuitgp add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".spanishv1circuitgp add constraint (foreign 
    key (name,siteid,softswitchid) references "mgcdb".etsiv1circuitgroup 
    );

alter table "mgcdb".spanishv1trunkgrp add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".spanishv1trunkgrp add constraint (foreign 
    key (name,siteid,softswitchid) references "mgcdb".etsiv1trunkgroup 
    );

alter table "mgcdb".spanishv1circuit add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".spanishv1circuit add constraint (foreign 
    key (trunkmem,isuptrunkgroup,siteid,softswitchid) references 
    "mgcdb".etsiv1circuit );

alter table "mgcdb".defaultroute add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".defaultroute add constraint (foreign key 
    (gatewayid,siteid,softswitchid) references "mgcdb".gateway 
    );

alter table "mgcdb".defaultroute add constraint (foreign key 
    (route,siteid,softswitchid) references "mgcdb".resourcegroup 
    );

alter table "mgcdb".isdngatewayprofile add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".isdngateway add constraint (foreign key (softswitchid,
    siteid) references "mgcdb".softswitchtable  on delete cascade);
    

alter table "mgcdb".isdngateway add constraint (foreign key (gatewayprofile,
    siteid,softswitchid) references "mgcdb".isdngatewayprofile 
    );

alter table "mgcdb".isdndchannel add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".isdndchannel add constraint (foreign key 
    (gateway,siteid,softswitchid) references "mgcdb".isdngateway 
    );

alter table "mgcdb".isdnprovisgp add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".isdncircuitgroup add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".isdncircuitgroup add constraint (foreign 
    key (provisgrp,siteid,softswitchid) references "mgcdb".isdnprovisgp 
    );

alter table "mgcdb".isdncircuitgroup add constraint (foreign 
    key (dchannel,dchrole,siteid,softswitchid) references "mgcdb"
    .isdndchannel );

alter table "mgcdb".isdncircuitgroup add constraint (foreign 
    key (cgname,siteid,softswitchid) references "mgcdb".signalinggroup 
    );

alter table "mgcdb".isdncarrierint add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".isdncarrierint add constraint (foreign key 
    (circuitgrp,siteid,softswitchid) references "mgcdb".isdncircuitgroup 
    );

alter table "mgcdb".isdntrunkgroup add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".isdntrunkgroup add constraint (foreign key 
    (tgname,siteid,softswitchid) references "mgcdb".trunkgroup 
    );

alter table "mgcdb".isdnbchannel add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".isdnbchannel add constraint (foreign key 
    (isdntrunkgroup,trunkmem,siteid,softswitchid) references 
    "mgcdb".trunk );

alter table "mgcdb".isdnbchannel add constraint (foreign key 
    (isdntrunkgroup,siteid,softswitchid) references "mgcdb".isdntrunkgroup 
    );

alter table "mgcdb".priprovisgp add constraint (foreign key (softswitchid,
    siteid) references "mgcdb".softswitchtable  on delete cascade);
    

alter table "mgcdb".priprovisgp add constraint (foreign key (pgname,
    siteid,softswitchid) references "mgcdb".isdnprovisgp );

alter table "mgcdb".pricircuitgroup add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".pricircuitgroup add constraint (foreign key 
    (cgname,siteid,softswitchid) references "mgcdb".isdncircuitgroup 
    );

alter table "mgcdb".pricarrierint add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".pricarrierint add constraint (foreign key 
    (interfaceid,circuitgrp,siteid,softswitchid) references "mgcdb"
    .isdncarrierint );

alter table "mgcdb".pritrunkgroup add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".pritrunkgroup add constraint (foreign key 
    (tgname,siteid,softswitchid) references "mgcdb".isdntrunkgroup 
    );

alter table "mgcdb".pribchannel add constraint (foreign key (softswitchid,
    siteid) references "mgcdb".softswitchtable  on delete cascade);
    

alter table "mgcdb".pribchannel add constraint (foreign key (trunkmem,
    isdntrunkgroup,siteid,softswitchid) references "mgcdb".isdnbchannel 
    );

alter table "mgcdb".etsipriprovisgp add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".etsipriprovisgp add constraint (foreign key 
    (pgname,siteid,softswitchid) references "mgcdb".priprovisgp 
    );

alter table "mgcdb".etsipricircuitgp add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".etsipricircuitgp add constraint (foreign 
    key (cgname,siteid,softswitchid) references "mgcdb".pricircuitgroup 
    );

alter table "mgcdb".etsipricarrierint add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".etsipricarrierint add constraint (foreign 
    key (interfaceid,circuitgrp,siteid,softswitchid) references 
    "mgcdb".pricarrierint );

alter table "mgcdb".etsipritrunkgroup add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".etsipritrunkgroup add constraint (foreign 
    key (tgname,siteid,softswitchid) references "mgcdb".pritrunkgroup 
    );

alter table "mgcdb".etsipribchannel add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".etsipribchannel add constraint (foreign key 
    (trunkmem,isdntrunkgroup,siteid,softswitchid) references 
    "mgcdb".pribchannel );

alter table "mgcdb".spanpriprovisgp add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".spanpriprovisgp add constraint (foreign key 
    (pgname,siteid,softswitchid) references "mgcdb".etsipriprovisgp 
    );

alter table "mgcdb".spanpricircuitgp add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".spanpricircuitgp add constraint (foreign 
    key (cgname,siteid,softswitchid) references "mgcdb".etsipricircuitgp 
    );

alter table "mgcdb".spanpritrunkgroup add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".spanpritrunkgroup add constraint (foreign 
    key (tgname,siteid,softswitchid) references "mgcdb".etsipritrunkgroup 
    );

alter table "mgcdb".spanpricarrierint add constraint (foreign 
    key (softswitchid,siteid) references "mgcdb".softswitchtable 
     on delete cascade);

alter table "mgcdb".spanpricarrierint add constraint (foreign 
    key (interfaceid,circuitgrp,siteid,softswitchid) references 
    "mgcdb".pricarrierint );

alter table "mgcdb".spanpribchannel add constraint (foreign key 
    (softswitchid,siteid) references "mgcdb".softswitchtable  
    on delete cascade);

alter table "mgcdb".spanpribchannel add constraint (foreign key 
    (trunkmem,isdntrunkgroup,siteid,softswitchid) references 
    "mgcdb".etsipribchannel );


grant select on "mgcdb".useradmindata to "public" as "mgcdb";
grant update on "mgcdb".useradmindata to "public" as "mgcdb";
grant insert on "mgcdb".useradmindata to "public" as "mgcdb";
grant delete on "mgcdb".useradmindata to "public" as "mgcdb";
grant index on "mgcdb".useradmindata to "public" as "mgcdb";
grant select on "mgcdb".useraccountdata to "public" as "mgcdb";
grant update on "mgcdb".useraccountdata to "public" as "mgcdb";
grant insert on "mgcdb".useraccountdata to "public" as "mgcdb";
grant delete on "mgcdb".useraccountdata to "public" as "mgcdb";
grant index on "mgcdb".useraccountdata to "public" as "mgcdb";
grant select on "mgcdb".networklicense to "public" as "mgcdb";
grant update on "mgcdb".networklicense to "public" as "mgcdb";
grant insert on "mgcdb".networklicense to "public" as "mgcdb";
grant delete on "mgcdb".networklicense to "public" as "mgcdb";
grant index on "mgcdb".networklicense to "public" as "mgcdb";
grant select on "mgcdb".snmphost to "public" as "mgcdb";
grant update on "mgcdb".snmphost to "public" as "mgcdb";
grant insert on "mgcdb".snmphost to "public" as "mgcdb";
grant delete on "mgcdb".snmphost to "public" as "mgcdb";
grant index on "mgcdb".snmphost to "public" as "mgcdb";
grant select on "mgcdb".virtualrouter to "public" as "mgcdb";
grant update on "mgcdb".virtualrouter to "public" as "mgcdb";
grant insert on "mgcdb".virtualrouter to "public" as "mgcdb";
grant delete on "mgcdb".virtualrouter to "public" as "mgcdb";
grant index on "mgcdb".virtualrouter to "public" as "mgcdb";
grant select on "mgcdb".dialplans to "public" as "mgcdb";
grant update on "mgcdb".dialplans to "public" as "mgcdb";
grant insert on "mgcdb".dialplans to "public" as "mgcdb";
grant delete on "mgcdb".dialplans to "public" as "mgcdb";
grant index on "mgcdb".dialplans to "public" as "mgcdb";
grant select on "mgcdb".protocol to "public" as "mgcdb";
grant update on "mgcdb".protocol to "public" as "mgcdb";
grant insert on "mgcdb".protocol to "public" as "mgcdb";
grant delete on "mgcdb".protocol to "public" as "mgcdb";
grant index on "mgcdb".protocol to "public" as "mgcdb";
grant select on "mgcdb".localssp to "public" as "mgcdb";
grant update on "mgcdb".localssp to "public" as "mgcdb";
grant insert on "mgcdb".localssp to "public" as "mgcdb";
grant delete on "mgcdb".localssp to "public" as "mgcdb";
grant index on "mgcdb".localssp to "public" as "mgcdb";
grant select on "mgcdb".remotessp to "public" as "mgcdb";
grant update on "mgcdb".remotessp to "public" as "mgcdb";
grant insert on "mgcdb".remotessp to "public" as "mgcdb";
grant delete on "mgcdb".remotessp to "public" as "mgcdb";
grant index on "mgcdb".remotessp to "public" as "mgcdb";
grant select on "mgcdb".country to "public" as "mgcdb";
grant update on "mgcdb".country to "public" as "mgcdb";
grant insert on "mgcdb".country to "public" as "mgcdb";
grant delete on "mgcdb".country to "public" as "mgcdb";
grant index on "mgcdb".country to "public" as "mgcdb";
grant select on "mgcdb".cli to "public" as "mgcdb";
grant update on "mgcdb".cli to "public" as "mgcdb";
grant insert on "mgcdb".cli to "public" as "mgcdb";
grant delete on "mgcdb".cli to "public" as "mgcdb";
grant index on "mgcdb".cli to "public" as "mgcdb";
grant select on "mgcdb".serviceprovider to "public" as "mgcdb";
grant update on "mgcdb".serviceprovider to "public" as "mgcdb";
grant insert on "mgcdb".serviceprovider to "public" as "mgcdb";
grant delete on "mgcdb".serviceprovider to "public" as "mgcdb";
grant index on "mgcdb".serviceprovider to "public" as "mgcdb";
grant select on "mgcdb".basespp to "public" as "mgcdb";
grant update on "mgcdb".basespp to "public" as "mgcdb";
grant insert on "mgcdb".basespp to "public" as "mgcdb";
grant delete on "mgcdb".basespp to "public" as "mgcdb";
grant index on "mgcdb".basespp to "public" as "mgcdb";
grant select on "mgcdb".svcproviderprofile to "public" as "mgcdb";
grant update on "mgcdb".svcproviderprofile to "public" as "mgcdb";
grant insert on "mgcdb".svcproviderprofile to "public" as "mgcdb";
grant delete on "mgcdb".svcproviderprofile to "public" as "mgcdb";
grant index on "mgcdb".svcproviderprofile to "public" as "mgcdb";
grant select on "mgcdb".offnetspp to "public" as "mgcdb";
grant update on "mgcdb".offnetspp to "public" as "mgcdb";
grant insert on "mgcdb".offnetspp to "public" as "mgcdb";
grant delete on "mgcdb".offnetspp to "public" as "mgcdb";
grant index on "mgcdb".offnetspp to "public" as "mgcdb";
grant select on "mgcdb".errorhandlerconfig to "public" as "mgcdb";
grant update on "mgcdb".errorhandlerconfig to "public" as "mgcdb";
grant insert on "mgcdb".errorhandlerconfig to "public" as "mgcdb";
grant delete on "mgcdb".errorhandlerconfig to "public" as "mgcdb";
grant index on "mgcdb".errorhandlerconfig to "public" as "mgcdb";
grant select on "mgcdb".treatmentcode to "public" as "mgcdb";
grant update on "mgcdb".treatmentcode to "public" as "mgcdb";
grant insert on "mgcdb".treatmentcode to "public" as "mgcdb";
grant delete on "mgcdb".treatmentcode to "public" as "mgcdb";
grant index on "mgcdb".treatmentcode to "public" as "mgcdb";
grant select on "mgcdb".calltype to "public" as "mgcdb";
grant update on "mgcdb".calltype to "public" as "mgcdb";
grant insert on "mgcdb".calltype to "public" as "mgcdb";
grant delete on "mgcdb".calltype to "public" as "mgcdb";
grant index on "mgcdb".calltype to "public" as "mgcdb";
grant select on "mgcdb".staction to "public" as "mgcdb";
grant update on "mgcdb".staction to "public" as "mgcdb";
grant insert on "mgcdb".staction to "public" as "mgcdb";
grant delete on "mgcdb".staction to "public" as "mgcdb";
grant index on "mgcdb".staction to "public" as "mgcdb";
grant select on "mgcdb".routingaction to "public" as "mgcdb";
grant update on "mgcdb".routingaction to "public" as "mgcdb";
grant insert on "mgcdb".routingaction to "public" as "mgcdb";
grant delete on "mgcdb".routingaction to "public" as "mgcdb";
grant index on "mgcdb".routingaction to "public" as "mgcdb";
grant select on "mgcdb".treatmentpolicy to "public" as "mgcdb";
grant update on "mgcdb".treatmentpolicy to "public" as "mgcdb";
grant insert on "mgcdb".treatmentpolicy to "public" as "mgcdb";
grant delete on "mgcdb".treatmentpolicy to "public" as "mgcdb";
grant index on "mgcdb".treatmentpolicy to "public" as "mgcdb";
grant select on "mgcdb".criterialist to "public" as "mgcdb";
grant update on "mgcdb".criterialist to "public" as "mgcdb";
grant insert on "mgcdb".criterialist to "public" as "mgcdb";
grant delete on "mgcdb".criterialist to "public" as "mgcdb";
grant index on "mgcdb".criterialist to "public" as "mgcdb";
grant select on "mgcdb".criteria to "public" as "mgcdb";
grant update on "mgcdb".criteria to "public" as "mgcdb";
grant insert on "mgcdb".criteria to "public" as "mgcdb";
grant delete on "mgcdb".criteria to "public" as "mgcdb";
grant index on "mgcdb".criteria to "public" as "mgcdb";
grant select on "mgcdb".e164address to "public" as "mgcdb";
grant update on "mgcdb".e164address to "public" as "mgcdb";
grant insert on "mgcdb".e164address to "public" as "mgcdb";
grant delete on "mgcdb".e164address to "public" as "mgcdb";
grant index on "mgcdb".e164address to "public" as "mgcdb";
grant select on "mgcdb".countrysnumlist to "public" as "mgcdb";
grant update on "mgcdb".countrysnumlist to "public" as "mgcdb";
grant insert on "mgcdb".countrysnumlist to "public" as "mgcdb";
grant delete on "mgcdb".countrysnumlist to "public" as "mgcdb";
grant index on "mgcdb".countrysnumlist to "public" as "mgcdb";
grant select on "mgcdb".timezone to "public" as "mgcdb";
grant update on "mgcdb".timezone to "public" as "mgcdb";
grant insert on "mgcdb".timezone to "public" as "mgcdb";
grant delete on "mgcdb".timezone to "public" as "mgcdb";
grant index on "mgcdb".timezone to "public" as "mgcdb";
grant select on "mgcdb".timerange to "public" as "mgcdb";
grant update on "mgcdb".timerange to "public" as "mgcdb";
grant insert on "mgcdb".timerange to "public" as "mgcdb";
grant delete on "mgcdb".timerange to "public" as "mgcdb";
grant index on "mgcdb".timerange to "public" as "mgcdb";
grant select on "mgcdb".cosrulespec to "public" as "mgcdb";
grant update on "mgcdb".cosrulespec to "public" as "mgcdb";
grant insert on "mgcdb".cosrulespec to "public" as "mgcdb";
grant delete on "mgcdb".cosrulespec to "public" as "mgcdb";
grant index on "mgcdb".cosrulespec to "public" as "mgcdb";
grant select on "mgcdb".cosprofile to "public" as "mgcdb";
grant update on "mgcdb".cosprofile to "public" as "mgcdb";
grant insert on "mgcdb".cosprofile to "public" as "mgcdb";
grant delete on "mgcdb".cosprofile to "public" as "mgcdb";
grant index on "mgcdb".cosprofile to "public" as "mgcdb";
grant select on "mgcdb".coslist to "public" as "mgcdb";
grant update on "mgcdb".coslist to "public" as "mgcdb";
grant insert on "mgcdb".coslist to "public" as "mgcdb";
grant delete on "mgcdb".coslist to "public" as "mgcdb";
grant index on "mgcdb".coslist to "public" as "mgcdb";
grant select on "mgcdb".standardcosprofile to "public" as "mgcdb";
grant update on "mgcdb".standardcosprofile to "public" as "mgcdb";
grant insert on "mgcdb".standardcosprofile to "public" as "mgcdb";
grant delete on "mgcdb".standardcosprofile to "public" as "mgcdb";
grant index on "mgcdb".standardcosprofile to "public" as "mgcdb";
grant select on "mgcdb".language to "public" as "mgcdb";
grant update on "mgcdb".language to "public" as "mgcdb";
grant insert on "mgcdb".language to "public" as "mgcdb";
grant delete on "mgcdb".language to "public" as "mgcdb";
grant index on "mgcdb".language to "public" as "mgcdb";
grant select on "mgcdb".user to "public" as "mgcdb";
grant update on "mgcdb".user to "public" as "mgcdb";
grant insert on "mgcdb".user to "public" as "mgcdb";
grant delete on "mgcdb".user to "public" as "mgcdb";
grant index on "mgcdb".user to "public" as "mgcdb";
grant select on "mgcdb".userprofile to "public" as "mgcdb";
grant update on "mgcdb".userprofile to "public" as "mgcdb";
grant insert on "mgcdb".userprofile to "public" as "mgcdb";
grant delete on "mgcdb".userprofile to "public" as "mgcdb";
grant index on "mgcdb".userprofile to "public" as "mgcdb";
grant select on "mgcdb".usercosprofile to "public" as "mgcdb";
grant update on "mgcdb".usercosprofile to "public" as "mgcdb";
grant insert on "mgcdb".usercosprofile to "public" as "mgcdb";
grant delete on "mgcdb".usercosprofile to "public" as "mgcdb";
grant index on "mgcdb".usercosprofile to "public" as "mgcdb";
grant select on "mgcdb".customcosprofile to "public" as "mgcdb";
grant update on "mgcdb".customcosprofile to "public" as "mgcdb";
grant insert on "mgcdb".customcosprofile to "public" as "mgcdb";
grant delete on "mgcdb".customcosprofile to "public" as "mgcdb";
grant index on "mgcdb".customcosprofile to "public" as "mgcdb";
grant select on "mgcdb".customcosoverride to "public" as "mgcdb";
grant update on "mgcdb".customcosoverride to "public" as "mgcdb";
grant insert on "mgcdb".customcosoverride to "public" as "mgcdb";
grant delete on "mgcdb".customcosoverride to "public" as "mgcdb";
grant index on "mgcdb".customcosoverride to "public" as "mgcdb";
grant select on "mgcdb".facilityprofile to "public" as "mgcdb";
grant update on "mgcdb".facilityprofile to "public" as "mgcdb";
grant insert on "mgcdb".facilityprofile to "public" as "mgcdb";
grant delete on "mgcdb".facilityprofile to "public" as "mgcdb";
grant index on "mgcdb".facilityprofile to "public" as "mgcdb";
grant select on "mgcdb".routelist to "public" as "mgcdb";
grant update on "mgcdb".routelist to "public" as "mgcdb";
grant insert on "mgcdb".routelist to "public" as "mgcdb";
grant delete on "mgcdb".routelist to "public" as "mgcdb";
grant index on "mgcdb".routelist to "public" as "mgcdb";
grant select on "mgcdb".route to "public" as "mgcdb";
grant update on "mgcdb".route to "public" as "mgcdb";
grant insert on "mgcdb".route to "public" as "mgcdb";
grant delete on "mgcdb".route to "public" as "mgcdb";
grant index on "mgcdb".route to "public" as "mgcdb";
grant select on "mgcdb".intle164routing to "public" as "mgcdb";
grant update on "mgcdb".intle164routing to "public" as "mgcdb";
grant insert on "mgcdb".intle164routing to "public" as "mgcdb";
grant delete on "mgcdb".intle164routing to "public" as "mgcdb";
grant index on "mgcdb".intle164routing to "public" as "mgcdb";
grant select on "mgcdb".natle164routing to "public" as "mgcdb";
grant update on "mgcdb".natle164routing to "public" as "mgcdb";
grant insert on "mgcdb".natle164routing to "public" as "mgcdb";
grant delete on "mgcdb".natle164routing to "public" as "mgcdb";
grant index on "mgcdb".natle164routing to "public" as "mgcdb";
grant select on "mgcdb".offnetrouting to "public" as "mgcdb";
grant update on "mgcdb".offnetrouting to "public" as "mgcdb";
grant insert on "mgcdb".offnetrouting to "public" as "mgcdb";
grant delete on "mgcdb".offnetrouting to "public" as "mgcdb";
grant index on "mgcdb".offnetrouting to "public" as "mgcdb";
grant select on "mgcdb".parameter to "public" as "mgcdb";
grant update on "mgcdb".parameter to "public" as "mgcdb";
grant insert on "mgcdb".parameter to "public" as "mgcdb";
grant delete on "mgcdb".parameter to "public" as "mgcdb";
grant index on "mgcdb".parameter to "public" as "mgcdb";
grant select on "mgcdb".starsconfig to "public" as "mgcdb";
grant update on "mgcdb".starsconfig to "public" as "mgcdb";
grant insert on "mgcdb".starsconfig to "public" as "mgcdb";
grant delete on "mgcdb".starsconfig to "public" as "mgcdb";
grant index on "mgcdb".starsconfig to "public" as "mgcdb";
grant select on "mgcdb".facilityname to "public" as "mgcdb";
grant update on "mgcdb".facilityname to "public" as "mgcdb";
grant insert on "mgcdb".facilityname to "public" as "mgcdb";
grant delete on "mgcdb".facilityname to "public" as "mgcdb";
grant index on "mgcdb".facilityname to "public" as "mgcdb";
grant select on "mgcdb".dstinfo to "public" as "mgcdb";
grant update on "mgcdb".dstinfo to "public" as "mgcdb";
grant insert on "mgcdb".dstinfo to "public" as "mgcdb";
grant delete on "mgcdb".dstinfo to "public" as "mgcdb";
grant index on "mgcdb".dstinfo to "public" as "mgcdb";
grant select on "mgcdb".origtimezone to "public" as "mgcdb";
grant update on "mgcdb".origtimezone to "public" as "mgcdb";
grant insert on "mgcdb".origtimezone to "public" as "mgcdb";
grant delete on "mgcdb".origtimezone to "public" as "mgcdb";
grant index on "mgcdb".origtimezone to "public" as "mgcdb";
grant select on "mgcdb".exdaylightsavings to "public" as "mgcdb";
grant update on "mgcdb".exdaylightsavings to "public" as "mgcdb";
grant insert on "mgcdb".exdaylightsavings to "public" as "mgcdb";
grant delete on "mgcdb".exdaylightsavings to "public" as "mgcdb";
grant index on "mgcdb".exdaylightsavings to "public" as "mgcdb";
grant select on "mgcdb".customusertrange to "public" as "mgcdb";
grant update on "mgcdb".customusertrange to "public" as "mgcdb";
grant insert on "mgcdb".customusertrange to "public" as "mgcdb";
grant delete on "mgcdb".customusertrange to "public" as "mgcdb";
grant index on "mgcdb".customusertrange to "public" as "mgcdb";
grant select on "mgcdb".towrange to "public" as "mgcdb";
grant update on "mgcdb".towrange to "public" as "mgcdb";
grant insert on "mgcdb".towrange to "public" as "mgcdb";
grant delete on "mgcdb".towrange to "public" as "mgcdb";
grant index on "mgcdb".towrange to "public" as "mgcdb";
grant select on "mgcdb".tdyrange to "public" as "mgcdb";
grant update on "mgcdb".tdyrange to "public" as "mgcdb";
grant insert on "mgcdb".tdyrange to "public" as "mgcdb";
grant delete on "mgcdb".tdyrange to "public" as "mgcdb";
grant index on "mgcdb".tdyrange to "public" as "mgcdb";
grant select on "mgcdb".doyrange to "public" as "mgcdb";
grant update on "mgcdb".doyrange to "public" as "mgcdb";
grant insert on "mgcdb".doyrange to "public" as "mgcdb";
grant delete on "mgcdb".doyrange to "public" as "mgcdb";
grant index on "mgcdb".doyrange to "public" as "mgcdb";
grant select on "mgcdb".todrange to "public" as "mgcdb";
grant update on "mgcdb".todrange to "public" as "mgcdb";
grant insert on "mgcdb".todrange to "public" as "mgcdb";
grant delete on "mgcdb".todrange to "public" as "mgcdb";
grant index on "mgcdb".todrange to "public" as "mgcdb";
grant select on "mgcdb".standardtimerange to "public" as "mgcdb";
grant update on "mgcdb".standardtimerange to "public" as "mgcdb";
grant insert on "mgcdb".standardtimerange to "public" as "mgcdb";
grant delete on "mgcdb".standardtimerange to "public" as "mgcdb";
grant index on "mgcdb".standardtimerange to "public" as "mgcdb";
grant select on "mgcdb".zonemap to "public" as "mgcdb";
grant update on "mgcdb".zonemap to "public" as "mgcdb";
grant insert on "mgcdb".zonemap to "public" as "mgcdb";
grant delete on "mgcdb".zonemap to "public" as "mgcdb";
grant index on "mgcdb".zonemap to "public" as "mgcdb";
grant select on "mgcdb".stdzonemap to "public" as "mgcdb";
grant update on "mgcdb".stdzonemap to "public" as "mgcdb";
grant insert on "mgcdb".stdzonemap to "public" as "mgcdb";
grant delete on "mgcdb".stdzonemap to "public" as "mgcdb";
grant index on "mgcdb".stdzonemap to "public" as "mgcdb";
grant select on "mgcdb".zonespec to "public" as "mgcdb";
grant update on "mgcdb".zonespec to "public" as "mgcdb";
grant insert on "mgcdb".zonespec to "public" as "mgcdb";
grant delete on "mgcdb".zonespec to "public" as "mgcdb";
grant index on "mgcdb".zonespec to "public" as "mgcdb";
grant select on "mgcdb".zonebyfacility to "public" as "mgcdb";
grant update on "mgcdb".zonebyfacility to "public" as "mgcdb";
grant insert on "mgcdb".zonebyfacility to "public" as "mgcdb";
grant delete on "mgcdb".zonebyfacility to "public" as "mgcdb";
grant index on "mgcdb".zonebyfacility to "public" as "mgcdb";
grant select on "mgcdb".zonebyclirange to "public" as "mgcdb";
grant update on "mgcdb".zonebyclirange to "public" as "mgcdb";
grant insert on "mgcdb".zonebyclirange to "public" as "mgcdb";
grant delete on "mgcdb".zonebyclirange to "public" as "mgcdb";
grant index on "mgcdb".zonebyclirange to "public" as "mgcdb";
grant select on "mgcdb".ntscustomer to "public" as "mgcdb";
grant update on "mgcdb".ntscustomer to "public" as "mgcdb";
grant insert on "mgcdb".ntscustomer to "public" as "mgcdb";
grant delete on "mgcdb".ntscustomer to "public" as "mgcdb";
grant index on "mgcdb".ntscustomer to "public" as "mgcdb";
grant select on "mgcdb".ntsprofile to "public" as "mgcdb";
grant update on "mgcdb".ntsprofile to "public" as "mgcdb";
grant insert on "mgcdb".ntsprofile to "public" as "mgcdb";
grant delete on "mgcdb".ntsprofile to "public" as "mgcdb";
grant index on "mgcdb".ntsprofile to "public" as "mgcdb";
grant select on "mgcdb".customzonemap to "public" as "mgcdb";
grant update on "mgcdb".customzonemap to "public" as "mgcdb";
grant insert on "mgcdb".customzonemap to "public" as "mgcdb";
grant delete on "mgcdb".customzonemap to "public" as "mgcdb";
grant index on "mgcdb".customzonemap to "public" as "mgcdb";
grant select on "mgcdb".customntstrange to "public" as "mgcdb";
grant update on "mgcdb".customntstrange to "public" as "mgcdb";
grant insert on "mgcdb".customntstrange to "public" as "mgcdb";
grant delete on "mgcdb".customntstrange to "public" as "mgcdb";
grant index on "mgcdb".customntstrange to "public" as "mgcdb";
grant select on "mgcdb".xlastrategynode to "public" as "mgcdb";
grant update on "mgcdb".xlastrategynode to "public" as "mgcdb";
grant insert on "mgcdb".xlastrategynode to "public" as "mgcdb";
grant delete on "mgcdb".xlastrategynode to "public" as "mgcdb";
grant index on "mgcdb".xlastrategynode to "public" as "mgcdb";
grant select on "mgcdb".xlastrategy to "public" as "mgcdb";
grant update on "mgcdb".xlastrategy to "public" as "mgcdb";
grant insert on "mgcdb".xlastrategy to "public" as "mgcdb";
grant delete on "mgcdb".xlastrategy to "public" as "mgcdb";
grant index on "mgcdb".xlastrategy to "public" as "mgcdb";
grant select on "mgcdb".ntslogicnode to "public" as "mgcdb";
grant update on "mgcdb".ntslogicnode to "public" as "mgcdb";
grant insert on "mgcdb".ntslogicnode to "public" as "mgcdb";
grant delete on "mgcdb".ntslogicnode to "public" as "mgcdb";
grant index on "mgcdb".ntslogicnode to "public" as "mgcdb";
grant select on "mgcdb".ntsannouncement to "public" as "mgcdb";
grant update on "mgcdb".ntsannouncement to "public" as "mgcdb";
grant insert on "mgcdb".ntsannouncement to "public" as "mgcdb";
grant delete on "mgcdb".ntsannouncement to "public" as "mgcdb";
grant index on "mgcdb".ntsannouncement to "public" as "mgcdb";
grant select on "mgcdb".ntsdestdn to "public" as "mgcdb";
grant update on "mgcdb".ntsdestdn to "public" as "mgcdb";
grant insert on "mgcdb".ntsdestdn to "public" as "mgcdb";
grant delete on "mgcdb".ntsdestdn to "public" as "mgcdb";
grant index on "mgcdb".ntsdestdn to "public" as "mgcdb";
grant select on "mgcdb".ntspolicy to "public" as "mgcdb";
grant update on "mgcdb".ntspolicy to "public" as "mgcdb";
grant insert on "mgcdb".ntspolicy to "public" as "mgcdb";
grant delete on "mgcdb".ntspolicy to "public" as "mgcdb";
grant index on "mgcdb".ntspolicy to "public" as "mgcdb";
grant select on "mgcdb".odrstrategy to "public" as "mgcdb";
grant update on "mgcdb".odrstrategy to "public" as "mgcdb";
grant insert on "mgcdb".odrstrategy to "public" as "mgcdb";
grant delete on "mgcdb".odrstrategy to "public" as "mgcdb";
grant index on "mgcdb".odrstrategy to "public" as "mgcdb";
grant select on "mgcdb".tdrstrategy to "public" as "mgcdb";
grant update on "mgcdb".tdrstrategy to "public" as "mgcdb";
grant insert on "mgcdb".tdrstrategy to "public" as "mgcdb";
grant delete on "mgcdb".tdrstrategy to "public" as "mgcdb";
grant index on "mgcdb".tdrstrategy to "public" as "mgcdb";
grant select on "mgcdb".pdrstrategy to "public" as "mgcdb";
grant update on "mgcdb".pdrstrategy to "public" as "mgcdb";
grant insert on "mgcdb".pdrstrategy to "public" as "mgcdb";
grant delete on "mgcdb".pdrstrategy to "public" as "mgcdb";
grant index on "mgcdb".pdrstrategy to "public" as "mgcdb";
grant select on "mgcdb".odrselector to "public" as "mgcdb";
grant update on "mgcdb".odrselector to "public" as "mgcdb";
grant insert on "mgcdb".odrselector to "public" as "mgcdb";
grant delete on "mgcdb".odrselector to "public" as "mgcdb";
grant index on "mgcdb".odrselector to "public" as "mgcdb";
grant select on "mgcdb".tdrselector to "public" as "mgcdb";
grant update on "mgcdb".tdrselector to "public" as "mgcdb";
grant insert on "mgcdb".tdrselector to "public" as "mgcdb";
grant delete on "mgcdb".tdrselector to "public" as "mgcdb";
grant index on "mgcdb".tdrselector to "public" as "mgcdb";
grant select on "mgcdb".pdrselector to "public" as "mgcdb";
grant update on "mgcdb".pdrselector to "public" as "mgcdb";
grant insert on "mgcdb".pdrselector to "public" as "mgcdb";
grant delete on "mgcdb".pdrselector to "public" as "mgcdb";
grant index on "mgcdb".pdrselector to "public" as "mgcdb";
grant select on "mgcdb".lnppolicydef to "public" as "mgcdb";
grant update on "mgcdb".lnppolicydef to "public" as "mgcdb";
grant insert on "mgcdb".lnppolicydef to "public" as "mgcdb";
grant delete on "mgcdb".lnppolicydef to "public" as "mgcdb";
grant index on "mgcdb".lnppolicydef to "public" as "mgcdb";
grant select on "mgcdb".lnphome to "public" as "mgcdb";
grant update on "mgcdb".lnphome to "public" as "mgcdb";
grant insert on "mgcdb".lnphome to "public" as "mgcdb";
grant delete on "mgcdb".lnphome to "public" as "mgcdb";
grant index on "mgcdb".lnphome to "public" as "mgcdb";
grant select on "mgcdb".lnptranslationmap to "public" as "mgcdb";
grant update on "mgcdb".lnptranslationmap to "public" as "mgcdb";
grant insert on "mgcdb".lnptranslationmap to "public" as "mgcdb";
grant delete on "mgcdb".lnptranslationmap to "public" as "mgcdb";
grant index on "mgcdb".lnptranslationmap to "public" as "mgcdb";
grant select on "mgcdb".portedspenumbermap to "public" as "mgcdb";
grant update on "mgcdb".portedspenumbermap to "public" as "mgcdb";
grant insert on "mgcdb".portedspenumbermap to "public" as "mgcdb";
grant delete on "mgcdb".portedspenumbermap to "public" as "mgcdb";
grant index on "mgcdb".portedspenumbermap to "public" as "mgcdb";
grant select on "mgcdb".portedsubnumbermap to "public" as "mgcdb";
grant update on "mgcdb".portedsubnumbermap to "public" as "mgcdb";
grant insert on "mgcdb".portedsubnumbermap to "public" as "mgcdb";
grant delete on "mgcdb".portedsubnumbermap to "public" as "mgcdb";
grant index on "mgcdb".portedsubnumbermap to "public" as "mgcdb";
grant select on "mgcdb".usergroup to "public" as "mgcdb";
grant update on "mgcdb".usergroup to "public" as "mgcdb";
grant insert on "mgcdb".usergroup to "public" as "mgcdb";
grant delete on "mgcdb".usergroup to "public" as "mgcdb";
grant index on "mgcdb".usergroup to "public" as "mgcdb";
grant select on "mgcdb".usergroupmember to "public" as "mgcdb";
grant update on "mgcdb".usergroupmember to "public" as "mgcdb";
grant insert on "mgcdb".usergroupmember to "public" as "mgcdb";
grant delete on "mgcdb".usergroupmember to "public" as "mgcdb";
grant index on "mgcdb".usergroupmember to "public" as "mgcdb";
grant select on "mgcdb".xlae164address to "public" as "mgcdb";
grant update on "mgcdb".xlae164address to "public" as "mgcdb";
grant insert on "mgcdb".xlae164address to "public" as "mgcdb";
grant delete on "mgcdb".xlae164address to "public" as "mgcdb";
grant index on "mgcdb".xlae164address to "public" as "mgcdb";
grant select on "mgcdb".xlaroutelist to "public" as "mgcdb";
grant update on "mgcdb".xlaroutelist to "public" as "mgcdb";
grant insert on "mgcdb".xlaroutelist to "public" as "mgcdb";
grant delete on "mgcdb".xlaroutelist to "public" as "mgcdb";
grant index on "mgcdb".xlaroutelist to "public" as "mgcdb";
grant select on "mgcdb".odtprofile to "public" as "mgcdb";
grant update on "mgcdb".odtprofile to "public" as "mgcdb";
grant insert on "mgcdb".odtprofile to "public" as "mgcdb";
grant delete on "mgcdb".odtprofile to "public" as "mgcdb";
grant index on "mgcdb".odtprofile to "public" as "mgcdb";
grant select on "mgcdb".suppserviceprofile to "public" as "mgcdb";
grant update on "mgcdb".suppserviceprofile to "public" as "mgcdb";
grant insert on "mgcdb".suppserviceprofile to "public" as "mgcdb";
grant delete on "mgcdb".suppserviceprofile to "public" as "mgcdb";
grant index on "mgcdb".suppserviceprofile to "public" as "mgcdb";
grant select on "mgcdb".usersuppsvcprofile to "public" as "mgcdb";
grant update on "mgcdb".usersuppsvcprofile to "public" as "mgcdb";
grant insert on "mgcdb".usersuppsvcprofile to "public" as "mgcdb";
grant delete on "mgcdb".usersuppsvcprofile to "public" as "mgcdb";
grant index on "mgcdb".usersuppsvcprofile to "public" as "mgcdb";
grant select on "mgcdb".groupmemberprofile to "public" as "mgcdb";
grant update on "mgcdb".groupmemberprofile to "public" as "mgcdb";
grant insert on "mgcdb".groupmemberprofile to "public" as "mgcdb";
grant delete on "mgcdb".groupmemberprofile to "public" as "mgcdb";
grant index on "mgcdb".groupmemberprofile to "public" as "mgcdb";
grant select on "mgcdb".oproutingprofile to "public" as "mgcdb";
grant update on "mgcdb".oproutingprofile to "public" as "mgcdb";
grant insert on "mgcdb".oproutingprofile to "public" as "mgcdb";
grant delete on "mgcdb".oproutingprofile to "public" as "mgcdb";
grant index on "mgcdb".oproutingprofile to "public" as "mgcdb";
grant select on "mgcdb".odrprofile to "public" as "mgcdb";
grant update on "mgcdb".odrprofile to "public" as "mgcdb";
grant insert on "mgcdb".odrprofile to "public" as "mgcdb";
grant delete on "mgcdb".odrprofile to "public" as "mgcdb";
grant index on "mgcdb".odrprofile to "public" as "mgcdb";
grant select on "mgcdb".vpndialplan to "public" as "mgcdb";
grant update on "mgcdb".vpndialplan to "public" as "mgcdb";
grant insert on "mgcdb".vpndialplan to "public" as "mgcdb";
grant delete on "mgcdb".vpndialplan to "public" as "mgcdb";
grant index on "mgcdb".vpndialplan to "public" as "mgcdb";
grant select on "mgcdb".vpnnumbermap to "public" as "mgcdb";
grant update on "mgcdb".vpnnumbermap to "public" as "mgcdb";
grant insert on "mgcdb".vpnnumbermap to "public" as "mgcdb";
grant delete on "mgcdb".vpnnumbermap to "public" as "mgcdb";
grant index on "mgcdb".vpnnumbermap to "public" as "mgcdb";
grant select on "mgcdb".vpnprofile to "public" as "mgcdb";
grant update on "mgcdb".vpnprofile to "public" as "mgcdb";
grant insert on "mgcdb".vpnprofile to "public" as "mgcdb";
grant delete on "mgcdb".vpnprofile to "public" as "mgcdb";
grant index on "mgcdb".vpnprofile to "public" as "mgcdb";
grant select on "mgcdb".vpnprefixeddp to "public" as "mgcdb";
grant update on "mgcdb".vpnprefixeddp to "public" as "mgcdb";
grant insert on "mgcdb".vpnprefixeddp to "public" as "mgcdb";
grant delete on "mgcdb".vpnprefixeddp to "public" as "mgcdb";
grant index on "mgcdb".vpnprefixeddp to "public" as "mgcdb";
grant select on "mgcdb".vpnnonprefixeddp to "public" as "mgcdb";
grant update on "mgcdb".vpnnonprefixeddp to "public" as "mgcdb";
grant insert on "mgcdb".vpnnonprefixeddp to "public" as "mgcdb";
grant delete on "mgcdb".vpnnonprefixeddp to "public" as "mgcdb";
grant index on "mgcdb".vpnnonprefixeddp to "public" as "mgcdb";
grant select on "mgcdb".vpncustomer to "public" as "mgcdb";
grant update on "mgcdb".vpncustomer to "public" as "mgcdb";
grant insert on "mgcdb".vpncustomer to "public" as "mgcdb";
grant delete on "mgcdb".vpncustomer to "public" as "mgcdb";
grant index on "mgcdb".vpncustomer to "public" as "mgcdb";
grant select on "mgcdb".vpncoordnumbermap to "public" as "mgcdb";
grant update on "mgcdb".vpncoordnumbermap to "public" as "mgcdb";
grant insert on "mgcdb".vpncoordnumbermap to "public" as "mgcdb";
grant delete on "mgcdb".vpncoordnumbermap to "public" as "mgcdb";
grant index on "mgcdb".vpncoordnumbermap to "public" as "mgcdb";
grant select on "mgcdb".vpnsite to "public" as "mgcdb";
grant update on "mgcdb".vpnsite to "public" as "mgcdb";
grant insert on "mgcdb".vpnsite to "public" as "mgcdb";
grant delete on "mgcdb".vpnsite to "public" as "mgcdb";
grant index on "mgcdb".vpnsite to "public" as "mgcdb";
grant select on "mgcdb".vpnusergroup to "public" as "mgcdb";
grant update on "mgcdb".vpnusergroup to "public" as "mgcdb";
grant insert on "mgcdb".vpnusergroup to "public" as "mgcdb";
grant delete on "mgcdb".vpnusergroup to "public" as "mgcdb";
grant index on "mgcdb".vpnusergroup to "public" as "mgcdb";
grant select on "mgcdb".vpnfacility to "public" as "mgcdb";
grant update on "mgcdb".vpnfacility to "public" as "mgcdb";
grant insert on "mgcdb".vpnfacility to "public" as "mgcdb";
grant delete on "mgcdb".vpnfacility to "public" as "mgcdb";
grant index on "mgcdb".vpnfacility to "public" as "mgcdb";
grant select on "mgcdb".vpnuser to "public" as "mgcdb";
grant update on "mgcdb".vpnuser to "public" as "mgcdb";
grant insert on "mgcdb".vpnuser to "public" as "mgcdb";
grant delete on "mgcdb".vpnuser to "public" as "mgcdb";
grant index on "mgcdb".vpnuser to "public" as "mgcdb";
grant select on "mgcdb".treatment to "public" as "mgcdb";
grant update on "mgcdb".treatment to "public" as "mgcdb";
grant insert on "mgcdb".treatment to "public" as "mgcdb";
grant delete on "mgcdb".treatment to "public" as "mgcdb";
grant index on "mgcdb".treatment to "public" as "mgcdb";
grant select on "mgcdb".annc_treatment to "public" as "mgcdb";
grant update on "mgcdb".annc_treatment to "public" as "mgcdb";
grant insert on "mgcdb".annc_treatment to "public" as "mgcdb";
grant delete on "mgcdb".annc_treatment to "public" as "mgcdb";
grant index on "mgcdb".annc_treatment to "public" as "mgcdb";
grant select on "mgcdb".rls_treatment to "public" as "mgcdb";
grant update on "mgcdb".rls_treatment to "public" as "mgcdb";
grant insert on "mgcdb".rls_treatment to "public" as "mgcdb";
grant delete on "mgcdb".rls_treatment to "public" as "mgcdb";
grant index on "mgcdb".rls_treatment to "public" as "mgcdb";
grant select on "mgcdb".sitetable to "public" as "mgcdb";
grant update on "mgcdb".sitetable to "public" as "mgcdb";
grant insert on "mgcdb".sitetable to "public" as "mgcdb";
grant delete on "mgcdb".sitetable to "public" as "mgcdb";
grant index on "mgcdb".sitetable to "public" as "mgcdb";
grant select on "mgcdb".softswitchtable to "public" as "mgcdb";
grant update on "mgcdb".softswitchtable to "public" as "mgcdb";
grant insert on "mgcdb".softswitchtable to "public" as "mgcdb";
grant delete on "mgcdb".softswitchtable to "public" as "mgcdb";
grant index on "mgcdb".softswitchtable to "public" as "mgcdb";
grant select on "mgcdb".ss7gw to "public" as "mgcdb";
grant update on "mgcdb".ss7gw to "public" as "mgcdb";
grant insert on "mgcdb".ss7gw to "public" as "mgcdb";
grant delete on "mgcdb".ss7gw to "public" as "mgcdb";
grant index on "mgcdb".ss7gw to "public" as "mgcdb";
grant select on "mgcdb".ss7gwinterface to "public" as "mgcdb";
grant update on "mgcdb".ss7gwinterface to "public" as "mgcdb";
grant insert on "mgcdb".ss7gwinterface to "public" as "mgcdb";
grant delete on "mgcdb".ss7gwinterface to "public" as "mgcdb";
grant index on "mgcdb".ss7gwinterface to "public" as "mgcdb";
grant select on "mgcdb".ssinstancetable to "public" as "mgcdb";
grant update on "mgcdb".ssinstancetable to "public" as "mgcdb";
grant insert on "mgcdb".ssinstancetable to "public" as "mgcdb";
grant delete on "mgcdb".ssinstancetable to "public" as "mgcdb";
grant index on "mgcdb".ssinstancetable to "public" as "mgcdb";
grant select on "mgcdb".softswitch_parms to "public" as "mgcdb";
grant update on "mgcdb".softswitch_parms to "public" as "mgcdb";
grant insert on "mgcdb".softswitch_parms to "public" as "mgcdb";
grant delete on "mgcdb".softswitch_parms to "public" as "mgcdb";
grant index on "mgcdb".softswitch_parms to "public" as "mgcdb";
grant select on "mgcdb".alarmnotifier to "public" as "mgcdb";
grant update on "mgcdb".alarmnotifier to "public" as "mgcdb";
grant insert on "mgcdb".alarmnotifier to "public" as "mgcdb";
grant delete on "mgcdb".alarmnotifier to "public" as "mgcdb";
grant index on "mgcdb".alarmnotifier to "public" as "mgcdb";
grant select on "mgcdb".gatewayprotocol to "public" as "mgcdb";
grant update on "mgcdb".gatewayprotocol to "public" as "mgcdb";
grant insert on "mgcdb".gatewayprotocol to "public" as "mgcdb";
grant delete on "mgcdb".gatewayprotocol to "public" as "mgcdb";
grant index on "mgcdb".gatewayprotocol to "public" as "mgcdb";
grant select on "mgcdb".gateway to "public" as "mgcdb";
grant update on "mgcdb".gateway to "public" as "mgcdb";
grant insert on "mgcdb".gateway to "public" as "mgcdb";
grant delete on "mgcdb".gateway to "public" as "mgcdb";
grant index on "mgcdb".gateway to "public" as "mgcdb";
grant select on "mgcdb".endpointgroup to "public" as "mgcdb";
grant update on "mgcdb".endpointgroup to "public" as "mgcdb";
grant insert on "mgcdb".endpointgroup to "public" as "mgcdb";
grant delete on "mgcdb".endpointgroup to "public" as "mgcdb";
grant index on "mgcdb".endpointgroup to "public" as "mgcdb";
grant select on "mgcdb".endpoint to "public" as "mgcdb";
grant update on "mgcdb".endpoint to "public" as "mgcdb";
grant insert on "mgcdb".endpoint to "public" as "mgcdb";
grant delete on "mgcdb".endpoint to "public" as "mgcdb";
grant index on "mgcdb".endpoint to "public" as "mgcdb";
grant select on "mgcdb".signalinggroup to "public" as "mgcdb";
grant update on "mgcdb".signalinggroup to "public" as "mgcdb";
grant insert on "mgcdb".signalinggroup to "public" as "mgcdb";
grant delete on "mgcdb".signalinggroup to "public" as "mgcdb";
grant index on "mgcdb".signalinggroup to "public" as "mgcdb";
grant select on "mgcdb".resourcegroup to "public" as "mgcdb";
grant update on "mgcdb".resourcegroup to "public" as "mgcdb";
grant insert on "mgcdb".resourcegroup to "public" as "mgcdb";
grant delete on "mgcdb".resourcegroup to "public" as "mgcdb";
grant index on "mgcdb".resourcegroup to "public" as "mgcdb";
grant select on "mgcdb".trunkgroup to "public" as "mgcdb";
grant update on "mgcdb".trunkgroup to "public" as "mgcdb";
grant insert on "mgcdb".trunkgroup to "public" as "mgcdb";
grant delete on "mgcdb".trunkgroup to "public" as "mgcdb";
grant index on "mgcdb".trunkgroup to "public" as "mgcdb";
grant select on "mgcdb".trunk to "public" as "mgcdb";
grant update on "mgcdb".trunk to "public" as "mgcdb";
grant insert on "mgcdb".trunk to "public" as "mgcdb";
grant delete on "mgcdb".trunk to "public" as "mgcdb";
grant index on "mgcdb".trunk to "public" as "mgcdb";
grant select on "mgcdb".ss7pathset to "public" as "mgcdb";
grant update on "mgcdb".ss7pathset to "public" as "mgcdb";
grant insert on "mgcdb".ss7pathset to "public" as "mgcdb";
grant delete on "mgcdb".ss7pathset to "public" as "mgcdb";
grant index on "mgcdb".ss7pathset to "public" as "mgcdb";
grant select on "mgcdb".ss7path to "public" as "mgcdb";
grant update on "mgcdb".ss7path to "public" as "mgcdb";
grant insert on "mgcdb".ss7path to "public" as "mgcdb";
grant delete on "mgcdb".ss7path to "public" as "mgcdb";
grant index on "mgcdb".ss7path to "public" as "mgcdb";
grant select on "mgcdb".routeset to "public" as "mgcdb";
grant update on "mgcdb".routeset to "public" as "mgcdb";
grant insert on "mgcdb".routeset to "public" as "mgcdb";
grant delete on "mgcdb".routeset to "public" as "mgcdb";
grant index on "mgcdb".routeset to "public" as "mgcdb";
grant select on "mgcdb".isupcircuitgroup to "public" as "mgcdb";
grant update on "mgcdb".isupcircuitgroup to "public" as "mgcdb";
grant insert on "mgcdb".isupcircuitgroup to "public" as "mgcdb";
grant delete on "mgcdb".isupcircuitgroup to "public" as "mgcdb";
grant index on "mgcdb".isupcircuitgroup to "public" as "mgcdb";
grant select on "mgcdb".isuptrunkgroup to "public" as "mgcdb";
grant update on "mgcdb".isuptrunkgroup to "public" as "mgcdb";
grant insert on "mgcdb".isuptrunkgroup to "public" as "mgcdb";
grant delete on "mgcdb".isuptrunkgroup to "public" as "mgcdb";
grant index on "mgcdb".isuptrunkgroup to "public" as "mgcdb";
grant select on "mgcdb".isupcircuit to "public" as "mgcdb";
grant update on "mgcdb".isupcircuit to "public" as "mgcdb";
grant insert on "mgcdb".isupcircuit to "public" as "mgcdb";
grant delete on "mgcdb".isupcircuit to "public" as "mgcdb";
grant index on "mgcdb".isupcircuit to "public" as "mgcdb";
grant select on "mgcdb".gr394circuitgroup to "public" as "mgcdb";
grant update on "mgcdb".gr394circuitgroup to "public" as "mgcdb";
grant insert on "mgcdb".gr394circuitgroup to "public" as "mgcdb";
grant delete on "mgcdb".gr394circuitgroup to "public" as "mgcdb";
grant index on "mgcdb".gr394circuitgroup to "public" as "mgcdb";
grant select on "mgcdb".gr394trunkgroup to "public" as "mgcdb";
grant update on "mgcdb".gr394trunkgroup to "public" as "mgcdb";
grant insert on "mgcdb".gr394trunkgroup to "public" as "mgcdb";
grant delete on "mgcdb".gr394trunkgroup to "public" as "mgcdb";
grant index on "mgcdb".gr394trunkgroup to "public" as "mgcdb";
grant select on "mgcdb".gr394circuit to "public" as "mgcdb";
grant update on "mgcdb".gr394circuit to "public" as "mgcdb";
grant insert on "mgcdb".gr394circuit to "public" as "mgcdb";
grant delete on "mgcdb".gr394circuit to "public" as "mgcdb";
grant index on "mgcdb".gr394circuit to "public" as "mgcdb";
grant select on "mgcdb".etsiv1circuitgroup to "public" as "mgcdb";
grant update on "mgcdb".etsiv1circuitgroup to "public" as "mgcdb";
grant insert on "mgcdb".etsiv1circuitgroup to "public" as "mgcdb";
grant delete on "mgcdb".etsiv1circuitgroup to "public" as "mgcdb";
grant index on "mgcdb".etsiv1circuitgroup to "public" as "mgcdb";
grant select on "mgcdb".etsiv1trunkgroup to "public" as "mgcdb";
grant update on "mgcdb".etsiv1trunkgroup to "public" as "mgcdb";
grant insert on "mgcdb".etsiv1trunkgroup to "public" as "mgcdb";
grant delete on "mgcdb".etsiv1trunkgroup to "public" as "mgcdb";
grant index on "mgcdb".etsiv1trunkgroup to "public" as "mgcdb";
grant select on "mgcdb".etsiv1circuit to "public" as "mgcdb";
grant update on "mgcdb".etsiv1circuit to "public" as "mgcdb";
grant insert on "mgcdb".etsiv1circuit to "public" as "mgcdb";
grant delete on "mgcdb".etsiv1circuit to "public" as "mgcdb";
grant index on "mgcdb".etsiv1circuit to "public" as "mgcdb";
grant select on "mgcdb".spanishv1circuitgp to "public" as "mgcdb";
grant update on "mgcdb".spanishv1circuitgp to "public" as "mgcdb";
grant insert on "mgcdb".spanishv1circuitgp to "public" as "mgcdb";
grant delete on "mgcdb".spanishv1circuitgp to "public" as "mgcdb";
grant index on "mgcdb".spanishv1circuitgp to "public" as "mgcdb";
grant select on "mgcdb".spanishv1trunkgrp to "public" as "mgcdb";
grant update on "mgcdb".spanishv1trunkgrp to "public" as "mgcdb";
grant insert on "mgcdb".spanishv1trunkgrp to "public" as "mgcdb";
grant delete on "mgcdb".spanishv1trunkgrp to "public" as "mgcdb";
grant index on "mgcdb".spanishv1trunkgrp to "public" as "mgcdb";
grant select on "mgcdb".spanishv1circuit to "public" as "mgcdb";
grant update on "mgcdb".spanishv1circuit to "public" as "mgcdb";
grant insert on "mgcdb".spanishv1circuit to "public" as "mgcdb";
grant delete on "mgcdb".spanishv1circuit to "public" as "mgcdb";
grant index on "mgcdb".spanishv1circuit to "public" as "mgcdb";
grant select on "mgcdb".defaultroute to "public" as "mgcdb";
grant update on "mgcdb".defaultroute to "public" as "mgcdb";
grant insert on "mgcdb".defaultroute to "public" as "mgcdb";
grant delete on "mgcdb".defaultroute to "public" as "mgcdb";
grant index on "mgcdb".defaultroute to "public" as "mgcdb";
grant select on "mgcdb".isdngatewayprofile to "public" as "mgcdb";
grant update on "mgcdb".isdngatewayprofile to "public" as "mgcdb";
grant insert on "mgcdb".isdngatewayprofile to "public" as "mgcdb";
grant delete on "mgcdb".isdngatewayprofile to "public" as "mgcdb";
grant index on "mgcdb".isdngatewayprofile to "public" as "mgcdb";
grant select on "mgcdb".isdngateway to "public" as "mgcdb";
grant update on "mgcdb".isdngateway to "public" as "mgcdb";
grant insert on "mgcdb".isdngateway to "public" as "mgcdb";
grant delete on "mgcdb".isdngateway to "public" as "mgcdb";
grant index on "mgcdb".isdngateway to "public" as "mgcdb";
grant select on "mgcdb".isdndchannel to "public" as "mgcdb";
grant update on "mgcdb".isdndchannel to "public" as "mgcdb";
grant insert on "mgcdb".isdndchannel to "public" as "mgcdb";
grant delete on "mgcdb".isdndchannel to "public" as "mgcdb";
grant index on "mgcdb".isdndchannel to "public" as "mgcdb";
grant select on "mgcdb".isdnprovisgp to "public" as "mgcdb";
grant update on "mgcdb".isdnprovisgp to "public" as "mgcdb";
grant insert on "mgcdb".isdnprovisgp to "public" as "mgcdb";
grant delete on "mgcdb".isdnprovisgp to "public" as "mgcdb";
grant index on "mgcdb".isdnprovisgp to "public" as "mgcdb";
grant select on "mgcdb".isdncircuitgroup to "public" as "mgcdb";
grant update on "mgcdb".isdncircuitgroup to "public" as "mgcdb";
grant insert on "mgcdb".isdncircuitgroup to "public" as "mgcdb";
grant delete on "mgcdb".isdncircuitgroup to "public" as "mgcdb";
grant index on "mgcdb".isdncircuitgroup to "public" as "mgcdb";
grant select on "mgcdb".isdncarrierint to "public" as "mgcdb";
grant update on "mgcdb".isdncarrierint to "public" as "mgcdb";
grant insert on "mgcdb".isdncarrierint to "public" as "mgcdb";
grant delete on "mgcdb".isdncarrierint to "public" as "mgcdb";
grant index on "mgcdb".isdncarrierint to "public" as "mgcdb";
grant select on "mgcdb".isdntrunkgroup to "public" as "mgcdb";
grant update on "mgcdb".isdntrunkgroup to "public" as "mgcdb";
grant insert on "mgcdb".isdntrunkgroup to "public" as "mgcdb";
grant delete on "mgcdb".isdntrunkgroup to "public" as "mgcdb";
grant index on "mgcdb".isdntrunkgroup to "public" as "mgcdb";
grant select on "mgcdb".isdnbchannel to "public" as "mgcdb";
grant update on "mgcdb".isdnbchannel to "public" as "mgcdb";
grant insert on "mgcdb".isdnbchannel to "public" as "mgcdb";
grant delete on "mgcdb".isdnbchannel to "public" as "mgcdb";
grant index on "mgcdb".isdnbchannel to "public" as "mgcdb";
grant select on "mgcdb".priprovisgp to "public" as "mgcdb";
grant update on "mgcdb".priprovisgp to "public" as "mgcdb";
grant insert on "mgcdb".priprovisgp to "public" as "mgcdb";
grant delete on "mgcdb".priprovisgp to "public" as "mgcdb";
grant index on "mgcdb".priprovisgp to "public" as "mgcdb";
grant select on "mgcdb".pricircuitgroup to "public" as "mgcdb";
grant update on "mgcdb".pricircuitgroup to "public" as "mgcdb";
grant insert on "mgcdb".pricircuitgroup to "public" as "mgcdb";
grant delete on "mgcdb".pricircuitgroup to "public" as "mgcdb";
grant index on "mgcdb".pricircuitgroup to "public" as "mgcdb";
grant select on "mgcdb".pricarrierint to "public" as "mgcdb";
grant update on "mgcdb".pricarrierint to "public" as "mgcdb";
grant insert on "mgcdb".pricarrierint to "public" as "mgcdb";
grant delete on "mgcdb".pricarrierint to "public" as "mgcdb";
grant index on "mgcdb".pricarrierint to "public" as "mgcdb";
grant select on "mgcdb".pritrunkgroup to "public" as "mgcdb";
grant update on "mgcdb".pritrunkgroup to "public" as "mgcdb";
grant insert on "mgcdb".pritrunkgroup to "public" as "mgcdb";
grant delete on "mgcdb".pritrunkgroup to "public" as "mgcdb";
grant index on "mgcdb".pritrunkgroup to "public" as "mgcdb";
grant select on "mgcdb".pribchannel to "public" as "mgcdb";
grant update on "mgcdb".pribchannel to "public" as "mgcdb";
grant insert on "mgcdb".pribchannel to "public" as "mgcdb";
grant delete on "mgcdb".pribchannel to "public" as "mgcdb";
grant index on "mgcdb".pribchannel to "public" as "mgcdb";
grant select on "mgcdb".etsipriprovisgp to "public" as "mgcdb";
grant update on "mgcdb".etsipriprovisgp to "public" as "mgcdb";
grant insert on "mgcdb".etsipriprovisgp to "public" as "mgcdb";
grant delete on "mgcdb".etsipriprovisgp to "public" as "mgcdb";
grant index on "mgcdb".etsipriprovisgp to "public" as "mgcdb";
grant select on "mgcdb".etsipricircuitgp to "public" as "mgcdb";
grant update on "mgcdb".etsipricircuitgp to "public" as "mgcdb";
grant insert on "mgcdb".etsipricircuitgp to "public" as "mgcdb";
grant delete on "mgcdb".etsipricircuitgp to "public" as "mgcdb";
grant index on "mgcdb".etsipricircuitgp to "public" as "mgcdb";
grant select on "mgcdb".etsipricarrierint to "public" as "mgcdb";
grant update on "mgcdb".etsipricarrierint to "public" as "mgcdb";
grant insert on "mgcdb".etsipricarrierint to "public" as "mgcdb";
grant delete on "mgcdb".etsipricarrierint to "public" as "mgcdb";
grant index on "mgcdb".etsipricarrierint to "public" as "mgcdb";
grant select on "mgcdb".etsipritrunkgroup to "public" as "mgcdb";
grant update on "mgcdb".etsipritrunkgroup to "public" as "mgcdb";
grant insert on "mgcdb".etsipritrunkgroup to "public" as "mgcdb";
grant delete on "mgcdb".etsipritrunkgroup to "public" as "mgcdb";
grant index on "mgcdb".etsipritrunkgroup to "public" as "mgcdb";
grant select on "mgcdb".etsipribchannel to "public" as "mgcdb";
grant update on "mgcdb".etsipribchannel to "public" as "mgcdb";
grant insert on "mgcdb".etsipribchannel to "public" as "mgcdb";
grant delete on "mgcdb".etsipribchannel to "public" as "mgcdb";
grant index on "mgcdb".etsipribchannel to "public" as "mgcdb";
grant select on "mgcdb".spanpriprovisgp to "public" as "mgcdb";
grant update on "mgcdb".spanpriprovisgp to "public" as "mgcdb";
grant insert on "mgcdb".spanpriprovisgp to "public" as "mgcdb";
grant delete on "mgcdb".spanpriprovisgp to "public" as "mgcdb";
grant index on "mgcdb".spanpriprovisgp to "public" as "mgcdb";
grant select on "mgcdb".spanpricircuitgp to "public" as "mgcdb";
grant update on "mgcdb".spanpricircuitgp to "public" as "mgcdb";
grant insert on "mgcdb".spanpricircuitgp to "public" as "mgcdb";
grant delete on "mgcdb".spanpricircuitgp to "public" as "mgcdb";
grant index on "mgcdb".spanpricircuitgp to "public" as "mgcdb";
grant select on "mgcdb".spanpritrunkgroup to "public" as "mgcdb";
grant update on "mgcdb".spanpritrunkgroup to "public" as "mgcdb";
grant insert on "mgcdb".spanpritrunkgroup to "public" as "mgcdb";
grant delete on "mgcdb".spanpritrunkgroup to "public" as "mgcdb";
grant index on "mgcdb".spanpritrunkgroup to "public" as "mgcdb";
grant select on "mgcdb".spanpricarrierint to "public" as "mgcdb";
grant update on "mgcdb".spanpricarrierint to "public" as "mgcdb";
grant insert on "mgcdb".spanpricarrierint to "public" as "mgcdb";
grant delete on "mgcdb".spanpricarrierint to "public" as "mgcdb";
grant index on "mgcdb".spanpricarrierint to "public" as "mgcdb";
grant select on "mgcdb".spanpribchannel to "public" as "mgcdb";
grant update on "mgcdb".spanpribchannel to "public" as "mgcdb";
grant insert on "mgcdb".spanpribchannel to "public" as "mgcdb";
grant delete on "mgcdb".spanpribchannel to "public" as "mgcdb";
grant index on "mgcdb".spanpribchannel to "public" as "mgcdb";





 







 

