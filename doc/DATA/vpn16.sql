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