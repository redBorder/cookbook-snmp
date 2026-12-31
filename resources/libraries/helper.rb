module Snmp
  module Helpers
    SNMP_SECRET_KEYS = %w(username auth_password priv_password internal_password community).freeze

    # Credentials generated per installation by redborder-manager (passwords/snmp, encrypted).
    # Only the managers can read them. Returns nil if they cannot be read or are incomplete,
    # there are no default credentials.
    def snmp_secrets
      # Not data_bag_item: it logs errors on the nodes that cannot read them
      item = Chef::EncryptedDataBagItem.load('passwords', 'snmp').to_hash # cookstyle:disable Chef/Modernize/DatabagHelpers
      missing = SNMP_SECRET_KEYS.select { |key| item[key].to_s.empty? }
      return item if missing.empty?

      Chef::Log.error("passwords/snmp has no #{missing.join(', ')}")
      nil
    rescue StandardError => e
      Chef::Log.warn("SNMP credentials not read from passwords/snmp: #{e.message}")
      nil
    end
  end
end
