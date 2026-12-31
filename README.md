# cookbook-snmp
[![Build Status][build-shield]][build-url]
[![Linters][linters-shield]][linters-url]
[![License][license-shield]][license-url]

<!-- Badges -->
[build-shield]: https://github.com/redBorder/cookbook-snmp/actions/workflows/rpm.yml/badge.svg?branch=master
[build-url]: https://github.com/redBorder/cookbook-snmp/actions/workflows/rpm.yml?query=branch%3Amaster
[linters-shield]: https://github.com/redBorder/cookbook-snmp/actions/workflows/lint.yml/badge.svg?event=push
[linters-url]: https://github.com/redBorder/cookbook-snmp/actions/workflows/lint.yml
[license-shield]: https://img.shields.io/badge/license-Apache20-blue.svg
[license-url]: http://www.apache.org/licenses/LICENSE-2.0

DESCRIPTION
===========

Installs and configures snmpd. Optionally install SNMP utilities,
such as snmpwalk.

The SNMP multiplex (smuxpeer) line will be set for Dell OpenManage, if Dell
manufactured hardware is detected by Ohai.

REQUIREMENTS
============

This cookbook provides an SNMP Extend example to collect DNS RNDC statistics (disabled DNS).
The SNMP Extend script is written in Perl and depends on the CPAN module "version",
and Getopt::Declare.

There is a loose dependency recommending the "perl" cookbook.
If you have no need for the SNMP Extend example included, remove the
"depends perl" line from metadata.rb. Then run 'knife cookbook metadata snmp'
before uploading to the Chef server.

ATTRIBUTES
==========

* node['redborder']['snmp']['allowed_sources']
  - IPs or networks of the external NMSs, default is []. It limits SNMP v1/v2c.
    SNMPv3 does not filter by source: that is done by the firewall.

* node['redborder']['snmp']['v2c_enabled']
  - Enables SNMP v1/v2c for allowed_sources, default is false.

CREDENTIALS
===========

There are no default credentials. They are generated per installation by
redborder-manager in the encrypted data bag item passwords/snmp. Only the managers
can read it, so snmpd is stopped on the other nodes. An NMS has to use SNMPv3
authPriv (SHA-256, AES) with its username, auth_password and priv_password:

```
  knife data bag show passwords snmp --secret-file /etc/chef/encrypted_data_bag_secret
```

USAGE
=====

```
  override_attributes "redborder" => {
    "snmp" => {
      "allowed_sources" => [ "192.0.2.10" ],
      "v2c_enabled" => true
    }
  }
```

ACKNOWLEDGEMENTS
================

Thanks to Sami Haahtinen <zanaga> on Freenode/#chef for testing,
and feedback pertinent to the Debian/Ubuntu platforms.

AUTHOR AND LICENSE
==================

Author:: Eric G. Wolfe (<wolfe21@marshall.edu>)

Copyright 2010

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
