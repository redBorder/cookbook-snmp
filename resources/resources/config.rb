# Cookbook:: snmp
# Resource:: config

actions :add, :remove
default_action :add

attribute :cdomain, kind_of: String, default: 'redborder.cluster'
attribute :hostname, kind_of: String, default: 'localhost'
attribute :config_dir, kind_of: String, default: '/etc/snmp'
attribute :trap_sensors, kind_of: Array, default: []
attribute :sensor_uuid, kind_of: String
attribute :cloud, kind_of: [TrueClass, FalseClass], default: false
attribute :trap_sink, kind_of: String, default: '127.0.0.1'
attribute :allowed_sources, kind_of: Array, default: lazy { node['redborder']['snmp']['allowed_sources'].to_a }
attribute :v2c_enabled, kind_of: [TrueClass, FalseClass], default: lazy { node['redborder']['snmp']['v2c_enabled'] }
