module Snmp
  module Helpers
    SNMP_SECRET_KEYS = %w(username auth_password priv_password internal_password community).freeze

    # Credentials generated per installation by redborder-manager (rBglobal/snmp).
    # The item is not encrypted: proxies and cloud sensors do not have the data bag secret.
    # Returns nil if they are missing or incomplete, there are no default credentials.
    def snmp_secrets
      item = data_bag_item('rBglobal', 'snmp').to_hash
      missing = SNMP_SECRET_KEYS.select { |key| item[key].to_s.empty? }
      return item if missing.empty?

      Chef::Log.error("rBglobal/snmp has no #{missing.join(', ')}")
      nil
    rescue StandardError => e
      Chef::Log.error("SNMP credentials not read from rBglobal/snmp: #{e.message}")
      nil
    end
  end
end
