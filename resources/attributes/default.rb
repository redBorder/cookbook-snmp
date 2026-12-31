# Cookbook:: snmp
# Attributes:: default

# IPs or networks of the external NMSs that can query snmpd
default['redborder']['snmp']['allowed_sources'] = []
# SNMP v1/v2c, only for allowed_sources
default['redborder']['snmp']['v2c_enabled'] = false
