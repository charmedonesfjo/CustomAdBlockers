#
:do {:put "\r\n\r\n\n\n\n\n Checking configuration setup \r\n Processing Please wait...\r\n \r\n\n\n";
:local findFileRemove "PPPoE_Service_TEMPLATE_A3.rsc";
:do {/file remove [find name~"$findFileRemove"];} on-error={ };
:do {
:local chrReplaceFunct do={:local ReturnValue; for iTem from=0 to=([len $itemPackage]-1) do={:local PickItem [pick $itemPackage $iTem]; if ($PickItem=$itemLookup) do={:set PickItem $itemReplace}; :set ReturnValue ($ReturnValue.$PickItem); }; return $ReturnValue }
:do {/interface list add comment=defconf name=LAN;} on-error={}
:do {/interface list add comment=defconf exclude=LAN name=WAN;} on-error={}
:do {/interface list add name=PPPoEdueDate;} on-error={ };
:do {/interface list add include=PPPoEdueDate name=PPPoE;} on-error={ };
:do {/queue type add kind=sfq name=SFQPPPoE sfq-allot=3072} on-error={}
:local OSver [/system resource get version];
:local ppoeport "br0-ppp-vid9";
:set $ppoeport "br-ppp-server";
:local iList "PPPoE";
:local PPPoeSQM "SFQPPPoE"
:local IPPPPoE "IP_PPPoE,IntraNET,ActiveUsers";
#:set $PPPoeSQM "SFQPPPoE/SFQPPPoE";
:local PPPAddOn 0;
:local ProxyAddOn 0;
:local devPackage; :do {:set $devPackage [/system package get [/system package find name=routeros] name]} on-error={ }
:if ([:len $devPackage] != 0) do={:do {:set $OSver [:put [/sys packa get [/sys packa find name=routeros] version]];} on-error={ }; :do {:set $OSver [$chrReplaceFunct itemPackage=$OSver  itemLookup="." itemReplace=""];} on-error={ };};
:if ([:tonum $OSver] > 7172) do={:set $PPPoeSQM "SFQPPPoE/SFQPPPoE";};	
:do {/ip pool add name=pool_pppoe_service ranges=172.21.20.10-172.21.21.254} on-error={}
:if ($PPPAddOn!=0) do={:do {/ip pool add comment=PPPoE_DueDate name=eXPIREDueDate ranges=10.254.172.10-10.254.172.250;} on-error={ };}
:do {/interface bridge add comment=PPPserviceNETWORK name="$ppoeport"} on-error={}
:do {
/ppp profile add address-list=IP_PPPoE bridge="$ppoeport" change-tcp-mss=yes local-address=172.21.20.1 name=pppoe_server remote-address="pool_pppoe_service"
/ppp profile add address-list=$IPPPPoE interface-list="$iList" change-tcp-mss=yes use-encryption=yes insert-queue-before=bottom local-address=172.21.20.1 name=pppoe_user_template only-one=yes parent-queue=none queue-type=$PPPoeSQM rate-limit=5M/3M remote-address="pool_pppoe_service"
/ppp profile add address-list=$IPPPPoE interface-list="$iList" change-tcp-mss=yes use-encryption=yes insert-queue-before=bottom local-address=172.21.20.1 name=P03M only-one=yes parent-queue=none queue-type=$PPPoeSQM rate-limit=4M/4M remote-address="pool_pppoe_service"
/ppp profile add address-list=$IPPPPoE interface-list="$iList" change-tcp-mss=yes use-encryption=yes insert-queue-before=bottom local-address=172.21.20.1 name=P05M only-one=yes parent-queue=none queue-type=$PPPoeSQM rate-limit=6M/6M remote-address="pool_pppoe_service"
/ppp profile add address-list=$IPPPPoE interface-list="$iList" change-tcp-mss=yes use-encryption=yes insert-queue-before=bottom local-address=172.21.20.1 name=P07M only-one=yes parent-queue=none queue-type=$PPPoeSQM rate-limit=8M/8M remote-address="pool_pppoe_service"
/ppp profile add address-list=$IPPPPoE interface-list="$iList" change-tcp-mss=yes use-encryption=yes insert-queue-before=bottom local-address=172.21.20.1 name=P10M only-one=yes parent-queue=none queue-type=$PPPoeSQM rate-limit=11M/11M remote-address="pool_pppoe_service"
/ppp profile add address-list=$IPPPPoE interface-list="$iList" change-tcp-mss=yes use-encryption=yes insert-queue-before=bottom local-address=172.21.20.1 name=P15M only-one=yes parent-queue=none queue-type=$PPPoeSQM rate-limit=16M/16M remote-address="pool_pppoe_service"
/ppp profile add address-list=$IPPPPoE interface-list="$iList" change-tcp-mss=yes use-encryption=yes insert-queue-before=bottom local-address=172.21.20.1 name=P20M only-one=yes parent-queue=none queue-type=$PPPoeSQM rate-limit=21M/21M remote-address="pool_pppoe_service"
/ppp profile add address-list=$IPPPPoE interface-list="$iList" change-tcp-mss=yes use-encryption=yes insert-queue-before=bottom local-address=172.21.20.1 name=P25M only-one=yes parent-queue=none queue-type=$PPPoeSQM rate-limit=21M/21M remote-address="pool_pppoe_service"
/ppp profile add address-list=$IPPPPoE interface-list="$iList" change-tcp-mss=yes use-encryption=yes insert-queue-before=bottom local-address=172.21.20.1 name=P30M only-one=yes parent-queue=none queue-type=$PPPoeSQM rate-limit=31M/31M remote-address="pool_pppoe_service"
/ppp profile add address-list=$IPPPPoE interface-list="$iList" change-tcp-mss=yes use-encryption=yes insert-queue-before=bottom local-address=172.21.20.1 name=P35M only-one=yes parent-queue=none queue-type=$PPPoeSQM rate-limit=36M/36M remote-address="pool_pppoe_service"
/ppp profile add address-list=$IPPPPoE interface-list="$iList" change-tcp-mss=yes use-encryption=yes insert-queue-before=bottom local-address=172.21.20.1 name=P40M only-one=yes parent-queue=none queue-type=$PPPoeSQM rate-limit=41M/41M remote-address="pool_pppoe_service"
/ppp profile add address-list=IP_PPPoE interface-list="$iList" change-tcp-mss=yes use-encryption=yes insert-queue-before=bottom local-address=172.21.20.1 name=P50M only-one=yes parent-queue=none queue-type=$PPPoeSQM rate-limit=51M/51M remote-address="pool_pppoe_service"
:if ($PPPAddOn!=0) do={ 
:do {/ppp profile add address-list=IP_dueDate,IP_PPPoE comment=PPPoE_DueDate dns-server=172.24.26.1 insert-queue-before=bottom interface-list=PPPoEdueDate local-address=10.254.172.1 name=eXPIREDueDate only-one=no parent-queue=none queue-type="wireless-default/wireless-default" rate-limit="512K/512K 1024K/1024K 768K/768K 11/16 8 384K/384K" remote-address=eXPIREDueDate;} on-error={
:do {/ppp profile add address-list=IP_dueDate,IP_PPPoE comment=PPPoE_DueDate dns-server=172.24.26.1 insert-queue-before=bottom interface-list=PPPoEdueDate local-address=10.254.172.1 name=eXPIREDueDate only-one=no parent-queue=none queue-type="wireless-default" rate-limit="512K/512K 1024K/1024K 768K/768K 11/16 8 384K/384K" remote-address=eXPIREDueDate;} on-error={ };};
}
} on-error={}
/interface pppoe-server server add default-profile=pppoe_server disabled=no interface="$ppoeport" max-mru=1504 max-mtu=1504 mrru=1580 one-session-per-host=yes service-name=PPPoE_Service
/ip address add address=172.21.20.1/23 interface="$ppoeport"; /ip address add address=192.168.171.1/32 interface="$ppoeport"; /ip address add address=192.168.173.1/32 interface="$ppoeport";
/ip dhcp-server network add address=172.21.20.0/23 comment=defconf gateway=172.21.20.1
/ip firewall address-list add address=172.21.20.0/23 list=IntraNET; /ip firewall address-list add address=192.168.171.0/24 list=IntraNET; /ip firewall address-list add address=192.168.173.0/24 list=IntraNET
/ip firewall address-list add address=172.21.20.0/23 disabled=yes list=IP_PPPoE
:if ($PPPAddOn!=0) do={
:do {/ip firewall address-list add address=172.24.26.2 comment=PPPoE_DueDate list=IP_VETH_SERVER;} on-error={ };
:do {/ip firewall address-list add address=127.0.0.1 comment=PPPoE_DueDate disabled=yes list=IP_dueDate;} on-error={ };
:do {/ip firewall address-list add address=172.24.26.2 comment=PPPoE_DueDate disabled=yes list=IntraNET;} on-error={ };
/ip firewall filter add action=drop chain=forward comment=PPPoE_DueDate dst-address-list=!IP_VETH_SERVER dst-port=80,443 protocol=tcp src-address-list=IP_dueDate
/ip firewall nat add action=masquerade chain=srcnat comment=PPPoE_DueDate src-address=172.24.26.0/30
/ip firewall nat add action=dst-nat chain=dstnat comment=PPPoE_DueDate dst-port=80 protocol=tcp src-address-list=IP_dueDate to-addresses=172.24.26.2 to-ports=80
/ip firewall nat add action=redirect chain=dstnat comment=PPPoE_DueDate dst-address-list=!IP_VETH_SERVER dst-port=80,443 protocol=tcp src-address-list=IP_dueDate to-ports=8082
#
:if ($ProxyAddOn!=0) do={
/ip proxy set enabled=yes port=8082;
#/ip proxy access add comment=PPPoE_DueDate dst-port=8082 src-address=10.254.172.0/24;
#/ip proxy access add action=redirect action-data=172.24.26.2:80 comment=PPPoE_DueDate dst-address=!172.24.26.1 dst-host=!172.24.26.2 dst-port=80,443 src-address=10.254.172.0/24;
#/ip proxy access add action=deny comment=PPPoE_DueDate src-address=10.254.172.0/24;
}
}
/ip firewall nat add action=masquerade chain=srcnat comment="defconf: masquerade" ipsec-policy=out,none out-interface-list=WAN src-address-list=IP_PPPoE;
/ppp secret add name=ppp_template profile=pppoe_user_template service=pppoe
} on-error={}
#
:do {/file remove [find name~"$findFileRemove"];} on-error={ };
:put "\r\n\nScript PASSED All Done! \r\n\n PPPoE configuration Done \r\n REBOOT......! \n\n\n\n"; } on-error={:put "\r\n\n == R E D O == \r\n\n\n"};
